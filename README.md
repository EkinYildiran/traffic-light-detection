# Traffic Light Detection (MATLAB)

This project implements a traffic light color detection algorithm using
MATLAB image processing techniques.  
The system detects the color of a traffic light (red, yellow, or green)
from an input image.

---

## 📌 Project Overview

Traffic light detection is an important task in computer vision,
especially for autonomous driving and intelligent transportation systems.
This project analyzes an image and determines the dominant traffic light
color based on color segmentation and thresholding.

---

## 🛠️ Technologies Used

- MATLAB
- Image Processing Toolbox
- Color space analysis (RGB / HSV)

---

## 📂 Project Files

- `detectTrafficLightColor.m`  
  Main MATLAB function that processes the image and returns the detected
  traffic light color.

---

## ⚙️ How It Works

1. The input image is read into MATLAB.
2. The image is converted into an appropriate color space.
3. Color thresholds are applied to isolate red, yellow, and green regions.
4. The dominant color region is detected.
5. The traffic light color is returned as output.

---

## ▶️ How to Run

1. Open MATLAB.
2. Place `detectTrafficLightColor.m` in your working directory.
3. Call the function with an image:

```matlab
result = detectTrafficLightColor("traffic_light.jpg");
disp(result);
