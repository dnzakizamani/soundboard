# Menggunakan nginx alpine sebagai web server statis ringkas
FROM nginx:alpine

# Set working directory
WORKDIR /usr/share/nginx/html

# Hapus file default nginx
RUN rm -rf ./*

# Copy semua file project soundboard
COPY . .

# Expose port 80
EXPOSE 80

# Jalankan nginx di foreground
CMD ["nginx", "-g", "daemon off;"]