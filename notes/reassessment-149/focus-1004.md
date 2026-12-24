# 第 1004 轮　用共同的远端声软环体聚焦同一束平面波

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [子午环的双壁隐函数与环核](meridian-proposal.md)

**纸笔推导，已作独立 AI 逐式复核，待外审。** 下文只放宽实体连通性。保留原题的纯入射、真空、声软边界、三维 Sommerfeld 条件、每组外域连通和全方向复远幅精确相等。这里会出现两组完全相同的远端分量，不能删去。原题的连通版本仍待判定。

## 1　主张和尺度

对每个 \(k>0,d\in S^2\)，有两个严格嵌套的实解析实心环体 \(I\Subset O\)，以及有限个两两闭包不交且与 \(\bar O\) 不交的实解析实心环体 \(C_1,\ldots,C_N\)。它们都绕同一根平行于 \(d\) 的轴旋转对称。设
\[
 C=\bigcup_{j=1}^N C_j,\qquad D_1=I\cup C,\qquad D_2=O\cup C .
\]
则对唯一入射 \(e^{ikd\cdot X}\)，有 \(a_{D_1}=a_{D_2}\not\equiv0\)。每组外域连通，实体各有 \(N+1\) 个分量。可使两个中心截面任意接近下述两个给定圆，远端截面全为圆。这里严格嵌套仅指 \(I,O\)。

归一化到 \(k=1,d=e_3\)。先研究平面截面 \((x,y)\)，入射 \(P(x,y)=e^{iy}\)。记 \(X=(x,y)\)，\(e(t)=(\cos t,\sin t)\)。中心使用[子午环稿](meridian-proposal.md) §§2–4 的两圆图，记 \(a,b\) 为 \(J_1\) 前两个正零，\(c=b^2/a\)，\(\ell=\log(b/a)\)。目标局部场为
\[
 U_0(X)=J_1(r)e^{i\theta},\qquad x+iy=re^{i\theta}.
\]
让距离为 \(L\) 的 \(N=10L\) 个微小声软盘在这束 \(P\) 下产生接近 \(U_0-P\) 的局部场。先固定精度，取充分大的正整数 \(L\)，再固定所有截面参数，取充分大的绕轴半径 \(R\)。最后在**有限** \(L,R\) 上解中心两壁的全部零迹方程。下文的 \(L\) 与子午环稿所用的对数宽度 \(\ell\) 不同。

## 2　离散传播矩阵

二维出射核写作
\[
 G(r)=\tfrac i4H_0^{(1)}(r),\qquad
 G(r)=\gamma r^{-1/2}e^{ir}+O(r^{-3/2}),\qquad
 \gamma=e^{i\pi/4}/\sqrt{8\pi}.
\]
大参数式在正实轴附近的固定宽复带上也成立，各固定阶导数为 \(O(r^{-1/2})\)，见 [DLMF 10.17](https://dlmf.nist.gov/10.17)。在原点附近由 [DLMF 10.8](https://dlmf.nist.gov/10.8) 有
\[
 G(r)=-\tfrac1{2\pi}\log r+c_0+O(r^2(1+|\log r|)),
\]
余项一阶导数为 \(O(r(1+|\log r|))\)。

取 \(t_j=2\pi j/N,\ Y_j=L e(t_j)\)（下标按模 \(N\)），定义矩阵
\[
 K_{jj}=0,\qquad K_{jl}=G(|Y_j-Y_l|)\quad(j\ne l).
\]
下面在未归一的 \(\ell^2\) 范数中证明
\[
                         \|K\|=o(\sqrt L).                                  \tag{1}
\]
直接逐行取绝对值只能得到 \(O(\sqrt L)\)。这里可用圆周对称性。离散 Fourier 酉变换对角化 \(K\)，需对 \(0\le m<N\) 一致估计
\[
 \sum_{p=1}^{N-1}G(2L\sin(\pi p/N))e^{-2\pi i mp/N}.
\]
两端 \(\min(p,N-p)\le\delta N\) 的绝对和为 \(O(\sqrt{\delta N})\)，因为两点最小距离有正下界，且第 \(p\) 距离与 \(\min(p,N-p)\) 可比。中段用大参数式，总余项 \(O_\delta(N L^{-3/2})\)。主项振幅最大值和总变差均为 \(O_\delta(L^{-1/2})\)，相位 \(\psi_p=2L\sin(\pi p/N)-2\pi mp/N\) 的前向差分为
\[
 4L\sin(\pi/(2N))\cos(\pi(p+1/2)/N)-2\pi m/N .
\]
在中段它单调递减，相邻差的模至少 \(c_\delta/N\)，值域包含在一个固定有界区间内。删去距 \(2\pi\mathbb Z\) 小于 \(\eta\) 的差分所对应的项，删去数 \(O_\delta(1+\eta N)\)。余下分成有界个区间，每段的任意部分和 \(\sum e^{i\psi_p}\) 均为 \(O_\eta(1)\)。事实上写成相邻指数之差乘 \((e^{i(\psi_{p+1}-\psi_p)}-1)^{-1}\)，该因子的上界与总变差都只依赖 \(\eta\)。再对振幅求和分部。除以 \(\sqrt L\)，先令 \(L\to\infty\)，上极限至多 \(C\sqrt\delta+C_\delta\eta\)。依次令 \(\eta,\delta\) 趋零得 (1)。

还会用到对于光滑周期函数 \(B\) 及 \(q=1,2\)，
\[
 N^{-1}\sum_j B(t_j)e^{iq(L+L\sin t_j)}\longrightarrow0.                     \tag{2}
\]
去掉 \(|\cos t|\le\delta\) 的弧，其项数为 \(O(\delta N+1)\)。其余差分按余弦单调性分段，绝对值下界为 \(c\delta\)，上界不超过 \(4\pi/10<2\pi\)。同样求和分部即可。这一结论在 \(B\) 的 \(C^1\) 有界集上一致。

## 3　正强度和局部场

固定中心实盘 \(|X|\le c+2\) 的一个有界复邻域 \(\mathcal V\)，以下需要取导时可缩小邻域。核的复距离用双线性平方和开方，取靠近正实值的支。记 \(\mathcal H\) 为 \(\mathcal V\) 上有界全纯函数空间，取上确界范数。在它上面用任何所需精度选定光滑周期复函数 \(f\)，使
\[
 P(X)+\int_0^{2\pi}f(t)e^{-ie(t)\cdot X}\frac{dt}{2\pi}
                    \ \text{接近}\ U_0(X).                                \tag{3}
\]
由 [Bessel 积分](https://dlmf.nist.gov/10.9.E2)，密度 \(i e^{it}\) 精确给 \(U_0\)，减去 \(3\pi/2\) 处单位点质量的光滑逼近即可。此处的积分将由真实散射体产生，不作为入射数据。

选常数 \(M>1+2\|f\|_\infty/|\gamma|\)。令
\[
 \varphi_j=L+Y_{j,2},\qquad
 b_j=M-2\Re\big(\gamma^{-1}f(t_j)e^{-i\varphi_j}\big),\qquad
 \alpha_j=\frac{\sqrt L}{N}b_j,\qquad
 \varepsilon_j=\exp(-2\pi/\alpha_j).
\]
则 \(\alpha_j\asymp_f L^{-1/2}>0\)，\(\varepsilon_*=\max_j\varepsilon_j\le e^{-c_f\sqrt L}\)。取远端真盘 \(B_{\varepsilon_j}(Y_j)\)。先看理想总荷 \(q_j=-\alpha_j P(Y_j)\)。它们的 \(\ell^2\) 范数有界，且
\[
 \begin{aligned}
 \sum_j q_j G(|X-Y_j|)
 &= -\frac{\gamma}{N}\sum_j b_j e^{i\varphi_j}e^{-ie(t_j)\cdot X}+O_f(L^{-1})\\
 &\longrightarrow \int f(t)e^{-ie(t)\cdot X}\frac{dt}{2\pi}
 \qquad\text{于 }\mathcal H.
 \end{aligned}                                                             \tag{4}
\]
第一行用 \(|X-Y_j|=L-e(t_j)\cdot X+O(L^{-1})\) 的一致展开。第二行中 \(-\gamma b_j e^{i\varphi_j}=f(t_j)-\gamma M e^{i\varphi_j}+(\gamma/\bar\gamma)\overline{f(t_j)}e^{2i\varphi_j}\)，后两项由 (2) 消失，其余是通常的 Riemann 和。所有常数允许依赖先固定的 \(f\)。

## 4　从理想总荷到真实声软盘

令 \(\mathcal E=\ell^2_j(L^2(S^1,dt/(2\pi)))\)。盘层采用角度质量，已吸收弧长因子。对 \(\phi\in\mathcal E\) 写
\[
 (\mathcal B_L\phi)(X)=
 \sum_j\int G(|X-Y_j-\varepsilon_j e(t)|)\phi_j(t)\,\frac{dt}{2\pi}.
\]
在中心取值时将它看作 \(\mathcal E\to\mathcal H\) 的算子，范数 \(O(\sqrt{N/L})=O(1)\)。这一估计和把各小圆缩到圆心的算子误差 \(O(\varepsilon_*\sqrt{N/L})\) 都由大参数核界和 Cauchy–Schwarz 得出。特别地，视 \(q_j\) 为角常数，\(\mathcal B_L q\) 满足 (4) 的极限。

记 \(\operatorname{tr}_j\) 为在 \(Y_j+\varepsilon_j e(t)\) 上取迹，\(\Pi\) 为角平均投影。自层中主对数的非常数部分为
\[
 (S v)(t)=-\frac1{2\pi}\int \log|e(t)-e(s)|\,v(s)\,\frac{ds}{2\pi}.
\]
其零模为零，非零模乘数为 \(1/(4\pi|n|)\)，由 \(-\log|1-re^{it}|=\sum_{n\ge1}r^n\cos(nt)/n\) 令 \(r\uparrow1\) 得出。令
\[
 T_j=\alpha_j\Pi+S^{-1}(1-\Pi):H^1(S^1)\longrightarrow L^2(S^1),\qquad
 T=\operatorname{diag}(T_j).
\]
每个 \(T_j\) 可逆且正向范数一致有界。证明
\[
 A_L=T\operatorname{tr}\mathcal B_L=\operatorname{Id}+o(1)
 \quad\text{于 }\mathcal L(\mathcal E),\qquad
 -T\operatorname{tr}P=q+o(1)\quad\text{于 }\mathcal E.                        \tag{5}
\]
自层的精确角算子为
\[
 (\alpha_j^{-1}+c_0)\Pi+S+\mathcal R_j,\quad
 \|\mathcal R_j\|_{L^2\to H^1}\le C\varepsilon_j^2(1+|\log\varepsilon_j|).
\]
最后一项可直接用原点展开的余项及其角导数的核上界。左乘 \(T_j\) 给恒等加一致小量。异盘之间距离有固定下界，块核减去常数 \(K_{jl}\) 后，核与接收角一阶导数均为 \(O(\varepsilon_*)\)。所有块合计并左乘 \(T\) 的误差为 \(O(N\varepsilon_*)\)。余下的常数耦合范数由
\(\max_j\alpha_j\|K\|=o(1)\) 控制，这一步用了 (1)。最后 \(P\) 在小圆上与圆心值的角 \(H^1\) 差为 \(O(\varepsilon_*)\)，合计误差 \(O(\sqrt N\,\varepsilon_*)\)。这就得到 (5)。

## 5　中心散射的完整反馈及形状导数

取[子午环稿](meridian-proposal.md) §2 的固定小参数球。具体写
\[
 F(w)=w(1+h(w)),\quad
 h=h_0+\sum_{n\ge1}\big[A_n(a/w)^n+B_n(w/c)^n\big],\quad
 \|h\|=|h_0|+\sum_{n\ge1}(1+n)^s e^{\sigma n}(|A_n|+|B_n|).
\]
这里 \(h_0\) 实，\(A_n,B_n\) 为独立的复参数，\(s\ge6\)，\(\sigma>0\) 足够小。记参数实 Banach 空间为 \(\mathcal X\)。中心内件边界为 \(\Gamma_h=F(|w|=a)\)。对局部输入 \(U\in\mathcal H\)，令 \(S_h U\) 为在 \(\Gamma_h\) 上取值 \(-U\) 的二维出射外解。只需 \(U\) 的局部值。该算子在中心辅助圈 \(F(|w|=c)\) 附近的固定复邻域有一致界，在距各 \(Y_j\) 小于 \(1/10\) 的实邻域则有
\[
 \|S_h U\|_{C^1}\le C L^{-1/2}\|U\|_{\mathcal H}.
\]
两项对 \(\|{\dot h}\|\le1\) 的形状导数仍成立。确实按子午环稿 §4.2 在中心一圈用组合层求解，拉回的逆及其一阶形状导数在连续函数空间一致有界。边界取值及其变化由复邻域的 Cauchy 估计控制。评价核远离该圈时可直接求导，远区用大参数导数界。

因此 \(E_{L,h}=T\operatorname{tr}S_h:\mathcal H\to\mathcal E\) 满足
\[
 \|E_{L,h}\|+\|D_h E_{L,h}\|
 \le C\sqrt N\,(\max_j\alpha_j+\varepsilon_*)L^{-1/2}=O_f(L^{-1/2}).
\]
其中角常数被乘以 \(\alpha_j\)，其余角 \(H^1\) 贡献来自小圆上的一阶变化。对组合体取真实二维总场的如下表示
\[
 u_{L,h}=P+\mathcal B_L\phi+S_h(P+\mathcal B_L\phi).
\]
最后一项只使用括号内的中心局部限制。中心零迹已成立，远端各圆要求
\[
 (A_L+E_{L,h}\mathcal B_L)\phi=-T\operatorname{tr}P-E_{L,h}P .
\]
由 (5) 左端在算子范数中一致趋于恒等，右端为 \(q+o(1)\)，故可解，且
\[
 \sup_h\|\phi-q\|_{\mathcal E}+\sup_h\|D_h\phi\|_{\mathcal L(\mathcal X,\mathcal E)}
       =o(1).                                                              \tag{6}
\]
这里导数的定义域为上面的实参数空间。导数估计直接来自对方程求导，只有 \(E_{L,h}\) 依赖 \(h\)。每个 \(T_j\) 单射，故原始所有零迹精确满足。各层都出射，外域 Dirichlet 唯一性识别真实解。这一步计入了远端各盘之间、它们与中心之间的全部多次散射。

由 (3)、(4)、(6)，中心局部输入 \(P+\mathcal B_L\phi\) 可在 \(\mathcal H\) 中任意接近 \(U_0\)，其 \(h\) 导数同时任意小。先选 \(f\)，再取充分大的 \(L\)。从 \(U\mapsto U+S_hU\) 的界可知，真实组合体总场在固定辅助圈附近的复邻域，连同对 \(h\) 的一阶导数，任意接近仅有中心件时入射 \(U_0\) 的总场。这里比较的是整个小参数球上两张映射。

## 6　升到三维并精确消去外壁残差

固定上述 \(L\) 和每个正半径 \(\varepsilon_j\)。以
\((\rho,z)=(R+x,y)\) 旋转中心件和各小盘，\(R>L+c+3\)。真三维入射仍为 \(e^{iz}\)，总场乘 \(\sqrt{\rho/R}\) 后称 \(v\)。说明当 \(R\to\infty\) 时，\(v\) 在中心辅助圈附近及其一阶参数导数趋于 §5 的二维组合体总场及其参数导数。

在全部有限条边界上使用[子午环稿](meridian-proposal.md) §4 的三维环核组合层和二维极限组合层。每个自作用块的连续函数算子及一阶参数导数收敛，由该稿 (7)–(8) 与对角估计得到。不同边界间有正距，核及所需各阶导数一致收敛。有限个块合起来亦然。二维组合层在这些边界的并上仍可逆，确实它是半恒等加紧算子，齐次外场因出射及外域连通而为零，在各个内部单独使用组合层跳跃式得到齐次虚阻抗条件，取 Green 虚部及 Cauchy 唯一性逐件得密度零。此论证也可先用光滑边界上弱奇异核的正则性提升齐次密度。具体地，核在各自圆参数的对角附近是光滑项加光滑系数乘 \(\log|e(t)-e(s)|\)。割开远处后展开光滑系数的双 Fourier 级数，利用 §4 的对数乘数得任意阶 Sobolev 空间增一阶，齐次密度迭代为光滑。逆的一致界来自中心小球的图在 \(C^2\) 中相对紧，闭包仍为光滑嵌入且与其余各盘有正距（参数的指数权给各阶一致界）。于是三维组合层的逆及其一阶参数导数收敛。边界输入 \(\sqrt{\rho/R}\,P\) 和离各壁正距的辅助圈附近复取值也满足相同收敛。这里可让 \(R\) 依赖全部已固定的小圆，无需对缩成点的盘作一致三维估计。

为明确物理层的对应，把三维归一乘子除回，轴对称物理双层的面密度为 \(\sqrt{R/\rho_Y}\,\mu\)，单层密度为该密度再乘 \(\nu_\rho/(2\rho_Y)-i\)。这是对 \(\sqrt{\rho_X\rho_Y}\) 的源点求导给出的项，轴上没有另加源。二维极限的组合层解与 §5 的角密度解先由真实外域唯一性相等，再在中心辅助圈复管由全纯唯一性相等，故同一小参数球上的一阶导数也相等。

这里复取值的邻域宽度可在选 \(L\) 前固定。取 \(X\) 靠近原辅助圈的一个小复管，\(Y\) 取任一实源点，\(D=(X-Y)\cdot(X-Y)\) 的实部有一致正下界。虽然远端源的 \(|\Im D|\) 可随 \(L\) 增长，但固定 \(L\) 后所有 \(D\) 均在右半平面的一个紧子集上。子午环稿 §4.1 的离壁核收敛在任意这样的紧集上成立。具体地，令 \(M=2\sqrt{\rho_X\rho_Y}\)，小复管上可令 \(|\Im M|<1/2\)，积分路径的前段取实区间 \([0,1]\)，后段取从 1 到 \(M\) 的线段。沿路 \(\Re(D+v^2)>0\)，\(|\Im\sqrt{D+v^2}|\) 有依赖 \(L\) 的上界。后段对指数分部时振幅仍为 \(v^{-1}(1-v^2/M^2)^{-1/2}\)，同一尾估计成立，允许常数依赖 \(L\)。稍增大复管再用 Cauchy 估计给所需导数。这里积分变量 \(v\) 与归一总场无关。

为说明为何这些误差足以求得**精确**外壁，记
\[
 V(t,\theta)=v(F(ae^{t+i\theta})),\quad
 \mathcal M(h)=e^{-i\theta}V(\ell,\theta),\quad
 \mathcal P f=f-i\Im\widehat f(0).
\]
在 \(0\le t\le2\ell\) 的中心环中没有远端盘。故[子午环稿](meridian-proposal.md) §2 的带权解引理适用，内端取零，末端取 \((\partial_t+i)V\)。辅助圈附近的固定复邻域控制末端数据的 \((s-1,\sigma)\) 范数以及 \(h\) 导数。具体使用该稿 §4.2 的 Taylor 代入，先对原圆取 \(2\sigma\) 的角带，再用 \((s,\sigma)\) 的小图增量代入，径向导数只需 \(s-1\) 阶。环中实势为
\[
 |wF'|^2\big(1+1/(4(R+\Re F)^2)\big),
\]
在该稿的体源带权范数中连同一阶参数导数收敛于 \(|wF'|^2\)。据此，\(\mathcal P\mathcal M\) 在固定小球上可任意 \(C^1\) 接近仅有中心件、入射 \(U_0\) 的二维映射 \(M_0=\mathcal P\mathcal M_0\)，值域范数为
\[
 \sum_n(1+|n|)^s e^{(\sigma+\ell)|n|}|\widehat f(n)|,\qquad
 \Im\widehat f(0)=0.
\]
小球及 \(\sigma\) 先在中心辅助圈与内圈的固定净距下选定。远端各盘更远，二维与三维离壁取值可用同一中心复邻域。

由该稿 §3，\(M_0(0)=0\)，\(A=DM_0(0)\) 是在以上实空间之间的有界同构。在任意充分小闭球上先令 \(\|1-A^{-1}DM_0\|<1/4\)，再按 \(f,L,R\) 的顺序使 \(h\mapsto h-A^{-1}\mathcal P\mathcal M(h)\) 的导数范数小于 \(1/2\)，原点的像小于半径的一半。故有精确不动点。此时 \(V(\ell,\theta)=i\beta e^{i\theta}\) 且 \(\beta\) 实，环中实势与内端零值给
\[
 0=\Im\int\overline{V(\ell)}\,\partial_t V(\ell)\,d\theta
   =-\beta\Re\int e^{-i\theta}\partial_t V(\ell)\,d\theta .
\]
末因子接近 \(2\pi bJ_1'(b)\ne0\)，由带权解的内区收敛及方程内估计即可。因而 \(\beta=0\)。

取该不动点的两条中心曲线 \(F(|w|=a),F(|w|=b)\) 所围盘旋转为 \(I,O\)。远端盘旋转为 \(C_j\)。每个截面都远离轴，半平面删去有限个互不相交的闭 Jordan 盘后仍道路连通，故三维各组外域连通。\(I\cup C\) 的真实总场在整个 \(\partial O\) 为零，限制到 \(O\cup C\) 外仍满足全部边界和出射条件。外域唯一性给精确同场。若远幅恒零，Rellich 与唯一延拓使总场等于纯入射，它在任何实壁上均不为零，矛盾。旋转缩放给任意指定 \(k,d\)。

## 7　连通性缺口

此法把附加入射换成了两组共有的真实声软分量，所有散射条件在有限参数处已满足。两中心截面可以落在[子午环稿](meridian-proposal.md) §8 排除裸两环同测的邻域中。这里中心内件的物理场包含远端回波，移走公共分量后该回波消失。把中心件接向远端的任何连续通路均须穿过外中心壁。单独把管径送往零只能给出近似，不能保留本稿依赖的完整无源环与精确不动点。还缺一条让两组实体各自连通且保留同一纯束全零迹的构造，或对连通情形的排除证明。
