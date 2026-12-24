# 第 1340 轮　双根夹层的一阶压力如何定向及控制角误差

[第 38 轮动量切点](../audit-20261212/round-thirty-eight-physical.md) · [第 39 轮六个二阶导数](../audit-20261212/round-thirty-nine-physical.md) · [451 复压力](work-451.md) · [496 二阶动量](plane-496.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　结果与适用范围

设 \(I\Subset O\) 是原题严格嵌套对，将坐标乘以 k 化到 \(k=1\)。在 \(W=O\setminus\bar I\) 取两个独立实 Dirichlet 模，特征值一。在任一壁 \(\Gamma\) 取它们按**实体外法向** \(\nu\) 的压力 \(p_1,p_2\)。若实重数恰二，任意实基都可。重数更高时，以下结论只筛选所指定的两相平面。实际同测时，总场在 W 的两个实相独立，由内件外域的唯一延拓和远处纯束立得。

给出一个无须知道方向的排除检验。除去一个由壁面一阶流的行列式给出的正负号，只用实、虚单层的零阶压缩、压力乘积及虚单层的一阶平移。对所有匹配者，**这个符号加上述低阶量就把实入射方向限制到至多一个点**。两份同符号近似解的方向误差有线性界。辐射 Gram 正定时，界不需要两列相位换基矩阵的条件数，还允许该矩阵在比较中逃向无穷。辐射 Gram 奇异时另给完整的定向与余量公式。

第 38 轮的动量图可留两个切点。第 39 轮已经用六个二阶内导数确定候选复轴和相位结构，再用动量定号。本稿中无需二阶单层导数，也不以候选相位结构唯一为前提。核心是对两份一阶压力方程的差，选取随两份解变动的同一个正定收缩，消掉两个不定项。它给几何预筛和定量下界，没有证明剩下的方向一定失败。

## 二　固定平面的数据

写 \(p=(p_1,p_2)^t\)，\(\Phi(x)=e^{i|x|}/(4\pi|x|)\)，以 \(\mathcal V\) 表示该核的单层。令
\[
 \begin{aligned}
 A_i(\omega)&=-\frac1{4\pi}\int_\Gamma e^{-i\omega\cdot y}p_i(y)\,dS_y,\\
 C+iJ&=\int_\Gamma p\,(\mathcal Vp)^t\,dS,\qquad
       J_{ij}=\int_{S^2}\overline{A_i} A_j\,d\omega,\\
 K_v&=\int_\Gamma (v\cdot\nu)pp^t\,dS,\qquad
 v\cdot m=2\int_\Gamma p_1\,\partial_v\Im(\mathcal V p_2)\,dS,\\
 B&=\int_\Gamma\operatorname{sym}
          \big[\nu\otimes(p_1\nabla_\Gamma p_2-p_2\nabla_\Gamma p_1)\big]\,dS .
 \end{aligned}                                                        \tag{1}
\]
取实 \(v\in\mathbb R^3\)，sym 取转置平均。\(C,J,K_v\) 实对称，\(J\succeq0\)，J 的两种写法由球面指数积分得。对 \(z=a+i b\in\mathbb C^2\)，记
\[
       q=p^t z,\qquad A_q=\sum z_i A_i,\qquad
       R=[a,b],\qquad D=\det R,\qquad
       S=D R^{-t}R^{-1},\qquad
       E=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
\]
若 q 是真压力，则 D 非零，S 为对称定号阵，\(\det S=1\)。这里 D 只表示行列式。将 z 乘任意非零复数不改 S。定义
\[
                    L_C(S)=S E C-C E S .
\]

**必要条件。** \(J\ne0\)，\(B\) 可逆，并有
\[
 \boxed{\quad \sigma=-\operatorname{sign}\det B,\qquad
       \sigma S>0,\quad\det S=1,\qquad
       K_v=(v\cdot m)S+(v\cdot d)\big(L_C(S)-2J\big)\quad(\forall v).\quad} \tag{2}
\]
特别若 \(K_v\) 所张成的矩阵空间为三维即排除，这一条在[第五轮](../audit-20261212/round-five-pressure.md)已有。以下保留整个 (2)。

**证明。** 真实压力在实体内部满足 \(\mathcal V q=e^{id\cdot x}\)。这是把内侧平面波与外侧负散射场拼接，法导跳跃给密度 q。若 \(J=0\)，则 \(A_q=0\)，由 Rellich 得真散射场为零，与零迹矛盾。对实 v 写
\[
       D_v=\int_\Gamma p\,(\partial_v^-\mathcal Vp)^t\,dS
                  =H_v-\tfrac i2(v\cdot m)E .
\]
减号为实体内迹，虚部的符号由 (1) 及奇核反对称得。实部满足 \(H_v+H_v^t=K_v\)，由内法导半跳和主值反对称得，详见 [451](work-451.md)。因此
\[
                 D_v z=i(v\cdot d)(C+iJ)z .
\]
有 \((-ES)z=i z\)，因为 \(-ES=R(-E)R^{-1}\)。用此代入，把等式两边改成实矩阵作用于 z。a,b 独立，故两实矩阵相等，
\[
               H_v-\tfrac12(v\cdot m)S
                          =(v\cdot d)(-C E S-J).                       \tag{3}
\]
与转置相加得 (2) 的矩阵式。

核对符号时只需 [496 §一](plane-496.md) 的通量式
\[
      D B=\int_{S^2}(\omega\omega^t-dd^t)|A_q|^2\,d\omega .             \tag{4}
\]
确实对 \(\partial_v U\) 在外域取虚部通量。壁值为 \((v\cdot\nu)q\)，法导为 \(v_T\cdot\nabla_\Gamma q\) 加实数倍的壁值，由零迹和方程得到。壁通量即 \(D\,v^t B v\)。远处入射系数为 \(i v\cdot d\)，出射远幅为 \(i(v\cdot\omega)A_q\)，故大球通量极限是右端对 v 的二次型，用原场光学式 \(4\pi\Im A_q(d)=\int|A_q|^2\)。右端在 \(d^\perp\) 上正定，在 d 上严格负，因非零远幅在某开片非零。因此 \(\operatorname{sign}D=-\operatorname{sign}\det B\)，得 (2)。后续定向只用 (4) 的符号，不再要求候选满足整个 (4)。

## 三　两份候选的方向比较

固定 (1)。设 \(|d|=1\)，S 满足 (2) 的行列式及定号条件，记误差
\[
    \epsilon(d,S)=\sup_{|v|=1}
      \big\|K_v-(v\cdot m)S-(v\cdot d)(L_C(S)-2J)\big\|_{\rm op}.
\]
取两份这样的 \((d,S),(d',S')\)。置 \(Z=\sigma(S+S')^{-1}>0\)。有
\[
   \operatorname{tr}(Z(S-S'))=0,\qquad
   \operatorname{tr}\big(Z L_C(S+S')\big)=0 .                         \tag{5}
\]
第一式由 \(\det S=\det S'\)，因为二阶阵的伴随矩阵对矩阵线性，混合的两项相抵。第二式用迹的循环性。

若 \(d\ne d'\)，取 \(v=(d-d')/|d-d'|\)。此时 \(v\cdot d=-v\cdot d'=|d-d'|/2\)。将两份右端相减，与 Z 配对。由 (5)，只余 \(-2|d-d'|\operatorname{tr}(ZJ)\)。于是
\[
 \boxed{\qquad
  2\frac{\operatorname{tr}(ZJ)}{\operatorname{tr} Z}\,|d-d'|
                      \le\epsilon(d,S)+\epsilon(d',S').\qquad}        \tag{6}
\]
\(J\succeq0,\ J\ne0\) 保证左端系数严格正，包括秩一情形。这证明了精确方向至多一个。若 \(J>0\)，可将系数换成 \(2\lambda_{\min}(J)\)。特别选取 J 正交归一基时系数恰为二。也可在任一基下用
\(\sup_v\|J^{-1/2}\mathcal R_v J^{-1/2}\|_{\rm op}\)（单位 v，\(\mathcal R_v\) 表示定义 \(\epsilon\) 时范数内的残差矩阵），同样得到系数二。没有要求 C 定号或可逆。

这还给出真正的全方向误差检验。记固定解平面上
\[
     e(d)=\inf_{\sigma S>0,\ \det S=1}\epsilon(d,S).
\]
\(J>0\) 时，
\[
                  e(d)+e(d')\ \ge\ 2\lambda_{\min}(J)|d-d'|.         \tag{7}
\]
因为两次取下确界可以独立进行。无需认为下确界可达。给定一次试算 \((d_*,S_*)\)，任一真匹配方向与 \(d_*\) 的弦距至多 \(\epsilon(d_*,S_*)/(2\lambda_{\min}(J))\)。对几何中两份不同的 \(K\) 但同一 \(m,C,J,\sigma\)，(6) 右端可加 \(\sup_{|v|=1}\|K_v-K'_v\|\)，证明不变。这里不把这种误差估计称为未知几何对远场的稳定性。

## 四　不辐射核及剩余相位

若 \(\operatorname{rank}J=1\)，选第一基向量为不辐射荷，保留 (1) 的定义，故 \(J=\operatorname{diag}(0,j)\)，\(j>0\)。第一荷的出射层在外部为零，在壁上也为零。故 \(C=\operatorname{diag}(0,c)\)。正弦核的球面积分还给 \(m=0\)。记 \(\mathbf K_{ij}\cdot v=(K_v)_{ij}\)，则 (2) 简化为
\[
      \mathbf K_{11}=0,\qquad
      \mathbf K_{12}=-c S_{11}d,\qquad
      \mathbf K_{22}=-2(j+c S_{12})d.                                \tag{8}
\]
\(c=0\) 时由最后一式定向，方向误差界 (6) 左端系数可直接改为 \(2j\)。\(c\ne0\) 时 \(\mathbf K_{12}\ne0\) 是必要的，方向由它及 \(\sigma\) 确定。且 \(S_{11},S_{12}\) 由 (8) 确定，\(S_{22}\) 由行列式确定。对真匹配，(4) 给
\[
             |S_{11}|\ge\|B\|_{\rm op}/j .
\]
事实上 \(|A_q|^2=|z_2|^2 |A_2|^2\)，\(|z_2|^2/|D|=|S_{11}|\)，而两个单位向量投影之差的算子范数至多一。若只给近似候选另加这个必要标量下界，则在 \(c\ne0\) 时，(6) 左端系数可改为 \(|c|\|B\|_{\rm op}/j\)。因为 \(S_{11},S'_{11}\) 同号且
\[
       |S_{11}d-S'_{11}d'|^2
              =(S_{11}-S'_{11})^2+S_{11}S'_{11}|d-d'|^2 .
\]

对任意辐射秩，方向确定后若 (2) 有两份不同 S，它们的差 \(Y=S-S'\) 必可逆。确实两个同号定号阵同时合同成同号的单位阵与 \(\operatorname{diag}(r,1/r)\)（同时负定时两者同乘负一），\(r>0,\ r\ne1\)。将方程之差乘 \(Y^{-1}\) 取迹，\(\operatorname{tr}(Y^{-1}L_C(Y))=0\)，得 \(m=0\)。于是 \(L_C(Y)=0\)，即 \(E C Y^{-1}=Y^{-1} C E\)，解二阶阵的元素得 \(Y^{-1}C\) 为标量阵。因此 \(m\ne0\) 或 C 为非零半正定或非零半负定阵时，S 也至多一个。若 C 不定，只可能在一条平行 C 的仿射直线上取 S，行列式给至多两个。若再保留实部反对称的读数，即用完整 (3)，差式给 \(C E Y=0\)，故除 \(C=0,\ m=0\) 外 S 也唯一。S 已知时 z 的复系数线就是 \(-ES\) 的 \(i\) 特征线。退化情形即使相位结构没有确定，方向比较仍成立。

## 五　作为固定对的检验

只需在对称的二阶未知阵 S 和实单位向量 d 中解 (2)，这是实系数有限多项式等式和严格不等式。无解即排除该双根夹层的一切方向。已有一份解时，(6) 或 (8) 排除其余方向。给出候选并不意味着同测。尤其在 (3) 也判定了系数线时，尚需定复比例并验证整壁压力，不能把压缩关系直接当作内域平面波恒等式。[第 528 轮](allwords-528.md) 已给任何预置有限刚体矩都可能通过的真夹层。上述定向仍未排除这个剩余方向，也未排除一般严格嵌套。
