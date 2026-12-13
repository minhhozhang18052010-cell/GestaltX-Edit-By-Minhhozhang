<p align="center">
  <img src="GestaltX/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="GestaltX" width="112" height="112">
</p>

<h1 align="center">GestaltX - Bản chỉnh sửa của Minhhozhang</h1>

[![Version](https://img.shields.io/badge/version-2.1.0-blue)](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/tag/v2.1.0)
[![Platform](https://img.shields.io/badge/iOS-27.x-black?logo=apple)](#compatibility)
[![SwiftUI](https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift)](https://github.com/huamidev/GestaltX)
[![License](https://img.shields.io/badge/license-GPLv3-blue)](LICENSE)

[English](README.md) · [Tiếng Việt](README_VI.md) · [简体中文](README_ZH-CN.md) · [日本語](README_JA.md) · [한국어](README_KO.md) · [Türkçe](README_TR.md)

Bản chỉnh sửa của GestaltX bởi [Minhhozhang](https://github.com/minhhozhang18052010-cell), dựa trên bản gốc của [huamidev](https://github.com/huamidev). Phiên bản này bao gồm các bản sửa lỗi, tính năng bổ sung và bản địa hóa tiếng Việt đầy đủ.

## Những gì mới trong phiên bản này

### Engine khai thác hỗn hợp
- **Chuyển đổi giữa worse_query và hotd0g** — hai lỗ hổng sandbox escape
- Fallback tự động: nếu engine được chọn không truy cập được path, GestaltX tự động thử engine còn lại
- Truy cập chỉ dùng hotd0g cho các công cụ Facet (không cần App Group)
- Lựa chọn engine được lưu trong cài đặt

### Công cụ Facet (Tab mới)
- **Mặt thẻ Wallet** — Thay thế hình ảnh thẻ Apple Pay/Wallet
- **Biểu tượng ứng dụng tùy chỉnh** — Thay đổi biểu tượng app với tự động ẩn bố cục gốc
- **Huy hiệu ứng dụng** — Tùy chỉnh hoặc xóa huy hiệu đỏ trên Màn hình chính
- **Thanh trạng thái** — Ghi đè tên nhà mạng, phần trăm pin, sóng di động, chỉ báo hai SIM
- **Máy ảnh** — Công tắc máy ảnh ẩn
- **Tùy chỉnh hệ thống** — Tùy chọn ẩn cho SpringBoard và global preferences
- **Âm thanh ghi âm cuộc gọi** — Tắt tiếng bíp thông báo
- **Sao lưu** — Lịch sử sao lưu đầy đủ với khả năng khôi phục
- **Nhật ký phiên** — Nhật ký hoạt động với chức năng xuất file

### Bản địa hóa tiếng Việt
- Hỗ trợ tiếng Việt đầy đủ trong toàn bộ ứng dụng
- Bao gồm 11 ngôn ngữ: English, Vietnamese, Simplified Chinese, Traditional Chinese (Đài Loan/Hong Kong), Russian, Persian, Korean, Spanish, Japanese, Turkish

### Credits
- Phát triển bởi [huamidev](https://github.com/huamidev) & [Minhhozhang](https://github.com/minhhozhang18052010-cell)
- Công cụ Facet được chuyển thể từ dự án Facet của huamidev
- Bản địa hóa tiếng Việt và tích hợp hotd0g bởi Minhhozhang

## Tổng quan tính năng

### 1. Tab Công cụ (GestaltX Core)
- **Hiển thị** — Dynamic Island, Always-On Display, AOD Vibrancy, AOD độ sáng cao, AOD flipbook, HDR photo display, wallpaper parallax, Liquid Glass low-power rendering, cờ PWM/DisplayPort
- **Thiết bị** — Tên model, âm thanh khởi động/tắt, giới hạn sạc, tap to wake, Camera Control, Action Button, Collision SOS, Audio Mix, Spatial FaceTime audio
- **iPad** — Apple Pencil, Stage Manager capability, iPad app compatibility
- **Trí tuệ** — Mã vùng, cờ Apple Intelligence, Siri on-device, Audio Intelligence, Personal Translator, Photos Clean Up, Handwriting Synthesis, Hey Siri, tùy chọn sales-region
- **Nâng cao** — Cờ nội bộ Apple, cờ InternalBuild, gói cài đặt nội bộ, cờ Security Research Device
- **Trình sửa trường** — Đọc, tìm kiếm, thêm, sửa, xóa trường CacheExtra; nhập/xuất plist cục bộ; giá trị có kiểu (String, Integer, Real, Boolean, Data, Date, Array, Dictionary)
- **Thay đổi** — Đọc tự động, đọc lại thủ công, xem xét trước/sau, ghi đã xác minh, khôi phục từng preset
- **Sao lưu** — Sao lưu tự động ban đầu, sao lưu trước mỗi lần ghi, bản ghi giá trị gốc; mở, xuất, khôi phục, xóa
- **Nhật ký & Respring** — Nhật ký từng giai đoạn khai thác, respring NeoSpring thủ công

### 2. Tab MG Control
- Trình sửa trường MobileGestalt với chỉnh sửa plist nâng cao
- Nhập/xuất file plist
- Khôi phục plist đã nhập về thiết bị
- Tìm kiếm và lọc trường

### 3. Tab Sao lưu
- Xem tất cả bản sao lưu với timestamp
- Khôi phục bất kỳ bản sao lưu nào
- Xuất file sao lưu
- Xóa bản sao lưu cũ

### 4. Tab Facet (Mới)
- **Mặt thẻ Wallet** — Quét thẻ Wallet, thay đổi hình ảnh thẻ, khôi phục gốc
- **Biểu tượng ứng dụng tùy chỉnh** — Chọn từ Photos hoặc bộ chọn biểu tượng app, tự động ẩn bản gốc, khôi phục bố cục
- **Huy hiệu ứng dụng** — Đặt/xóa huy hiệu cho bất kỳ app nào, xóa tất cả huy hiệu
- **Thanh trạng thái** — Tùy chỉnh tên nhà mạng, phần trăm pin, sóng di động, sóng Wi-Fi, ẩn biểu tượng (Bluetooth, Focus, VPN, v.v.), hỗ trợ hai SIM
- **Máy ảnh** — Bật/tắt công tắc máy ảnh ẩn
- **Tùy chỉnh hệ thống** — Bật/tắt tùy chọn ẩn cho SpringBoard và global preferences
- **Âm thanh ghi âm cuộc gọi** — Tắt/khôi phục ba âm thanh thông báo ghi âm cuộc gọi
- **Sao lưu** — Xem và khôi phục tất cả bản sao lưu Facet
- **Nhật ký phiên** — Xem nhật ký hoạt động với timestamp, xuất ra file

### 5. Tab Giới thiệu
- Thông tin phiên bản
- Thông tin tương thích
- Credits và giấy phép
- Link repository GitHub

## Hướng dẫn sử dụng

### Bắt đầu

1. **Cài đặt IPA** — Ký bằng provisioning profile của bạn (SideStore, AltStore, Sideloadly, v.v.)
2. **Lần đầu mở app** — App sẽ hướng dẫn qua màn hình chào mừng
3. **Chọn Engine** — Vào Cài đặt → Exploit Engine & Access Notes để chọn worse_query hoặc hotd0g (fallback tự động được bật mặc định)

### Tính năng GestaltX Core

#### Cài đặt Hiển thị
- Vào **Công cụ → Hiển thị**
- Bật/tắt các preset cho Dynamic Island, AOD, HDR, v.v.
- Thay đổi được đưa vào hàng đợi — xem xét trước khi áp dụng
- Dùng **Revert** để khôi phục giá trị gốc

#### Cài đặt Thiết bị
- Vào **Công cụ → Thiết bị**
- Thay đổi tên model, âm thanh, giới hạn sạc, v.v.
- Mỗi preset có mô tả chi tiết

#### Cài đặt iPad
- Vào **Công cụ → iPad** (chỉ iPad)
- Cấu hình Apple Pencil, Stage Manager, v.v.

#### Cài đặt Trí tuệ
- Vào **Công cụ → Trí tuệ**
- Bật cờ Apple Intelligence, mã vùng, tùy chọn Siri
- Lưu ý: Kết quả phụ thuộc thiết bị và phiên bản OS

#### Cài đặt Nâng cao
- Vào **Công cụ → Nâng cao**
- Bật cờ nội bộ với xác nhận rõ ràng
- Cờ Security Research Device để thử nghiệm

#### Trình sửa trường (MG Control)
- Vào **MG Control**
- Xem tất cả trường MobileGestalt
- Tìm kiếm theo tên khóa
- Thêm, sửa, xóa trường
- Nhập/xuất file plist

#### Sao lưu
- Vào **Sao lưu**
- Tất cả thay đổi được tự động sao lưu trước khi ghi
- Khôi phục bất kỳ bản sao lưu nào để hoàn tác thay đổi
- Xuất bản sao lưu để lưu trữ

#### Nhật ký & Respring
- Vào **Cài đặt → Nhật ký**
- Xem nhật ký từng giai đoạn khai thác
- Dùng **NeoSpring** để respring thủ công sau khi thay đổi

### Công cụ Facet

#### Mặt thẻ Wallet
1. Vào **Facet → Mặt thẻ Wallet**
2. Quét thẻ Wallet (có thể mất vài giây)
3. Chọn thẻ để thay đổi
4. Chọn hình ảnh mới (từ Photos hoặc tùy chỉnh)
5. Cắt/xem trước, sau đó Áp dụng
6. Ép thoát Wallet và mở lại để thấy thay đổi
7. Để khôi phục: Chọn bản sao lưu trong **Facet → Sao lưu** → Khôi phục

#### Biểu tượng ứng dụng tùy chỉnh
1. Vào **Facet → Biểu tượng ứng dụng tùy chỉnh**
2. Chọn "Thêm biểu tượng tùy chỉnh"
3. Chọn app từ Màn hình chính hoặc nhập Bundle ID
4. Chọn ảnh biểu tượng (từ Photos)
5. Cắt & xem trước, sau đó Áp dụng
6. Làm mới SpringBoard để thấy thay đổi
7. Để khôi phục: Chọn bản sao lưu → Khôi phục, hoặc "Khôi phục tất cả & bố cục gốc"

#### Huy hiệu ứng dụng
1. Vào **Facet → Huy hiệu ứng dụng**
2. Nhập Bundle ID của app đích
3. Nhập số hoặc chữ huy hiệu
4. Áp dụng
5. Để xóa tất cả: "Xóa mọi huy hiệu ứng dụng"
6. Làm mới SpringBoard để áp dụng

#### Thanh trạng thái
1. Vào **Facet → Thanh trạng thái**
2. Bật ghi đè:
   - Tên nhà mạng/chữ nhà mạng (hỗ trợ hai SIM)
   - Phần trăm pin
   - Sóng di động
   - Sóng Wi-Fi
   - Ẩn biểu tượng (Bluetooth, Focus, VPN, Vị trí, v.v.)
3. Nhập giá trị cho mỗi ghi đè đã bật
4. Áp dụng → Làm mới SpringBoard
5. Để khôi phục: "Khôi phục thanh trạng thái gốc"

#### Máy ảnh
1. Vào **Facet → Máy ảnh**
2. Bật/tắt công tắc máy ảnh ẩn
3. Áp dụng → Làm mới SpringBoard

#### Tùy chỉnh hệ thống
1. Vào **Facet → Tùy chỉnh hệ thống**
2. Bật/tắt tùy chọn ẩn cho SpringBoard và global preferences
3. Áp dụng → Làm mới SpringBoard
4. Lưu ý: Một số thay đổi yêu cầu khởi động lại mà không respring (hành vi cfprefsd)

#### Âm thanh ghi âm cuộc gọi
1. Vào **Facet → Âm thanh ghi âm cuộc gọi**
2. Kiểm tra trạng thái hiện tại (Tiếng bíp thông báo mặc định đang phát / Tiếng bíp ghi âm đã tắt)
3. Bấm "Tắt tiếng ghi âm" để vô hiệu hóa
4. Bấm "Khôi phục âm thanh gốc" để bật lại
5. Tùy chọn khóa tệp âm thanh để ngăn hệ thống thay đổi

#### Sao lưu Facet
1. Vào **Facet → Sao lưu**
2. Xem tất cả bản sao lưu với timestamp và loại
3. Chọn bản sao lưu → Khôi phục
4. Xóa bản sao lưu cũ nếu cần

#### Nhật ký phiên
1. Vào **Facet → Nhật ký phiên**
2. Xem tất cả hoạt động với timestamp
3. Xuất nhật ký ra file để gỡ lỗi
4. Xóa nhật ký nếu cần

### Cấu hình Engine khai thác

#### worse_query
- Yêu cầu App Group entitlement trong signing profile
- Tốt nhất cho iOS 26/27
- Có thể truy cập SystemGroup containers
- Được sử dụng cho MobileGestalt và cài đặt hệ thống

#### hotd0g
- Không cần App Group
- Hoạt động với bundle ID khớp (để kết nối XPC)
- Có thể truy cập `/private/var/mobile/Containers`, `/Media`, `/Library`
- Có thể không truy cập được SystemGroup trên một số thiết bị — fallback tự động sang worse_query xử lý việc này
- Được sử dụng độc quyền bởi các công cụ Facet

#### Chế độ hỗn hợp (Mặc định)
- Engine được chọn chạy trước
- Nếu thất bại, tự động thử engine còn lại
- Chỉ hiển thị lỗi nếu cả hai đều thất bại
- Tốt nhất của cả hai — không cần chuyển đổi thủ công cho hầu hết các thao tác

## Tương thích

Hỗ trợ **iOS / iPadOS 27.x**. **iOS / iPadOS 26.x không được hỗ trợ cho truy cập MobileGestalt trên thiết bị.** Được hỗ trợ bởi [worse_query](https://github.com/forcequitOS/worse_query) và [hotd0g](https://github.com/lostfnm/hotd0g). Truy cập SystemGroup yêu cầu iOS 27; các tính năng có sẵn phụ thuộc thiết bị và OS. Chỉnh sửa plist cục bộ cũng được hỗ trợ.

### Ghi chú về Engine khai thác
- **worse_query**: Yêu cầu App Group entitlement; tốt nhất trên iOS 26/27
- **hotd0g**: Không cần App Group; đọc/ghi `/private/var/mobile/Containers`, `/Media`, `/Library`; có thể không truy cập được SystemGroup trên một số thiết bị (fallback tự động sang worse_query xử lý việc này)
- **hotd0g yêu cầu bundle ID khớp** để kết nối XPC với siriactionsd

Ký yêu cầu chứng chỉ và provisioning profile với ít nhất một App Group có thể sử dụng. Ký app và embedded share extension với ít nhất một **App Group chung**, và giữ extension khi ký lại. Cả hai tiến trình phát hiện App Group đã ký thực tế của chúng khi chạy. IPA phân phối mang chữ ký ad-hoc với các entitlements này được nhúng để SideStore và AltStore có thể phát hiện chúng khi ký lại; chúng không được ký bằng chứng chỉ developer.

## Tải xuống

Tải IPA từ [Releases](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/latest).
Một số người dùng báo cáo tải không đầy đủ với Safari trên iOS 27. Nếu file bị
báo là bị hỏng hoặc không thể giải nén, hãy tải lại; có thể cần nhiều lần thử.
Thử trình duyệt khác nếu vẫn tiếp tục. Nguyên nhân chưa được xác nhận.

## Nhập plist

Trong Files hoặc app khác, chọn file plist MobileGestalt, chạm **Chia sẻ**, và chọn **GestaltX**. Share extension đọc file được cung cấp và chuyển nó cho app thông qua App Group chia sẻ. Quay lại GestaltX nếu nó không tự động mở. App kiểm tra bằng chứng gắn với thiết bị từ xuất GestaltX, hoặc ít nhất hai định danh duy nhất có được từ thiết bị này, sau đó yêu cầu bạn xác nhận nhập. File không thể xác minh sẽ bị từ chối. File đã nhập trước đây không bao giờ được sử dụng làm tham chiếu cho định danh thiết bị.

Một số plist gốc không chứa định danh thiết bị duy nhất. Xuất một bản sao từ GestaltX trên thiết bị này trước: khóa xác minh của nó ở lại Keychain chỉ dành cho thiết bị và không bao giờ được đưa vào file.

File chia sẻ được kiểm tra khi khởi động và khi quay lại foreground. Chỉnh sửa đang chờ được giữ nguyên cho đến khi bạn lưu hoặc hủy. Import đã xác nhận mở dưới dạng tài liệu cục bộ. **MG Control** hỗ trợ thêm, sửa, đổi tên và xóa khóa và giá trị có kiểu. Dùng **Khôi phục Plist đã nhập** để khôi phục file đã xác minh về thiết bị này; khôi phục yêu cầu bố cục cache hệ thống khớp và xác nhận bổ sung, sao lưu file hiện tại, và xác minh ghi. Khởi động lại thiết bị sau đó.

## Hỗ trợ ngôn ngữ

GestaltX theo cài đặt ngôn ngữ iOS của bạn, với tiếng Anh làm mặc định và fallback. Tiếng Ba Tư bao gồm hỗ trợ bố cục phải sang trái.

|| Ngôn ngữ | Locale |
|| --- | --- |
|| English | `en` |
|| Tiếng Việt | `vi` |
|| 简体中文 — Tiếng Trung giản thể | `zh-Hans` |
|| 繁體中文（台灣）— Tiếng Trung phồn thể (Đài Loan) | `zh-Hant-TW` |
|| 繁體中文（香港）— Tiếng Trung phồn thể (Hong Kong) | `zh-Hant-HK` |
|| Русский — Tiếng Nga | `ru` |
|| فارسی — Tiếng Ba Tư | `fa` |
|| 한국어 — Tiếng Hàn | `ko` |
|| Español — Tiếng Tây Ban Nha | `es` |
|| 日本語 — Tiếng Nhật | `ja` |
|| Türkçe — Tiếng Thổ Nhĩ Kỳ | `tr` |

## Credits

### GestaltX Gốc
- [huamidev](https://github.com/huamidev) — Nhà phát triển GestaltX gốc
- [forcequitOS / Taj C — worse_query](https://github.com/forcequitOS/worse_query)
- [neonmodder123](https://github.com/neonmodder123)
- [skadz108](https://github.com/skadz108)
- [rooootdev — NeoSpring](https://github.com/rooootdev/neospring)
- [Nouvborne — Ketamine](https://github.com/Nouvborne/Ketamine)
- [PoomSmart — MGKeys](https://github.com/PoomSmart/MGKeys)
- [leminlimez — Nugget](https://github.com/leminlimez/Nugget)
- [rooootdev — mond](https://github.com/rooootdev/mond)
- [frs0n — GestaltEdit](https://github.com/frs0n/GestaltEdit)

### Công cụ Facet
- [huamidev](https://github.com/huamidev) — Dự án Facet
- Công cụ Facet được chuyển thể và tích hợp bởi [Minhhozhang](https://github.com/minhhozhang18052010-cell)

### Phiên bản này
- [Minhhozhang](https://github.com/minhhozhang18052010-cell) — Bản địa hóa tiếng Việt, tích hợp hotd0g, engine hỗn hợp, tích hợp Facet

## Tuyên bố miễn trừ

Chỉ dành cho nghiên cứu bảo mật và mục đích giáo dục. Chỉ sử dụng trên thiết bị bạn sở hữu hoặc được ủy quyền quản lý.

Sao lưu dữ liệu của bạn trước khi thực hiện thay đổi. Việc sửa đổi MobileGestalt có thể gây mất ổn định hệ thống hoặc yêu cầu khôi phục thiết bị. Bạn chịu trách nhiệm về các thay đổi bạn áp dụng và các rủi ro phát sinh.

## Giấy phép

[GNU GPL v3](LICENSE) · Copyright © 2026 huamidev & Minhhozhang.

Đây là phiên bản chỉnh sửa của GestaltX. Dự án gốc có sẵn tại [huamidev/GestaltX](https://github.com/huamidev/GestaltX).
