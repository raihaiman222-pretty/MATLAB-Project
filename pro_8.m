% Example data (replace with your own data)
N = 500;   % Number of frames
[X, Y] = meshgrid(linspace(-5, 5, 50), linspace(-5, 5, 50));
Z = sin(sqrt(X.^2 + Y.^2));

% Initialize a cell array to store frames
frames = cell(N, 1);

% Create frames
for i = 1:N
    figure(1);
    contour(X, Y, Z + 0.1 * i);
     set(gca,'color','k')
    xlabel('X');
    ylabel('Y');
    title(['Frame ' num2str(i)]);
    frames{i} = getframe(gcf);
end

% Create animated GIF
filename = 'contour_animation.gif';
for i = 1:N
    frame = frames{i};
    im = frame2im(frame);
    [imind, cm] = rgb2ind(im, 256);

    % Write the first frame with overwrite mode
    if i == 1
        imwrite(imind, cm, filename, 'gif', 'Loopcount', inf, 'DelayTime', 0.1);
    else
        % Append subsequent frames to the GIF
        imwrite(imind, cm, filename, 'gif', 'WriteMode', 'append', 'DelayTime', 0.1);
    end
end
