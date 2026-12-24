# 第 1491 轮　临界球秩一场在 6.43 至 11.5 无最远接触

[正测度矩阵](positive-1491.md) · [接触数据](dual-1491.md) · [格点及尾项](checkarb-1491.md) · [远端](tail-1491.md) · [程序](../../experiments/pole_pair_1491.py) · [运行](../../experiments/devcloud/20261223T223721Z-030dc76b/run.log)

**计算机辅助分情形证明。** 取 [dual 第一节](dual-1491.md) 的实心球半径 \(a=\pi\) 及其记号。在 \(6.43\le r\le11.5\)，真实秩一极限场
\[
          V+\beta\int P\,d\nu,\qquad
            \beta=\int q\,d\nu/(\sigma-i\mathcal I(\nu))
\]
对所有实 \(\sigma\)、正概率测度 \(\nu\)、入射方向、观测方向、紧化曲率均不满足该文 (1) 的三行同时为零。还包括额外规定 \(\beta=0\) 的实心球场。下面只需有限阶代数、标量不等式及 Arb 有向包围。代码的浮点寻参只交给验证器一组可任意选择的系数。

## 1　两行收缩与有限角方向

记 \(F=e^{-ir}\mathcal L V,\ p=e^{-ir}\mathcal L P\)。求导后才乘因子。以 \(x(\xi)=(\Re q,\Im q)^t,\ y=(\Im(-1/\beta),\Re(-1/\beta))^t\)，按交错实虚排列 p 的六行。令 D 的第 j 行块为
\[
     \begin{pmatrix}-\Im F_j&\Re F_j\\ \Re F_j&\Im F_j\end{pmatrix}.
\]
则 \(\bar p=Dy,\ \bar x\cdot y=\mathcal I(\nu)\)，上横线在这里表示对 \(\nu\) 积分。取 \(H(\xi)\) 为一至五阶实正交球谐值向量，各阶乘 \(\sqrt{B_l}\)，于是 \(|\bar H|^2\le\mathcal I-1\)。取任意两行矩阵 L、A，写
\[
        M=LD,\qquad Z=(1-M)x+Lp-AH,\qquad
        \mathscr C=[\,2M-1,\ A,\ Z\,].
\]
若对所有源点 \(\|\mathscr C\|_{\rm op}<1\)，则平均后仍严格收缩。作用到 \(((\bar x-y)/2,\bar H,1)\) 恰得 \((\bar x+y)/2\)，后者的模方减前者的模方为 \(\mathcal I-|\bar H|^2-1\ge0\)，矛盾。若球场本身满足三行，D 为零，第一块为负恒等，不可能得到严格证书，故证书也排除此情形。

A 以 [对偶稿第二节](dual-1491.md) 的三组系数表示，略去零阶。源点 \(v=d\cdot\xi\) 与 \(t=\omega\cdot\xi,\ y_1=e\cdot\xi\) 在估算 Z 时独立放宽。虽实向量 A 的基随观测角转动，其行范数由准确 Gram 式计算，未从放宽的 v 恢复 Gram。任取固定输入参数，若
\[
  \|e_j^t\mathscr C\|_2<\cos(\pi/32),\qquad
  e_j=(\cos(j\pi/16),\sin(j\pi/16)),\quad 0\le j<16
\]
便足够，因为任意输出向量与某条无向测试轴夹角不超过 \(\pi/32\)。各源方向端点网格、角插值与定点数乘积界见[格点第五节](checkarb-1491.md)，该稿 12 个方向的试算在此改为 16 个。

## 2　闭盒和复算

[完整误差推导](checkpair-1491.md) 与本页一起使用。源角余项见 [45 阶界](checkarb-1491.md)。每个顶点的拟合结果先量化为分母 \(2^{32}\) 的数，再把复行同乘 \(e^{ir}\) 与第一节的行归一化抵消。该相因子用 Arb 在精确有理半径上计算。即使寻参产生任意错误数，仍须严格重验最后实际使用的系数。

固定曲率端点，L 和三组球谐系数在半径与极角上双线性插值。固定放宽的源坐标，用一轴宽度 \(\delta\) 上
\[
 \|L_j F_j-\mathcal J(L_jF_j)\|
 \le \delta^2 \sup\|L_j\|\sup|F_j''|/8
               +\delta\|\Delta L_j\|\sup|F_j'|/4
\]
控制每个测量乘积，\(\mathcal J\) 为该轴一次插值。对两轴依次使用后加误差，真实球谐旋转的项另外计算。不通过则细分。曲率两端的 L 最后两列强制相同，故矩形内任一点也相同，末行乘积关于曲率仿射，可用两端的凸性。程序另对比未截断的完整场，四角插值和内点各留一次尾项误差。

**正式记录。** orbenchtest 运行 [20261223T223721Z-030dc76b](../../experiments/devcloud/20261223T223721Z-030dc76b/run.log) 采用默认完整模式。252 个根盒全部返回，2898 个末盒。每个根盒二分有理体积分数恰一，无未处理栈。程序实际比较的是含区间误差的上界与 \(\cos(\pi/32)\)，输出中的十进制为诊断。[五份源码](../../experiments/devcloud/20261223T223721Z-030dc76b/source-sha256) 及[日志](../../experiments/devcloud/20261223T223721Z-030dc76b/SHA256SUMS) SHA256 已核。重放命令为

```sh
python3 experiments/run_remote.py --detach python experiments/pole_pair_1491.py
```

**弃用记录。** [第一版](../../experiments/devcloud/20261223T223117Z-280badd1/run.log) 只做有限试算，有数量上限。[第二版](../../experiments/devcloud/20261223T223522Z-834d9709/run.log) 的 point 在重试时把省略曲率的 None 改成数值零，可能误将末行仅在一个曲率的证书用于整段。该次结果全部弃用。正式版不导入第二版，第一版只复用基础数值例程，不使用其任务循环。每个端点强制使用明确的曲率。这份证明未作程序语义形式化，须信任所用 Arb、有界整数运算及执行环境。
