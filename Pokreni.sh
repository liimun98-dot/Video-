set -e
unzip -o lav-explainer.zip
sed -i "s/.*s('cutaway'.*/s('cutaway',780,930,[14,12,42],[-3,3,18],[0,0,0],[-2,-.8,0],40,36),/" src/timeline.ts
sed -i "s/.*s('cruise'.*/s('cruise',930,1020,[26,7,44],[-14,3,46],[-1,0,0],[-1,0,0],36,36),/" src/timeline.ts
sed -i "s/.*s('truck'.*/s('truck',1095,1185,[-10,1,31],[-3,0,27],[-6,-1.8,3],[-3,-1.8,3],36,36),/" src/timeline.ts
sed -i "s/ shadows camera=/ camera=/" src/Root.tsx
npm install
sudo apt-get update || true
sudo apt-get install -y libnss3 libdbus-1-3 libatk1.0-0 libatk-bridge2.0-0 libgbm-dev libxrandr2 libxkbcommon-dev libxfixes3 libxcomposite1 libxdamage1 libpango-1.0-0 libcairo2 libcups2
sudo apt-get install -y libasound2t64 || sudo apt-get install -y libasound2
npm run sfx
npx remotion render src/index.ts Lav out/lav.mp4 --gl=swangle --scale=0.6666667
cp out/lav.mp4 video.mp4
echo GOTOVO
