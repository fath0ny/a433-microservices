# =============================================================
# Dockerfile - order-service
# Membangun image container untuk aplikasi Express (index.js)
# berbasis Node.js 20 Alpine yang ringan.
# =============================================================

# Base image: Node.js versi 20 dengan distro Alpine (ukuran kecil)
FROM node:20-alpine

# Direktori kerja di dalam container; semua perintah berikut
# dijalankan relatif terhadap folder ini
WORKDIR /app

# Salin manifest dependency lebih dulu (package.json & lock file).
# Tujuannya agar layer cache Docker tetap valid selama dependency
# belum berubah, sehingga build berikutnya lebih cepat
COPY package*.json ./

# Install dependency yang dibutuhkan saat produksi saja
# (devDependencies seperti nodemon tidak ikut terpasang)
RUN npm install --production

# Salin seluruh source code aplikasi ke dalam image
COPY . .

# Dokumentasikan port HTTP yang dibuka aplikasi (Express)
EXPOSE 3000

# Perintah default saat container dijalankan.
# "npm start" menjalankan script start -> node index.js
CMD ["npm", "start"]