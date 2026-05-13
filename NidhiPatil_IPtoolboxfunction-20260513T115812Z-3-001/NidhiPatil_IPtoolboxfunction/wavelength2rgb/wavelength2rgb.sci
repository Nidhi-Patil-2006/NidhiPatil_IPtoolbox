function rgb = wavelength2rgb(wl)

    // Ensure input is column vector
    wl = wl(:);

    n = length(wl);
    rgb = zeros(n, 3);

    for i = 1:n
        lambda = wl(i);

        R = 0; G = 0; B = 0;

        if lambda >= 380 & lambda < 440 then
            R = -(lambda - 440) / (440 - 380);
            G = 0;
            B = 1;

        elseif lambda >= 440 & lambda < 490 then
            R = 0;
            G = (lambda - 440) / (490 - 440);
            B = 1;

        elseif lambda >= 490 & lambda < 510 then
            R = 0;
            G = 1;
            B = -(lambda - 510) / (510 - 490);

        elseif lambda >= 510 & lambda < 580 then
            R = (lambda - 510) / (580 - 510);
            G = 1;
            B = 0;

        elseif lambda >= 580 & lambda < 645 then
            R = 1;
            G = -(lambda - 645) / (645 - 580);
            B = 0;

        elseif lambda >= 645 & lambda <= 780 then
            R = 1;
            G = 0;
            B = 0;

        end

        // Intensity correction (fade edges)
        if lambda >= 380 & lambda < 420 then
            factor = 0.3 + 0.7*(lambda - 380)/(420 - 380);
        elseif lambda >= 420 & lambda <= 700 then
            factor = 1;
        elseif lambda > 700 & lambda <= 780 then
            factor = 0.3 + 0.7*(780 - lambda)/(780 - 700);
        else
            factor = 0;
        end

        rgb(i, :) = [R, G, B] * factor;
    end

endfunction
