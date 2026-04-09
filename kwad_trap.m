##f - calkowana funkcja
#a - lewy koniec przedzialu calkowania
#b - prawy koniec przedzialu calkowania
#n - liczba poprzedzialow calkowania
#s - zmienna wykorzystywana do sumowania kolejnych wartosci funkcji w węzłach
#y - przyblizona wartosc calki
function y=kwad_trap(f,a,b,n)
  h=(b-a)/n; #krok calkowania
  s=0;
  for i=1:(n-1)
    x=a+i*h;
    s=s+f(x);
  endfor
  y=h*((f(a)+f(b))/2+s); #przyblizona wartosc calki
endfunction
