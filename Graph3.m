pri=1:6;
qd=[10 20 45 66 74 96];
stairs(pri,qd,'r--o','linewidth',2.0,'markersize',10,'markeredgecolor','r','markerfacecolor','y')
xlabel('Price in dollars')
ylabel('Quantity Demanded(per week)')
title('\fontname{Constantia}Quantity Demanded Vs Price per Bushel','FontSize',14)
text(2 ,80,'Raiha Iman-081','Color','r','BackgroundColor','c',...
    'Rotation',0,'FontAngle','italic','FontName','Constantia','FontSize',14,'FontWeight','light',...
    'EdgeColor','r','LineWidth',2)