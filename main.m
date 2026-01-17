imgFile = 'green_trafik.jpg'; %dosya adını string olarak atıyoruz

I = imread(imgFile);%dosya okuma

detectedColor = detectTrafficLightColor(I);%Görüntüdeki en baskın rengi analiz eder

disp(['Detected color: ', detectedColor]); %komut satırına string olarak yazmak için kullanıyoruz
