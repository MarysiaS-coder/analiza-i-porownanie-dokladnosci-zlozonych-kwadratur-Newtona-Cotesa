#f - calkowana funkcja
#a - lewy koniec przedzialu calkowania
#b - prawy koniec przedzialu calkowania
#n - liczba poprzedzialow calkowania
#s1,s2 - zmienne wykorzystywane do sumowania wartosci funkcji w wezlach
#x1, x2 - wezly calkowania
#y- przyblizona wartosc calki

function y=kwad_simp(f,a,b,n)
  h = (b-a)/n; #obliczenie kroku calkowania
  s1 = 0;
  s2=0;
  for i=1:(n-1)
    x1=a+i*h;
    s1=s1+f(x1);
  endfor
  for i=1:n
    x2=a+(i-0.5)*h;
    s2=s2+f(x2);
  endfor
  y=(h/3)*((f(a)+f(b))/2+s1+2*s2);
endfunction
