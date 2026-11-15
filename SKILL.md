---
name: deep-research
description: >-
  Conducts thorough, multi-agent academic, clinical, and technical deep research investigations with dialectical critique, empirical auditing, and comprehensive Markdown reports. Use whenever the user invokes /deep-research, asks for deep research, comprehensive multi-source investigation, literature reviews, or full-spectrum research dossiers.
---

# Deep Research Skill (`/deep-research`)

## Tổng quan (Overview)

Skill `/deep-research` chuẩn hóa quy trình nghiên cứu chuyên sâu đa tác nhân (Multi-Agent Orchestration & Adversarial Verification). Không chỉ dừng lại ở việc tìm kiếm thông tin thông thường hay tóm tắt web, quy trình này đối chiếu chéo đa nguồn, thẩm định phương pháp luận khoa học, phản biện khắc nghiệt (Devil's Advocate) và xuất bản phẩm chất lượng học thuật cao thuần định dạng Markdown (`.md`).

Mỗi chuyên đề nghiên cứu sau khi hoàn thành sẽ tạo một thư mục độc lập mang tên `<topic-slug>/`. **Toàn bộ output của kỹ năng chỉ bao gồm các tệp Markdown (`.md`)**. Quy trình diễn ra **hoàn toàn tự động và tự trị 100% (Zero-Interruption)**: Agent **tuyệt đối không hỏi người dùng (bỏ qua `ask_question`)** về việc lựa chọn file output, mà tự động khởi tạo đầy đủ bộ hồ sơ Markdown chuẩn mực phục vụ cho cả việc đọc ban ngày lẫn chạy tự trị qua đêm (`/goal`).

---

## 4 Tầng quy trình Deep Research (4-Tier Research Protocol)

```
                     ┌────────────────────────────────────────┐
                     │          ĐỀ TÀI / YÊU CẦU NGHIÊN CỨU   │
                     └───────────────────┬────────────────────┘
                                         │
        ┌────────────────────────────────┴────────────────────────────────┐
        ▼                                                                 ▼
┌──────────────────────────────┐                         ┌──────────────────────────────┐
│  TẦNG 1: EXPLORATION         │                         │  TẦNG 2: EMPIRICAL AUDIT     │
│  - Phân rã bài toán          │                         │  - Thẩm định phương pháp luận│
│  - Thu thập đa nguồn         │ ───────► Triangulate ──►│  - Cơ chế thần kinh/kỹ thuật │
│  - Parallel subagents        │                         │  - Chuẩn FDA/APA/NICE/Specs  │
│  - Triệt tiêu trích dẫn ma   │                         │  - Phân loại ranh giới       │
└──────────────────────────────┘                         └──────────────┬───────────────┘
                                                                        │
        ┌───────────────────────────────────────────────────────────────┘
        ▼
┌──────────────────────────────┐                         ┌──────────────────────────────┐
│  TẦNG 3: DEVIL'S ADVOCATE    │                         │  TẦNG 4: SYNTHESIS & OUTPUTS │
│  - Phản biện Popperian       │                         │  - Xuất bản tự động 100%     │
│  - Bóc tách ngụy biện lý luận│ ───────► Integrate ───► │    (Không hỏi ask_question)  │
│  - Rủi ro lâm sàng & đạo đức │                         │  - Output 100% tệp .md       │
│  - Phản biện định lượng      │                         │  - README.md & Dossiers      │
└──────────────────────────────┘                         └──────────────────────────────┘
```

---

### Tầng 1: Phân rã vấn đề, Thu thập đa nguồn & Sổ cái Bằng chứng Nguyên văn (Decomposition & Verbatim Evidence Ledger)

1. **Phân rã đa chiều:**
   - Chia chủ đề thành 3-5 nhánh chuyên biệt:
     - Lịch sử, bối cảnh và cơ sở lý thuyết ban đầu.
     - Cơ chế sinh học/vật lý/toán học hoặc kiến trúc kỹ thuật nền tảng.
     - Dữ liệu thực nghiệm lâm sàng, thử nghiệm ngẫu nhiên có đối chứng (RCT), benchmark hoặc báo cáo tài chính kiểm toán.
     - Khảo sát các giải pháp/công cụ đương đại và phân tích cạnh tranh.
2. **Kích hoạt Subagent nghiên cứu song song & Tam giác hóa:**
   - Tận dụng `research` subagent và công cụ tìm kiếm web (`search_web`, `read_url_content`).
   - Yêu cầu tối thiểu: Mọi luận điểm cốt lõi phải được **tam giác hóa (Triangulation)** từ ít nhất 2-3 nguồn độc lập có thẩm quyền (Sách chuyên khảo, Paper trên PubMed/IEEE/ACM/Nature/Science, tài liệu đặc tả chính thức RFC/W3C/Apple/Google, báo cáo kiểm toán Big 4).
3. **Quy tắc Bất biến về Trích dẫn (Zero Hallucination / Anti-Phantom Citation):**
   - **Tuyệt đối cấm** bịa đặt DOI, số báo, PMID, tên tác giả hay các chỉ số phần trăm không có nguồn kiểm chứng.
   - **Cơ chế Quote-Span Matching:** Mọi trích dẫn URL phải đi kèm một đoạn trích nguyên văn (`verbatim_quote`) từ kết quả của `read_url_content`. Cấm suy diễn trích dẫn từ trí nhớ tham số (Parametric memory).
   - Nếu dữ liệu chưa có sự đồng thuận khoa học, phải ghi rõ: *"Hiện chưa có thử nghiệm lâm sàng đối chứng quy mô lớn"* hoặc *"Bằng chứng sơ bộ ở mức quan sát (Observational)"*.

---

### Tầng 2: Thẩm định Phương pháp luận, Phân cấp Oxford & Thực chứng Số học (`audit-methodology-empirical-evidence.md`)

File xuất ra: `<topic-slug>/audit-methodology-empirical-evidence.md`

Nội dung bắt buộc bao gồm:
1. **Tổng quan thẩm định (Executive Audit Summary):** Tóm tắt các phát hiện thực chứng và ranh giới khoa học.
2. **Giải mã cơ chế sâu (Deep Mechanism Mapping):**
   - *Nếu là Y sinh/Tâm lý - Chuẩn Oxford CEBM bắt buộc:*
     - Phân định rõ 5 cấp độ bằng chứng: Level 1 (Meta-analysis Cochrane/Lancet), Level 2 (Human RCTs), Level 3 (Cohort/Case-Control), Level 4 (Case series/Expert consensus), Level 5 (In-vitro/Animal).
     - **RÀO CHẤN AN TOÀN TUYỆT ĐỐI:** Nghiên cứu Level 5 (In-vitro / Chuột) cấm tuyệt đối ngoại suy thành khuyến cáo liều dùng trên người; bắt buộc kèm cảnh báo: *"Chưa có thử nghiệm xác thực trên cơ thể người"*.
     - Bản đồ sinh học thần kinh (fMRI, trục HPA, dlPFC, vmPFC, DMN, chất dẫn truyền thần kinh).
   - *Nếu là Tài chính/Đầu tư - Deterministic Python Sandbox:*
     - Cấm LLM nhẩm số liệu; bắt buộc chạy script Python trong môi trường thực thi để tính toán dòng tiền, CAGR, lạm phát, thuế, phí và Kịch bản sụt giảm tối đa (Max Drawdown Stress-test).
   - *Nếu là Kỹ thuật/Công nghệ:* Sơ đồ luồng dữ liệu, độ phức tạp $O(n)$, phân tích giao thức (TCP, WebSockets, Memory footprint, Token consumption).
3. **Phân loại Ranh giới 3 Vùng (Tri-partite Demarcation Matrix):**
   - **Vùng 1 (Xác nhận thực chứng):** Được chứng minh bởi các cơ quan chuyên môn / thí nghiệm lặp lại độc lập.
   - **Vùng 2 (Ẩn dụ / Hiện tượng luận / Phỏng đoán hợp lý):** Có giá trị tham khảo/trực giác nhưng chưa chuẩn hóa thực nghiệm; bắt buộc kèm cảnh báo không chắc chắn.
   - **Vùng 3 (Vùng rủi ro / Chống chỉ định / Ngụy khoa học):** Các biến tướng độc hại, nguy cơ gây tái chấn thương tâm lý, sụp đổ tài chính hoặc lỗi kiến trúc.

---

### Tầng 3: Tường trình Phản biện Đối kháng Thực chứng (`CRITIQUE_REPORT_DEVILS_ADVOCATE.md`)

File xuất ra: `<topic-slug>/CRITIQUE_REPORT_DEVILS_ADVOCATE.md`

Được biên soạn dưới góc nhìn của **Grounded Devil's Advocate / Skeptic Critic Agent** nhằm triệt tiêu hiện tượng "Tự phản biện cũng sai / Bới lông tìm vết vô căn cứ":
1. **Kiểm tra Tiêu chuẩn Khả bác của Karl Popper (Popperian Falsifiability):**
   - Vạch trần cấu trúc luận lý vòng vo (Tautology / Circular reasoning).
   - Đặt câu hỏi: *"Điều kiện thực nghiệm nào có thể chứng minh lý thuyết này SAI?"* Nếu một lý thuyết luôn tự nhận mình đúng trong mọi trường hợp, nó vi phạm tiêu chuẩn khoa học.
2. **Quy tắc Phản biện Có Căn cứ Thực chứng (Objective Counter-Evidence Rule):**
   - Phản biện **không được phép** tự bịa ra rủi ro bằng logic chủ quan (Anti-Hyper-Correction). Muốn phản bác một luận điểm, bắt buộc phải dẫn ra nghiên cứu thực nghiệm đối lập hoặc chỉ ra lỗ hổng phương pháp luận cụ thể trong thiết kế nghiên cứu gốc.
   - Định lượng rủi ro tuyệt đối (Absolute Risk): Cấm dùng từ ngữ gây hoảng loạn vô cớ nếu tỷ lệ biến cố $< 5\%$.
3. **Giấy phép "Null Critique" Hợp lệ (Bảo vệ Sự thật Hiển nhiên):**
   - Nếu một luận điểm đã đạt ngưỡng thực chứng lâm sàng tối cao (Oxford Level 1) và không có bằng chứng khoa học đối lập đáng tin cậy, Devil's Advocate **bắt buộc phải công nhận** và tuyên bố: *"Null Critique Formally Confirmed - Không tìm thấy bằng chứng bác bỏ có giá trị thực nghiệm"*. Cấm tuyệt đối công kích rơm (Strawman) phá hủy sự thật đúng.
4. **Phân tích Rủi ro Nghịch lý & Tác dụng phụ (Iatrogenic Risks):**
   - Đánh giá rủi ro của việc báo động giả (False Alarms) khiến người bệnh ngưng thuốc thiết yếu hoặc nhà đầu tư bỏ lỡ cơ hội vì sợ hãi vô căn cứ.

---

### Tầng 4: Tổng hợp & Xuất bản Tự động Thuần Markdown (Autonomous Pure Markdown Synthesis)

1. **Quy tắc xuất bản tự trị (Zero-Interruption Autonomous Publishing):**
   - **Tuyệt đối không hỏi người dùng (KHÔNG dùng `ask_question`):** Agent tự động tiến hành tổng hợp và xuất bản trọn bộ hồ sơ nghiên cứu mà không dừng lại chờ người dùng chọn file. Toàn bộ tiến trình diễn ra tự động 100%, bảo toàn tính liền mạch cho cả phiên làm việc tương tác lẫn tác vụ chạy tự trị qua đêm (`/goal`, `sleep-research`).
   - **Chỉ xuất bản các tệp định dạng Markdown (`.md`):** Tuyệt đối **không** sinh file `.html` (không tạo dashboard HTML hay `index.html`). Mọi sơ đồ luồng, ma trận đối chiếu, bảng dữ liệu và công thức đều được định dạng bằng Markdown chuẩn mực:
     - Sơ đồ quy trình / luồng: Khối mã `mermaid` (Flowchart, Sequence, State diagram, v.v.).
     - Ma trận / bảng đối chiếu: GitHub Flavored Markdown (GFM) Tables.
     - Công thức toán học / vật lý: Cú pháp LaTeX math (`$...$` hoặc `$$...$$`).
     - Tương thích tối ưu với các công cụ xem TUI cao cấp trên Terminal như `leaf` hoặc `glow`.

2. **Cấu trúc bộ tệp Markdown tiêu chuẩn tự động xuất bản trong `<topic-slug>/`:**
   Mỗi đề tài khi hoàn thành sẽ tự động tạo đầy đủ bộ tệp Markdown:
   - **`README.md` (Bắt buộc):** Bản tóm tắt điều hành (Executive Summary), ma trận đối trọng, các phát hiện then chốt và giao thức hành động từng bước (Actionable Protocol).
   - **`<topic-slug>-report.md` (Bắt buộc):** Chuyên khảo nghiên cứu toàn diện (Full Dossier) chi tiết hóa mọi luận điểm, cơ chế sinh học/kỹ thuật/tài chính, bằng chứng nguyên văn và dữ liệu phân rã.
   - **`CRITIQUE_REPORT_DEVILS_ADVOCATE.md`:** Tường trình phản biện khắc nghiệt Devil's Advocate (Tiêu chuẩn Karl Popper Falsifiability, bóc tách ngụy biện, rủi ro Iatrogenic, Null Critique).
   - **`audit-methodology-empirical-evidence.md`:** Thẩm định phương pháp luận, phân cấp bằng chứng y sinh Oxford CEBM, Python Sandbox xác định & ma trận ranh giới 3 vùng.

3. **Chuẩn hóa Khung lệnh Xem nhanh bằng Leaf trong câu trả lời kết luận:**
   Ở cuối câu trả lời tổng kết khi hoàn thành nghiên cứu, Agent **BẮT BUỘC** phải xuất ra một khung lệnh bash (Code Block) sẵn sàng để người dùng xem nhanh qua Leaf trên Terminal (với giao diện TUI hiện đại, mục lục TOC tương tác, Unicode Math Art và hỗ trợ chế độ Watch):

   ```bash
   # Cách 1: Dùng lệnh tắt gl / lf (Leaf Last Research):
   gl         # Mở xem README.md của đề tài mới nhất bằng Leaf (mặc định)
   gl -r      # Mở xem chuyên khảo toàn diện *-report.md
   gl -c      # Mở xem phản biện đối kháng Devil's Advocate
   gl -a      # Mở xem thẩm định phương pháp luận & thực chứng

   # Cách 2: Lệnh trực tiếp qua đường dẫn tệp bằng Leaf:
   leaf <topic-slug>/README.md                      # Mở xem README.md với giao diện TUI + TOC
   leaf <topic-slug>/<topic-slug>-report.md          # Mở xem chuyên khảo toàn diện
   leaf -w <topic-slug>/README.md                   # Chế độ Watch (tự động cập nhật khi file thay đổi)
   ```

---

## Cập nhật Mục lục Kho Lưu trữ (`deep-research/README.md`)

Sau khi hoàn thành nghiên cứu một đề tài mới:
1. Xác định số thứ tự tiếp theo (Ví dụ: `46. **tên-chủ-đề**: Tóm tắt 1 câu cốt lõi`).
2. Cập nhật con số tổng tại tiêu đề danh mục: `## Danh mục nghiên cứu (46 chủ đề)`.
3. Kiểm tra tính toàn vẹn của liên kết tệp (liên kết chính trỏ vào `<topic-slug>/README.md`).
4. Tạo Git commit rõ ràng theo định dạng Conventional Commits:
   `feat(research): add deep research on <topic name>`

---

## Cấu trúc Tệp cho mỗi Đề tài

```text
<topic-slug>/
├── README.md                                  # [BẮT BUỘC] Executive summary, ma trận & protocol hành động
├── <topic-slug>-report.md                     # [BẮT BUỘC] Chuyên khảo nghiên cứu toàn diện
├── CRITIQUE_REPORT_DEVILS_ADVOCATE.md         # Bản phản biện đối kháng Devil's Advocate (Karl Popper)
└── audit-methodology-empirical-evidence.md     # Thẩm định khoa học thực chứng & thần kinh học/kỹ thuật
```
