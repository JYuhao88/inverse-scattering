# 第六十四轮　局部越来越稠密、体积几乎不变的光滑障碍物

[固定球内判据](round-sixty-four-compact.md) · [Danus 事实 e8d1cecc3c7c97b5](../../experiments/danus/signed-runs/round64-spikes/e8d1cecc3c7c97b5.md) · [独立文字审查](../../experiments/danus/signed-runs/round64-spikes/verification.json)

取任意以原点为中心的球或三轴互异椭球 \(E\)，径向图 \(R_0\)。设 \(I\Subset(0,\infty)\) 是任意固定闭频带。下面构造一列光滑声软体 \(D_n\)，使对全部充分大的 \(n\)，任意 \(k\in I\) 和任意实单位 \(d\) 的**单次** \(e^{ikd\cdot x}\) 入射都能在原题的全体候选中唯一确定 \(D_n\)。同时
\[
 |D_n\setminus E|\to0,\quad E\subset D_n,\qquad
 \sup_{|x|\le H}\operatorname{dist}(x,\bar D_n)\to0
                    \quad\text{对任意固定 } H<\infty .
\]
后式表示几何距离趋零，与体积占比趋一是不同的陈述。没有给出 \(n\) 与可用最高频率的定量关系。

在单位球面上选极大的 \(1/n\) 分离点集，记其点数为 \(N\)，球面测地距离记为 \(\theta_j\)。由球冠面积和覆盖，\(N\) 与 \(n^2\) 同阶。取 \(\alpha=e^{-n^4}\)，光滑不减的 \(\chi\) 在参数不大于零时为零，参数不小于一时为一。定义
\[
 R_n^{3/2}= R_0^{3/2}
        +n^{3/2}\sum_{j=1}^N\chi\left(\frac{\log(\alpha/\theta_j)}{Nn^3}\right).
\]
在中心按连续性取值。令 \(D_n\) 为该径向图内的开实体。小球冠互不相交。每条中心射线至少达到半径 \(n\)。因分离集也是 \(1/n\) 网，在 \(n>H\) 时上述最大距离至多 \(H/n\)。图的最大半径为 \(O(n)\)，新增体积至多 \(O(n^3N\alpha^2)\)。光滑、正径向、内外连通成立。壁与 \(E\) 在开片上重合而整体不同。若处处实解析，把 \(E\) 的定义二次式限制于连通壁面，恒等原理给出矛盾。

固定 \(T>\max R_0\) 和任意小的 \(\epsilon>0\)。在半径 \(2T\) 的球内，离 \(\bar E\) 至少 \(\epsilon\) 的那部分包含于 \(N\) 条长 \(2T\)、半径 \(2T\alpha\) 的细管之并。单管的容量测试取纵向固定光滑截断，横截面上在半径 \(4T\alpha\) 内为一，随后关于对数半径线性降低，在半径一变为零。横截面梯度能量为 \(O_T(1/|\log\alpha|)\)，截断平方积分为 \(O_T(\alpha^2+|\log\alpha|^{-2})\)。用光滑逼近和次可加性，所需容量至多 \(O_T(N/|\log\alpha|)\to0\)。

最后考察 \(r>T\) 部分的积分，记 \(F_n=R_n^{3/2},\ \rho=x\cdot\nu\)。面积公式给
\[
 \frac{dS}{\rho}=\left(R_n+\frac{4|\nabla_S F_n|^2}{9 R_n^2}\right)d\omega.
\]
因 \(R_n\) 有统一正下界，壁积分受 \(C\int(1+R_n^3+|\nabla_S F_n|^2)d\omega\) 控制。每个球冠内新增项的梯度能量至多 \(2\pi\int_0^1|\chi'|^2/N\)，用 \(\sin\theta\le\theta\) 并换成对数参数即可。故总积分有统一上界，可先固定 \(B\) 再取定理中的容差。由[统一判据](round-sixty-four-compact.md)和非解析点，得到唯一性。

**远端积分不必趋零。** 对任何 \(d\)，至少有 \(cN\) 个中心满足 \(d\cdot\omega_j\le-1/2\)，因为它们的 \(1/n\) 球冠覆盖 \(d\cdot\omega\le-3/4\)。在相应 \(\alpha\) 球冠内 \(1-d\cdot\omega\ge1\)。选取 \((0,1)\) 中 \(\chi,\chi'\) 同为正的固定闭子区间。对应窄环在充分大时整个处于 \(r>T\)，用 \(\sin\theta\ge\theta/2\) 得每环内新增梯度能量至少 \(c'/N\)。光滑背景在球冠之并的梯度能量趋零，结合 \(|a+b|^2\ge |a|^2/2-|b|^2\)，这些环上 \(F_n\) 的总梯度能量有正下界。由面积公式和 \(k\) 的正下界，原加权壁积分的下极限一致为正。
