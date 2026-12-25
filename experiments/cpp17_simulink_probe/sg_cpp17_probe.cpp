// Minimal toolchain probe; not production flight-control software.
#define S_FUNCTION_NAME sg_cpp17_probe
#define S_FUNCTION_LEVEL 2

#include "simstruc.h"

static_assert(__cplusplus == 201703L,
              "SkyGuard requires ISO C++17 for this probe.");

namespace {
constexpr double gain = 3.0;
}

static void mdlInitializeSizes(SimStruct* S)
{
    ssSetNumSFcnParams(S, 0);
    if (ssGetNumSFcnParams(S) != ssGetSFcnParamsCount(S)) {
        return;
    }
    ssSetNumContStates(S, 0);
    ssSetNumDiscStates(S, 0);

    if (!ssSetNumInputPorts(S, 1)) {
        return;
    }
    ssSetInputPortWidth(S, 0, 1);
    ssSetInputPortDataType(S, 0, SS_DOUBLE);
    ssSetInputPortDirectFeedThrough(S, 0, 1);
    ssSetInputPortRequiredContiguous(S, 0, 1);

    if (!ssSetNumOutputPorts(S, 1)) {
        return;
    }
    ssSetOutputPortWidth(S, 0, 1);
    ssSetOutputPortDataType(S, 0, SS_DOUBLE);
    ssSetNumSampleTimes(S, 1);
    ssSetOptions(S, 0);
}

static void mdlInitializeSampleTimes(SimStruct* S)
{
    ssSetSampleTime(S, 0, INHERITED_SAMPLE_TIME);
    ssSetOffsetTime(S, 0, 0.0);
}

static void mdlOutputs(SimStruct* S, int_T tid)
{
    (void)tid;
    const auto* input = ssGetInputPortRealSignal(S, 0);
    auto* output = ssGetOutputPortRealSignal(S, 0);
    output[0] = gain * input[0];
}

static void mdlTerminate(SimStruct* S)
{
    (void)S;
}

// Simulation-only interface. No code-generation claim.
#include "simulink.c"
