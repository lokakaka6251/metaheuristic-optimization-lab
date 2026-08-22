# Metaheuristic Optimization Lab

**智能优化算法基准实验室：GA / PSO / LPSO / SA / Fast-SA / CLPSO 六算法 × 7 基准函数系统性对比**

基于 MATLAB 实现的元启发式优化算法全家桶：从基础算子（选择/交叉/变异）到完整算法（GA、PSO、LPSO、SA、Fast-SA），再到前沿变体 CLPSO（综合学习粒子群），在统一实验框架（30 维 × 100 种群 × 1000 迭代 × 30 次独立运行）下完成精度、收敛速度与稳定性的量化对比，输出完整学术论文级实验报告。

## ✨ 核心成果

| 实验 | 对比 | 关键结论 |
|---|---|---|
| PSO vs LPSO | Griewank / Rastrigin × 30 次运行 | LPSO 全面胜出：Griewank 均值 **0.001726 vs 0.005138**，Rastrigin 收敛到 **0.000000** |
| SA vs Fast-SA | Sphere / Rosenbrock / Ackley × 30 次 | Fast-SA 全面占优：Sphere 0.000952 vs 0.004224；Ackley 1.769 vs 2.855 |
| 四算法大比武 | SA / PSO / GA / CLPSO × 7 函数 × 30 次 | PSO 在全部 7 函数上均值最优（Sphere 达 1.60）；GA 稳定性最佳（非连续 Rastrigin 方差最小）；SA 精度最低但实现最简 |

## 📦 项目结构

```
metaheuristic-optimization-lab/
├── matlab/
│   ├── ga/         # GA 基础算子 + 完整 GA 实验（selection/sbx/mutation 等）
│   ├── pso/        # PSO 与 LPSO 实现 + 双函数对比实验
│   ├── sa/         # SA 与 Fast-SA 实现 + 三函数对比实验
│   └── clpso/      # CLPSO + 7 个基准函数 + 四算法主实验框架
├── results/        # 收敛曲线/三维曲面 PNG + 统计结果表 + 实验日志
├── reports/        # 4 份实验报告（Word/PDF）+ 学术论文（含全部数据表）
└── docs/           # CLPSO 原始参考文献
```

## 🚀 快速开始

```bash
# 方法一：一键全量实验（CLPSO 对比实验）
cd matlab/clpso && run_all.m        # 或在 MATLAB 中直接运行 run_all

# 方法二：单模块实验
cd matlab/pso && experiment_main.m  # PSO vs LPSO
cd matlab/sa  && experiment_main.m  # SA vs Fast-SA
```

## 🧠 算法清单

| 算法 | 核心机制 | 关键参数 |
|---|---|---|
| GA | 锦标赛选择 + SBX 交叉 + 多项式变异 + 精英保留 | cr=0.8, mr=0.1 |
| PSO | 惯性权重线性递减（0.9→0.4）+ 双最优引导 | c₁=c₂=2 |
| LPSO | PSO 局部拓扑变体 | 环形邻域 |
| SA | Metropolis 准则 + 指数冷却 | T₀=1000, α=0.95 |
| Fast-SA | 快速退火（自适应步长） | 收敛速度显著提升 |
| CLPSO | 逐维综合学习 + 学习概率 Pc + 停滞刷新 | m_refresh=7 |

## 📊 基准函数

Sphere · Rosenbrock · Ackley · Griewank · Weierstrass · Rastrigin · 非连续 Rastrigin（覆盖单峰/多峰/非连续三类特性）

## 🛠 技术栈

MATLAB（脚本化实验 + 自动报告生成 .m/.docx）

## 📄 参考

Liang et al., *Comprehensive Learning Particle Swarm Optimizer for Global Optimization of Multimodal Functions*, IEEE TEC, 2006（见 docs/）。
