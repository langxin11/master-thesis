# 硕士学位论文工作区

当前阶段目标：**2026-12-18（周五）17:00 前完成开题初评**。日常仅维护 [literature/review.typ](literature/review.typ)（文献综述）与 [proposal/report.typ](proposal/report.typ)（专硕开题报告），共用 [references.bib](references.bib) 与 `figures/`；`thesis/`（2026 新规范硕士论文骨架，接口与注释见 [thesis/main.typ](thesis/main.typ)）暂冻结待正文阶段启用。

## 常用命令（根目录运行）

```powershell
# 开题阶段主工作流：编译 / 实时预览
typst compile --root . literature/review.typ
typst compile --root . proposal/report.typ
typst watch --root . proposal/report.typ

# 大论文骨架（冻结备查）：常规 / 定稿 / 盲审
typst compile --root . thesis/main.typ
typst compile --root . --input draft=false thesis/main.typ thesis/final.pdf
typst compile --root . --input blind=true --input draft=false thesis/main.typ thesis/blind.pdf
```

> **Tinymist 多文件编辑**：开题报告与文献综述为单文件，点开即写；编辑 `thesis/` 下分章文件报红时，在 [thesis/main.typ](thesis/main.typ) 执行 `Typst: Pin the Main File to the Currently Open Document`（切回开题/综述时执行 `Typst: Unpin the main file`）。

## 开题两级评审与专硕提交要求

适用空天科学与技术学院 2025 级全日制硕士（含文献综述），依据[学院两级评审通知](proposal/official/00空天科学与技术学院关于2025级硕士研究生开题环节实行两级评审制的通知.pdf)与[专硕开题模板](proposal/official/【专硕】北京理工大学专业学位硕士论文开题报告模板.docx)：

| 截止时间 | 环节 | 核心要求 |
| --- | --- | --- |
| 2026-12-18（周五）17:00 前 | 导师组织初评 | 完成初评，将[初评小组备案表](<proposal/official/附件1 初评小组备案表.docx>)发至 `tianxue@bit.edu.cn` 并备注末位学生（学硕、专硕分开排序）。 |
| 2027-01-15 前 | 学科复审 | 学科责任教授按一级学科复审各组初评通过末位，报送首次开题不合格名单。 |
| 2027-04-16 前 | 二次开题 | 首次未通过者按意见整改至少 2 个月后由学院统一评审。 |

- **考核小组与学籍**：注册/暂缓注册可申请开题（暂缓注册须补齐注册后方认可结果）。初评每组 ≤ 10 人且须先备案；专硕考核组须含 5 名副高及以上职称专家（至少 1 名校企专家，导师不任组长）。
- **文献综述与材料**：选题前阅读 ≥ 30 篇国内外文献，综述 ≥ 3000 中文字或英文词；开题通过后纸质版交导师留存，并在[研究生系统](https://gms.bit.edu.cn)上传含导师评阅意见与签字的完整电子版，以及报告/评审表签字扫描件（流程见[学生操作指南](<proposal/official/附件4 培养环节申请审核流程及操作指南【学生版】.docx>)与[专硕评审表](proposal/official/【专硕】硕士专业学位研究生论文开题报告评审表.docx)）。
- **开题排版**采用 A4 左侧装订，正文为宋体 / Times New Roman 小四号（12 pt），固定 22 pt 行距、段后 0.5 行。材料仅填非涉密内容。
- **综述排版**采用独立封面和“文献综述报告要求与打印格式说明”页。正文按官方说明采用宋体 / Times New Roman 小四号（12 pt）、固定 26 pt 行距，页眉 2.5 cm、页脚 1.5 cm、左边距 3 cm、右边距 2.4 cm，正文从物理第 3 页起显示右排页码；段落首行缩进、四级黑体标题、图表及五号参考文献样式对齐北理工学位论文规范。说明页照录原文，实际页眉使用原件专硕文案；官方模板未设独立摘要栏，关键词写入 PDF 元数据。[专硕文献综述 Word 模板](proposal/official/硕士专业学位研究生文献综述.docx)
- **综述提交**请填写封面的学科、研究方向、姓名、导师和实际提交日期。文稿末尾启用了可选的指导教师评阅意见与签署区，供导师填写意见、签字和日期。
- **参考文献**沿用北理工国标样式 `beijing-institute-of-technology.csl`，包含 `[J]`、`[C]`、`[D]` 等类型标识。

## 目录速览

- `proposal/report.typ`、`literature/review.typ`、`literature/notes.md`：开题与文献梳理工作文件
- `references.bib`、`figures/`：全阶段共享文献库与矢量插图目录
- `templates/`：自建零外部依赖 Typst 模板（`common.typ`、`lib.typ`、`proposal.typ`、`review.typ`、`thesis.typ`、`thesis-statements.typ`、`assets/`）
- `thesis/`：2026 新规范硕士论文写作骨架（冻结备查）
- `proposal/official/`：学院官方通知、模板原件与评审材料

## 目录结构

```text
meta.typ                  # 三类文档共享元数据
references.bib            # 共享参考文献库（53 篇核验文献）
figures/                  # 共享插图
templates/                # 排版模板与组件
  lib.typ                 # 统一导出入口
  common.typ              # 字体、字号、三线表等公共组件
  proposal.typ            # 开题封面、正文框与框内参考文献
  review.typ              # 综述封面、正文与导师评阅区
  thesis.typ              # 大论文排版
  thesis-statements.typ   # 大论文声明页
  assets/                 # 校标、CSL 等内置资源
proposal/
  report.typ              # 开题报告入口
  official/               # 官方通知、Word 模板及评审材料原件
literature/
  review.typ              # 文献综述入口
  notes.md                # 文献梳理记录
thesis/
  main.typ                # 大论文入口
  chapters/               # 分章正文
  backmatter/             # 附录与成果
  abstract.typ            # 中文摘要
  abstract-en.typ         # 英文摘要
  acknowledgements.typ    # 致谢
docs/                     # 过程调研、设计蓝图与导师意见
```

## 元数据与正文

先编辑 [meta.typ](meta.typ)：题目、中英文姓名、学号、导师、培养单位等由三个入口通过 `#import "/meta.typ"` 读取。开题的类别与领域、综述的学科与研究方向，以及大论文的学位、分类号、日期等扩展字段也集中于此。综述的 `discipline`、`research-direction` 默认是 `none`，封面留空。

在 [proposal/report.typ](proposal/report.typ)、[literature/review.typ](literature/review.typ) 和 [thesis/main.typ](thesis/main.typ) 填写各文档正文。文档独有或可选覆写的字段留在各入口，例如综述题目、关键词和签署日期，大论文中英文摘要、关键词及符号表。可选元数据使用 `none` 省略；大论文部分封面字段可用空字符串保留空下划线。

排版组件统一从 [templates/lib.typ](templates/lib.typ) 导入：`neat-table` 提供五号字紧凑三线表；`subhead`、`subsub`、`body-par` 用于开题框内标题与首行缩进正文。开题的 `bib` 紧跟 `rationale`，与正文共用“选题依据”的可跨页边框；带参考文献的框使用自然高度，其他框按模板最小高度补白。参考文献保留北理工 CSL 格式与英文 `et al.` / 中文 `等.` 规则。

综述保留官方封面与说明页，不设置独立摘要栏，关键词写入 PDF 元数据；默认显示指导教师评阅意见与签署区。开题和综述的具体填写、评审与提交要求请对照 [proposal/official/](proposal/official/) 中的原件及适用通知。

## 选题与开题总览

- **拟定题目**：面向接触丰富操作的机械臂触觉柔顺抓取与受控重定位方法研究
- **研究方向**：机器人触觉感知、柔顺抓取力控、手内受控滑移重定位与动力学级 Real2Sim/Sim2Real 柔顺操作
- **核心研究问题**：
  1. 闭环触觉夹爪软接触—传动机构与带载机械臂的多体接触动力学仿真建模、参数辨识及动力学级实到虚（Real2Sim）对齐；
  2. 面向下游重定位约束的 6-DoF 点云抓取采样重排序（如 GraspGen 等），以及低成本传动死区与黏弹性迟滞耦合下的高精度柔顺防滑力控；
  3. 视觉无漂移测角与指尖高频三维力/摩擦扭矩融合的平行夹爪受控重力枢转与预测制动锁紧；
  4. 基于动力学辨识补偿的力控机械臂笛卡尔柔顺阻抗与夹爪高频触觉保位协同的接触顺应插装闭环。
- **主要创新点（拟定）**：
  1. 融合机构死区非对称摩擦前馈与降力速率约束的高精度触觉柔顺力控及微滑包络防滑方法；
  2. 面向重定位约束的 6-DoF 抓取候选重排序与视触融合双速率受控枢转预测锁紧策略；
  3. 基于动力学级 Real2Sim 参数辨识对齐的“笛卡尔阻抗—触觉保位”分层协同操作架构与验证系统。
- **前期调研与定稿文档**：[前期仓库与文献盘点](docs/prior-work-survey.md) · [开题总体设计定稿书](docs/proposal-blueprint.md)

## 当前待办

- [x] 收集学院通知与专硕模板，对齐开题/综述/大论文 Typst 模板并初始化 Git
- [x] 盘点前期 6 个 GitHub 仓库与本地 Obsidian/Zotero 文献库，收敛锁定开题总体设计方案
- [x] 从 Obsidian/Zotero 精选 53 篇核心文献充实 `literature/notes.md` 与 `references.bib`
- [x] 撰写文献综述 `literature/review.typ`（引用 53 篇，含滑移检测专题对比表）与开题报告初稿 `proposal/report.typ`（含核心矢量图与前期实测数据）
- [ ] 补填封面个人信息（学号/姓名/导师/专业类别与领域）并提交导师审阅定稿
- [ ] 准备开题答辩 PPT（放于 `proposal/` 下）

## 导师意见记录

- YYYY-MM-DD：待记录
