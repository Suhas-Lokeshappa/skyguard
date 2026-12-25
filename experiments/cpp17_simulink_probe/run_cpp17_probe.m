function run_cpp17_probe()
% Build a C++17 MEX S-function, run a minimal Simulink model and assert output.
% Requires MATLAB and Simulink R2026b and a configured C++ compiler.
sourceDir = fileparts(mfilename('fullpath'));
model = 'sg_cpp17_probe_model';
if bdIsLoaded(model)
    error('Close sg_cpp17_probe_model before rerunning this test.');
end

% Build outside the repository so machine-specific binaries stay untracked.
buildDir = tempname;
mkdir(buildDir);
mex('-v', 'CXXFLAGS=$CXXFLAGS -std=c++17', '-outdir', buildDir, ...
    fullfile(sourceDir, 'sg_cpp17_probe.cpp'));
addpath(buildDir, '-begin');

% Create a temporary model in memory, without modifying an existing model.
load_system('simulink');
new_system(model);
add_block('simulink/Sources/Constant', [model '/Input'], ...
    'Value', '14', 'SampleTime', '0.1', 'Position', [30 70 100 110]);
add_block('simulink/User-Defined Functions/S-Function', ...
    [model '/Compiled C++17'], 'FunctionName', 'sg_cpp17_probe', ...
    'Position', [160 70 300 110]);
add_block('simulink/Sinks/To Workspace', [model '/Output'], ...
    'VariableName', 'probe_output', 'SaveFormat', 'Array', ...
    'Position', [370 70 480 110]);

add_line(model, 'Input/1', 'Compiled C++17/1');
add_line(model, 'Compiled C++17/1', 'Output/1');
set_param(model, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', ...
    'FixedStep', '0.1', 'StopTime', '0.2', ...
    'ReturnWorkspaceOutputs', 'on', 'SimulationMode', 'normal');

result = sim(model);
actual = result.get('probe_output');
assert(~isempty(actual), 'No output samples were logged.');
assert(all(abs(actual(:) - 42) < 1e-12), 'Unexpected probe output.');

fprintf('\nSG-FEAS-001 PASS: compiled ISO C++17 S-function executed.\n');
fprintf('Expected: 42; actual samples: %s\n', mat2str(actual.'));
fprintf('MEX build directory: %s\n', buildDir);
open_system(model);
% Close the unsaved model after inspection. The MEX is in a temporary
% directory, and the added path is for this MATLAB session only.
end
