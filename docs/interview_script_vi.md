# Interview Script VI

## Cách Dùng File Này

Đừng học thuộc nguyên văn. Hãy dùng nó như khung nói. Mỗi câu trả lời chỉ cần giữ đúng ý chính, rồi nói theo giọng tự nhiên của bạn.

## Khung 5 Ý Để Kể Dự Án

Khi giới thiệu project, chỉ cần nhớ 5 ý này:

1. Đây là dashboard về `đơn hàng + thanh toán + affiliate + khu vực`.
2. Mục tiêu là không chỉ nhìn số đơn, mà nhìn đơn có thực sự chuyển thành doanh thu không.
3. Mình dùng `Power BI`, `Excel`, và tư duy `SQL` để kiểm tra số liệu.
4. Insight chính là `MoMo tốt hơn COD`, `TikTok Affiliate nhiều đơn nhưng chất lượng thấp hơn`, `HCM doanh thu cao nhưng hủy đơn cũng cao`.
5. Nếu làm tiếp, mình sẽ thêm retention, net revenue, và drill-down theo channel/region.

## Bản Nói Rất Tự Nhiên Trong 20-30 Giây

Project này là một dashboard về order và payment trong e-commerce. Mình làm bằng Power BI để theo dõi doanh thu, số đơn, tỷ lệ thanh toán thành công, nguồn affiliate và khu vực bán hàng. Điểm mình muốn thể hiện không chỉ là làm dashboard đẹp, mà là dùng dữ liệu để nhìn ra kênh nào mang lại doanh thu thật, kênh nào nhiều đơn nhưng chất lượng chưa tốt.

## Bản Nói 45-60 Giây

Đây là project `E-commerce Order & Payment Dashboard` mình làm bằng Power BI, Excel và có dùng logic SQL để kiểm tra KPI. Mình dùng dataset ở mức order-level gồm `3,200` đơn để theo dõi 6 KPI chính như doanh thu, số đơn, số thanh toán thành công, payment success rate, AOV và total customers.

Điểm mình tập trung là góc business hơn là chỉ visualization. Ví dụ mình muốn trả lời câu hỏi là cùng là có đơn hàng, nhưng phương thức thanh toán nào convert tốt hơn, nguồn affiliate nào mang lại volume nhưng chất lượng thấp hơn, và khu vực nào doanh thu cao nhưng áp lực hủy đơn cũng cao. Từ dashboard này mình rút ra được một số insight khá rõ như `MoMo` tốt hơn `COD`, `TikTok Affiliate` nhiều đơn nhưng payment success thấp hơn, và `Ho Chi Minh City` là khu vực doanh thu cao nhất nhưng cũng có nhiều đơn hủy nhất.

## Bản Nói 90 Giây Tự Nhiên

Project này của mình tên là `E-commerce Order & Payment Dashboard`. Lý do mình chọn đề tài này là vì nó gần với bài toán business thật trong e-commerce, đặc biệt là phần thanh toán và affiliate, chứ không chỉ là dashboard doanh thu cơ bản.

Mình dùng một dataset order-level khoảng `3,200` đơn, có các trường như ngày đặt hàng, khách hàng, khu vực, sản phẩm, doanh thu, phương thức thanh toán, trạng thái thanh toán, trạng thái đơn và nguồn affiliate. Sau đó mình dựng dashboard trong Power BI với 6 KPI chính: `Total Revenue`, `Total Orders`, `Successful Payments`, `Payment Success Rate`, `Average Order Value` và `Total Customers`.

Cái mình thấy quan trọng là định nghĩa KPI cho đúng. Ví dụ doanh thu mình không chỉ cộng toàn bộ đơn, mà ưu tiên nhìn vào phần doanh thu từ các đơn thanh toán thành công. Sau đó mình dùng chart để tách theo tháng, theo payment method, theo payment status, top sản phẩm và theo khu vực.

Insight nổi bật nhất là `MoMo` có payment success rate `87.95%`, cao hơn khá nhiều so với `COD` chỉ `68.42%`. Ngoài ra `TikTok Affiliate` mang về `659` đơn nhưng payment success rate chỉ `70.71%` và cancel rate tới `18.21%`, nên nếu chỉ nhìn số đơn thì sẽ dễ đánh giá sai chất lượng kênh. Mình cũng thấy `Ho Chi Minh City` có doanh thu thực cao nhất nhưng đồng thời là nơi có số đơn hủy nhiều nhất, nên đây sẽ là khu vực cần xem lại vận hành trước.

Nếu phát triển tiếp, mình sẽ thêm phân tích retention, repeat customers, net revenue sau khi loại cả return, và drill-down sâu hơn theo kênh hoặc khu vực.

## Nếu Họ Hỏi “Vì Sao Em Chọn Project Này?”

Em chọn project này vì nó sát với business hơn các dashboard bán hàng thông thường. Em thấy trong e-commerce, chỉ nhìn số đơn hay doanh thu là chưa đủ, vì còn câu chuyện thanh toán thành công hay không, đơn có bị hủy không, nguồn traffic nào mang lại đơn nhưng chất lượng thấp. Project này cho em cơ hội thể hiện cả góc dashboard, phân tích dữ liệu và tư duy vận hành.

## Nếu Họ Hỏi “Project Này Giải Quyết Bài Toán Gì?”

Nó giúp trả lời một câu hỏi khá thực tế là: trong số những đơn phát sinh, cái nào thực sự chuyển thành doanh thu và phần thất thoát đang nằm ở đâu. Cụ thể là em dùng nó để nhìn payment success theo từng phương thức, chất lượng đơn theo từng affiliate source, và áp lực hủy đơn theo từng khu vực.

## Nếu Họ Hỏi “Em Dùng SQL Ở Đây Để Làm Gì?”

Em dùng SQL theo hai mục đích. Một là để validate KPI, ví dụ kiểm tra tổng doanh thu, payment success rate, top sản phẩm, revenue theo tháng có khớp với dashboard không. Hai là để đi sâu hơn vào phân tích, như so sánh prepaid với COD, làm scorecard cho affiliate source, hoặc xem cancellation rate theo region. Nói cách khác, Power BI là phần report, còn SQL giúp em kiểm tra logic và đào sâu insight.

## Nếu Họ Hỏi “Dataset Này Là Dữ Liệu Thật Hay Giả Lập?”

Dataset này là dữ liệu giả lập, nhưng em không tạo ngẫu nhiên hoàn toàn. Em chủ động thiết kế nó theo logic business, ví dụ `MoMo` và chuyển khoản có success rate cao hơn `COD`, một số affiliate source có volume tốt nhưng cancel cao hơn, và một số khu vực có doanh thu lớn đi kèm áp lực vận hành. Em làm vậy để dashboard vẫn phản ánh được tình huống phân tích gần với thực tế.

## Nếu Họ Hỏi “Insight Nào Em Thấy Đáng Nói Nhất?”

Em thấy có 3 insight khá mạnh.

Một là thanh toán trả trước hiệu quả hơn COD khá rõ. `MoMo` gần `88%`, còn `COD` chỉ khoảng `68%`, nên nếu doanh nghiệp muốn tăng revenue realization thì nên đẩy prepaid nhiều hơn.

Hai là `TikTok Affiliate` nhìn bề ngoài khá tốt vì mang nhiều đơn, nhưng đi sâu thì payment success thấp và cancel rate cao. Tức là nếu chỉ nhìn volume thì sẽ dễ kết luận sai.

Ba là `Ho Chi Minh City` là khu vực quan trọng nhất về doanh thu nhưng đồng thời cũng là điểm cần ưu tiên vận hành, vì số đơn hủy ở đó cao nhất.

## Nếu Họ Hỏi “Khó Nhất Khi Làm Là Gì?”

Phần khó nhất là định nghĩa metric. Ví dụ cùng là revenue nhưng revenue tính trên toàn bộ đơn, revenue của đơn thanh toán thành công, hay net revenue sau khi loại return sẽ cho ra ba góc nhìn khác nhau. Em phải chọn định nghĩa phù hợp với mục tiêu dashboard, và cũng chuẩn bị sẵn cách giải thích nếu business muốn đổi definition.

## Nếu Họ Hỏi “Nếu Làm Thêm Thì Em Làm Gì?”

Nếu làm thêm, em sẽ phát triển theo 3 hướng.

Một là thêm `gross revenue`, `realized revenue`, và `net revenue` để tách rõ các lớp doanh thu.

Hai là thêm retention, repeat customer rate và cohort cơ bản để nhìn chất lượng khách hàng lâu dài.

Ba là thêm drill-through theo `affiliate source` và `region` để người dùng business có thể tự đào sâu nguyên nhân.

## Nếu Họ Hỏi “Project Này Cho Thấy Em Phù Hợp Với Vị Trí Nào?”

Nếu là BI hoặc Dashboard role, em nghĩ project này thể hiện khá rõ phần KPI design, data storytelling và dashboard building.

Nếu là Data Analyst role, điểm mạnh là em không chỉ dừng ở chart mà còn phân tích channel quality, payment conversion, region risk và đưa ra recommendation.

Nếu là Operations Analyst role, project này cũng hợp vì nó chạm đến payment success, cancellation và vận hành theo khu vực.

## Câu Trả Lời Tự Nhiên Cho “Hãy Kể Về Một Project Em Tự Hào”

Một project em khá thích là `E-commerce Order & Payment Dashboard`. Em chọn đề tài này vì nó khá gần với bài toán business thực tế trong e-commerce, đặc biệt là phần thanh toán và chất lượng nguồn đơn.

Em làm dashboard bằng Power BI trên bộ dữ liệu khoảng `3,200` đơn hàng. Em không chỉ theo dõi doanh thu và số đơn, mà còn nhìn vào tỷ lệ thanh toán thành công, hiệu quả của từng payment method, affiliate source và khu vực bán hàng.

Điều em thấy hay ở project này là nếu chỉ nhìn top-line thì sẽ hơi đánh lừa. Ví dụ có những kênh mang lại nhiều đơn nhưng payment success thấp và hủy đơn cao. Hoặc có khu vực doanh thu rất mạnh nhưng đồng thời cũng tạo ra nhiều vấn đề vận hành. Từ đó dashboard không chỉ trả lời câu hỏi “bán được bao nhiêu”, mà còn trả lời “bán như vậy có chất lượng không”.

Project này giúp em luyện được cả phần KPI definition, dashboard design, SQL validation và business thinking.

## Bản Nói Rất Đời Thường, Ít Formal Hơn

Nếu nói ngắn gọn thì đây là project em làm để nhìn xem đơn hàng trong e-commerce có thật sự biến thành doanh thu không, hay là chỉ đẹp ở phần số lượng đơn. Em tách ra theo payment method, affiliate source và region thì thấy luôn chỗ nào đang ổn, chỗ nào đang bị rò rỉ. Em nghĩ điểm mạnh của project này là nó không chỉ dừng ở việc vẽ chart, mà có thể dẫn tới action khá cụ thể.

## Mẹo Nói Tự Nhiên

- Đừng cố nhớ từng câu. Chỉ nhớ `mục tiêu`, `cách làm`, `3 insight`, `hướng phát triển`.
- Khi nói insight, nhớ gắn với hành động business.
- Nếu bí, quay về câu này: `Em không chỉ muốn nhìn số đơn, em muốn nhìn đơn nào thực sự chuyển thành doanh thu.`
- Nếu interviewer hỏi sâu, dùng thêm các số này:
  - Repeat customers: `848`
  - Repeat customer rate: `48.46%`
  - Revenue hiện tại trên dashboard: `1,636,850,000 VND`
  - Net revenue nếu loại cả return: `1,552,990,000 VND`
