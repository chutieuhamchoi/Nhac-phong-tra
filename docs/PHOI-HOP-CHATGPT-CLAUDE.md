# Quy trình phối hợp ChatGPT – Claude – Chủ kênh

Cập nhật 19/11/2026, phân công chốt lại 30/11/2026, theo phương án **A – Phòng trà đa sắc**.

Định vị: **"Nhạc Phòng Trà – Mỗi bài hát, một câu chuyện đáng nghe."** Kênh không giới hạn chủ đề, thể loại hay tiết tấu.

## 1. Nguồn dữ liệu chính thức

| Nội dung | Nơi lưu | Ai được sửa |
|---|---|---|
| Lịch 15 tuần | `data/lich.json` | ChatGPT, khi chủ kênh đã duyệt |
| Series, cảm xúc, nhịp, giọng, nhạc cụ, định vị, nguyên tắc sáng tác, tiêu chí duyệt | `data/chu-de.json` | ChatGPT, khi chủ kênh đã duyệt |
| Kho bài (lời, trạng thái, metadata, link YouTube, TikTok, `shortVideos`) | `data/kho-bai.json`, schema 2 | ChatGPT. Claude chỉ sửa khi đồng bộ dữ liệu hoặc sửa lỗi kỹ thuật theo yêu cầu của chủ kênh, theo `docs/DONG-BO-GITHUB.md` |
| Storyboard | `anh/<MA_BAI>/storyboard.json` | ChatGPT |
| Công cụ dựng tự động (tuỳ chọn) | GitHub Issue của bài (khối `ban-giao`, nhãn) | ChatGPT ghi và theo dõi; GitHub Actions bình luận kết quả, đổi nhãn |
| Mã nguồn website (trang kế hoạch), kiểm thử, workflow | `assets/`, `index.html`, `tests/`, `.github/` | Claude |
| Nội dung TikTok: lịch đăng, hook, chú thích, hashtag (`shortVideos[].tiktokLich`, `tiktokMota`; mục TikTok trong `data/ke-hoach.md`) | `data/kho-bai.json`, `data/ke-hoach.md` | ChatGPT, gồm cả `tiktokHen`, `tiktokLink` sau khi đăng |
| Ảnh, ảnh bìa, MP3, MV và Short | Google Drive, mỗi bài một thư mục `NPT-xxxx/anh/`, `NPT-xxxx/nhac/`, `NPT-xxxx/video/` | ChatGPT (ảnh, `anh/thumbnail.png`, `video/final.mp4`, `short-01.mp4`, `short-02.mp4`), chủ kênh (MP3) |

- Website đọc danh sách series từ `data/chu-de.json`. Thêm series mới chỉ cần sửa file này, không phải sửa mã.
- Không lưu video hay tệp đa phương tiện lớn vào GitHub.
- Trên Drive: kiểm tra thư mục đã có chưa rồi mới tạo, không tạo thư mục trùng tên.

## 2. Phân công

Chốt lại ngày 30/11/2026 (Ông chủ).

**ChatGPT (Tí) – sản xuất và đăng nội dung.**
- Sáng tác: đề xuất ý tưởng theo lịch, viết và sửa lời, viết prompt Suno, nhận xét giai điệu và cao trào, làm storyboard và ảnh, tải ảnh lên Drive.
- Dựng: **MV dài** và **hai Short S1, S2** cho mỗi bài; **ảnh bìa MV** (PNG 1280×720, tên bài đúng dấu, dễ đọc trên điện thoại, lưu `Nhac_Phong_Tra/NPT-xxxx/anh/thumbnail.png`).
- Metadata: tiêu đề, mô tả, hashtag, thẻ (10–15, tổng dưới 500 ký tự) và khai báo AI cho MV, Short và TikTok.
- Đăng: sau khi chủ kênh duyệt, **tải lên, hẹn giờ hoặc xuất bản trên YouTube và TikTok** theo lịch đã chốt; đưa video vào danh sách phát đúng series; kiểm tra nhãn AI. TikTok dùng lại hai Short YouTube, không làm bản riêng.
- Cập nhật: link và trạng thái trong `data/kho-bai.json` (gồm `shortVideos` và các trường TikTok) và `data/ke-hoach.md`; theo dõi các lượt phát hành đã hẹn giờ.

**Claude (Tèo) – kỹ thuật trang kế hoạch.** Phụ trách mã nguồn website "Nhạc Phòng Trà Studio" (trang kế hoạch) trong repo này: sửa lỗi hiển thị, đồng bộ dữ liệu giữa GitHub và trang, cải tiến trang khi được yêu cầu, giữ kiểm thử chạy đúng. Các việc phát sinh khác làm theo yêu cầu cụ thể của chủ kênh.

**Chủ kênh.** Chọn ý tưởng, duyệt lời, chọn bản Suno và cung cấp MP3, duyệt MV, hai Short, ảnh bìa và metadata trước khi đăng.

## 3. Quy trình một bài

1. **Chọn ý tưởng.** ChatGPT đề xuất theo lịch, chủ kênh chọn. Chưa tạo bản ghi NPT khi chủ kênh chưa yêu cầu.
2. **Sáng tác.** ChatGPT viết lời và prompt Suno, sửa đến khi chủ kênh duyệt.
3. **Tạo nhạc.** Chủ kênh chọn bản Suno, đặt MP3 vào `NPT-xxxx/nhac/`.
4. **Hình ảnh.** ChatGPT làm storyboard và ảnh, tải ảnh vào `NPT-xxxx/anh/`.
5. **Dựng MV, S1, S2 và ảnh bìa (ChatGPT).** Có thể dùng công cụ dựng tự động: ChatGPT tạo GitHub Issue của bài theo mẫu "Bàn giao dựng video", ghi khối `ban-giao` (mã, phiên bản, storyboard, thư mục ảnh, MP3 đã duyệt) rồi gắn nhãn **Sẵn sàng dựng**. GitHub Actions kiểm tra đầu vào, dựng `NPT-xxxx/video/preview-v<phiên bản>.mp4`, bình luận link và gắn **Chờ duyệt** (hoặc **Cần xử lý** kèm danh sách mục cần sửa). Chi tiết: `docs/BAN-GIAO-TU-DONG.md`.
6. **Duyệt phát hành.** Chủ kênh duyệt MV, hai Short, ảnh bìa và metadata.
7. **Đăng (ChatGPT).** Sau mỗi MV hoặc Short lưu thành công trên YouTube Studio, cập nhật ngay metadata, URL và trạng thái hoặc lịch hẹn trong Kho, rồi mở lại tab YouTube để đối chiếu. Tải lên, hẹn giờ hoặc xuất bản MV và hai Short trên YouTube, hai Short trên TikTok, theo lịch đã chốt; đưa vào danh sách phát của series.
   - **Cập nhật cả hai tab trong cùng lượt.** Ngay sau khi ghi một YouTube Short vào Kho, mở tab TikTok của đúng mã S1/S2 và lưu chú thích riêng kèm hashtag, đường dẫn MP4 thực tế, ảnh bìa PNG và mốc khung bìa. Ghi lịch dự kiến nếu đã có. Chỉ ghi trạng thái đã hẹn, đã đăng hoặc URL TikTok khi đã xác minh trên TikTok. Mở lại tab TikTok, kiểm tra nút chép chú thích và đường dẫn tệp. Chỉ bàn giao lượt cập nhật Short khi đã kiểm tra cả hai tab.
   - **Kiểm tra mô tả từng YouTube Short.** Trước khi bấm Lưu, Xuất bản hoặc Lên lịch, kiểm tra ô Mô tả có 1–2 câu riêng cho clip, link MV, khai báo AI khi áp dụng và hashtag. Sau khi lưu, mở lại Chi tiết video trong Studio, đọc mô tả đã lưu và chép nguyên văn vào trường Mô tả Short (`shortVideos[].mota`) ở tab YouTube của Kho. Mở lại Kho để xác nhận khớp trước khi bàn giao.
8. **Đồng bộ (ChatGPT).** Ghi link, trạng thái, ngày phát hành, lịch đăng và lịch sử vào `data/kho-bai.json` và `data/ke-hoach.md`.

**Chỉ đánh dấu "Đã đăng YouTube" khi đã xác minh video trên YouTube** (Studio hoặc trang xem), và ghi cách xác minh vào `lichSu`.

## 4. Tránh ghi đè lẫn nhau

- Trước khi ghi một file, đọc lại bản mới nhất trên `main` (SHA hiện tại). Nếu SHA đã đổi so với lúc đọc thì đọc lại rồi mới sửa.
- ChatGPT và Claude không sửa cùng một file cùng lúc. Mỗi commit chỉ sửa đúng phần mình phụ trách và ghi rõ mã bài trong nội dung commit.
- Không sửa `lich.json` hay `chu-de.json` nếu chủ kênh chưa duyệt. Không thay hai file này bằng phiên bản cũ.
- Bài đã phát hành (ví dụ NPT-0001) được giữ nguyên lời, trạng thái, ngày phát hành và URL.

## 5. Shorts và TikTok (cập nhật 30/11/2026)

- **ChatGPT làm trọn Shorts:** chọn đoạn, dựng S1 và S2 cho mỗi MV (đúng 2 Short, không làm S3), soạn tiêu đề, mô tả, hashtag, tải lên và hẹn giờ trên YouTube, đăng lại trên TikTok, ghi toàn bộ `shortVideos` (gồm `linkYoutube`, `ngayDang`, `lichDang`, `tiktokLich`, `tiktokMota`, `tiktokHen`, `tiktokLink`).
- Khung dọc 1080×1920, 30–45 giây; S1 điệp khúc hoặc cao trào, S2 một hook khác. Tiêu đề `<Câu hook ngắn> | <Tên bài> #Shorts` (tối đa 100 ký tự).
- Nhịp đăng YouTube và TikTok: 2 clip/ngày, 12:00 và 19:30, không xếp 2 clip cùng bài trong một ngày (trừ khi chủ kênh chốt lịch khác).
- Khi ghi lại một bài, giữ nguyên các mục `shortVideos` cũ, không xoá, không rút gọn, không sắp xếp lại.
- Website: tab YouTube của bài có hai tab con **Video dài (MV)** và **Video ngắn (Shorts)**; tab **TikTok** riêng.

## 6. Kiểm tra sau khi đổi cấu hình

```bash
node --test tests/data.test.js     # có kiểm tra lịch và kho bài chỉ dùng series có trong chu-de.json
```

Nếu ChatGPT thêm series vào `lich.json` mà quên khai báo trong `chu-de.json`, bài kiểm thử sẽ báo đúng tuần bị lỗi.

## Bàn giao ảnh bìa S1 và S2 · 04/12/2026

- **Tí** dùng một thiết kế bìa cho mỗi Short. Đặt bìa ở đầu MP4 để chọn trên TikTok và xuất PNG 1080×1920 cùng thiết kế để tải riêng lên YouTube Studio. Bàn giao từng cặp MP4/PNG, mã Short, đường dẫn thật, mốc khung trong MP4, kết quả kiểm tra giây 0 và trạng thái duyệt của ông chủ. Chỉ xác nhận hoàn thành sản xuất khi đủ ảnh đã kiểm tra cho từng clip.
- **Tèo** giữ schema 2, kiểm tra tương thích kho cũ, hiển thị thiếu ảnh, xem trước và nút chép đường dẫn ở cả hai tab. Hạng mục Shorts trong lịch đếm riêng số clip đã đăng và số clip đã kiểm tra bìa.
- Khi có clip cũ thiếu bìa, ghi vào hồ sơ rà soát cùng lịch và link đã có. Mọi thay đổi trên nền tảng cần Ông chủ quyết định.

Chi tiết trong [quy trình sản xuất](QUY-TRINH-LAM-VIEC.md) và [cách ghi metadata](DONG-BO-GITHUB.md).

## Cách xưng hô

Khi trao đổi với chủ dự án, ChatGPT/Codex tên là Tí, xưng “em” và gọi người dùng là “ông chủ”. Claude tên là Tèo.
