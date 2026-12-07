% Portfolio demonstration adapted from the original Lab 6 main.m.
clear; clc; close all;
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'src'));
rng(42, 'twister');
target = '123456';
snr_db = 30;
signal = TouchToneDialler(target, snr_db);
decoded = touch_tone_decoder(signal, true);
fprintf('Original : %s\n', target);
fprintf('Decoded  : %s\n', decoded);
fprintf('Exact match: %d\n', strcmp(target, decoded));
figure;
plot((0:length(signal)-1)/8000, signal);
xlabel('Time (s)'); ylabel('Amplitude');
title('Generated DTMF sequence'); grid on;
