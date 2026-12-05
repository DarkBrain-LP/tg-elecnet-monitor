time = 0:0.001:40;
amps = 311 * ones(size(time));

% the scenario events
% start_time end_time voltage_amp
events = [  %1.0     1.5     0   % coupure
            %1.6     1.7     0   % rebond
            10.0    10.5    404 % surtention
            17      17.5    218 % creux tolérable
            18      20      218   % creux intolérable
            24      24.2    0   % coupure
            24.3    28      264 % creux 85%
            ];

for idx = 1:size(events, 1)
    start_t = events(idx, 1);
    end_t = events(idx, 2);
    voltage_amp = events(idx, 3);

    amps(time>=start_t & time<end_t) = voltage_amp;
end

voltage_scenario = timeseries(amps, time);

plot(time, amps)

%% SUPERVISOR INIT
T_STAB = 3; % tps au bout duquel le sys est considéré stable
T_SURT = 0.05; % idem pour la surtention
T_CREUX = 1;
T_SEQ = 2;
N = 3;