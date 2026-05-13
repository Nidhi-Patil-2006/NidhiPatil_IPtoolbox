clc;
clf;

funcprot(0);

// Load function
exec("grayslice.sci");

// -----------------------------
// Test Case 1: Default levels
// -----------------------------
disp("Test Case 1: Default levels");

I = [
    0   64  128 192 255;
    10  70  140 200 250;
    30  90  160 210 240
];

out1 = grayslice(I);

disp("Output:");
disp(out1);

// Visualize
subplot(1,2,1);
Matplot(uint8(I));
title("Original");

subplot(1,2,2);
Matplot(uint8(out1 * 25)); // scale for visibility
title("Grayslice Default");

// -----------------------------
// Test Case 2: n = 4 levels
// -----------------------------
disp("Test Case 2: n = 4");

out2 = grayslice(I, 4);
disp(out2);

// -----------------------------
// Test Case 3: Custom thresholds
// -----------------------------
disp("Test Case 3: Custom thresholds");

v = [0.2 0.5 0.8];
out3 = grayslice(I, v);

disp(out3);

// -----------------------------
// Test Case 4: Random image
// -----------------------------
disp("Test Case 4: Random");

I2 = rand(5,5);
out4 = grayslice(I2, 5);

disp(out4);

// -----------------------------
// Test Case 5: Edge case
// -----------------------------
disp("Test Case 5: Single value");

I3 = ones(3,3) * 100;
out5 = grayslice(I3, 3);

disp(out5);
