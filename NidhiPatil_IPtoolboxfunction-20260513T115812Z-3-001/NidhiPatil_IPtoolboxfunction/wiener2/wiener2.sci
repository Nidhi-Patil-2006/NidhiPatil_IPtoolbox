function out = wiener2(I, win)

    if argn(2) < 2 then
        win = [3 3];
    end

    I = double(I);
    [m, n] = size(I);
    out = zeros(m, n);

    wx = win(1);
    wy = win(2);

    pad_x = floor(wx/2);
    pad_y = floor(wy/2);

    // Pad using border replication (SAFE)
    padded = zeros(m + 2*pad_x, n + 2*pad_y);

    padded(pad_x+1:pad_x+m, pad_y+1:pad_y+n) = I;

    // Replicate edges
    padded(1:pad_x, pad_y+1:pad_y+n) = ones(pad_x,1)*I(1,:);
    padded(pad_x+m+1:$, pad_y+1:pad_y+n) = ones(pad_x,1)*I($,:);

    padded(:,1:pad_y) = padded(:,pad_y+1)*ones(1,pad_y);
    padded(:,$-pad_y+1:$) = padded(:,$-pad_y)*ones(1,pad_y);

    // Noise variance
    noise_var = variance(I(:));

    for i = 1:m
        for j = 1:n

            // SAFE indexing
            r1 = i;
            r2 = i + 2*pad_x;
            c1 = j;
            c2 = j + 2*pad_y;

            block = padded(r1:r2, c1:c2);

            local_mean = mean(block);
            local_var = variance(block(:));

            if local_var > 0 then
                out(i,j) = local_mean + ...
                    max(local_var - noise_var, 0) / local_var * (I(i,j) - local_mean);
            else
                out(i,j) = local_mean;
            end

        end
    end

endfunction
