# 第 1296 轮　真件任一外域开球的强度确定解芽到正交变换

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [750 流向条件](current-750.md) · [395 公共口袋](pocket-395.md)

**定理。** 设 \(U=P+u^s,\ P=e^{ikd\cdot x}\) 为原题任一非空障碍物在连通外域 \(X\) 的总场。设 \(V\) 是 \(X\) 中一个开球上的任意复 Helmholtz 解，波数相同。若球上 \(|V|^2=|U|^2\)，必有
\[
                  V=e^{ic}U\quad\text{或}\quad V=e^{ic}\bar U .
\]
无需先给 \(V\) 外延拓、辐射条件或边界值。结论用到 \(U\) 有非零散射。纯平面波自身可任意改方向保强度。

## 一　强度延拓

令 \(A_j(h)=\sum_{i_1,\ldots,i_j}|\partial_{i_1}\cdots\partial_{i_j}h|^2\)，零阶为模方。由
\[
            (\Delta+2k^2)A_j=2A_{j+1}
\]
所有阶范数均相等。在 \(X\) 内从原球到远处选紧路径。路径的紧邻域上 \(U\) 的导数逐项有统一的 \(C^{j+1}j!\) 界，因此在已到达的点，\(V\) 的每项有同型界，至多把 C 乘上固定常数以吸收 \(3^{j/2}\)。泰勒级数给统一半径的延拓。方程和强度恒等在每一步均由实解析性保持。此论证也适用于任一后续紧路径。大球外单连通，延拓定理在那里给一个单值分支。无需在 X 上先假定无换支。

## 二　远处的相位

在更大球外 \(f=|U|^2=1+O(r^{-1})>0\)，余项任意固定阶导数仍是 \(O(r^{-1})\)。取两支实提升
\(U=\sqrt f e^{i\phi}, V=\sqrt f e^{i\theta}\)。对任一相位 \(\psi\)
\[
 \operatorname{div}(f\nabla\psi)=0,\qquad
 |\nabla\psi|^2=k^2+\Delta\sqrt f/\sqrt f=:s .
\]
一二阶导数有界，由第一节或内点估计即得。对真件 \(\nabla\phi=kd+O(1/r),\ D^2\phi=O(1/r)\)。

详证存在常向量 \(p\) 使
\[
 \nabla\theta=p+O(\log r/r),\qquad D^2\theta=O(\log r/r).
\]
取光滑外截断 \(\xi\)，远区为一，内部为零。则
\(\Delta(\xi\theta)=\operatorname{div}F+h\)，其中 \(F=\xi(1-f)\nabla\theta\) 及其一阶导数均为 \(O((1+r)^{-1})\)，h 光滑紧支。令 \(\Phi=-1/(4\pi |x|)\)，取特解
\[
 W(x)=(\Phi*h)(x)+\int [\nabla\Phi(x-y)-\nabla\Phi(-y)]\cdot F(y)\,dy .
\]
减去的常项使尾部绝对收敛。分布求梯度，单位近球内扣 \(F(x)\) 后用一阶导界，含中心接触项为 \(O(1/r)\)。这是因二阶核的球面平均为零，分布另有常数倍点质量。距离一至 \(r/2\) 的部分为 \(O(\log r/r)\)。余下 \(|y|\le2r\) 部分用 \(Cr^{-3}\int_{|y|\le2r}|F|\)，更远用 \(C|y|^{-4}\) 积分，均为 \(O(1/r)\)。故整调和差 \(\xi\theta-W\) 梯度有界，为仿射。又 \(\Delta\theta=-\nabla\log f\cdot\nabla\theta\) 及其一阶导均为 \(O(1/r)\)，对 \(\nabla\theta-p\) 用单位球 Poisson 内估计得二阶界。

## 三　干涉项固定方向

对两相分别求导得
\[
 |D^2\psi|^2-\nabla\psi^\top D^2\log f\,\nabla\psi
       =\tfrac12(\Delta s+\nabla\log f\cdot\nabla s).
\]
在 \(x=r\omega\)，用 \(u^s=e^{ikr}A(\omega)/r+O(r^{-2})\) 及其可微展开，
\[
 D^2\log f=-\frac{2k^2}r
     \Re\!\left(A(\omega)e^{ikr(1-d\cdot\omega)}\right)
          (\omega-d)^{\otimes2}+O(r^{-2}).
\]
\(A\) 不恒零，否则出射唯一性给 \(U=P\)，不能满足声软零迹。在 \(A\ne0,\omega\ne d\) 的开片逐方向取使实部达峰的半径序列。两式相减乘 r 后取极限，得
\[
        (p\cdot(\omega-d))^2=(kd\cdot(\omega-d))^2 .
\]
任一非零线性因子的零集不能覆盖球面开片，故 \(p=\pm kd\)。

## 四　精确性

必要时共轭 V 使 \(p=kd\)。令 \(\eta=\theta-\phi\)，则
\[
      (\nabla\theta+\nabla\phi)\cdot\nabla\eta=0.
\]
在 \(z=d\cdot x\) 足够大的半空间，以 z 为参数沿和向量场正向走，纵分量至少 k，横向斜率 \(O(\log z/z)\)，每条线可走至无穷且横向位移至多 \(O(\log^2 z)\)。任意两条这样的线在同高处以直段连接，全段 \(|\nabla\eta|=O(\log z/z)\)。两常值之差趋零，故在半空间已相等。恒等式沿原路传回，得定理。

**对原题的含义。** 在任意有界公共流体分支上，若两真件局部同强度，则两实相的变换在 \(O(2)\) 中，且该口袋的 \(d_B=2\)。于是 [395](pocket-395.md) 给每侧包含它的差室至少三个严格低根，多个口袋可累加。两处实线性独立的场值标定可再固定变换。仅由无界公共分支同场没有给出隐藏口袋同强度。任意零壁上的强度恒零也不满足开球假设。
