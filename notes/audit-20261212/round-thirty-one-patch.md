# 第三十一轮　整片反射壁给出的角能量与十二项检验

[公共源和两端读数](round-thirty-one-ray.md) · [单个模态的辐射代数](round-thirty-one-radiation.md) · [本轮报告](round-thirty-one.md)

[Danus 事实 0de7d8b83105dd1d](../../experiments/danus/signed-runs/round31-patch/0de7d8b83105dd1d.md) · [审稿原文](../../experiments/danus/signed-runs/round31-patch/verification.json)。本页为纸笔证明。

## 1　结论

沿用两体固定、同一实单波、全方向复远场 \(A\) 匹配的设定。取 \(K=\mathbb R^3\setminus G\)，其中 \(G\) 是无界公共外域。令 \(T\) 为支于 \(K\)、以负出射单层势产生 \(A\) 的复测度的总变差下确界。存在只依赖两体的 \(\eta,\delta,c,C>0\)，使一切充分高频匹配只要 \(T\le e^{\eta k}\)，就有
\[
 \boxed{\quad
  \int_{|d\cdot\omega|\le1-\delta}|aA(\omega)+b A^\#(\omega)|^2\,dS_\omega
       \ \ge c(|a|^2+|b|^2),\qquad \|A\|_2\le C,\quad
       A^\#(\omega)=\overline{A(-\omega)} .
 \quad}                                                        \tag{1}
\]
这里 \(a,b\) 为任意复数。没有曲率正性或嵌套前提，也未要求某一实际壁源小。可把 \(\eta\) 与[截断谱窗证明](round-thirty-one-window.md)中的小分支阈值同时减小。

## 2　单点读数如何变成面积估计

取[反射线](round-thirty-one-ray.md)的入射点 \(Y\)，并在固定小片 \(\Sigma\) 上移动它。另一出口在解析壁片上连续变化，横截性、与另一体的距离以及两条反射延长线的逃逸条件都保留。在紧子片上解析图、复坐标逆、相位正虚部的横向 Hessian 和积分分部的导数余量可统一选取，首项复高斯积分的模也有统一正下界。记 \(v_Y=R_Y d\)，此方向与 \(\pm d\) 都有固定间隔。取足够小的角帽截断 \(\chi_Y\) 支于 \(v_Y\) 附近，定义
\[
       h_Y(\omega)=\sqrt{k}\,\chi_Y(\omega)
            e^{-k(1-\omega\cdot v_Y)} e^{ik\omega\cdot Y},\qquad
       B_Y(g)=\int_{S^2}g h_Y .
\]
波束中心随 \(Y\) 一起移动。取总变差至多 \(2e^{\eta k}\) 的代表源。上文的两份读数分别是
\(-k^{3/2}B_Y(A)/\pi\) 和 \(-k^{3/2}\overline{B_Y(A^\#)}/\pi\)，因此
\[
               |B_Y(A)|\ge c_0 k^{-1/2},\qquad
               |B_Y(A^\#)|\le C e^{-c_0 k}.
\]
若 \(|a|\ge|b|\)，则 \(|B_Y(aA+b A^\#)|\ge c_0 |a|/(2\sqrt k)\)。另一种大小关系先作共轭反足变换，角带的质量保持不变。

要把读数相加，需要控制相邻中心的重叠。设测试算子为 \(B:g\mapsto (B_Y(g))_{Y\in\Sigma}\)。其与伴随复合的核满足，对任意固定整数 \(N\)，
\[
        \left|\int_{S^2}h_Y\overline{h_Z}\right|
            \le C_N(1+\sqrt{k}\,|Y-Z|)^{-N}.                         \tag{2}
\]
当 \(Y\ne Z\) 时，切向相位 \(\omega\cdot(Y-Z)/|Y-Z|\) 的球面梯度在重叠角帽上有统一正下界。因为小壁片的弦方向靠近中心切平面，反射方向与该平面保持正角。这里无需 \(Y\mapsto v_Y\) 可逆，因此平面化、曲率退化或若干反射方向重合都不影响这一步。

两个高斯因子和截断乘以 \(k\)，其第 \(j\) 阶角导数的 \(L^1\) 范数至多 \(C_j k^{j/2}\)。这是由于 \(1-\omega\cdot v=|\omega-v|^2/2\)，一阶导数为 \(O(|\omega-v|)\)，保留固定份额的高斯积分还给出 \(O(1/k)\)。近点用绝对值，远点沿归一化相位梯度积分分部 \(N\) 次即得 (2)。取 \(N>2\)，在二维壁片上沿任一变量积分均至多 \(C/k\)，Schur 检验给
\[
               \int_\Sigma |B_Y(g)|^2\,dS_Y
                 \le \frac C k\int_{|d\cdot\omega|\le1-\delta}|g|^2\,dS_\omega .
\]
结合正面积片上的逐点下界，得 (1) 首式。

用同一代表源的 Fourier 积分，对实球面上指数核作 \(L=\lceil C_1 k\rceil\) 阶 Taylor 截断。支集固定且变差至多 \(2e^{\eta k}\)，\(C_1\) 充分大时上确界误差至多 \(e^{-k}\)。球谐加法公式得 \(\|A\|_\infty\le Ck(\|A\|_2+e^{-k})\)，联合 \(k\|A\|_2^2=4\pi\Im A(d)\) 得 \(\|A\|_2\le C\)。对方向有限覆盖得到一致常数。

## 3　对完整二重的含义

令
\[
 b_{\rm tr}=\frac{\int(1-(d\cdot\omega)^2)|A|^2}{\|A\|_2^2}.
\]
式 (1) 给出 \(b_{\rm tr}\ge c_1>0\)。对严格嵌套双壁，\(w=\alpha U+\bar\alpha\bar U\) 为真实两相张成的实模态。令 \(G_D(w)\) 为三个一阶和九个二阶辅助出射远场平方和的平方根，\(R_{D,\infty}(w)\) 为按球面符号上确界归一的所有阶辅助远场范数的上确界，详见[定义及固定频率证明](round-thirty-one-radiation.md)。此时对任意一侧 \(D,D'\) 同时有
\[
        R_{D,\infty}(w)\le C G_{D'}(w),\qquad
        c|\alpha|\le G_{D'}(w)\le C|\alpha|.
\]
因此整个小 \(T\) 分支的比较不损失 \(k^2\)。由三角不等式及十二项测试的定义，反过来也有 \(G_D\le\sqrt{12} R_{D,\infty}\)。当 \(m=2\)，这要求两壁各自的十二项二次型在整个实特征空间上以固定常数互相控制。若有匹配列使一个实模态的两侧比值趋于无穷，将与小 \(T\) 分支矛盾。

这里没有给出 \(G_D\) 相对夹层单位范数的统一正下界。大幅放大的总场可能对应极小的 \(|\alpha|\)。[固定壁反驳](round-thirty-one-fixed.md)说明，即使固定真实方向和两个标准相位，也要特别检查频率变化时最弱的相位组合。
