# grayslice

## Description
The `grayslice` function converts a grayscale intensity image into an indexed image using multilevel thresholding. It segments the image into discrete intensity levels based on either uniformly spaced thresholds or user-defined thresholds.

---

## Calling Sequence
out = grayslice(I)
out = grayslice(I, n)
out = grayslice(I, v)

---

## Parameters

- **I**  
  Input grayscale image (2D matrix). The image can be in any numeric range and is internally normalized to [0,1].

- **n**  
  Scalar specifying the number of equally spaced intensity levels. Default value is 10.

- **v**  
  Vector of threshold values in the range [0,1]. These define custom segmentation boundaries.

---

## Output

- **out**  
  Indexed image where each pixel represents its corresponding intensity level.  
  - Type is `uint8` if levels < 256  
  - Otherwise `double`

---

## Methodology

1. Convert input image to double precision.
2. Normalize image if values exceed 1.
3. Compute thresholds:
   - Uniform: (1:n-1)/n
   - Custom: user-defined vector
4. Assign each pixel to a level based on thresholds.

---

## Test Cases

1. **Default segmentation**
   Input: small grayscale matrix  
   Expected: output divided into 10 levels

> exec("grayslice.sci");
> I = [0 64 128; 192 255 100];
> out = grayslice(I);
> disp(out);

  0  2  5
  7  9  3


2. **Fixed levels (n = 4)**
   Input: matrix  
   Expected: 4 distinct intensity bands

> I = [
    0   64  128;
    192 255 100
> ];
> out = grayslice(I, 4);
> disp(out);

  0  1  2
  3  3  1


3. **Custom thresholds**
   Input: v = [0.2 0.5 0.8]  
   Expected: segmentation based on given thresholds

> I = [
    0   64  128;
    192 255 100
> ];
> v = [0.2 0.5 0.8];
> out = grayslice(I, v);
> disp(out);

  0  1  2
  2  3  1


4. **Random image**
   Input: rand(5,5)  
   Expected: correct level assignment across random values

> I = rand(5,5);   // values already in [0,1]
> disp("Input:");
> disp(I);
> out = grayslice(I, 4);
> disp("Output:");
> disp(out);

  0  2  2  0  1
  3  3  2  0  3
  0  2  2  0  0
  1  3  0  3  1
  2  0  2  2  1


5. **Constant image**
   Input: all values same  
   Expected: uniform output level

> I = ones(5,5) * 100;
> disp("Input:");

  "Input:"

> disp(I);

   100.   100.   100.   100.   100.
   100.   100.   100.   100.   100.
   100.   100.   100.   100.   100.
   100.   100.   100.   100.   100.
   100.   100.   100.   100.   100.

> out = grayslice(I, 4);
> disp("Output:");

  "Output:"

> disp(out);

  3  3  3  3  3
  3  3  3  3  3
  3  3  3  3  3
  3  3  3  3  3
  3  3  3  3  3

---

## Validation

The implementation was validated by comparing results with GNU Octave's `grayslice` function using normalized inputs.

---

## Notes

- Does not require external toolboxes  
- Handles both normalized and non-normalized inputs  