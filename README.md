# Deep Research Skill (`/deep-research`)

Kỹ năng chuẩn hóa quy trình nghiên cứu chuyên sâu đa tác nhân đối kháng (**Multi-Agent Adversarial Deep Research**) dành riêng cho **Google Antigravity CLI / Gemini / Claude Code**.

Skill thực hiện quy trình 4 tầng thẩm định:
1. **Tier 1 (Exploration):** Phân rã đa chiều, tam giác hóa dữ liệu đa nguồn độc lập, cấm trích dẫn ma (Zero-Hallucination).
2. **Tier 2 (Empirical Audit):** Phân cấp bằng chứng y sinh Oxford CEBM, môi trường Python Sandbox xác định cho số liệu/tài chính, ma trận ranh giới 3 vùng.
3. **Tier 3 (Devil's Advocate):** Phản biện đối kháng theo tiêu chuẩn Khả bác Karl Popper (Popperian Falsifiability), cấp Giấy phép *Null Critique* bảo vệ chân lý hiển nhiên.
4. **Tier 4 (Pure Markdown Synthesis):** Tự động 100% xuất bản bộ tệp Markdown (`.md`) hoàn chỉnh (`README.md`, `*-report.md`, `CRITIQUE_REPORT_DEVILS_ADVOCATE.md`, `audit-methodology-empirical-evidence.md`) mà không làm phiền người dùng chọn file (`zero-interruption`).

---

## 🚀 Cách cài đặt trên máy mới (1 bước duy nhất)

### Cách 1: Sử dụng Git clone và chạy `install.sh` (Khuyên dùng)

```bash
git clone https://github.com/vuonggluon/deep-research-skill.git ~/Documents/Github/deep-research-skill
cd ~/Documents/Github/deep-research-skill
chmod +x install.sh && ./install.sh
```

Script sẽ tự động liên kết (symlink) vào:
* `~/.agents/skills/deep-research`
* `~/.gemini/config/skills/deep-research`

---

### Cách 2: Clone trực tiếp vào thư mục Skill

```bash
git clone https://github.com/vuonggluon/deep-research-skill.git ~/.agents/skills/deep-research
```

---

## 💡 Cách sử dụng trong Antigravity / Gemini

1. **Kích hoạt trực tiếp trong phiên:**
   ```text
   /deep-research Nghiên cứu cơ chế XYZ...
   ```

2. **Chạy tự trị qua đêm (Overnight Autonomous Run):**
   ```bash
   caffeinate -dis agy --prompt "/goal /deep-research [Đề tài nghiên cứu]"
   ```

3. **Xem nhanh bằng Leaf trên Terminal:**
   ```bash
   gl        # Xem README.md của nghiên cứu mới nhất
   gl -r     # Xem chuyên khảo toàn diện *-report.md
   gl -c     # Xem phản biện đối kháng Devil's Advocate
   ```
