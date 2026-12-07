function [out] = TouchToneDialler(number, SNR)

fs = 8000;
out = [];

row_freqs = [697, 770, 852, 941];
col_freqs = [1209, 1336, 1477];

keys = {'1',[1,1]; '2',[1,2]; '3',[1,3];
        '4',[2,1]; '5',[2,2]; '6',[2,3];
        '7',[3,1]; '8',[3,2]; '9',[3,3];
        '*',[4,1]; '0',[4,2]; '#',[4,3]};

for k = 1 : length(number)
    digit = number(k);

    row = 0; col = 0;
    for m = 1 : size(keys, 1)
        if keys{m,1} == digit
            row = keys{m,2}(1);
            col = keys{m,2}(2);
        end
    end

    if row == 0
        error('Unrecognised digit: %s', digit);
    end

    % Tone duration
    tone_duration = (0.1 + 0.1 * rand);
    N_tone = round(tone_duration * fs);
    t = (0 : N_tone - 1) / fs;

    f_low  = row_freqs(row);
    f_high = col_freqs(col);

    tone = sin(2*pi*f_low*t) + sin(2*pi*f_high*t);

    % Add noise
    signal_power = mean(tone.^2);
    noise_power  = signal_power / (10^(SNR/10));
    noise        = sqrt(noise_power) * randn(1, N_tone);
    tone         = tone + noise;

    % Gap
    gap_duration = 0.05 + 0.03 * rand;
    N_gap = round(gap_duration * fs);
    gap   = zeros(1, N_gap);

    out = [out, tone, gap];
end

end
