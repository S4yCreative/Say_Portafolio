@echo off
echo Optimizando videos para el portafolio...

ffmpeg -y -i "Video_Demo_Motion_Editing.mp4" -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2" -c:v libx264 -crf 26 -preset slow -c:a aac -b:a 128k -movflags +faststart "Demo_Motion_Final.mp4"
ffmpeg -y -i "Demo_Audio_Final_1.mp4" -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2" -c:v libx264 -crf 26 -preset slow -c:a aac -b:a 128k -movflags +faststart "Demo_Audio_Final_1_opt.mp4"

ffmpeg -y -i "Bank_QM49R_P_4K_P.mp4" -vf "scale=540:960:force_original_aspect_ratio=increase,crop=540:960" -c:v libx264 -crf 28 -preset slow -an -movflags +faststart "ui_ux_1.mp4"
ffmpeg -y -i "Corp_RM_4K_UI_P.mp4" -vf "scale=540:960:force_original_aspect_ratio=increase,crop=540:960" -c:v libx264 -crf 28 -preset slow -an -movflags +faststart "ui_ux_2.mp4"
ffmpeg -y -i "Portrait_Retail.mp4" -vf "scale=540:960:force_original_aspect_ratio=increase,crop=540:960" -c:v libx264 -crf 28 -preset slow -an -movflags +faststart "ui_ux_3.mp4"

echo.
echo ¡Listo! Todos tus videos quedaron optimizados y listos para GitHub Pages.
pause