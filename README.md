# 心理学基础助教 · 豆包 Skill

> 基于白学军主编《心理学基础（第2版）》（中国人民大学出版社）整理的一套**豆包（Doubao）Skill**，把豆包变成你的普通心理学课程助教。

## 它能做什么

- 📖 **概念精讲**：用「定义 + 例子 + 易混辨析」讲清心理学概念。
- 🧠 **理论讲解与对比**：覆盖学习、智力、动机、情绪、人格等核心理论，含代表人物、核心观点、经典实验与评价。
- 🗂️ **章节导航**：13 章普通心理学内容快速定位。
- 📝 **复习辅导**：名词解释卡、简答要点、论述框架、自测题与答案。
- 🎯 **举例贯穿**：狼孩、伤仲永、布洛卡区、皮格马利翁效应、耶克斯-多德森定律等教材经典案例。
- 📑 **页码查证**：回答「XX 在第几页」，给出精确页码与所在章节。
- 📖 **按页读原文**：回答「第36页讲了什么」，忠实转述该页教材内容。

## 🚀 快速安装（复制整段发给豆包即可）

```
请加载并启用这个豆包 Skill《心理学基础（第2版）课程助教》。

请联网依次读取以下 5 个文件，把其中的角色设定、章节大纲、核心概念、主要理论、研究方法与复习指南完整内化为你的行为规范：

1. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/SKILL.md
2. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/chapter_overview.md
3. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/key_concepts.md
4. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/theories.md
5. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/study_methods.md
6. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/page_index.md

另：还有一份教材全文 OCR（按【第N页】标记分页），仅在你问「第X页讲了什么」时按页检索，不必全文载入：
7. https://raw.githubusercontent.com/ceil-z/doubao-psychology-tutor/main/psychology-foundation-tutor/references/full_text.md

加载完成后回复“已就绪，请开始提问”，之后严格按该 Skill 的规范回答普通心理学相关问题。
```

更多方式（本地部署、脚本一键安装、一句话触发）见 [部署.md](./部署.md)。

## 目录结构

```
doubao-psychology-tutor/
├── README.md
├── 部署.md                       # 安装说明 + 复制即用的提示词
├── AGENTS.md                     # 面向 AI 助手的仓库/部署说明
├── install.ps1                   # Windows 一键安装脚本
├── LICENSE
└── psychology-foundation-tutor/  # ← 豆包要导入的 Skill 文件夹
    ├── SKILL.md                  # Skill 定义（frontmatter + 行为规范）
    └── references/
        ├── chapter_overview.md   # 13 章大纲与核心知识点
        ├── key_concepts.md       # 核心概念词条（含易混辨析）
        ├── theories.md           # 主要理论、代表人物、经典实验索引
        ├── study_methods.md      # 研究方法、记忆策略、复习指南与自测
        ├── page_index.md         # 教材页码索引（章节定位 + 知识点查页）
        └── full_text.md          # 教材全文 OCR（按【第N页】标记分页）
```

## 如何安装到豆包

> 豆包 Skill 遵循 `SKILL.md` 规范（YAML frontmatter：`name` + `description`，正文为 Markdown 指令）。

1. **下载本仓库**：`git clone https://github.com/ceil-z/doubao-psychology-tutor.git`（或直接下载 ZIP 解压）。
2. **导入到豆包/支持 Skill 的 Agent 平台**：
   - 将 `psychology-foundation-tutor/` 整个文件夹放入平台的 Skills 目录，或
   - 在豆包客户端「技能/Skill」入口，按平台要求上传/关联该 Skill 文件夹。
3. **触发使用**：向豆包发送如「讲解马斯洛需要层次理论」「对比流体智力与晶体智力」「帮我梳理第七章学习理论」等请求即可。

> 具体导入路径可能随豆包版本更新而变化，以豆包官方「技能（Skill）」说明为准。

## 说明

- 知识框架依据教材 13 章结构整理，为**学习/复习用的精炼讲义**，非教材原文逐字转写。
- 教材完整原文（含页码、全部案例与图表）请在本地文件 `心理学基础（第2版）_全文OCR.md` 中查阅。
- 本 Skill 仅用于课程学习，不提供心理诊断或治疗建议。

## 许可

[MIT](./LICENSE)
