function phone_number = touch_tone_decoder(input, show_plot)
% Adapted from the original Lab 6 sequence decoder.
% Portfolio changes: optional plotting, row-vector normalization, and
% explicit symmetric Hamming window (no toolbox required).
if nargin < 2
    show_plot = true;
end
input = input(:).';
fs = 8000;
phone_number = '';
if isempty(input) || ~any(input)
    return;
end

threshold = 0.1 * max(abs(input));
mask = abs(input) > threshold;
mask = movmean(mask, 100) > 0.5;

diff_mask = diff([0 mask 0]);
start_indices = find(diff_mask == 1);
end_indices = find(diff_mask == -1) - 1;
min_length = round(0.08 * fs);

if show_plot
    figure; hold on;
    title('Frequency Breakdown of All Detected DTMF Tones');
    xlabel('Frequency (Hz)');
    ylabel('Normalised Magnitude');
    xlim([0 2000]); grid on;
    legend_entries = {};
end

for i = 1:length(start_indices)
    segment = input(start_indices(i):end_indices(i));
    if length(segment) < min_length
        continue;
    end
    N = length(segment);
    window = 0.54 - 0.46*cos(2*pi*(0:N-1)/(N-1));
    segment = segment .* window;
    symbol = dtmf_decode_no_plot(segment);
    phone_number = [phone_number, symbol];

    if show_plot
        df = fs / N;
        spectrum = abs(fft(segment));
        spectrum = spectrum(1:floor(N/2)+1);
        if max(spectrum) ~= 0
            spectrum = spectrum / max(spectrum);
        end
        freq_axis = (0:floor(N/2)) * df;
        plot(freq_axis, spectrum, 'LineWidth', 1.2);
        legend_entries{end+1} = ['Digit: ' symbol];
    end
end

if show_plot
    if ~isempty(legend_entries)
        legend(legend_entries);
    end
    hold off;
end
end
