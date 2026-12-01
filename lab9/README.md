# Lab 9 - Clima Weather App

Ứng dụng Flutter lấy dữ liệu thời tiết thật từ OpenWeatherMap theo tên thành phố hoặc tọa độ GPS.

## API key

1. Tạo tài khoản tại https://openweathermap.org/
2. Mở phần API keys và tạo một key.
3. Chạy ứng dụng bằng script và truyền key vào đúng lúc:

```powershell
cd D:\HK7\DaNenTang\9lab\lab9
.\run-weather.ps1 -ApiKey "YOUR_API_KEY"
```

Không commit API key thật vào source code hoặc repository.

## Android

Ứng dụng yêu cầu các quyền vị trí foreground:

- `ACCESS_FINE_LOCATION`
- `ACCESS_COARSE_LOCATION`
- `INTERNET`

Trên Samsung A52, bật GPS và cấp quyền vị trí cho ứng dụng. Nếu chỉ truy cập vị trí theo tên thành phố, vẫn cần API key hợp lệ.
