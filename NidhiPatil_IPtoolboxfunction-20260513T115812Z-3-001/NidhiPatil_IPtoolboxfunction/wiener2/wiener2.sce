clc;
clf;
funcprot(0);

exec("wiener2.sci");

// -----------------------------
// Test Case 1: Simple matrix
// -----------------------------
disp("Test Case 1: Basic");

I = [
    10  10  10  10  10;
    10  50  50  50  10;
    10  50 100  50  10;
    10  50  50  50  10;
    10  10  10  10  10
];

out1 = wiener2(I, [3 3]);

disp("Filtered:");
disp(out1);

// -----------------------------
// Test Case 2: Noisy image
// -----------------------------
disp("Test Case 2: Noise removal");

// Create synthetic noisy image
I2 = rand(50,50) * 50 + 100;  // base + noise

out2 = wiener2(I2, [5 5]);

// Display
subplot(1,2,1);
Matplot(uint8(I2));
title("Noisy Image");

subplot(1,2,2);
Matplot(uint8(out2));
title("Filtered Image");

// -----------------------------
// Test Case 3: Edge case
// -----------------------------
disp("Test Case 3: Constant image");

I3 = ones(5,5) * 100;
out3 = wiener2(I3, [3 3]);

disp(out3);
