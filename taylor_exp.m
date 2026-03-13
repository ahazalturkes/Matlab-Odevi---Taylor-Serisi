clc; clear; close all; 
% Kullanıcıdan x değerini al
x = input('x değerini giriniz : ');
% Kullanıcıdan Taylor serisinde kullanılacak terim sayısını al
n = input('Terim sayısını giriniz : ');
% Taylor serisinin toplam değiken
taylor_sonuc = 0;
% Faktoriyel  başlangıç değeri
faktoriyel = 1;
% Taylor serisi for döngüsü
for i = 0:n
    % Faktoriyel hesabı
    if i > 0
        faktoriyel = faktoriyel * i;
    end
    % Taylor serisinin terimi
    terim = (x^i) / faktoriyel;
    % Hesaplanan terimi toplam sonuca ekleme
    taylor_sonuc = taylor_sonuc + terim;
end
% MATLAB'ın hazır exp(x) fonksiyonu ile gerçek değeri hesaplama
gercek_deger = exp(x);
disp(["Taylor serisi sonucu : " num2str(taylor_sonuc)]);
disp(["Gerçek exp(x) değeri : " num2str(gercek_deger)]);
% Grafik çizimi için x değerleri
x_degerleri = -3:0.1:3;
% Taylor serisi grafiğini tutacak boş dizi oluşturma
taylor_grafik = zeros(size(x_degerleri));
% Her x değeri için Taylor serisi hesaplama
for k = 1:length(x_degerleri)
    x = x_degerleri(k);
    toplam = 0;
    faktoriyel = 1;
    % Taylor serisini tekrar hesaplama
    for i = 0:n
        % Faktoriyel hesaplama
        if i > 0
            faktoriyel = faktoriyel * i;
        end
        % Taylor serisi toplamına terim ekleme
        toplam = toplam + (x^i)/faktoriyel;
    end
    taylor_grafik(k) = toplam;   
end
% Gerçek e^x değerlerini hesaplama
gercek_grafik = exp(x_degerleri);
% Gerçek e^x grafiği
plot(x_degerleri , gercek_grafik , "b");
hold on
% Taylor serisi yaklaşım grafiğini çizme
plot(x_degerleri , taylor_grafik , " r");
% Grafik 
legend("Gerçek e^x","Taylor serisi yaklaşımı");
xlabel("x");
ylabel("f(x)");
grid on
