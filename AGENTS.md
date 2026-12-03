# AGENTS.md — 面向 AI 助手（含豆包）的仓库说明

本仓库是一个**豆包（Doubao）Skill**：`psychology-foundation-tutor`，即《心理学基础（第2版）》普通心理学课程助教。

## 1. 如果你是来「部署/安装」这个 Skill

请按以下步骤完成本地部署：

1. **定位 Skill 目录**：仓库内 `psychology-foundation-tutor/` 文件夹（含 `SKILL.md` 与 `references/` 子目录）就是要安装的 Skill。
2. **复制到技能目录**：
   - 优先安装到 `~/.doubao/skills/psychology-foundation-tutor/`；
   - 若该目录约定不存在，则放到用户当前工作目录下的 `skills/psychology-foundation-tutor/`，并明确告知最终绝对路径。
3. **脚本化安装（可选）**：Windows/PowerShell 下可运行仓库根目录的 `install.ps1`。
4. **验证部署**：列出 `SKILL.md` 及 `references/` 下的 6 个 md 文件；读取 `SKILL.md` 的 YAML frontmatter，输出其中的 `name` 与 `description`，即视为部署完成。
5. **报告结果**：向用户说明最终安装路径、文件清单，并确认已可开始服务。

## 2. 如果你是来「使用」这个 Skill 回答问题

- 先读 `psychology-foundation-tutor/SKILL.md`，遵循其中的角色定位与回答规范。
- 按需读取 `references/` 下对应文件：
  - `chapter_overview.md` — 定位章节与知识点
  - `key_concepts.md` — 概念定义与易混辨析
  - `theories.md` — 理论、代表人物、经典实验
  - `study_methods.md` — 复习/记忆/学习方法
  - `page_index.md` — 教材页码索引（回答「第几页」时优先查它）
  - `full_text.md` — 教材全文 OCR（按【第N页】分页；回答「第X页讲了什么」时按页检索，勿全文载入）
- 教材完整原文（含页码与全部案例）在用户本地文件 `心理学基础（第2版）_全文OCR.md`；如需逐字引用或查页码，提示用户查阅该文件，**不要凭空编造引文或页码**。

## 3. 边界

- 本 Skill 是课程学习助手，不提供心理诊断、治疗或处方建议；涉及心理健康问题应建议寻求专业机构帮助。
- 回答以教材框架为准；教材未覆盖或存疑处如实说明，不臆造内容。
