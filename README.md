# Matlab Competition Repository

数学建模比赛代码仓库，收录多个赛事题目的 MATLAB / Python 实现、配套数据文件、图形结果与阶段性报告材料。仓库按比赛类型和题目目录组织，适合作为建模代码索引与历史题目资料库使用。

## Repository Structure

```text
.
├── 国赛代码
│   ├── 第一问
│   ├── 第二问
│   ├── 第三问
│   └── 第四问
├── 校内选拔赛代码
│   ├── 分布式优化在智能电网管理中的应用
│   ├── 湖泊问题
│   └── 蛋白质相互作用问题
└── 美赛(MCM)代码
    ├── 图片内容
    └── 灵敏度计算
```

## Top-Level Directories

| Directory | Content Summary |
| --- | --- |
| `国赛代码/` | 按题号拆分的求解脚本，覆盖抽样检验、节点决策、组合优化与重构版本。 |
| `校内选拔赛代码/` | 多个独立建模题目目录，包含原始数据、中间结果、可视化文件和求解脚本。 |
| `美赛(MCM)代码/` | 以目标函数建模、情景分析和灵敏度分析为主的 MATLAB 实现。 |

## Directory Details

### `国赛代码/`

该目录按问题编号组织，每个子目录对应一道独立问题。

- `第一问/`
  - 主要文件：`find_n_90.m`、`find_n_95.m`、`optimizing_n_90.m`、`optimizing_n_95.m`
  - 主要内容：抽样检验、样本数搜索、置信水平条件下的代价函数优化
- `第二问/`
  - 主要文件：`node_mc_operation.m`
  - 主要内容：节点级操作建模与数值计算
- `第三问/`
  - 主要文件：`SSA_operation.m`、`SSA_plot.m`、`half_product.m`
  - 主要内容：基于 Simulated Annealing 的离散决策组合优化
- `第四问/`
  - 主要文件：`重构第二问/`、`重构第三问/` 下的 `bayes_*` 系列脚本
  - 主要内容：对第二、三问建模流程的重构版本

### `校内选拔赛代码/`

该目录包含三个相互独立的题目工作区，每个工作区内部同时保存代码、数据和部分结果文件。

- `分布式优化在智能电网管理中的应用/`
  - 子目录：`全局最优解/`、`碳排放局部最优解/`
  - 主要文件：`multiple_factor_based_model.py`、`transport_fee_based_model.py`、`recycle_try_model.m`、`unrecycle_try_model.m`
  - 主要内容：运输成本、碳排放约束、增广拉格朗日优化、局部/全局方案比较
- `湖泊问题/`
  - 子目录：按第一问至第四问拆分，包含 `代码和数据`、`程序和数据`、`迭代法`、`单次筛选` 等工作目录
  - 主要文件：`poly_mul_fit.m`、`error_analysis.m`、`iterative_low_density_area.m`、`calculate_volume.m`
  - 主要内容：拟合、误差分析、低密度区域筛选、插值与体积估计
- `蛋白质相互作用问题/`
  - 子目录：按问题拆分为 `第一问数据与代码/`、`第二问数据与代码/`、`第三问数据与代码/`
  - 主要文件：`spot_the_important_protein.m`、`draw_protein_interaction_graph.m`、`quantitative_analysis_method.m`
  - 主要内容：protein interaction graph 构建、重要蛋白筛选、图上的量化分析与 taxon 数据处理

### `美赛(MCM)代码/`

该目录集中保存目标函数设计、情景分析、图像输出和灵敏度分析脚本。

- 根目录主要文件：`optimal_function.m`、`optimal_function_Venice.m`、`new_optimal_function.m`、`feedback.m`、`GRT.m`
- `灵敏度计算/`
  - 主要文件：`calculate_sensitivity.m`、`Loss.m`、`Revenue.m`
  - 主要内容：模型参数变化下的灵敏度计算
- `图片内容/`
  - 主要内容：建模过程中使用或输出的图像文件

## File Types

仓库当前主要包含以下文件类型：

- `.m`：MATLAB 脚本与函数，仓库主体代码类型
- `.py`：少量 Python 优化原型
- `.mat`：数据文件与中间计算结果
- `.fig`：MATLAB 图形文件
- `.png`：静态图像与结果图
- `.pdf`：题目相关报告或提交材料

## Runtime Notes

- 主要运行环境为 MATLAB。
- 含 `.py` 的目录需要额外配置 Python 依赖，现有源码中至少包含 `torch`。
- 多数脚本依赖同目录下的 `.mat` 数据文件，运行前需要保证工作路径与数据文件位置一致。
- 部分脚本通过 `load(...)` 直接读取本地数据，未统一封装为命令行入口。

## Current Characteristics

- 仓库以题目目录为中心组织，不是单一入口的统一工程。
- 数据文件、图形文件和代码文件混合存放，保留了较完整的题目工作现场。
- `校内选拔赛代码/` 是当前体量最大的部分，包含较多 `.mat` 和 `.fig` 文件。
- 源码主体为 MATLAB，Python 代码只占较小比例。

## License

仓库当前未附带正式 License 文件。
