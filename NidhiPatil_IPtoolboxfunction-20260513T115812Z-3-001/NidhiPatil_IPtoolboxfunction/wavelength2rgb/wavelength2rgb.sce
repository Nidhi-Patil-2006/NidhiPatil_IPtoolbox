clc;
clf;
funcprot(0);

exec("wavelength2rgb.sci");

// -----------------------------
// Test Case 1: Full spectrum
// -----------------------------
disp("Test Case 1: Spectrum");

wl = 380:5:780;

rgb = wavelength2rgb(wl);

// Display as image strip
img = zeros(50, length(wl), 3);

for i = 1:length(wl)
    img(:,i,1) = rgb(i,1);
    img(:,i,2) = rgb(i,2);
    img(:,i,3) = rgb(i,3);
end

subplot(1,1,1);
Matplot(uint8(img * 255));
title("Visible Spectrum");

// -----------------------------
// Test Case 2: Specific values
// -----------------------------
disp("Test Case 2: Sample wavelengths");

test_wl = [400 450 500 550 600 650 700];
rgb2 = wavelength2rgb(test_wl);

disp("Wavelengths:");
disp(test_wl);

disp("RGB values:");
disp(rgb2);
