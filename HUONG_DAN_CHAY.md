# Hướng dẫn chạy FreeLLMAPI

## 1. Cài phần mềm cần có (chỉ làm một lần)

Cần **Git** và **Node.js 22 LTS** (dự án nhận Node từ 20.18 đến 24, chưa nhận 25).

**Windows** (mở PowerShell):

```powershell
winget install Git.Git OpenJS.NodeJS.LTS
```

Hoặc tải bộ cài từ https://git-scm.com và https://nodejs.org. Khi cài Node, tích ô
**"Automatically install the necessary tools"**.

**macOS:**

```bash
xcode-select --install
brew install git node@22
```

Cài xong thì đóng Terminal, mở lại và kiểm tra bằng `node -v`.

## 2. Tải dự án về

```bash
git clone https://github.com/ndaquang/freellmapi_quang.git
cd freellmapi_quang
```

## 3. Chạy

| Máy | Cách chạy |
|---|---|
| Windows | Nhấp đúp vào **`chay.bat`** |
| macOS / Linux | `./chay.sh` |

Lần đầu, script tự cài thư viện (khoảng 1–2 phút) và tạo file `.env` chứa khóa mã hóa.
Các lần sau chỉ khởi động. Trình duyệt tự mở trang **http://localhost:5173**.

Muốn chạy bản build hoàn chỉnh (nhẹ hơn, dùng hằng ngày) thì thêm chữ `prod`:

```bash
./chay.sh prod
```

```powershell
.\chay.bat prod
```

Khi đó mở **http://localhost:3001**.

Để dừng: bấm `Ctrl + C` hoặc đóng cửa sổ.

## 4. Dùng lần đầu

1. Tạo tài khoản quản trị (email và mật khẩu tối thiểu 8 ký tự).
2. Vào trang **Keys**, thêm ít nhất một API key miễn phí của nhà cung cấp
   (Google AI Studio, Groq, OpenRouter…). Chưa có key thì chưa chat được.
3. Thử ở trang **Playground**.
4. Lấy **unified API key** ở đầu trang Keys. Ứng dụng khác gọi vào
   `http://localhost:3001/v1` bằng key này.

## 5. Lưu ý

- **Giữ kỹ file `.env`.** Mất khóa trong đó thì các API key đã lưu không giải mã được.
  File này không bị đẩy lên GitHub.
- Không chạy `npm audit fix`: lệnh này nâng phiên bản thư viện và có thể làm hỏng dự án.

## 6. Lỗi thường gặp

| Lỗi | Cách xử lý |
|---|---|
| "Chưa có Node.js" | Cài Node 22 LTS, đóng và mở lại cửa sổ dòng lệnh. |
| Báo sai phiên bản Node | Cài Node 22 LTS. Node 25 trở lên không chạy được. |
| Lỗi `better-sqlite3` hoặc `node-gyp` khi cài | Windows: cài "Visual Studio Build Tools" (mục *Desktop development with C++*). Mac: `xcode-select --install`. Rồi chạy lại. |
| `Port 3001` hoặc `5173 already in use` | Tắt chương trình đang dùng cổng đó, hoặc đổi `PORT=` trong `.env`. |
| macOS báo `permission denied` với `chay.sh` | Chạy `chmod +x chay.sh` một lần. |
