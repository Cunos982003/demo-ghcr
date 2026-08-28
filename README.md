# Demo GHCR - Spring Boot Docker Image

Dự án Spring Boot đơn giản để demo việc build và push Docker image lên GitHub Container Registry (GHCR).

## Yêu cầu

- Java 17+
- Docker
- GitHub Account
- GitHub Personal Access Token với quyền `write:packages`

## Cấu trúc dự án

```
demo-ghcr/
├── Dockerfile              # Multi-stage Dockerfile để build image
├── .dockerignore          # Loại trừ file không cần thiết khi build
├── build-and-push.sh      # Script cho Linux/Mac
├── build-and-push.bat     # Script cho Windows
└── src/                   # Source code Spring Boot
```

## Hướng dẫn sử dụng

### Bước 1: Tạo GitHub Personal Access Token

1. Truy cập: https://github.com/settings/tokens
2. Chọn "Generate new token" → "Generate new token (classic)"
3. Đặt tên cho token (ví dụ: `ghcr-access`)
4. Chọn quyền: **`write:packages`**, **`read:packages`**, **`delete:packages`**
5. Tạo token và sao chép giá trị

### Bước 2: Cấu hình script

Mở file `build-and-push.sh` (Linux/Mac) hoặc `build-and-push.bat` (Windows) và thay đổi:

```bash
GITHUB_USERNAME="your-github-username"  # Thay bằng username GitHub của bạn
```

### Bước 3: Đăng nhập vào GHCR

Chạy lệnh sau và nhập Personal Access Token khi được yêu cầu:

```bash
docker login ghcr.io -u your-github-username
```

Hoặc sử dụng token trực tiếp:

```bash
echo YOUR_TOKEN | docker login ghcr.io -u your-github-username --password-stdin
```

### Bước 4: Build và Push image

**Trên Linux/Mac:**

```bash
chmod +x build-and-push.sh
./build-and-push.sh
```

**Trên Windows:**

```cmd
build-and-push.bat
```

### Bước 5: Kiểm tra image trên GitHub

1. Truy cập: `https://github.com/your-username?tab=packages`
2. Bạn sẽ thấy package `demo-ghcr`
3. Click vào để xem chi tiết và hướng dẫn pull image

## Các lệnh Docker thủ công

### Build image:

```bash
docker build -t ghcr.io/your-username/demo-ghcr:0.0.1-SNAPSHOT .
```

### Push image:

```bash
docker push ghcr.io/your-username/demo-ghcr:0.0.1-SNAPSHOT
```

### Pull image:

```bash
docker pull ghcr.io/your-username/demo-ghcr:0.0.1-SNAPSHOT
```

### Chạy container:

```bash
docker run -p 8080:8080 ghcr.io/your-username/demo-ghcr:0.0.1-SNAPSHOT
```

## Dockerfile giải thích

Dockerfile sử dụng **multi-stage build**:

1. **Build stage**: Sử dụng Gradle để build ứng dụng
2. **Runtime stage**: Chỉ copy file JAR đã build, giảm kích thước image

## Lưu ý bảo mật

- **Không commit** Personal Access Token vào Git
- Sử dụng token với quyền tối thiểu cần thiết
- Token có thể được lưu trong biến môi trường:

```bash
export GITHUB_TOKEN=your_token_here
echo $GITHUB_TOKEN | docker login ghcr.io -u your-username --password-stdin
```

## Xử lý lỗi thường gặp

### Lỗi: "unauthorized: unauthenticated"

→ Chưa đăng nhập hoặc token hết hạn. Chạy lại `docker login ghcr.io`

### Lỗi: "denied: permission_denied"

→ Token không có quyền `write:packages`. Tạo lại token với đủ quyền.

### Lỗi: "manifest unknown"

→ Image chưa tồn tại hoặc sai tên. Kiểm tra lại tên image.

## Tài liệu tham khảo

- [GitHub Container Registry Documentation](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry)
- [Docker Multi-stage Builds](https://docs.docker.com/build/building/multi-stage/)
