/******************************************************************************
* @file    helloworld.c
* @author  Christopher Couston and Morgan Kasch
* @date    November 7, 2025
*
* @brief   Main application for controlling a custom PWM peripheral on a Zynq-7000.
*
* This file implements a UART-driven menu system to interface with the
* custom enhancedPwm IP and the Zynq's TTC (Triple Timer Counter) for interrupts.
*
* NOTE: This version is corrected for the Vitis Unified IDE (2023.2)
* by removing the obsolete init_platform() call and fixing build errors.
*
******************************************************************************/
#include <stdio.h>
#include <xil_types.h>
#include "xil_printf.h"
#include "xparameters.h"
#include "enhancedPwm_AXI.h"
#include "acquireToHDMI_AXI.h"
#include "xuartps_hw.h"
#include "platform.h"

#include "xil_exception.h"
#include "xttcps.h"
#include "xscugic.h"

#define ENHANCEDPWM_AXI_0_BASEADDR   XPAR_ENHANCEDPWM_AXI_0_BASEADDR
#define ACQUIRETOHDMI_AXI_0_BASEADDR   XPAR_ACQUIRETOHDMI_AXI_0_BASEADDR // Trigger volt is in reg_0
#define USART_BASEADDR          XPAR_UART1_BASEADDR  
#define DUTY_CYCLE_OFFSET       0
#define PWM_COUNT_OFFSET        4
#define VOLT_TRIGGER_OFFSET     0

// Magic numbers 
#define TTC0_0_DEVICE_ID        0U
#define TTC0_0_INTR_ID          XPS_TTC0_0_INT_ID		// in xparameters_ps.h
#define INTC_DEVICE_ID          0U

#define SAMPLE_RATE_HZ                  10000


typedef struct {
    u32 OutputHz;           /* Output frequency */
    XInterval Interval;     /* Interval value */
    u8 Prescaler;           /* Prescaler value */
    u16 Options;            /* Option settings */
} TmrCntrSetup;


#define NUM_TTC0_INDEX  1


/* Set up routines for timer counters */
int SetupIntervalTimerWithInterrupt(void);
static int SetupInterruptSystem(u16 IntcDeviceID, XScuGic *IntcInstancePtr);
static void Ttc0IsrHander(void *CallBackRef, u32 StatusEvent);


XScuGic InterruptController;  /* Interrupt controller instance */
XTtcPs  TtcPsInst[NUM_TTC0_INDEX];  /* Number of available timer counters */
static void print_snoopy(void)
{
    printf("           __-----_.                        ______\r\n");
    printf("          /  \\      \\           o  O  O   _(      )__\r\n");
    printf("         /    |  |   \\_---_   o._.      _(           )_\r\n");
    printf("        |     |            \\   | |\"\"\"\"(_   Let's see... )\r\n");
    printf("        |     |             |@ | |    (_               _)\r\n");
    printf("         \\___/   ___       /   | |      (__          _)\r\n");
    printf("           \\____(____\\___/     | |         (________)\r\n");
    printf("           |__|                | |          |\r\n");
    printf("           /   \\-_             | |         |'\r\n");
    printf("         /      \\_ \"__ _       !_!--v---v--\"\r\n");
    printf("        /         \"|  |>)      |\"\"\"\"\"\"\"\"|\r\n");
    printf("       |          _|  | ._--\"\"||        |\r\n");
    printf("       _\\_____________|_|_____||________|_\r\n");
    printf("      /                                   \\\r\n");
    printf("     /_____________________________________\\\r\n");
    printf("     /                                     \\\r\n");
    printf("    /_______________________________________\\\r\n");
    printf("    /                                       \\\r\n");
    printf("   /_________________________________________\\\r\n");
    printf("        {                               }\r\n");
    printf("        <_______________________________|\r\n");
    printf("        |                               >\r\n");
    printf("        {_______________________________|               ________\r\n");
    printf("        <                               }              / SNOOPY \\\r\n");
    printf("        |_______________________________|             /__________\\\r\n");
    printf("\\|/       \\\\/             \\||//           |//                       \\|/    |/\r\n");
}
TmrCntrSetup SettingsTable[NUM_TTC0_INDEX] = {
        {10000, 0, 0, 0}
};

#define SIN_LUT_LENGTH 64
#define SINC_LUT_LENGTH 64

#define SWEEP_PERIOD 5000

volatile u16 phaseIncrement = 0;
u16 dutyCycle = 0;
volatile u8 generateSinWave = FALSE;
volatile u8 generateSincWave = FALSE;
u8 sinLut[SIN_LUT_LENGTH + 1] = {128, 140, 152, 165, 176, 188, 198, 208, 218, 226, 234, 240, 245, 250, 253, 254, 255, 254, 253, 250, 245, 240, 234, 226, 218, 208, 198, 188, 176, 165, 152, 140, 128, 115, 103, 90, 79, 67, 57, 47, 37, 29, 21, 15, 10, 5, 2, 1, 0, 1, 2, 5, 10, 15, 21, 29, 37, 47, 57, 67, 79, 90, 103, 115, 128};
u8 sincLut[SINC_LUT_LENGTH + 1] = {128, 124, 120, 118, 116, 117, 119, 123,128, 133, 138, 142, 144, 144, 141, 135,128, 120, 112, 105, 101, 101, 105, 114,128, 146, 166, 188, 209, 228, 242, 252,255, 252, 242, 228, 209, 188, 166, 146,128, 114, 105, 101, 101, 105, 112, 120,128, 135, 141, 144, 144, 142, 138, 133,128, 123, 119, 117, 116, 118, 120, 124,128};
u16 frequency = 0;
float scale = 1.0f;
float triggerLevel = 0;
u16 triggerLevel_signed16 = 0;
u8 decimalBits = 0;
u8 negative = 0;
u8 enabled = TRUE;
u16 sweepCount = 0;
int main()
{
    u8 c;
    int Status;

    init_platform();

    Status = SetupInterruptSystem(INTC_DEVICE_ID, &InterruptController);
    if (Status != XST_SUCCESS) {
        printf("!!! SetupInterruptSystem FAILED !!!\n\r");
        return XST_FAILURE;
    }

    Status = SetupIntervalTimerWithInterrupt();
    if (Status != XST_SUCCESS) {
        printf("!!! SetupIntervalTimerWithInterrupt FAILED !!!\n\r");
        return Status;
    }

    printf("Welcome to the Oscilloscope interface\n\r");
    print_snoopy();

    while(1) {

        c=XUartPs_RecvByte(USART_BASEADDR);

        switch(c) {

        /*-------------------------------------------------
         * Reply with the help menu
         *-------------------------------------------------
         */
        case '?':
            printf("--------------------------\r\n");
            printf("PL LED4 displays the PWM output \r\n");
            printf("Disable the Enhanced PWM module by pressing PL_KEY4\r\n");
            printf("PWM Counter       %u \r\n", ENHANCEDPWM_AXI_mReadReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , PWM_COUNT_OFFSET));
            printf("Duty Cycle = %d\r\n", dutyCycle);
            printf("--------------------------\r\n");
            printf("?: help menu\r\n");
            printf("d: Enter a duty cycle.\r\n");
            printf("f: Flush terminal\r\n");
            printf("t: Set trigger volt level\r\n");
            printf("0: read enhanced PWM registers\r\n");
            printf("1: read ttc0 index 0 registers\r\n");
            printf("F: Set sine wave frequency\r\n");
            printf("s: Sin Wave\r\n");
            printf("S: Serial Information\r\n");
            printf("e: Enable/Disable oscope\r\n");
            printf("w: Frequency sweep\r\n");
            break;

        case 'w':
            printf("Press any key to leave\r\n");
            u8 reverse = FALSE;
            frequency = 0;
            generateSinWave = TRUE;
            generateSincWave = FALSE;
            ACQUIRETOHDMI_AXI_mWriteReg(ACQUIRETOHDMI_AXI_0_BASEADDR, VOLT_TRIGGER_OFFSET, 11000);
            while (!XUartPs_IsReceiveData(USART_BASEADDR))
            {
                sweepCount++;
                if(sweepCount > SWEEP_PERIOD)
                {
                    sweepCount = 0;
                    if (frequency > SAMPLE_RATE_HZ/2.0f) reverse = TRUE;
                    if (frequency == 0) reverse = FALSE;
                    if(reverse)
                    {
                        frequency--;
                    }
                    else {
                        frequency++;
                    }
                    phaseIncrement = (u16)(frequency*65536.0f/SAMPLE_RATE_HZ + 0.5f);
                }
            }
            XUartPs_RecvByte(USART_BASEADDR);   // consume the key so it isn't treated as a menu command
            break;

        case 'e':
            enabled ^= 1;
            if(enabled){
                printf("Enabled\r\n");
            }
            else{
                printf("Disabled\r\n");
            }
            break;
            
        case 'F':
            printf("Enter a frequency in Hz (no more than 3000):\r\n");
            frequency = 0;
            scale = 1;
            decimalBits = FALSE;
            do {
                c=XUartPs_RecvByte(USART_BASEADDR);
                if ((c >= '0') && (c <= '9')) {
                    frequency = frequency * 10 + (c-'0');
                    putchar(c);
                }

            }
            while (c!= '\r');

            if (frequency > SAMPLE_RATE_HZ/2.0f) frequency = SAMPLE_RATE_HZ/0.2f;
            printf("\r\n");
            phaseIncrement = (u16)(frequency*65536.0f/SAMPLE_RATE_HZ + 0.5f);
            printf("Set sine frequency to %d\r\n", frequency);
            break;

        case 't':
            triggerLevel = 0;
            scale = 1;
            negative = 0;
            printf("Enter a decimal value between -3.3 and 3.3:\r\n");
            
            do {
                c=XUartPs_RecvByte(USART_BASEADDR);
                if (c == '-'){
                    negative ^= 1;
                    putchar(c);
                }
                if ((c >= '0') && (c <= '9')) {
                    if (decimalBits)
                    {
                        scale *= 0.1f;
                        triggerLevel += scale * (c-'0');
                    }
                    else
                    {
                        triggerLevel = triggerLevel * 10 + (c-'0');
                    }
                    putchar(c);
                }
                if (c == '.'){
                    decimalBits = TRUE;
                    putchar(c);
                }
            } while (c != '\r');
            if (triggerLevel > 3.3) triggerLevel = 3.3;
            if (negative) triggerLevel = -triggerLevel;
            triggerLevel_signed16 = (int16_t)(triggerLevel / 5.0f * 32767.0f);
            printf("\r\n");
            ACQUIRETOHDMI_AXI_mWriteReg(ACQUIRETOHDMI_AXI_0_BASEADDR, VOLT_TRIGGER_OFFSET, triggerLevel_signed16);
            printf("Set triggerLevel to %f\r\n", triggerLevel);
            printf("Set triggerLevel_signed to %d\r\n", triggerLevel_signed16);
            decimalBits = FALSE;
            break;

            /*-------------------------------------------------
             * Tell the counter to count up once
             *-------------------------------------------------
             */
        case 'd':
            dutyCycle = 0;
            printf("Enter a decimal value between 0 and 256:\r\n");
            do {
                c=XUartPs_RecvByte(USART_BASEADDR);
                if ( (c >= '0') && (c <= '9') ) {
                    dutyCycle = dutyCycle * 10 + (c-'0');
                    putchar(c);
                }

            } while (c != '\r');

            printf("\r\n");
            ENHANCEDPWM_AXI_mWriteReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , DUTY_CYCLE_OFFSET, dutyCycle);          // put value into slv_reg1

            printf("loaded: %d\r\n",dutyCycle);
            break;


            /*-------------------------------------------------
             * Toggle wave generation
             *-------------------------------------------------
             */
        case 's':
            if (generateSinWave == FALSE && generateSincWave == FALSE) {
                generateSinWave = TRUE;
                printf("Generating Sine wave (frequency : %d)\r\n", frequency);
            }
            else if (generateSinWave == TRUE) {
                generateSinWave = FALSE;
                generateSincWave = TRUE;
                printf("Generating Sinc wave (frequency : %d)\r\n", frequency);
            } 
            else if(generateSincWave == TRUE) {
                generateSincWave = FALSE;
                generateSinWave = FALSE;
                printf("Wave off\r\n");
            }

            break;

            /*-------------------------------------------------
             * Read the AXI register associated with the enhancedPwm component
             *-------------------------------------------------
             */
        case '0':
            printf("ENHANCED_PWM_BASEADDR registers \r\n");
            for (c=0; c<4; c++) {
                printf("M[BASEADDR + %d] = %u\r\n",4*c,ENHANCEDPWM_AXI_mReadReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , 4*c));
            }
            break;

            /*-------------------------------------------------
             * Read the AXI register associated with the TTC0_0 component
             *-------------------------------------------------
             */
        case '1':
            printf("XTtcPs_GetCounterValue  = %04x\r\n", XTtcPs_GetCounterValue(& TtcPsInst[TTC0_0_DEVICE_ID])  );
            printf("XTtcPs_GetInterval  = %04x\r\n", XTtcPs_GetInterval(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("XTtcPs_GetPrescaler     = %04x\r\n", XTtcPs_GetPrescaler(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("XTtcPs_GetOptions   = %04x\r\n", XTtcPs_GetOptions(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("TtcPsInst[TTC_TICK_DEVICE_ID].Config.InputClockHz = %u\r\n", TtcPsInst[TTC0_0_DEVICE_ID].Config.InputClockHz);
            printf("SettingsTable[0][%04u, %04x, %04x, %04x]\r\n",SettingsTable[0].OutputHz, SettingsTable[0].Interval, SettingsTable[0].Prescaler, SettingsTable[0].Options);
            break;


            /*-------------------------------------------------
             * Clear the terminal window
             *-------------------------------------------------
             */
        case 'f':
            for (c=0; c<40; c++) printf("\r\n");
            break;

        case 'S':
            printf("Serial registers\r\n");
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_CR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IER_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IDR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IMR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_ISR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_BAUDGEN_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXTOUT_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXWM_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MODEMCR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MODEMSR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_SR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_FIFO_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_BAUDDIV_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_FLOWDEL_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_TXWM_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXBS_OFFSET));
            printf("\r\n");
            break;
            /*-------------------------------------------------
             * Unknown character was
             *-------------------------------------------------
             */
        default:
            printf("unrecognized character: %c\r\n",c);
            break;
        } // end case
    } // end while

    return 0;

} // end main



/****************************************************************************/
/**
 *
 * This function sets up the TTC0 timer with an associated ISR
 *
 * @param   None
 *
 * @return  XST_SUCCESS if everything sets up well, XST_FAILURE otherwise.
 *
 * @note        None
 *
 *****************************************************************************/
int SetupIntervalTimerWithInterrupt(void)
{
    int Status;
    TmrCntrSetup    *TimerSetup;
    XTtcPs_Config   *Config;
    XTtcPs          *TtcTimerInstPtr;


    TtcTimerInstPtr = &(TtcPsInst[TTC0_0_DEVICE_ID]);
    TimerSetup = &SettingsTable[TTC0_0_DEVICE_ID];

    /*
     * Set up appropriate options for Ticker: interval mode without
     * waveform output.
     */
    TimerSetup->Options |= (XTTCPS_OPTION_INTERVAL_MODE |
                          XTTCPS_OPTION_WAVE_DISABLE);


    Config = XTtcPs_LookupConfig(TTC0_0_DEVICE_ID);
    if (NULL == Config) {
        return XST_FAILURE;
    }

    /*
     * Initialize the device
     */
    Status = XTtcPs_CfgInitialize(TtcTimerInstPtr, Config, Config->BaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    /*
     * Set the options
     */
    XTtcPs_SetOptions(TtcTimerInstPtr, TimerSetup->Options);

    /*
     * Timer frequency is preset in the TimerSetup structure,
     * however, the value is not reflected in its other fields, such as
     * IntervalValue and PrescalerValue. The following call will map the
     * frequency to the interval and prescaler values.
     */
    XTtcPs_CalcIntervalFromFreq(TtcTimerInstPtr, TimerSetup->OutputHz,
        &(TimerSetup->Interval), &(TimerSetup->Prescaler));

    /*
     * Set the interval and prescaler
     */
    XTtcPs_SetInterval(TtcTimerInstPtr, TimerSetup->Interval);
    XTtcPs_SetPrescaler(TtcTimerInstPtr, TimerSetup->Prescaler);


    /*
     * Connect to the interrupt controller
     */
    Status = XScuGic_Connect(&InterruptController, TTC0_0_INTR_ID,
        (Xil_ExceptionHandler)XTtcPs_InterruptHandler, (void *)TtcTimerInstPtr);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    XTtcPs_SetStatusHandler(&(TtcPsInst[TTC0_0_DEVICE_ID]), &(TtcPsInst[TTC0_0_DEVICE_ID]),
                          (XTtcPs_StatusHandler)Ttc0IsrHander);

    /*
     * Enable the interrupt for the Timer counter
     */
    XScuGic_Enable(&InterruptController, TTC0_0_INTR_ID);

    /*
     * Enable the interrupts for the tick timer/counter
     * We only care about the interval timeout.
     */
    XTtcPs_EnableInterrupts(TtcTimerInstPtr, XTTCPS_IXR_INTERVAL_MASK);

    /*
     * Start the tick timer/counter
     */
    XTtcPs_Start(TtcTimerInstPtr);

    return Status;
}



/****************************************************************************/
/**
 *
 * This function setups the interrupt system such that interrupts can occur.
 * This function is application specific since the actual system may or may not
 * have an interrupt controller.  The TTC could be directly connected to a
* processor without an interrupt controller.  The user should modify this
 * function to fit the application.
 *
 * @param   IntcDeviceID is the unique ID of the interrupt controller
 * @param   IntcInstacePtr is a pointer to the interrupt controller
 * instance.
 *
 * @return  XST_SUCCESS if successful, otherwise XST_FAILURE.
 *
 * @note        None.
 *
 *****************************************************************************/
static int SetupInterruptSystem(u16 IntcDeviceID,
        XScuGic *IntcInstancePtr)
{
    int Status;
    XScuGic_Config *IntcConfig; /* The configuration parameters of the
                                 interrupt controller */

    /*
     * Initialize the interrupt controller driver
     */
    IntcConfig = XScuGic_LookupConfig(IntcDeviceID);
    if (NULL == IntcConfig) { // <-- 2. FIXED: Changed from Config
        return XST_FAILURE;
    }

    Status = XScuGic_CfgInitialize(IntcInstancePtr, IntcConfig,
        IntcConfig->CpuBaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    /*
     * Connect the interrupt controller interrupt handler to the hardware
     * interrupt handling logic in the ARM processor.
     */
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
        (Xil_ExceptionHandler) XScuGic_InterruptHandler, // <-- 3. FIXED: Removed "fsc" typo
        IntcInstancePtr);

    /*
     * Enable interrupts in the ARM
     */
    Xil_ExceptionEnable();

    return XST_SUCCESS;
}

/***************************************************************************/
/**
 *
 * This function is the handler which handles the periodic TTC0 interrupt.
 *
 * @param   CallBackRef contains a callback reference from the driver, in
 * this case it is the instance pointer for the TTC driver.
 *
 * @return  None.
 *
* @note    None.
 *
 *************************************************/
static void Ttc0IsrHander(void *CallBackRef, u32 StatusEvent)
{

    static u16 phaseAccumulator = 0;
    u16 sinLutIndex = 0;
    u16 sincLutIndex = 0;

    // Do ISR stuff here
    if(enabled)
    {
        if (generateSinWave == TRUE) {
            phaseAccumulator += phaseIncrement;
            sinLutIndex = (phaseAccumulator >> 10);
            ENHANCEDPWM_AXI_mWriteReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , DUTY_CYCLE_OFFSET, sinLut[sinLutIndex]);
        }
        if (generateSincWave == TRUE){
            phaseAccumulator += phaseIncrement;
            sincLutIndex = (phaseAccumulator >> 10);
            ENHANCEDPWM_AXI_mWriteReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , DUTY_CYCLE_OFFSET, sincLut[sincLutIndex]);
    
        }
    }
    else {
        ENHANCEDPWM_AXI_mWriteReg(XPAR_ENHANCEDPWM_AXI_0_BASEADDR , DUTY_CYCLE_OFFSET, 0);
    }
}

