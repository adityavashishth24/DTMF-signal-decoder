function [symbol] = dtmf_decode_no_plot(input)

fs = 8000;
N  = length(input);
df = fs / N;

spectrum = abs(fft(input));
spectrum = spectrum(1:floor(N/2)+1);

if max(spectrum) ~= 0
    spectrum = spectrum / max(spectrum);
end

row_frequencies    = [697, 770, 852, 941];
column_frequencies = [1209, 1336, 1477];

row_magnitudes    = zeros(1, length(row_frequencies));
column_magnitudes = zeros(1, length(column_frequencies));

for i = 1:length(row_frequencies)
    bin = round(row_frequencies(i) / df) + 1;
    row_magnitudes(i) = spectrum(bin);
end

for i = 1:length(column_frequencies)
    bin = round(column_frequencies(i) / df) + 1;
    column_magnitudes(i) = spectrum(bin);
end

[~, row]    = max(row_magnitudes);
[~, column] = max(column_magnitudes);

keypad = ['1', '2', '3';
          '4', '5', '6';
          '7', '8', '9';
          '*', '0', '#'];

symbol = keypad(row, column);

end
