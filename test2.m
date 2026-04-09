###########liczba podprzedzialow potrzebna do osiagniecia danej precyzji##############
format long;
###################### funkcja f #################################################3
a=-0.8;
b=1;

#tworzenie macierzy, wypelnionej zerami, w ktorej zapisywane beda minimalne liczby
#podprzedzialow dla kazdej z metod oraz zadana dokladnosci
minpodpf = zeros(13,4);

i=1;#zmienna przechowujaca wartosc odpowiadajaca wierszowi macierzy, do ktorego wpisywane sa wyniki

I=0.313427349194661273661; #wartosc rzeczywista calki

#k jest wektorem dokladnosci, to znaczy najwiekszych dopuszczalnych wartosci bledu bezwzglednego
#poniższy algorytm zostanie automatycznie wykonany dla kilku dokladnosci
for k = logspace(0,-12,13)
#liczniki liczby podprzedzialow dla poszczegolnych kwadratur
j1=1;
j2=1;
j3=1;

#zmienne przechowujace wartosci bledow bezwzglednych
 b1=abs(kwad_prost(@f,a,b,i)-I);
 b2=abs(kwad_trap(@f,a,b,i)-I);
 b3=abs(kwad_simp(@f,a,b,i)-I);

printf('****************************************************\nDOKLADNOSC: %f\n\n',k);
#obliczanie minimalnej liczby podprzedzialow potrzebnej do osiagniecia zadanej dokladnosci
#przyjmowana gorna granica liczby podprzedzialow wynosi 1500
while(b1>k && j1<10000)
  j1++;
  b1 = abs(I-kwad_prost(@f,a,b,j1));
endwhile
printf('kwadratura protokatow\n   liczba podprzedzialow: %f \n',j1);
while(b2>k && j2<10000)
  j2++;
  b2 = abs(I-kwad_trap(@f,a,b,j2));
endwhile
printf('kwadratura trapezow\n   liczba podprzedzialow: %f \n',j2);
while(b3>k && j3<10000)
  j3++;
  b3 = abs(I-kwad_simp(@f,a,b,j3));
endwhile
printf('kwadratura simpsona\n   liczba podprzedzialow: %f \n',j3);
#zapisywane otrzymanych wynikow we wczesniej utworzonej w tym celu macierzy
minpodpf(i,1) = k;
minpodpf(i,2) = j1;
minpodpf(i,3) = j2;
minpodpf(i,4) = j3;
i++;
endfor
#zapisywanie wynikow w plikach arkusza kalkulacyjnego
#xlswrite("liczba_punktow_podzialowychf.xlsx", liczba_punktow_podzialowychf);

###########################################################3
#W przypadku pozostalych funkcji metoda jest analogiczna
#Zmieniaja sie jedynie przedzialy calkowania oraz oczywiscie wzory funkcji
