# Image dasar Node.js 20 versi Alpine (ukuran kecil)
FROM node:20-alpine

# Direktori kerja di dalam container
WORKDIR /app

# Salin manifest dependency lebih dulu agar cache layer npm tetap valid
COPY package*.json ./

# Install dependency mode produksi (tanpa devDependencies)
RUN npm install --production

# Salin seluruh source code aplikasi ke dalam image
COPY . .

# Dokumentasikan port yang diekspos container (nilai PORT diatur via environment)
EXPOSE 3001

# Perintah menjalankan aplikasi saat container start
CMD ["npm", "start"]
