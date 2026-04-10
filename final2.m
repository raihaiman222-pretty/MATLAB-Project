clear all
x = 0:10:90;
y = linspace(1, 9, 10);
err = ones(size(x));
figure
plot(x, y, '-dr','linewidth',3, 'MarkerFaceColor','y', 'MarkerEdgeColor','g','MarkerSize',10)
hold on
errorbar(x, y, err, '.m', 'linewidth',2,'MarkerSize',9);
hold off
grid
axis([-10 100    -1  11])