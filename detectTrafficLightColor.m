function detectedColor = detectTrafficLightColor(imgInput)

    
    if ischar(imgInput) || isstring(imgInput)
        I = imread(imgInput);
    else
        I = imgInput; %matris demek ,direkt görrüntü olarak atar
    end

    
    if size(I,3) == 1
        I = cat(3,I,I,I);%görüntü gri seviyesindeyse rgb ye çevirir
    end

    
    maxDim = 800; %800 pixel max
    scale = min(1, maxDim / max(size(I,1), size(I,2)));   %görüntüyü boyutlandırır
    if scale < 1
        I = imresize(I, scale);
    end

    
    hsv = rgb2hsv(I);   %rgb hsv dönüşümü
    H = hsv(:,:,1); 
    S = hsv(:,:,2);
    V = hsv(:,:,3);


    redMask1 = (H >= 0.0 & H <= 0.05) & (S > 0.4) & (V > 0.2);  %kırmızı renk maskesi yapar,kırmızı başta ve sonda yer alır.
    redMask2 = (H >= 0.92 & H <= 1.0) & (S > 0.4) & (V > 0.2);   
    redMask = redMask1 | redMask2;

    yellowMask = (H >= 0.10 & H <= 0.17) & (S > 0.4) & (V > 0.3); %Sarı → yüksek parlaklık
    greenMask  = (H >= 0.25 & H <= 0.45) & (S > 0.3) & (V > 0.2); %Yeşil → biraz daha geniş hue aralığı

    
    se = strel('disk',3);  %gürültü temizler ,yarıçap=3
    redMask   = imopen(redMask, se);   %imopen  küçük gürültüleri siler imclose  boşlukları doldurur
    redMask   = imclose(redMask, se);
    yellowMask= imopen(yellowMask, se);
    yellowMask= imclose(yellowMask, se);
    greenMask = imopen(greenMask, se);
    greenMask = imclose(greenMask, se);

    
    redProps = regionprops(redMask, 'Area', 'Centroid', 'BoundingBox');   %bölge analizi
    yellowProps = regionprops(yellowMask, 'Area', 'Centroid', 'BoundingBox');
    greenProps = regionprops(greenMask, 'Area', 'Centroid', 'BoundingBox');

    
    imgArea = size(I,1) * size(I,2);  %Minimum Alan Eşiği(Görüntünün %0.05'inden küçük bölgeler geçersiz)
    minArea = round(imgArea * 0.0005); 

    
    maxRedArea = 0; maxYellowArea = 0; maxGreenArea = 0; %En Büyük Alanı Bulma
    if ~isempty(redProps),  maxRedArea = max([redProps.Area]);  end
    if ~isempty(yellowProps), maxYellowArea = max([yellowProps.Area]); end
    if ~isempty(greenProps), maxGreenArea = max([greenProps.Area]); end

    
    candidates = {'Red', maxRedArea; 'Yellow', maxYellowArea; 'Green', maxGreenArea};%Renk alan eşleştirmesi
    
    valid = cell2mat(candidates(:,2)) >= minArea;%Alanı yeterli olanlar filtrelenir
    if any(valid)
        
        validCandidates = candidates(valid,:);
        areas = cell2mat(validCandidates(:,2));
        [~, idx] = max(areas);%En büyük alana sahip renk seçilir
        detectedColor = validCandidates{idx,1};
    else
        
        detectedColor = 'Unknown';
    end

    figure('Name','Traffic Light Detection','NumberTitle','off');%Orijinal görüntü gösterilir
    imshow(I); hold on;
    alpha = 0.4;%Renk maskeleri yarı saydam bindirilir
    
    redOverlay = cat(3, ones(size(redMask)), zeros(size(redMask)), zeros(size(redMask)));
    h1 = imshow(redOverlay); set(h1,'AlphaData', redMask*alpha);
    
    yellowOverlay = cat(3, ones(size(yellowMask)), ones(size(yellowMask)), zeros(size(yellowMask)));   %Hangi piksel kırmızı sarı yeşil olarak algılandı gösterir
    h2 = imshow(yellowOverlay); set(h2,'AlphaData', yellowMask*alpha);
    
    greenOverlay = cat(3, zeros(size(greenMask)), ones(size(greenMask)), zeros(size(greenMask)));
    h3 = imshow(greenOverlay); set(h3,'AlphaData', greenMask*alpha);

    title(['Detected: ', detectedColor],'FontSize',14,'Color','w','FontWeight','bold');%Algılanan renk ekranda yazdırılır
    hold off;

end