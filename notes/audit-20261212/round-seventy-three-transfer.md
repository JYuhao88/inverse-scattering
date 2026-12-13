# 第七十三轮　从任意差室到整个真实外域的线性余项界

[总报告](round-seventy-three.md) · [局部排除](round-seventy-three-inject.md) · [Danus 事实 06eb2beed77db183](../../experiments/danus/signed-runs/round73-transfer/06eb2beed77db183.md) · [独立复核](../../experiments/danus/signed-runs/round73-transfer/verification.json)

## 1　不需要共同参考体的必要条件

取任意允许的光滑三维声软障碍物 \(X,Y\)，无需包含、横截或重数界。\(E\) 为公共开外域的无界分支，
\[
   O=\mathbb R^3\setminus(\overline X\cup\overline E),\qquad
   Z_X=H^1_0(\mathbb R^3\setminus\overline X),\qquad
   \varepsilon=\|(V_Y-V_X)_+\|_{H^1(\mathbb R^3)} .
\]
屏蔽势 \(V\) 取质量参数一。差室 \(O\) 包括可能的有界口袋。对任一实 \(f\in H^1_0(O)\)，若 \(-\Delta f=k^2 f,\ k>0\)，补零后有
\[
 \sup_{v\in Z_X,\ \|v\|_{H^1}=1}
       \left|\int(\nabla f\cdot\nabla v-k^2 f v)\right|
 \le (1+k^2)\|f\|_\infty\varepsilon
 \le C(1+k^2)k^{3/2}\varepsilon\|f\|_2 .                         \tag{1}
\]
常数绝对，作用于整个模态空间。方向不能随意交换。若 \(X\) 完全包住 \(Y\)，此时 \(O\) 为空，\(\varepsilon=0\) 也不会推出 \(X=Y\)。

若 \(\overline Y\not\subset\overline X\) 且两个真实外场对同一 \(e^{ikd\cdot x}\) 在全角精确匹配，总场零迹，修正出射，则对每一个包含两闭体的球 \(B_R\)，\(B_R\setminus\overline X\) 的双 Dirichlet 问题至少两个特征值 \(t\)（计重数）满足
\[
            \frac{|t-k^2|}{\sqrt{1+t}}\le C(1+k^2)k^{3/2}\varepsilon .      \tag{2}
\]
在两侧都有突出时，两个真实外域都必须满足各自的 (2)。可按给定几何选择截断半径。只要任意一侧任一球不满足必要条件，就排除所有实方向，从而按第 41 轮给出严格证书的存在性。无需判断方向例外集。

## 2　证明

在 \(H^1(\mathbb R^3)\) 取标准实内积。\(R_G\) 表示任意开集 \(G\) 上 \((-\Delta+1)^{-1}\) 的零 Dirichlet 解算子，输出补零。给支撑在 \(O\) 内（几乎处处意义）的 \(L^2\) 实源 \(g\)，令
\[
                    P_g=R_{X^c_{\rm open}}g-R_Og,\qquad
                    X^c_{\rm open}=\mathbb R^3\setminus\overline X .
\]
这是能量空间中的正交差。它正交于 \(H^1_0(O)\)，也正交于 \(H^1_0(E)\)，因此正交于一切同时在 \(X,Y\) 上为零的 \(H^1\) 函数。最后一步可先截去无穷远，再分别乘两张光滑壁的距离截断。两项导数误差由各自的 Hardy 不等式和积分绝对连续性趋零。磨光后所得紧支测试远离两壁，按 \(E\) 和剩余公共外域拆开，得到两份支撑紧含在对应开集的测试。不能预设并体的壁光滑。

**正源控制。** 若 \(g\ge0\)，则
\[
                 (P_g,v)_{H^1}\ge0\qquad (v\in Z_X,\ v\ge0).
\]
取 \(u=R_Og\ge0\)。对有界非负 \(v\) 测试 \(u\) 的方程，测试函数为 \(v\min(1,u/\delta)\)，它属于 \(H^1_0(O)\)。可由有界逼近或 \(H^1_0\) 的序理想性质得到。截断导数项非负，丢掉后令 \(\delta\downarrow0\)。因梯度在零集上几乎处处为零，得 \((u,v)_{H^1}\le\int gv\)。再截断 \(v\) 完成证明。这一步包含了不规则差室的符号信息。

由负部测试 \(P_g\ge0\)。对有界正源 \(b=\|g\|_\infty\)，比较屏蔽方程给
\[
            0\le P_g\le R_{X^c_{\rm open}}g\le b(1-V_X).
\]
这里 \(1-V_X\) 在外部解右端一的方程。取 \(\phi=(V_Y-V_X)_+\)，则 \(\phi=1-V_X\) 于 \(Y\)，且在 \(X\) 上为零。因此 \((P_g-b\phi)_+\) 同时在两体为零，配对 \(P_g\) 为零。其负部在 \(Z_X\) 内，配对非负。于是
\[
            \|P_g\|_{H^1}^2\le b(P_g,\phi)_{H^1}
                        \le b\varepsilon\|P_g\|_{H^1}.
\]
只比较函数大小并不能直接比较梯度能量。这里要同时使用正锥上的配对符号和两体约束的正交性。

**有符号源。** 由线性及保序性，\(|P_g|\le P_{|g|}\)。利用正交性，
\[
 \|P_g\|_{H^1}^2=\int gP_g\le\int |g|P_{|g|}=\|P_{|g|}\|_{H^1}^2 .
\]
取 \(g=(1+k^2)f\)，则 \(R_Og=f\)，(1) 的左侧恰为 \(\|P_g\|_{H^1}\)。用 \(f\) 乘非负光滑测试，得补零后 \(\Delta(f^2)\ge-2k^2 f^2\)。四维次调和函数 \(e^{\sqrt2 k s}f(x)^2\) 在半径 \(1/k\) 的均值界即给 (1) 末项。

**计重数。** 同测时 \(O\) 包括 \(Y\) 内而在 \(\overline X\) 外的开球。真实 \(X\) 总场限制到该室，两实相均属于 \(H^1_0(O)\)，证明见[质量估计](round-seventy-three-inject.md)。任意非零实组合若在开球消失，延拓到整个 \(X\) 外部即与单束入射的远处振荡矛盾。限制测试到 \(B_R\setminus\overline X\)，左边的对偶范数只会减小。在该域的 Dirichlet 正交规范基上其平方是
\[
                    \sum_j\frac{|t_j-k^2|^2}{1+t_j}|f_j|^2 .
\]
若 (2) 中的空间不足二维，取与之正交的非零物理实组合即矛盾。

## 3　对出射极点的推论和证据范围

本节为纸笔推论，未作为独立事实送审。固定共同 \(B_L\) 与正紧频段，取 \(T>L\)。若 \(\varepsilon\to0\)，上述匹配迫使 \(X\) 在波数盘 \(|z-k|<C\varepsilon\) 的出射极点主部像至少二维。这里用到[第 71 轮第 2 节的投影预解估计](round-seventy-one-poles.md)。该前提有肯定文字意见但网关未收录。单凭 (2) 不能推出这一极点计数。

具体地，在 \(H^1(B_T)\) 中的零实体子空间，用外球精确出射 DtN 的形式算子 \(\mathcal A\)，质量映射 \(M\)。对补零的规范模态 \(f\)，其外球迹为零，故 \(\|\mathcal A f\|_{(H^1_X)^*}\le C\varepsilon\)。此处把测试乘一固定截断，在 \(B_L\) 附近为一，在 \(T\) 前为零，应用 (1)。精确球面 DtN 的实部由静态主项及有界余项分解，大球迹紧性给固定 \(\gamma>0\) 使 \(\mathcal A+\gamma M\) 一致强制。设
\[
      x=(\mathcal A+\gamma M)^{-1}\mathcal A f,\qquad v=f-x .
\]
有 \(\|x\|_{H^1}\le C\varepsilon\)，而 \(\mathcal A v=\gamma Mx\) 是小的真实体源。令 \(P\) 为去掉半径 \(r\) 盘内所有出射极点主部像的正交投影。上述投影估计给
\(\|Pf\|_2\le C\varepsilon(1+1/r)\)。按复线性延伸到两个实正交模态的复张成，至多损失常数。若极点像不足二维，便有单位向量满足 \(Pf=f\)。先取 \(r=C_0\varepsilon\) 且 \(C_0\) 足够大，再令 \(\varepsilon\to0\)，矛盾。这里正部成本为零时，(1) 已直接排除非零室模态，因全外域自由延拓和紧支撑不相容。

这一结论与第 72 轮的警告相容。这里搬运的是差室的真实零迹模态，使用了**单侧势差小**，仅有夹层外伸体积小并不提供它。对另一列外体陷获场还要另证小残差及与原有列的独立性，才可相加。
