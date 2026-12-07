% New AI-assisted portfolio extension; not part of the original Lab 6.
% Tests exact sequence recovery including missed and extra detections.
clear; clc; close all;
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'src'));
rng(42, 'twister');

snr_db = -10:5:30;
trials = 200;
sequence_length = 6;
keypad = '123456789*0#';
matches = zeros(size(snr_db));
length_matches = zeros(size(snr_db));

for i = 1:numel(snr_db)
    for j = 1:trials
        target = keypad(randi(numel(keypad),1,sequence_length));
        signal = TouchToneDialler(target,snr_db(i));
        decoded = touch_tone_decoder(signal,false);
        matches(i) = matches(i) + strcmp(decoded,target);
        length_matches(i) = length_matches(i) + ...
            (numel(decoded) == sequence_length);
    end
end

exact_pct = 100*matches/trials;
length_pct = 100*length_matches/trials;
results = table(snr_db(:), repmat(trials,numel(snr_db),1), ...
    matches(:), exact_pct(:), length_pct(:), ...
    'VariableNames',{'SNR_dB','Trials','ExactMatches', ...
    'ExactSequenceAccuracy_pct','CorrectLength_pct'});
disp(results);
outdir = fullfile(root,'results');
if ~exist(outdir,'dir'), mkdir(outdir); end
writetable(results,fullfile(outdir,'snr_sweep.csv'));
figure;
plot(snr_db,exact_pct,'o-',snr_db,length_pct,'s--','LineWidth',1.5);
xlabel('Tone SNR (dB)'); ylabel('Percentage of trials');
legend('Exact sequence match','Correct detected length','Location','best');
ylim([0 100]); grid on;
title('DTMF sequence recognition under Gaussian tone noise');
