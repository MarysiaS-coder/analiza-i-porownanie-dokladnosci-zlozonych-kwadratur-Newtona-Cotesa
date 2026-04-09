#f - calkowana funkcja
#a - lewy koniec przedzialu calkowania
#b - prawy koniec przedzialu calkowania
#n - liczba poprzedzialow calkowania
#s - suma calkowa (przyblizona wartosc calki)
#x - wezly calkowania dane jako srodki podprzedzialow przedzialu calkowania
function y=kwad_prost(f,a,b,n)
  h = (b-a)/n; #obliczenie kroku calkowania
  s = 0;
  for i=1:n
    x=a+(i-0.5)*h;
    s=s+f(x)*h;
  endfor
  y=s;
endfunction

