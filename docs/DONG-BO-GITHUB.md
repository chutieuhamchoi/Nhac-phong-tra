# Tự đồng bộ GitHub → website

Cập nhật 18/11/2026.

## Cách hoạt động

1. ChatGPT (hoặc Claude) commit bài vào `data/kho-bai.json` trên nhánh `main`.
2. GitHub Pages tự triển khai, mất khoảng 1–2 phút.
3. Mỗi lần mở trang, website tải `data/kho-bai.json?t=<thời điểm>` (không dùng cache) và gộp vào kho trong trình duyệt.
4. Khi người dùng quay lại tab trình duyệt sau hơn 1 phút, trang tự kiểm tra lại. Ở tab **Kho bài** cũng có nút **Đồng bộ lại**.
5. Kết quả hiện ở đầu tab **Kho bài**: thời điểm đồng bộ, số bài trên GitHub, số bài mới và số bài cập nhật, cùng mọi lỗi hoặc xung đột.

## Quy tắc gộp

| Tình huống | Kết quả |
|---|---|
| Bài mới trên GitHub | Thêm vào kho trình duyệt |
| Mở lại trang, GitHub không đổi | Không làm gì, không tạo bài trùng |
| GitHub thêm phiên bản lời, bản nhạc, dòng lịch sử | Thêm vào bài. Phiên bản và lịch sử chỉ được thêm, không bao giờ bị xóa |
| GitHub sửa một mục mà trình duyệt chưa sửa | Nhận bản GitHub |
| Trình duyệt sửa một mục mà GitHub chưa sửa | Giữ bản trình duyệt |
| Cả hai cùng sửa một mục, khác nhau | Giữ bản trình duyệt, lưu bản GitHub vào `xungDotGitHub` và cảnh báo. Chọn bản muốn dùng trong hộp bài, mục **Lịch sử** |
| GitHub để trống một mục | Không xóa nội dung trong trình duyệt |
| Mã NPT trên GitHub trùng một bài khác trong trình duyệt | Giữ cả hai: bài GitHub nhận mã mới, mã gốc lưu ở `remoteId` |
| Mất mạng, lỗi 404, JSON hỏng, sai schema | Báo lỗi rõ, giữ nguyên kho trong trình duyệt |

Trước mỗi lần đồng bộ có thêm hoặc sửa bài, trang tự lưu một bản (xem ở tab **Sao lưu**).

Các trường trang tự thêm vào mỗi bài để theo dõi đồng bộ: `remoteId` (mã trên GitHub), `remoteNgayCapNhat`, `gocGitHub` (ảnh chụp bản GitHub ở lần đồng bộ trước, dùng để biết bên nào đã đổi), `xungDotGitHub` (nếu có xung đột).

## Quy tắc khi ChatGPT ghi `data/kho-bai.json`

1. Giữ `"schema": 2` và danh sách `"bai"`. Mỗi bài theo cấu trúc trong `docs/NANG-CAP-GD1.md`, mục 2.2.
2. **Mã NPT không trùng và không đổi.** Bài mới lấy mã tiếp theo theo `nextId`, rồi tăng `nextId`.
3. **Mỗi lần sửa một bài phải cập nhật `ngayCapNhat`** (ISO 8601, ví dụ `2026-11-19T10:00:00.000Z`). Website chỉ xét lại bài khi `ngayCapNhat` thay đổi.
4. Sửa lời: **thêm** phiên bản mới vào `loiVersions` (v tăng dần) và đặt `loiChon` sang bản đó. Không sửa, không xóa bản cũ.
   - Sửa Style Suno: **thêm** bản mới vào `styleVersions` (`{v, style, nguon, luc, ghiChu}`, v tăng dần), đặt `styleChon` sang bản đó và chép nội dung vào `promptSuno`. Chỉ sửa Style thì không thêm `loiVersions`. Nếu chỉ sửa `promptSuno`, website tự ghi thành một bản Style mới. Mỗi bản nhạc trong `nhacVersions` ghi `loiV` và `styleV` đã dùng.
   - **Thông số Suno (22/11/2026):** đề xuất thông số thì ghi `caiDatSuno` (cấu trúc ở `docs/NANG-CAP-GD1.md` mục 2.2), giá trị không chắc để `null`/`""`. Thêm bản nhạc thì ghi kèm `caiDat` là thông số thật đã dùng cho bản đó. Không sửa `caiDat` của bản nhạc cũ. Đổi `caiDatSuno` thì đồng bộ như các mục khác (xung đột thì giữ bản trình duyệt).
5. Đổi trạng thái: đặt `trangThai` và **thêm** một dòng vào `lichSu` (`tu`, `den`, `luc`, `ghiChu`).
6. Không xóa bài khỏi file. Website cũng không xóa bài trong trình duyệt khi bài biến mất khỏi GitHub.
7. Commit một bài một lần, nội dung commit ghi rõ mã và tên bài.

Bài thiếu trường vẫn dùng được, trang tự bổ sung giá trị mặc định. Trang cũng nhận lời ghi dạng phẳng `"loi": "..."` và `"style": "..."`.

## Trường `shortVideos` (Shorts, thêm 26/11/2026)
Mỗi bài có mảng `shortVideos`. **Từ 30/11/2026 Tí ghi toàn bộ** (dựng, đăng YouTube, TikTok). Tèo chỉ sửa khi đồng bộ dữ liệu hoặc sửa lỗi kỹ thuật theo yêu cầu của Ông chủ.

```json
"shortVideos": [{
  "ma": "NPT-0008-S1",            // mã clip: <mã bài>-S<số>
  "batDau": 43.0, "ketThuc": 75.5,  // giây trên MP3 đã phát hành
  "doan": "Em thuộc về biển / Còn anh thuộc về ai? / …",
  "file": "Nhac_Phong_Tra/NPT-0008/video/short-01.mp4",
  "linkDrive": "https://drive.google.com/…",
  "tieude": "Em thuộc về biển, còn anh thuộc về ai? | Em Thuộc Về Biển #Shorts",
  "mota": "…",                     // mô tả riêng của Short (thêm 27/11/2026)
  "lichDang": "2026-11-28T19:30",  // lịch đăng dự kiến / giờ hẹn công khai, giờ VN (thêm 27/11/2026)
  "linkYoutube": "",               // rỗng = đã dựng, chưa đăng
  "ngayDang": "",                  // YYYY-MM-DD, ngày công khai (kể cả hẹn giờ)
  "ghiChu": "", "luc": "ISO 8601"
}]
```
- Chỉ thêm mục mới hoặc điền `linkYoutube`, `ngayDang` khi đã đăng; không xoá mục cũ.
- File dựng: `anh/<mã bài>/short-NN.json`, công cụ: `cong-cu/dung_short.py`.
- Website (27/11/2026): tab YouTube của bài chia hai tab con — **Video dài (MV)** giữ các trường của MV (`tieude`, `thumbnail`, `mota`, `tag`, `linkYoutube`, `ngayPhatHanh`); **Video ngắn (Shorts)** hiện mỗi clip một thẻ, sửa được `tieude`, `mota`, `lichDang`, `linkYoutube`, `ngayDang`, `ghiChu`; đoạn nhạc, lời, file chỉ xem. Ô `shorts` (đoạn gợi ý của Tí) nằm trong tab Video ngắn. Tab Kế hoạch đếm Shorts đã đăng theo `ngayDang`.
- Sửa `shortVideos` cũng phải cập nhật `ngayCapNhat` để trình duyệt nhận.

## Kiểm thử

```bash
node --test tests/data.test.js                  # 30 bài, gồm thông số Suno, gồm đồng bộ, cấu hình series và phiếu điểm 20
python3 -m http.server 8765 &
python3 tests/kiem_thu_trinh_duyet.py           # 48 bước
python3 tests/kiem_thu_dong_bo.py               # 34 bước, giả lập file GitHub
NPT_URL=https://chutieuhamchoi.github.io/Nhac-phong-tra/ python3 tests/kiem_thu_dong_bo.py   # chạy thẳng trên trang thật
```

## Giới hạn

- Chiều ngược lại (trình duyệt → GitHub) vẫn làm tay: tab **Sao lưu** → **Xuất kho-bai.json**. **Không** commit đè file này khi ChatGPT đang dùng nó: file xuất từ trình duyệt có mã đã đổi do trùng và các trường theo dõi đồng bộ. Muốn đưa thay đổi lên GitHub thì gửi file cho Claude gộp.
- `index.html` có thể bị trình duyệt giữ bản cũ tối đa khoảng 10 phút sau mỗi lần triển khai (GitHub Pages đặt cache 10 phút). Tải lại cứng (Ctrl+F5) để lấy ngay. Riêng file dữ liệu luôn được tải mới.


## Trường TikTok trong shortVideos (29/11/2026)

Mỗi Short có thêm: `tiktokLich` ("YYYY-MM-DDTHH:mm" giờ VN), `tiktokHen` ("x" = đã tải lên TikTok, hẹn giờ hoặc đăng ngay), `tiktokLink` (link bài TikTok khi đã lên), `tiktokMota` (chú thích TikTok). Tí ghi các trường này, kể cả `tiktokHen`, `tiktokLink` sau khi đăng. Trên web, các trường này sửa ở tab **TikTok** của trang chi tiết bài.

## Metadata ảnh bìa trong `shortVideos` · 04/12/2026

Bốn trường tùy chọn trong schema 2. Bản cũ mặc định rỗng và hiển thị thiếu ảnh. Giữ lịch, trạng thái phát hành, link và các trường khác của Short.

| Trường | Giá trị |
| --- | --- |
| `fileBia` | Đường dẫn tệp PNG/JPEG có thật. Dán đường dẫn Windows tuyệt đối từ OneDrive hoặc dùng đường dẫn Drive bắt đầu bằng `Nhac_Phong_Tra/` theo quy ước video. Đường dẫn dạng Drive được chép với tiền tố `G:\My Drive\`. |
| `linkXemBia` | URL HTTP(S) trả về nội dung ảnh trực tiếp để hiển thị trên thẻ. Có thể bỏ trống nếu ảnh chỉ lưu trên máy. |
| `giayBiaYoutube` | Chuỗi số giây không âm tính từ đầu bản Short, ví dụ `"0"` hoặc `"1.2"`. |
| `biaDaKiemTra` | `"x"` khi Tí đã mở file và kiểm tra đủ theo quy trình. Trình duyệt không tự xác minh tệp trên ổ đĩa. |

Chép đường dẫn dùng `fileBia` đã ghi. Khi sửa đường dẫn hoặc mốc trong Kho, xác nhận lại. Sau khi cập nhật metadata từ repo, cập nhật cả `ngayCapNhat`. Bản sao lưu khôi phục các trường này.
`Xem ảnh bìa trên máy` cho phép chọn ảnh cục bộ để xem kích thước ngay trong Video ngắn. Lượt xem tạm thời này không tải ảnh lên và không thay cho việc ghi đường dẫn thật.

Từ 05/12/2026, mốc trong `giayBiaYoutube` ghi khung bìa mở đầu trong MP4 để chọn trên TikTok. Giữ tên trường để đọc được kho cũ. Trên YouTube Studio, tải PNG cùng thiết kế qua đường dẫn `fileBia`.
