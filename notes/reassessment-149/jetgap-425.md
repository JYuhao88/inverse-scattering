# 第 425 轮　可预选的一点有限阶实射流与真实复零迹误差

[一维分相](arcs-423.md) · [精确次数](quartic-424.md) · [谱窗](phases-266.md) · [壁源总量](escape-406.md)

## 1　任意固定严格嵌套上的显式试验

设 \(I\Subset O\)，\(W=O\setminus\bar I\)，\(\Gamma=\partial O\)。不假设同测。令 \(U=U_I=p+S\) 为内件的物理总场。取任何已知上界
\[
         Q\ge\frac{1}{4\pi}\|\partial_{\nu_I}U\|_{L^1(\partial I)} .
\]
允许使用单独的内件正问题。选 \(x\in W\)、单位向量 \(v\)，使
\[
 \delta=x\cdot v-\sup_{y\in I}y\cdot v>0,\qquad |v\cdot d|\ge b>0 .
\]
例如 \(v=d\) 时可从内件支撑点沿 \(d\) 移动半个净距。取
\[
 T=2Q+\pi/(kb),\quad B=T+\delta/2,\quad \rho=T/B,\quad
 M=e^{kB}(1+2Q/\delta).
\]
用 \(\zeta=((t-T)/B+\rho)/(1+\rho(t-T)/B)\) 把 \(|t-T|<B\) 映到单位盘，\(t=0,T\) 分别到 \(0,\rho\)。取任意整数 \(N\ge1\) 使
\[
             M\rho^{N+1}/(1-\rho)\le1/4,\qquad
                       c=\sqrt{1-\rho^2}/4 .                          \tag{1}
\]
定义 \(J_v f=([\zeta^j]f(x+t(\zeta)v))_{0\le j\le N}\)。下面只取真实解的 Taylor 系数，稍后指定一般 \(L^2\) 输入的延拓。则
\[
        \inf_{|\alpha|=1}\|J_v\Re(\alpha U)\|_{\ell^2}\ge c .          \tag{2}
\]

**证明。** 对壁点 \(y\) 写 \(a=(x-y)\cdot v\ge\delta,\ l=|(x-y)-av|\)。复距离 \(r=\sqrt{(t+a)^2+l^2}\) 在此盘用正实部根，且
\(\Re r\ge\Re t+a>\delta/2,\ |\Im r|\le|\Im t|\)。
确实 \(l=0\) 时等号，加 \(l^2\) 只会增大主根实部，实虚部乘积不变。用实轴上的 \((\alpha U+\bar\alpha\bar U)/2\) 两项各自解析延拓，后者用反号指数及共轭密度，得模至多 \(M\)。在实区间 \([2Q,T]\)，有 \(|S|\le Q/(t+\delta)<1/2\)，任何旋相的实入射在这段上某处模为一。因此实相模至少 \(1/2\)。Cauchy 系数界和 (1) 舍掉至多 \(1/4\)，有限和用 Cauchy–Schwarz 得 (2)。此论证只沿支撑方向半线，不要求反向穿过实体后延拓。

**不依赖入射方向的预选。** 同一 \(x\) 的严格支撑不等式在 \(v\) 的一个开帽内保持。任选三条线性独立单位向量 \(v_j\) 于其中，取 \(\delta\) 为三余量最小值，令 \(b=\sigma_{\min}([v_j^{\mathsf T}]_{j=1}^3)/\sqrt3>0\)。每个实方向总有一条线对全部实相同时给 (2)。若 \(Q\) 也对方向一致，\(N,c\) 均可预选。取 (1) 的最小允许阶只需
\(O(1+(1+T/\delta)[kB+\log(4(1+2Q/\delta)/(1-\rho))])\)，
因 \(-\log\rho\ge1-\rho\)。该规模不保证数值条件良好。

## 2　真夹层谱窗的第二奇异值

先取 \(E\subset L^2(W;\mathbb R)\) 为恰在 \(k^2\) 的 Dirichlet 实特征空间。若同测，则 \(U\) 在 \(\Gamma\) 上为零，故由 (2) 有
\[
    c\le s_2(J_v|_E)\,L,\qquad
          L=|W|^{1/2}+Q\sqrt{4\pi\,\operatorname{diam}O}.              \tag{3}
\]
这里 \(s_2\) 以室内二范数和读数欧氏范数计算，维数不足二时取零。因 \(U\) 的两实列映射 \(A:\mathbb R^2\to L^2(W;\mathbb R)\) 的范数至多 \(\|U\|_{L^2(W)}\le L\)，后一个界由对壁源用 Minkowski 和球内 \(1/r^2\) 积分。现在用 \(s_2(J_v A)\le s_2(J_v|_E)\|A\|\)。特别在二重或更高重数时，若所有实模在 \(x\) 的这段方向射流都共线或近到违反 (3)，即排除此束。

对一般谱窗须明确如何读系数。选光滑实径向核 \(\eta\) 支在半径小于 \(\operatorname{dist}(x,\partial W)\) 和 \(\pi/k\) 的球内，归一使 \(\int\eta(y)j_0(k|y|)dy=1\)。在 \(x\) 附近，卷积在真实 \(k\) 解上恒等，由球均公式直接得到。定义 \(\mathcal J_v f\) 为 \(J_v(\eta*f)\)，只用零点的有限阶链式法则，卷积不要求解析。于是对 \(L^2(W)\) 输入有有限秩有界算子，范数可由各读数核的 Gram 矩阵最大特征值开方得到。窗内其他频率都必须用此修正读数。


## 3　不假设同测时的零迹误差

现取任意有限 Dirichlet 谱窗 \(E\) 包含 \(k^2\) 的全重数（若无根可取空），投影为 \(\Pi\)。记
\[
 a=\sup_{\lambda\notin E}|\lambda-k^2|^{-1},\qquad
 b_1=\sup_{\lambda\notin E}\sqrt\lambda/|\lambda-k^2|,
\]
上确界取窗外特征值。选实光滑向量场 \(Y\) 在 \(\Gamma\) 为外法向，内壁为零，导数矩阵取算子范数。令
\[
 D_E^2=2\|Y\|_\infty b_1+2\|DY\|_\infty b_1^2+
        \|\operatorname{div}Y\|_\infty(b_1^2+k^2a^2).
\]
则真实复迹满足
\[
 \boxed{\quad
 c\le L\,s_2(\mathcal J_v|_E)
                +\|\mathcal J_v\|D_E\,\|U|_\Gamma\|_{L^2(\Gamma)} .
 \quad}                                                               \tag{4}
\]
给定 (1) 的截断，所有常数均有明确输入。此式不把远场小误差直接当成近场小误差。

**核对。** 任取实 \(f\) 单位二范数，令零 Dirichlet 解 \(u\in E^\perp\) 满足 \((-\Delta-k^2)u=(1-\Pi)f\)。谱展开给 \(\|u\|\le a,\|\nabla u\|\le b_1\)。以 \(2Y\cdot\nabla u\) 乘后分部积分，边界项为 \(-\int_\Gamma|\partial_\nu u|^2\)，体项为
\[
    2\int \nabla u\cdot DY\nabla u-
             \int(\operatorname{div}Y)(|\nabla u|^2-k^2u^2).
\]
故 \(\|\partial_\nu u\|_\Gamma\le D_E\)。由 Green 公式及 \(U\) 在内壁已零，
\(\|(1-\Pi)A\|_{\rm op}\le D_E\|U|_\Gamma\|_2\)。
将 \(\mathcal J_v A\) 分成投影与余项，第二奇异值至多为投影项第二奇异值加余项范数，即得 (4)。各步可先对有限谱和做再取极限。

**限度。** 单一 \(v\) 在 (2) 中用到了入射方向投影下界，预选三向时只有至少一向成功。即使 \(E\) 很大仍可检验 (4)，但若第二奇异值不小，不能据此排除。单件的 \(Q\) 上界与窗外谱隔离也需要认证。结果为内部纸笔及 AI 推导。
