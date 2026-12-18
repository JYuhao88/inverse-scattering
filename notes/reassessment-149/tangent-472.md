# 第 472 轮　相切的两个频率球在一张真壁上没有共同盲源

[470 逆审](strategy-470.md) · [室模返还](width-413.md) · [单方向漂移](drift-411.md)

## 1　任意重数，确定的两个调制

设 \(\Omega\) 为原题任一光滑实体，外域连通，\(\Gamma=\partial\Omega\)。固定 \(k>0,\ d\in S^2\) 实，\(p=e^{ikd\cdot x}\)。令 \(\mu=\sigma\,dS_\Gamma\)，\(\sigma\in L^2(\Gamma;\mathbb C)\) 任意。记 \(\mathcal F_k\mu(\omega)=\int e^{-ik\omega\cdot x}\,d\mu(x)\)。则
\[
       \boxed{\qquad \mathcal F_k(p\mu)=\mathcal F_k(\bar p\mu)=0
                            \ \Longrightarrow\ \sigma=0.\qquad}       \tag{1}
\]
即使 \(k^2\) 为任意重 Dirichlet 根也成立。两个流形是半径 \(k\)、中心 \(\pm kd\) 的实球面，恰在原点外切。每张上只在任一非空开片为零也够，由解析性。实密度仅需一张，因为共轭取反同时给出另一张。没有假设壁有解析性、特定曲率或星心。

## 2　降到一个有额外零迹的四阶问题

取出射核 \(\Phi_k=e^{ik|x|}/(4\pi|x|)\)，令
\[
 w_+=\bar p\,\Phi_k*(p\mu),\qquad w_-=p\,\Phi_k*(\bar p\mu),
\]
这里前置相位乘在卷积结果上。两份单层均由 Rellich 在整个外域为零，故 \(w_\pm\in H^1(\mathbb R^3)\) 支于 \(\bar\Omega\)。写 \(w_\pm=A\pm iB\)，二者的系数 \(A,B\) 可以是复数。全空间分布方程为
\[
       -\Delta A+2k\partial_d B=\mu,\qquad -\Delta B=2k\partial_d A .
\]
第二行没有壁源。取 \(\psi=(4\pi|\cdot|)^{-1}*A\)。由全空间调和及衰减，
\(B=2k\partial_d\psi\)。于是 \(\psi\) 在外域调和且沿 \(d\) 导数为零。远离包围球的整条平行直线上由衰减得零，开集唯一延拓给出整个外域为零。这里使用连通外域，不能未经证明把有界孔内的调和函数也置零。

现在 \(\psi\) 紧支且属 \(H^3(\mathbb R^3)\)，由 \(-\Delta\psi=A\in H^1\) 即知。故
\[
      (\Delta^2+4k^2\partial_d^2)\psi=\mu .
\]
\(\psi\) 和 \(X\psi=x\cdot\nabla\psi\) 都是全空间紧支 \(H^2\) 函数，在壁上迹零。可以直接在全空间配对，不用逐项推断三阶法导跳跃。写 \(E=\|\Delta\psi\|_2^2,\ T=4k^2\|\partial_d\psi\|_2^2\)。先测 \(\bar\psi\) 得 \(E=T\)，再测 \(\overline{X\psi}\) 取实部得
\[
             (2-3/2)E-(1-3/2)T=0 .
\]
确实 \(\Delta X=(X+2)\Delta,\ \partial_d X=(X+1)\partial_d\)，而紧支 \(H^1\) 函数 \(g\) 满足 \(\Re\int\bar g Xg=-3\|g\|_2^2/2\)。三维第二式单独已迫 \(E=T=0\)。故 \(\psi=0,\ \mu=0\)。

## 3　直接推论和边界

设 \(B_\Gamma\) 为该单体内部所有临界模法导的复空间，正好是 \(\mathcal F_k\) 在壁密度中的核（单层连续、跳跃及内解补零）。则
\[
              B_\Gamma\cap p^2 B_\Gamma=\{0\}.
\]
特别没有非零内模的法导在整壁上等于纯平面波乘一份实函数，即使实函数变号、有零点。有限维性又给两空间正夹角，常数可对同一壁与频率的 \(d\) 取一致，由方向球紧性。不能把此结论直接用于有两壁的夹层法导，也不能把一个零远幅和一个非零已知远幅当成两个零。此处是新的纸笔推导，不声称外部首创。
