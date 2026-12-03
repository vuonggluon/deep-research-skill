---
name: deep-research
description: "Use when running multi-agent deep research investigations with MANDATORY live web exploration (/browser, safari-browser, search_web, dr-ledger.py) to fetch the latest internet data BEFORE generating any reports, followed by empirical audit, Popperian critique, and automated Markdown publishing. Supports adaptive routing across Lean Single-Track, Subagents/Workflow, and Native /swarm."
metadata:
  author: "vuonggluon"
  tags:
    - research
    - multi-agent
    - swarm
    - audit
    - synthesis
    - feynman-glue
    - browser-mandatory
---

# Deep Research Skill (`/deep-research`)

## Purpose

Chuẩn hóa quy trình nghiên cứu chuyên sâu kết hợp **Feynman Glue Architect**, **Cổng Khóa Duyệt Web Thời Gian Thực Bắt Buộc** (triệt tiêu 100% trí nhớ cũ), **Định tuyến Đa tác nhân Thích ứng** (`Lean` / `Subagents & run_workflow` / `Native /swarm`), **Sổ cái Bằng chứng Nguyên văn** (`dr-ledger.py`), **Python Deterministic Sandbox**, **Phản biện Đối kháng Karl Popper** (kèm *Null Critique*), và **Xuất bản Tự trị Thuần Markdown**.

> [!IMPORTANT]
> **ĐIỀU KIỆN TIÊN QUYẾT BẤT BIẾN:** BẮT BUỘC thu thập dữ liệu mới nhất từ internet thời gian thực **TRƯỚC KHI** viết bất kỳ tệp báo cáo nào (`README.md`, `*-report.md`, `CRITIQUE_REPORT_DEVILS_ADVOCATE.md`, `audit-methodology-empirical-evidence.md`). Cấm tuyệt đối làm báo cáo "chay" từ bộ nhớ tiền huấn luyện.

---

## Định tuyến Độ phức tạp (3-Mode Adaptive Orchestration)

Không ép mọi đề tài vào một khuôn mẫu nặng nề. Ngay khi nhận `$TOPIC`, xác định mốc thời gian thực (`The current local time is: YYYY-MM-DD...`) và chọn đúng **1 trong 3 chế độ** (căn cứ thực chứng từ Hồ sơ `#49`):

```
                              ĐỀ TÀI NGHIÊN CỨU ($TOPIC)
                                          │
                                          ▼
                   ┌──────────────────────────────────────────────┐
                   │ BƯỚC 0: ĐỊNH TUYẾN CHẾ ĐỘ & MỎ NEO THỜI GIAN │
                   └──────────────────────┬───────────────────────┘
                                          │
          ┌───────────────────────────────┼───────────────────────────────┐
          ▼                               ▼                               ▼
┌───────────────────┐          ┌─────────────────────┐         ┌─────────────────────┐
│ MODE A: LEAN      │          │ MODE B: SUBAGENTS   │         │ MODE C: NATIVE      │
│ (Single-Track)    │          │ / run_workflow      │         │ /swarm TEAM         │
├───────────────────┤          ├─────────────────────┤         ├─────────────────────┤
│ • Đề tài hẹp 1    │          │ • 2-4 vectors rõ    │         │ • >= 3 vectors rộng │
│   miền, 1-2 biến  │          │ • Chạy đêm /goal    │         │ • Nguồn xung đột,   │
│ • Tối thiểu chi   │          │   (headless CLI)    │         │   rủi ro y tế /     │
│   phí & độ trễ    │          │ • Hit cache 85-95%  │         │   tài chính / KTS   │
└─────────┬─────────┘          └──────────┬──────────┘         └──────────┬──────────┘
          │                               │                               │
          └───────────────────────────────┼───────────────────────────────┘
                                          ▼
                   ┌──────────────────────────────────────────────┐
                   │ CỔNG THU THẬP INTERNET & KIỂM ĐỊNH CƠ HỌC    │
                   │ (Live Web >=3 search + >=2 URL + dr-ledger)  │
                   └──────────────────────┬───────────────────────┘
                                          ▼
                   ┌──────────────────────────────────────────────┐
                   │ TẦNG 2-4: AUDIT ➔ POPPER CRITIQUE ➔ PUBLISH  │
                   │ (--verify-audit + --check-topic ➔ --add)     │
                   └──────────────────────────────────────────────┘
```

### Bảng chọn Chế độ Thực thi
* **Mode A — Lean Single-Track**: Dùng cho câu hỏi hẹp, 1 miền kiến thức, 1–2 biến số. Tự chạy `search_web` + `dr-ledger.py` + Python Sandbox + viết 4 tệp chuẩn, tránh *Over-Orchestration*.
* **Mode B — Clean-Room Subagents / `run_workflow`** ([references/subagent-workflow-playbook.md](./references/subagent-workflow-playbook.md)): Dùng cho bài toán 2–4 vector vừa phải, môi trường chạy đêm không tương tác (`scripts/overnight-serendipity.sh` / `agy -p`), hoặc khi cần tối ưu Prompt Cache & kiểm soát chặt quota. Dùng `invoke_subagent` với các agent chuyên biệt trong `.agents/agents/` (`dr-explorer`, `dr-auditor`, `dr-skeptic`, `safari-browser`) hoặc `run_workflow` `parallel()`.
* **Mode C — Native `/swarm`** ([references/swarm-orchestration.md](./references/swarm-orchestration.md)): Khi người dùng gọi `/swarm` kèm `/deep-research`, **HOẶC** trong phiên tương tác với đề tài rộng/liên ngành ($\ge 3$ vectors độc lập), bằng chứng đối lập cần kiểm tra chéo ngang hàng (`@skeptic <-> @synthesizer`), hoặc đề tài nặng cần Live Board UI & đổi model khi hết quota:
  * **Lệnh thực thi tường minh:** Chủ động gọi công cụ `swarm` (`title` → `channel` nếu $\ge 5$ worker → `add` các worker với **quyền sở hữu file tách biệt 1-1**).
  * **Đội hình chuẩn:** `vec-1..k` (khai thác web song song, chỉ đọc), `auditor` (sở hữu `audit-methodology-empirical-evidence.md`), `skeptic` (sở hữu `CRITIQUE_REPORT_DEVILS_ADVOCATE.md` & đóng vai Verifier kiểm tra chéo), `synthesizer` (sở hữu `<topic-slug>-report.md`, `<topic-slug>/README.md` và chạy `dr-sync-index.py`), cộng thêm `narrator`/`monitor` chỉ khi có trong danh sách skill của phiên.
  * **Rào chắn Swarm (#49):** Cấm nhắn xã giao, dẫn chiếu mọi kết quả bằng `#seq`, giới hạn tối đa **2 vòng** tranh luận ngang hàng trước khi leo thang Coordinator, và mọi phản bác đều phải qua trọng tài xác định (`dr-ledger.py` hoặc Python Sandbox).

---

## Bộ công cụ & Tương thích Đa nền tảng (Platform-Adaptive Acquisition)

| Nhu cầu | Công cụ ưu tiên (Tùy môi trường sẵn có) | Ghi chú thực thi |
|---|---|---|
| **Duyệt web sống (Live Web)** | `safari-browser` subagent (macOS CLI), `browser` subagent (`/browser`), hoặc `search_web` | Tối thiểu **3 lượt `search_web` đa chiều** bám sát ngày hiện tại. Nếu mở tab trình duyệt (`safari` MCP / `/browser`), **bắt buộc đóng toàn bộ các tab nghiên cứu đã mở** (`list_tabs` → `close_tab`) trước khi kết thúc phiên. |
| **Đọc sạch URL & arXiv** | `./scripts/dr-ledger.py --fetch <url> --max-chars 15000` (hoặc `--full`), EuropePMC/PubMed API, arXiv Atom XML | Tự động qua `r.jina.ai` & fallback lọc HTML sạch bằng stdlib. |
| **Xác thực trích dẫn** | `./scripts/dr-ledger.py --verify <url> "<quote>"` & `--verify-audit <audit.md>` | Khớp nguyên văn + chuẩn hóa Unicode/JSON; phát hiện URL 404. |
| **Tính toán xác định** | `python3 -c "..."` (chỉ stdlib: `math`, `statistics`, `datetime`, `json`) | Cấm LLM tự nhẩm số liệu phức tạp. |
| **Kiểm toán & Đồng bộ** | `./scripts/dr-sync-index.py --check-topic <slug>` & `--add <slug> "<1 câu>"` | Tự chặn sơ đồ lỗi, link hỏng, thiếu file, trùng mục lục. |

---

## 4 Tầng Quy trình Chi tiết (4-Tier Deep Research Protocol)

### Tầng 1: Cổng Khóa Internet Thời gian Thực & Vòng Lặp Khoảng Trống
1. **Dynamic Temporal Anchor (Bắt buộc)**: Căn chỉnh chính xác theo ngày thực tế của phiên (`YYYY-MM-DD` từ metadata hệ thống). Tuyệt đối không hardcode năm cũ.
2. **Lifecycle & Deprecation Check**: Tra cứu xem sản phẩm, phần cứng, mô hình AI, thư viện hoặc nghiên cứu liên quan đã **sunset / deprecated / superseded / retracted** tính đến ngày hiện tại chưa. Cấm lấy thực thể đã khai tử làm chuẩn hiện tại (chỉ dùng làm mốc so sánh lịch sử nếu cần).
3. **Ngưỡng thu thập tối thiểu trước khi viết báo cáo**:
   - Hoàn thành tối thiểu **3 lượt `search_web` đa chiều** (rút gọn 2–5 từ khóa tiếng Anh nếu query dài bị cắt).
   - Đọc sâu và trích xuất nguyên văn từ tối thiểu **2 URL đích** (`safari-browser`/`/browser` hoặc `./scripts/dr-ledger.py --fetch <url>`).
4. **Phân rã & Knowledge Gaps Loop**:
   - Chia chủ đề thành 3–5 vector độc lập (Lý thuyết/Lịch sử, Cơ chế sâu, Thực nghiệm/Benchmark/RCT, Đối chiếu & Phản chứng).
   - Sau đợt 1, rà soát điểm mù hoặc số liệu xung đột giữa các nguồn và chạy đợt truy vấn tầng 2 tập trung lấp khoảng trống trước khi chuyển Tầng 2.

---

### Tầng 2: Sổ cái Bằng chứng & Thẩm định (`audit-methodology-empirical-evidence.md`)
Mẫu chuẩn: [references/empirical-audit-template.md](./references/empirical-audit-template.md)
1. **Anti-Phantom Citation & Explicit URLs**:
   - Cấm tuyệt đối bịa DOI, PMID, tác giả hoặc con số.
   - Mọi khẳng định trọng yếu trong bảng Verbatim Evidence Ledger **phải đi kèm URL nguồn `https://...` tường minh** và trích đoạn nguyên văn (`verbatim_quote`) kiểm chứng được qua `dr-ledger.py`.
2. **Deterministic Python Sandbox**: Mọi phép tính CAGR, lãi kép, Max Drawdown, $t_{1/2}$ dược động học, HRR, mật độ điểm ảnh, bước chân hay kiểm tra bất thường đơn vị đo đều phải chạy qua `python3`.
3. **Phân cấp Oxford CEBM (Level 1–5) & Rào chắn In-vitro**:
   - Level 1 (Systematic Review/Meta-analysis) → Level 2 (RCT) → Level 3 (Cohort/Case-Control) → Level 4 (Case Series/Expert Opinion) → Level 5 (In-vitro/Animal).
   - **CẤM TUYỆT ĐỐI** ngoại suy Level 5 thành liều dùng hoặc phác đồ cho người; bắt buộc gắn cảnh báo *"Chưa có thử nghiệm xác thực trên cơ thể người"*.
4. **Ma trận Ranh giới 3 Vùng**: Vùng 1 (Xác nhận thực chứng) · Vùng 2 (Phỏng đoán hợp lý / Khoảng bất định) · Vùng 3 (Rủi ro / Ngụy khoa học / Chống chỉ định).

---

### Tầng 3: Phản biện Đối kháng Có Căn cứ (`CRITIQUE_REPORT_DEVILS_ADVOCATE.md`)
Mẫu chuẩn: [references/devil-advocate-template.md](./references/devil-advocate-template.md)
1. **Popperian Falsifiability**: Chỉ rõ điều kiện thực nghiệm cụ thể có thể bác bỏ từng luận điểm chính; vạch trần tautology/luận lý vòng vo.
2. **Objective Counter-Evidence Rule (Anti-Hyper-Correction)**: Không được bịa rủi ro bằng suy diễn suông. Mọi đòn phản biện phải dựa trên nguồn đối lập đã fetch thực tế, phép tính Python Sandbox bắt lỗi đơn vị/mẫu số, hoặc lỗ hổng phương pháp luận cụ thể (tuổi mẫu, narrative review vs meta-analysis, surrogate vs hard outcome). Định lượng **Absolute Risk** (tránh gây hoảng loạn khi biến cố $< 5\%$).
3. **Giấy phép "Null Critique"**: Khi luận điểm đạt ngưỡng chứng cứ vững chắc (Oxford Level 1 hoặc định luật vật lý/toán học đã xác chứng) và không có bằng chứng đối lập đáng tin cậy, bắt buộc tuyên bố **`Null Critique Formally Confirmed`**.
4. **Iatrogenic Risks**: Phân tích tác dụng phụ của chính giải pháp hoặc của báo động giả (ví dụ: phá vỡ Deep Work, quá tải nhận thức/stress, bỏ dở phác đồ chuẩn).

---

### Tầng 4: Xuất bản Thuần Markdown & Cổng Kiểm định Tự động

1. **Zero-Interruption Autonomous Publishing**:
   - **Tuyệt đối không dùng `ask_question`**: Chạy trọn vẹn tự trị 100% (tương thích cả phiên tương tác lẫn `/goal` qua đêm).
   - **Chỉ xuất bản tệp `.md`**: Cấm tạo `.html` dashboard trong `<topic-slug>/`.
   - **4 tệp bắt buộc trong `<topic-slug>/`**:
     - `README.md`: Executive summary, ma trận đối chiếu, giao thức hành động.
     - `<topic-slug>-report.md`: Chuyên khảo toàn diện.
     - `CRITIQUE_REPORT_DEVILS_ADVOCATE.md`: Phản biện Popperian & Null Critique.
     - `audit-methodology-empirical-evidence.md`: Verbatim Ledger, Oxford CEBM, Python Sandbox, Ma trận 3 vùng.

2. **Quy chuẩn Mermaid Thân thiện Terminal (Bắt buộc)**:
   - Chỉ dùng `flowchart TD` (cấm tuyệt đối `flowchart LR`, `graph LR`, `quadrantChart`, `xychart-beta`, `pie`, `gitGraph`, `mindmap`, `timeline`).
   - Không rẽ nhánh ngang > 2 nút con (`A --> B & C & D`); giữ mỗi dòng nhãn nút $\le 35$ ký tự (dùng `<br/>`) và nhãn mũi tên $\le 20$ ký tự. Ma trận 2x2 hoặc phân bổ tỷ trọng dùng bảng GFM hoặc hộp ASCII.

3. **Cổng Kiểm định Tiền Xuất bản (Chạy BẮT BUỘC trước khi báo cáo user)**:
   ```bash
   # 1. Xác thực cơ học bảng trích dẫn nguyên văn (URL + verbatim quotes)
   ./scripts/dr-ledger.py --verify-audit <topic-slug>/audit-methodology-empirical-evidence.md

   # 2. Kiểm toán cấu trúc 4 file, sơ đồ Terminal, link nội bộ & chống HTML/Leaf rác
   ./scripts/dr-sync-index.py --check-topic <topic-slug>

   # 3. Đồng bộ tự động vào README.md gốc (tự chống trùng lặp & tự chạy check-topic)
   ./scripts/dr-sync-index.py --add <topic-slug> "<Tóm tắt 1 câu cốt lõi>"
   ```

4. **Dọn dẹp Tab Trình duyệt (Browser Tab Hygiene — Bắt buộc nếu có mở Safari/Browser)**:
   - Ngay khi hoàn tất thu thập/xác thực nguồn web (hoặc trước khi xuất báo cáo cuối cùng), gọi `list_tabs` trên MCP trình duyệt đang dùng (`safari` / `/browser`) và gọi `close_tab` để **đóng sạch toàn bộ các tab đã mở trong quá trình nghiên cứu** (không để người dùng phải tự đóng hàng loạt tab PubMed/tài liệu sau khi phiên kết thúc).
   - Nếu là subagent (`dr-explorer`, `safari-browser`), phải tự đóng các tab mình đã mở trước khi trả Evidence Packet; Coordinator/Main Agent kiểm tra lại lần cuối qua `list_tabs` trước khi trả lời user.

5. **Chuẩn Phản hồi Kết thúc**:
   - **BỎ HOÀN TOÀN** khung lệnh `Leaf` (`gl ...`) ở cuối file `README.md` đề tài và ở cuối câu trả lời.
   - Báo cáo trực diện: Tên đề tài, số thứ tự danh mục, tóm tắt 1 câu cốt lõi, bảng phát hiện/số liệu đã kiểm chứng, trạng thái kiểm toán (`dr-ledger.py` & `dr-sync-index.py`), và 4 liên kết `file://` clickable.
