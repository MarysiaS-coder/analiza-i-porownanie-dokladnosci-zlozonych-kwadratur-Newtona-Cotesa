#testowanie dokładnosci kwadratur w zaleznosci od liczby punktow podzialowych

#calkowanie funkcji f ##########################################################
#przedzial calkowania - z pominieciem punktu osobliwego
a=-0.8;
b=1;
#maksymalna liczba podprzedzialow
n=30;

#macierz do zapisu wynikow
wyniki1=zeros(n,4);

#teoretyczna wartosc calki - wynik z WolframAlpha.com
I=0.313427349194661273661;

format long
#testowanie kwadratur
for i=1:n
  wyniki1(i,1)=i;
  wyniki1(i,2)=abs(kwad_prost(@f,a,b,i)-I);
  wyniki1(i,3)=abs(kwad_trap(@f,a,b,i)-I);
  wyniki1(i,4)=abs(kwad_simp(@f,a,b,i)-I);
endfor
#zapisywanie do pliku xlsx
#pkg load io
#xlswrite("wynikif1.xlsx", wyniki1);

#wykres bledu wzglednego
text_title=12;
text_axis=6;

m=wyniki1;

figure(1);
subplot(3,1,1);
plot(m(1:n,1),m(1:n,2)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura prostokątów', 'fontsize', text_title);
xlabel('liczba podprzedziałów','fontsize', text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,800]);
xticks(0:2:30);
grid on;
subplot(3,1,2);
plot(m(1:n,1),m(1:n,3)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura trapezów', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,800]);
xticks(0:2:30);
grid on;
subplot(3,1,3);
plot(m(1:n,1),m(1:n,4)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura Simpsona', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,800]);
xticks(0:2:30);
grid on;
print('wzglednyf.png','-dpng');

#przedzial calkowania z uwzglednieniem punktu osobliwego
a=-1;
b=1;

#macierz do zapisu wynikow
wyniki2=zeros(n,4);
#testowanie kwadratur
for i=1:n
  wyniki2(i,1)=i;
  wyniki2(i,2)=kwad_prost(@f,a,b,i);
  wyniki2(i,3)=kwad_trap(@f,a,b,i);
  wyniki2(i,4)=kwad_simp(@f,a,b,i);
endfor
#zapisywanie do pliku xlsx
#xlswrite("wynikif2.xlsx", wyniki2);

#przedzial calkowania z uwzglednieniem punktu osobliwego
a=-2;
b=0;
#macierz do zapisu wynikow
wyniki3=zeros(n,4);
#testowanie kwadratur
for i=1:n
  wyniki3(i,1)=i;
  wyniki3(i,2)=kwad_prost(@f,a,b,i);
  wyniki3(i,3)=kwad_trap(@f,a,b,i);
  wyniki3(i,4)=kwad_simp(@f,a,b,i);
endfor
#zapisywanie do pliku xlsx
#xlswrite("wynikif3.xlsx", wyniki3);

########################### funkcja g ##################################
##przedzial calkowania
a=0;
b=4;
#maksymalna liczba podprzedzialow
n=30;
#macierz do zapisu wynikow
wynikig=zeros(n,4);
#teoretyczna wartosc calki - wynik z WolframAlpha
I=2.4749741747088;
#testowanie kwadratur
for i=1:n
  wynikig(i,1)=i;
  wynikig(i,2)=abs(kwad_prost(@g,a,b,i)-I);
  wynikig(i,3)=abs(kwad_trap(@g,a,b,i)-I);
  wynikig(i,4)=abs(kwad_simp(@g,a,b,i)-I);
endfor
#zapisywanie do pliku xlsx
#xlswrite("wynikig.xlsx", wynikig);


#wykres bledu wzglednego
m=wynikig;

figure(2);
subplot(3,1,1);
plot(m(1:n,1),m(1:n,2)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura prostokątów', 'fontsize', text_title);
xlabel('liczba podprzedziałów','fontsize', text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,25]);
xticks(0:2:30);
grid on;
subplot(3,1,2);
plot(m(1:n,1),m(1:n,3)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura trapezów', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,25]);
xticks(0:2:30);
grid on;
subplot(3,1,3);
plot(m(1:n,1),m(1:n,4)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura Simpsona', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,25]);
xticks(0:2:30);
grid on;
print('wzglednyg.png','-dpng');


############################ funkcja h #########################

##przedzial calkowania
a=-2;
b=0;
#maksymalna liczba podprzedzialow
n=30;
#macierz do zapisu wynikow
wynikih=zeros(n,4);
#teoretyczna wartosc calki - wynik z WolframAlpha
I=-0.9693865436682;
#testowanie kwadratur
for i=1:n
  wynikih(i,1)=i;
  wynikih(i,2)=abs(kwad_prost(@h,a,b,i)-I);
  wynikih(i,3)=abs(kwad_trap(@h,a,b,i)-I);
  wynikih(i,4)=abs(kwad_simp(@h,a,b,i)-I);
endfor
#zapisywanie do pliku xlsx
#xlswrite("wynikih.xlsx", wynikih);

#wykres bledu wzglednego
m=wynikih;

figure(3);
subplot(3,1,1);
plot(m(1:n,1),m(1:n,2)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura prostokątów', 'fontsize', text_title);
xlabel('liczba podprzedziałów','fontsize', text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,110]);
xticks(0:2:30);
grid on;
subplot(3,1,2);
plot(m(1:n,1),m(1:n,3)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura trapezów', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,110]);
xticks(0:2:30);
grid on;
subplot(3,1,3);
plot(m(1:n,1),m(1:n,4)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura Simpsona', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,110]);
xticks(0:2:30);
grid on;
print('wzglednyh.png','-dpng');


######################### funkcja w ##############################

#przedzial calkowania
a=-50;
b=40;
#maksymalna liczba podprzedzialow
n=30;
#macierz do zapisu wynikow
wynikiw=zeros(n,4);
#teoretyczna wartosc calki - wynik z WolframAlpha
I=-1.9215.*(10^9)
#testowanie kwadratur
for i=1:n
  wynikiw(i,1)=i;
  wynikiw(i,2)=abs(kwad_prost(@w,a,b,i)-I);
  wynikiw(i,3)=abs(kwad_trap(@w,a,b,i)-I);
  wynikiw(i,4)=abs(kwad_simp(@w,a,b,i)-I);
endfor
#zapisywanie do pliku xlsx
#xlswrite("wynikiw.xlsx", wynikiw);

#wykres bledu wzglednego
m=wynikiw;

figure(4);
subplot(3,1,1);
plot(m(1:n,1),m(1:n,2)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura prostokątów', 'fontsize', text_title);
xlabel('liczba podprzedziałów','fontsize', text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,400]);
xticks(0:2:30);
grid on;
subplot(3,1,2);
plot(m(1:n,1),m(1:n,3)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura trapezów', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,400]);
xticks(0:2:30);
grid on;
subplot(3,1,3);
plot(m(1:n,1),m(1:n,4)./abs(I).*100);
ax=gca;
set(ax,'fontsize',6);
title('Kwadratura Simpsona', 'fontsize',text_title);
xlabel('liczba podprzedziałów','fontsize',text_axis);
ylabel('błąd względny [%]','fontsize',text_axis);
axis([0,30,0,400]);
xticks(0:2:30);
grid on;
print('wzglednyw.png','-dpng');
