time = 0:0.001:5;
amps = 311 * ones(size(time));

% the scenario events
% start_time end_time voltage_amp
events = [  1.0 1.5 0   % coupure
            1.6 1.7 0   % rebond
            3.0 3.5 404 % surtention
            4.0 4.2 218];% creux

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