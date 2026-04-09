#wykres punktow podzialowych
line([-2,0],[1,1],'Color','k','Linewidth',1.5)
hold on
line([-2,0],[2,2],'Color','k','Linewidth',1.5)
line([-2,0],[3,3],'Color','k','Linewidth',1.5)
line([-2,0],[4,4],'Color','k','Linewidth',1.5)
line([-2,0],[5,5],'Color','k','Linewidth',1.5)
line([-2,0],[6,6],'Color','k','Linewidth',1.5)
line([-2,0],[7,7],'Color','k','Linewidth',1.5)
line([-2,0],[8,8],'Color','k','Linewidth',1.5)
ylim([0,8.5])
xlim([-2.5,0.5])

for y=1:8;
 for x=linspace(-2,0,y+1)
   if(x==-1)
    plot(x,y,'r','Markersize',25);
   else
    plot(x,y,'Color',[31/255,145/255,16/255],'Markersize',20);
   endif
 endfor
endfor

print('fajny_wykres.png','-dpng')
