function out = grayslice(I, v)

    // Input validation
    if argn(2) < 1 then
        error("At least one input required");
    end

    if argn(2) == 1 then
        n = 10; // default levels
        thresholds = (1:n-1) / n;
    else
        if size(v, "*") == 1 then
            // scalar → number of levels
            n = v;
            thresholds = (1:n-1) / n;
        else
            // vector → custom thresholds
            thresholds = v(:)';
            n = length(thresholds) + 1;
        end
    end

    // Normalize input to [0,1] if needed
    I = double(I);
    maxI = max(I);
    if maxI > 1 then
        I = I / maxI;
    end

    [r, c] = size(I);
    out = zeros(r, c);

    // Assign levels
    for i = 1:r
        for j = 1:c
            val = I(i,j);
            level = 0;

            for k = 1:length(thresholds)
                if val > thresholds(k) then
                    level = level + 1;
                else
                    break;
                end
            end

            out(i,j) = level;
        end
    end

    // Output type
    if n < 256 then
        out = uint8(out);
    else
        out = double(out);
    end

endfunction
