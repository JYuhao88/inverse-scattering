# 第四十一轮　单张物理壁的一阶半正定检验

[完整壁拼接](round-thirty-eight-assembly.md) · [二列秩判据](round-thirty-nine-rank.md) · [上一轮的辅助场方向信息](round-forty-room.md) · [早期微分稳定空间](differential-core.md)

**结论。** 固定两个不同实体与一个正频率，先完成两张物理壁的线性拼接。在任意一张原壁上用四个映射计算四个厄米矩阵，就能写出下述二择。

* 若式 (4) 有严格正定解，则没有任何实单位方向给出同测。
* 否则式 (3) 有归一化零成本解。每个这样的解都精确分解为若干个真实匹配方向的物理解，分解中没有虚方向，也没有只能由方向混合实现的额外解。

这一步无需预选模态中的两相平面，无需先求微分稳定核，也不要求负单层远幅映射单射。关键是用有界实体内的三条守恒流和一条 Rellich 恒等式，从壁面上一阶方程恢复体内的一阶方程。**仍需为任意不同几何构造严格正定证书，或实际构造一个零成本解。** 本轮没有解决这最后一步。

## 1　输入和四个矩阵

给定 \(k>0\)，两个不同的三维有界、非空、连通、光滑声软域 \(D_1,D_2\)，各自的外域 \(X_i=\mathbb R^3\setminus\overline D_i\) 连通。匹配指两者在同一束 \(e^{ikd\cdot x}\) 下、总场零 Dirichlet 迹、散射修正满足 Sommerfeld 出射条件时，按 \(e^{ikr}/r\) 归一的全方向复远场相等。\(d\) 是实单位向量。

令 \(G\) 是 \(X_1\cap X_2\) 的无界分支，\(K=\mathbb R^3\setminus\overline G\)，\(Q_i=K\cap X_i\)，\(\Gamma_i=\partial D_i\)。[完整壁拼接定理](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)已经排除 \(K\) 不连通，或 \(\Gamma_1\cap\Gamma_2\cap\overline G\) 含某一物理壁相对开片的情形。其余情形按下式取完整复拼接空间 \(E\)。置 \(P=-\Delta-k^2\)，令 \(w_i\) 属于 \(Q_i\) 的 \(H^1_0\) 弱 Dirichlet 核，\(W_i\) 为全空间零延拓，\(q_i\) 为光滑复壁密度。要求
\[
  PW_i=-q_i\delta_{\Gamma_i}\quad\text{于 }K,\qquad
  P(W_1-W_2)=-q_1\delta_{\Gamma_1}+q_2\delta_{\Gamma_2}
                 \quad\text{于 }\mathbb R^3 ,
\]
其中 \(\delta_{\Gamma_i}\) 用面积测度。\(E\) 的复维数记为 \(m\)。这不是各室重数的直接相加。若 \(m=0\) 则无匹配。

取 \(m>0\)，在 \(E\) 任取复线性坐标 \(z\in\mathbb C^m\)，任选 \(D_1,D_2\) 中的一体 \(D\)，写 \(\Gamma=\partial D\)，\(\nu\) 指向其外域，\(q_z\) 为对应完整密度。令
\[
 f_z=S_D^+q_z\big|_D,\qquad
 S_D^+q_z(x)=\int_\Gamma\frac{e^{ik|x-y|}}{4\pi|x-y|}q_z(y)\,dS_y .
\]
由拼接定理，\(W_i+S_i^+q_i\) 与 \(i\) 无关，且在连通 \(K\) 中满足 Helmholtz 方程。限制到 \(D\) 得 \(f_z\)，所以 \(z\mapsto f_z\) 单射。若 \(f_z\) 在 \(D\) 为非零常数乘 \(e^{ikd\cdot x}\)，即在整个 \(K\) 成立，故 \(z\) 为该方向实际匹配元组的非零常数倍，反之亦然。至此用完所有跨壁信息。后文只在光滑的 \(D\) 上计算。

用 \(G_D\) 表示取出射外 Dirichlet 解的远幅。四个映射为
\[
 \begin{aligned}
  (Bz)(\omega)&=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q_z(x)\,dS_x,\\
  T_jz&=\omega_j Bz-\frac1{ik}G_D(\nu_j q_z),\qquad 1\le j\le3 .
 \end{aligned}                                                        \tag{1}
\]
记 \(\gamma\) 为从 \(D\) 内取值迹。由于法导内减外为 \(q_z\)，切导连续，层势外部远幅为 \(-Bz\)，有
\[
             Bz=-G_D(\gamma f_z),\qquad
           T_jz=-\frac1{ik}G_D(\gamma\partial_j f_z).
\]
二式的负号相同。特别地，真实匹配列满足 \(T_jz=d_jBz\)。

可取完整球面或任意非空开角窗的 \(L^2\) 内积。对每个 \(j\)，任意 \(B,T_j\) 的列组合若在所选范数下为零，远幅解析性和 Rellich 唯一性保证对应的完整 Dirichlet 迹为零。也可在角窗中取几乎任意 \(2m\) 个方向，用读数的欧氏内积。因为每个 \([B,T_j]\) 的列空间维数 \(r_j\le2m\)，可逐点降低评价的核直到为零。相应 \(r_j\) 阶子式是球面乘积上的非恒零解析函数，零集测度为零。三个 \(j\) 同时成立。这里的读数是给定候选实体后计算的**辅助远幅**，原问题只使用同一束入射。

形成四个 \(m\) 阶厄米矩阵
\[
    M=B^*B+\sum_{j=1}^3 T_j^*T_j,\qquad
    K_j=B^*T_j+T_j^*B .                                                \tag{2}
\]
有 \(M>0\)。事实上 \(Bz=0\) 且 \(T_jz=0\) 对所有 \(j\) 成立会使 \(f_z\) 的完整 Cauchy 数据为零，内部延拓给 \(f_z=0\)，再得 \(z=0\)。单独的 \(B\) 可以有核。

## 2　无需指定平面的两个检验

取 \(m\) 阶厄米未知量 \(X,Y_1,Y_2,Y_3\)，定义
\[
 H=\begin{pmatrix}
     X&Y_1&Y_2&Y_3\\ Y_1&X&0&0\\Y_2&0&X&0\\Y_3&0&0&X
   \end{pmatrix},
 \qquad
 L=\operatorname{Tr}(MX)-\sum_j\operatorname{Tr}(K_jY_j).
\]
**有匹配的等价条件**是
\[
        H\succeq0,\qquad \operatorname{Tr}(MX)=1,\qquad L=0 .           \tag{3}
\]
若要检验指定方向 \(d\)，再加 \(Y_j=d_j X\)。若不指定，全部未归一化零成本解都是
\[
             X=\sum_d z_d z_d^*,\qquad
             Y_j=\sum_d d_j z_d z_d^* ,
\]
其中可取恰好 \(\operatorname{rank}X\) 个互异的真实匹配方向，\(z_d\) 为相应物理元组的非零常数倍。反过来，每个这样的和均满足 \(H\succeq0,\ L=0\)，因为单项情形的标量 Schur 补为 \(1-|d|^2=0\)，且 \(T_j z_d=d_j Bz_d\)。

**排除所有实方向的等价条件**是存在 \(4m\) 阶厄米矩阵 \(Z\)，按 \(0,1,2,3\) 分块，满足
\[
 \boxed{\quad Z\succ0,\qquad \sum_{i=0}^3Z_{ii}=M,\qquad
                  Z_{0j}+Z_{j0}=-K_j\quad(1\le j\le3).\quad}         \tag{4}
\]
例如拿到一份有严格裕量的证书后，若四个 Gram 组合的误差分别为 \(\delta M,\delta K_j\)，在 \(Z_{00}\) 加 \(\delta M\)，在 \(Z_{0j},Z_{j0}\) 各减 \(\delta K_j/2\)。只要
\(\|\delta M\|+\tfrac12\sum_j\|\delta K_j\|<\lambda_{\min}(Z)\)，新证书仍严格正定。此项直接误差估计未另送审。它假定拼接空间维数及所用坐标已确定，没有包括漏掉模态的误差。

## 3　单层远幅有核时的因子分解

设 \(H\succeq0\)。若 \(X=0\) 则 \(H=0\)。否则分解 \(X=CC^*\)，\(C\) 满列秩 \(r=\operatorname{rank}X\)。正半定性保证每个 \(Y_j\) 消去 \(\ker X\)，故
\[
       Y_j=CD_jC^*,\qquad D_j=D_j^*\in\mathbb C^{r\times r}.
\]
此处 \(D_j\) 表示矩阵。由 \(C^*\) 满射，把 \(H\) 的 \(X,Y_j\) 换成 \(I,D_j\) 后仍正半定。对后三块取 Schur 补，
\[
                      E_0=I-\sum_j D_j^2\succeq0.
\]
尚不知道这些矩阵是否交换。直接展开式 (2)，
\[
       L=\sum_j\|T_j C-B C D_j\|_{\rm HS}^2
                       +\|BC E_0^{1/2}\|_{\rm HS}^2 .                 \tag{5}
\]
这说明 \(L\ge0\)。若等号成立，按 \(C\) 的列 \(C_s\) 组成一行函数
\(f=(f_{C_1},\ldots,f_{C_r})\)。由第 1 节的远幅与内侧值迹关系，式 (5) 给出
\[
          \partial_j f=ik fD_j,\qquad fE_0^{1/2}=0
                        \quad\text{于 }\Gamma .                       \tag{6}
\]
因此壁面上
\[
         |\nabla f|^2=k^2|f|^2,\qquad
         \Re[(\partial_\nu f)f^*]=0.                                  \tag{7}
\]
即使 \(B\) 有核，也能由最后一个平方项推出 (7)，无须从 \(BCE_0^{1/2}=0\) 直接断言 \(E_0=0\)。

## 4　把壁面关系推入体内

以下无下标的积分都在 \(D\) 中。首先由 Green 公式、Helmholtz 方程和 (7) 得
\[
                       \int|\nabla f|^2=k^2\int |f|^2.                \tag{8}
\]
对每个 \(j\)，引入实向量场
\[
             J_\ell^{(j)}=\Im[(\partial_\ell f)D_jf^*].
\]
它无散度，因为 \((\Delta f)D_j f^*\) 及
\(\sum_\ell(\partial_\ell f)D_j(\partial_\ell f)^*\) 为实数。对 \(x_j J^{(j)}\) 用散度定理并求和。由 (6)，在壁面上 \((\partial_j f)^*=-ikD_jf^*\)，于是
\[
 \begin{aligned}
  \int\sum_j J_j^{(j)}
     &=\int_\Gamma\sum_j x_j\Im[(\partial_\nu f)D_j f^*]\\
     &=\frac1k\int_\Gamma\Re[(\partial_\nu f)(x\cdot\nabla f)^*].
 \end{aligned}                                                        \tag{9}
\]
核对右端采用应力张量
\[
 P_{\ell j}=2\Re[(\partial_\ell f)(\partial_j f)^*]
                   -\delta_{\ell j}(|\nabla f|^2-k^2|f|^2).
\]
求导直接得 \(\sum_\ell\partial_\ell P_{\ell j}=0\)。由 (8)，
\[
 \int\operatorname{Tr}P
   =\int(-|\nabla f|^2+3k^2|f|^2)=2k^2\int |f|^2.
\]
由散度定理，同一积分等于 \(\int_\Gamma\sum_{\ell,j}\nu_\ell P_{\ell j}x_j\)。其中标量对角项由 (7) 在壁上逐点为零，故余项恰等于 (9) 右端的 \(2k\) 倍。得到
\[
                     \int\sum_j J_j^{(j)}=k\int|f|^2.                \tag{10}
\]
这里 \(\nu\) 是**有界实体的外法向**。整个计算无需 \(x\cdot\nu\) 定号。

将 (8)、(10) 代入体积残差，
\[
 \begin{aligned}
  \sum_j\int|\partial_j f-ik fD_j|^2
    &=\int|\nabla f|^2+
           k^2\int f\Big(\sum_jD_j^2\Big)f^*
           -2k\int\sum_j J_j^{(j)}\\
    &=-k^2\int fE_0 f^*\le0 .
 \end{aligned}                                                        \tag{11}
\]
两边均为零。因此 (6) 在整个 \(D\) 内成立。

## 5　精确提取方向与严格对偶

由于 \(C\) 满列秩且 \(z\mapsto f_z\) 单射，\(f\) 的各列作为 \(D\) 中函数线性独立。这使 \(fE_0^{1/2}=0\) 推出 \(E_0=0\)。对体内方程交换两次微分，
\[
             f(D_iD_j-D_jD_i)=0.
\]
再用列独立知三个厄米矩阵两两交换。取同时酉对角化矩阵 \(U\)，则 \(fU\) 每列 \(g\) 满足
\[
             \partial_jg=ikd_jg,\qquad
                 d_j\in\mathbb R,\qquad \sum_j d_j^2=1 .
\]
由 \(D\) 连通，\(g\) 为非零常数乘 \(e^{ikd\cdot x}\)。两列若方向相同就会相关，故方向互异，\(CU\) 的各列正是第 2 节的 \(z_d\)。若指定 \(Y_j=d_j X\)，由 \(C\) 满列秩先得 \(D_j=d_j I\)，所以只可能有这一方向。式 (2) 中 \(M>0\) 保证每个非零可行射线都能作 (3) 的归一化。

为证 (4)，取上述 \(H\) 的实线性空间 \(\mathcal W\)，其满足 \(L=0\) 的子空间记为 \(\mathcal W_0\)。若无匹配，则 \(\mathcal W_0\) 与正半定锥只交于零。把迹一正半定矩阵组成的紧凸集投到 \(\mathcal W_0^\perp\)，取离原点最近的向量 \(Z\)。由极小性，\(Z\) 对原紧凸集上任一元素的迹配对至少为 \(\|Z\|_{\rm HS}^2>0\)，故 \(Z\succ0\)。它在 \(\mathcal W\) 上给出的泛函为 \(L\) 的倍数，测试 \(X=I,Y_j=0\) 即知倍数为正。除以这个倍数，用任意 \(X,Y_j\) 比较 \(\operatorname{Tr}(ZH)=L\) 的系数便得 (4)。反之，(4) 使任何非零 \(H\succeq0\) 均有 \(L>0\)。

[Danus 事实 aa5b8f07c45e8026 与原证明](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md) · [审稿 5394b09cf33d7c26](../../experiments/danus/signed-runs/round41-cross/verification.json) · [原生回执](../../experiments/danus/signed-runs/round41-cross/receipt.json) · [哈希清单](../../experiments/danus/signed-runs/round41-cross/SHA256SUMS)

第 1 至 5 节的主定理已获独立 AI 文字审稿通过。这里没有把 PDE 的 Green 公式、应力张量或物理拼接认作 Lean 内核已证。

## 6　书面推论与反向测试

本节未另行送审。

### 6.1　用内侧迹，或将辅助取样减少到 \(m+1\) 个方向

若已有完整壁面单层势，也可在 (2) 中改用
\[
            Bz=\gamma f_z,\qquad T_jz=\gamma\partial_j f_z/(ik)
\]
及壁面面积 \(L^2\) 内积。此时 (5) 直接给 (6)，不需要解任何辅助外域 Dirichlet 问题。仍须从两张壁构造完整 \(E\)。

保留辅助远幅时，取样可以减至几乎任意 \(m+1\) 个方向。因为每个 \(D_j\) 可**分别**酉对角化，要从 (5) 推出 (6)，只需评价在 \(\operatorname{ran}B\) 以及所有
\[
                   \operatorname{ran}(T_j-\lambda B),
                      \qquad \lambda\in\mathbb R
\]
上各自单射。这不需预设三矩阵同时对角化。正定性 \(M>0\) 也只用到 \(B\) 和 \(\lambda=0\)。

固定 \(j\)，记 \(r(\lambda)\le m\) 为上述后一映射的秩，\(r\) 为其最大值。函数均在至多 \(2m\) 维的固定解析函数空间内，因此 \(r(\lambda)=r\) 只可能在有限多个参数处失效，可取一个非恒零的 \(r\) 阶多项式子式。若 \(r=0\) 则无需取样。记前 \(t\) 行评价后的秩为 \(r_t(\lambda)\)。对几乎每组前 \(t\) 个样本有以下两条性质。

1. 除有限个参数外，\(r_t(\lambda)=\min(t,r)\)。固定一个最大秩参数即知一般样本可在该点取得此秩，再用多项式子式。
2. 对所有 \(\lambda\)，有 \(r_t(\lambda)\ge\min(t,r(\lambda))-1\)。逐行归纳，若前 \(t-1\) 行已达 \(\min(t-1,r(\lambda))\)，此界自动成立。否则只涉及前一步有限个例外值。在每个此类值上，若上一组评价尚未分离该像空间，下一行几乎必使秩增加一，因为有非零实解析函数尚在前面所有行的核中。

这里逐次用 Fubini 即可。坏样本集的可测性也可由多项式子式给出，将 \(\lambda\) 限制在紧区间、所有非零条件分成模长至少 \(1/l\) 的可数并，再投影闭条件。到 \(t=r\) 时各例外至多缺一秩，下一行同时补齐。\(m+1\) 行也足以分离 \(\operatorname{ran}B\)，且对三组 \(j\) 可同时选取。

### 6.2　不能任意删去最后一个平方项

取 \(k=1\)，令 \(b\in(\pi,3\pi/2)\) 为 \(\tan b=b\) 的根，\(a=b-\pi\)。用半径 \(a,b\) 的同心球组成严格嵌套对。夹层
\[
                       w(r)=\sin(r-a)/r
\]
是正的 Dirichlet 首模态，内外法导均为常数。它的零延拓以及两张原壁的相应法导满足第 1 节拼接式，故为非零拼接列。在外球上取 \(D\)。对应内场为非零常数乘 \(j_0(r)=\sin(r)/r\)，由球对称及内部单射性即知。由于 \(j_0'(b)=0\)，而 \(j_0(b)\ne0\)，此列有 \(T_j=0\) 且 \(B\ne0\)。

于是取 \(X=1,\ Y_j=0\)，式 (5) 中前三个平方同时为零，最后一项严格正。若删去该项就会把这个球壳误判为通过。它没有真实匹配，因为任何匹配都在夹层产生实虚两个独立模态，而正的首模态是单的。实虚独立可由延拓至无穷后沿 \(d\) 的反向振荡直接验证。该例仅反驳弱化后的条件。
