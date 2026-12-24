# 第 1442 轮　三维物理压力失去一实相的锐代价

[两列试算](fit-1442.md) · [有限纬圈旧界](table-1426.md) · [端点面积集中](universal-1442.md) · [双壁上界](attain-1442.md)

## 一　任意单壁和固定源的有限阶判据

令 \(d\tau=dS/(4\pi)\) 为单位球面的概率测度，
\(\mathcal H\nu(x)=\int e^{ikx\cdot\omega}d\nu(\omega)\)，用 \(\mathcal H g\) 略写 \(\mathcal H(g\,d\tau)\)，\(p=e^{ikx\cdot d}\)。取任意 \(k>0,d\in S^2\)。以下范数 \(\|g\|_2\) 用此归一。允许将内球中心移为原点，乘全场以常数相位使 p 的系数仍为一。相应密度只乘单位模因子。带支撑和二范数不变。下文次数及删项版一律先用**内球球心坐标**。换回另一固定或有界变化的原点，次数主常数对 \(\|g\|_2=O(n_e)\) 的列仍成立。事实上用 \(\lceil\sqrt{n_e}\rceil\) 阶 Taylor 多项式乘原坐标密度来逼近相位平移，二范数误差为 \(o(1)\)。从而 L 大于原截止加此阶数时，(1) 左侧 g 项的相应频段只需 \(o(1)\)，足以证明 (2)。不计此尾时不能直接将移心看作保持有限截止。

设复源 Q 为支于 \(r+h\le |y|\le R\) 的有限测度，\(r,h>0\)，
\[
 S^+Q(x)=\int\frac{e^{ik|x-y|}}{4\pi |x-y|}\,dQ(y),\qquad
 \Delta_0=\|p+\mathcal Hg-S^+Q\|_{L^2(B_r,dx/(4\pi))}.
\]
对任意 \(|a|=1\) 令 \(A=\Re(aQ), B=\Im(aQ)\)，并设
\[
 \epsilon=\Delta_0+\|\Re S^+B\|_{L^2(B_r,dx/(4\pi))}.
\]
最后一项不超过 \(r^{3/2}\|B\|_{\rm TV}/(4\pi h\sqrt3)\)。记
\[
 D_n=(2n+1)!!,\qquad w_n=\int_0^r j_n(ks)^2s^2\,ds>0,\qquad
 T_L=\left(\sum_{n\ge L}(2n+1)(kR)^{2n}/D_n^2\right)^{1/2}.
\]

**判据。** 对全部 \(0\le L\le N\)，有
\[
 \boxed{\quad
 \|g\|_2+\frac{k}{4\pi}\|A\|_{\rm TV} T_L+
            \epsilon\max_{L\le n\le N}w_n^{-1/2}
 \ \ge\
 \sqrt{\frac{(N+1)^2-L^2-
             |(-1)^N(N+1)-(-1)^{L-1}L|}{2}}\ .\quad}                \tag{1}
\]
\(L=0\) 时末一项按零解释。若 g 只含至 m 阶的球谐，则对 \(L>m\) 左端可删去 \(\|g\|_2\) 一项。对任意原题单障碍 O，若内球 \(B_{r+h}\subset O\subset B_R\)，取真实外法导 \(Q=\partial_{\nu_O}u\,dS\)，则 \(\Delta_0=0\)。事实上总场在 O 内补零后，\((-\Delta-k^2)\tilde u=-Q\)，而 \(\tilde u-p-\mathcal Hg\) 出射，故 \(\tilde u=p+\mathcal Hg-S^+Q\)。若两壁嵌套同测，则在任一壁均可用 (1)。对互不包含对也可逐壁用本式，不要求障碍物能变形。

**证明。** 取球面概率归一的实正交球谐 \(Y_{nl}\)，故
\(\sum_l Y_{nl}(\omega)^2=2n+1\)。写
\[
 \gamma=\frac{a\delta_d-\bar a\delta_{-d}}{2i},\qquad
 b(\omega)=\frac{a g(\omega)-\bar a\overline{g(-\omega)}}{2i},
 \qquad c_A(\omega)=\frac{k}{4\pi}\int e^{-ik\omega\cdot y}\,dA(y).
\]
由球面积分 \(\mathcal H1(x)=\sin(k|x|)/(k|x|)\)，有
\(\Im S^+ A=\mathcal H c_A\)。故 \(\|\mathcal H(\gamma+(b-c_A)d\tau)\|_{B_r}\le\epsilon\)，且 \(\|b\|_2\le\|g\|_2\)。

球谐加法公式给任意有限测度 \(\nu\) 的球内模平方为
\(\sum_n w_n\sum_l|\nu(Y_{nl})|^2\)。同一展开及向量三角不等式给
\[
 \left(\sum_l|c_{A,nl}|^2\right)^{1/2}
 \le\frac{k}{4\pi}\|A\|_{\rm TV}\sqrt{2n+1}\frac{(kR)^n}{D_n}.
\]
这里用 \(j_n(t)/(t^n/D_n)\) 等于 \(e^{itu}\) 在 \([-1,1]\) 上按概率权 \((1-u^2)^n\) 的平均，可由 Rodrigues 公式分部积分得到。最后，\(\gamma\) 的第 n 阶平方和为
\((2n+1)(1-(-1)^n\Re(a^2))/2\)。从 L 累加到 N 后，交错项的绝对值以 (1) 所列修正量控制。对这整段系数用三角不等式即证。事实上 (1) 的 \(\|g\|_2\) 可换成 b 在这段上的系数范数。

## 二　锐主常数及达到时所需的谱

记 \(S=\log(1/e),\ n_e=S/\log S\)。当 \(e\downarrow0\)，固定 \(k,r,h,R\)，取任意上述几何、源和入射的序列。若
\[
       \epsilon\le C e,\qquad \log(2+\|A\|_{\rm TV})=o(S),
\]
则
\[
 \liminf\frac{\|g\|_2}{n_e}\ge \frac1{\sqrt2},\qquad
 \liminf\frac{m}{n_e}\ge1                                      \tag{2}
\]
其中第二式对有限截止的密度而言。允许源不在同一张面上。若 \(\|Q\|_{\rm TV}\) 有界，相对误差
\(\min_{|a|=1}\|\Im(aQ)\|_{\rm TV}/\|Q\|_{\rm TV}\le e\) 与 \(\Delta_0\le C e\) 已足够。

取 \(N=\lfloor n_e\rfloor\)。球 Bessel 平均式和 \(1-\cos x\le x^2/2\) 给归一平均在 \(0\le t\le kr\) 上为 \(1+O(1/n)\)，故
\[
 w_n^{1/2}=(1+O(1/n))\frac{(kr)^n r^{3/2}}{D_n\sqrt{2n+3}} .
\]
特别 \(\epsilon\max_{0\le n\le N}w_n^{-1/2}\to0\)，因 \(N\log N\le S-N\log\log S\)。又 \(\log T_L=-L\log L+O(L)\)，可取 \(L\to\infty,\ L=o(N)\) 使 \(\|A\|_{\rm TV}T_L\to0\)，例如取不小于 \(\sqrt N\) 且 \(L\log L\ge 2\log(2+\|A\|_{\rm TV})+\sqrt N\) 的最小整数。代入得第一式。若 \(m\le(1-\delta)N\) 无穷多次，改取 \(L=\max(L,m+1)\)，由 (1) 的删项版即矛盾。

还有一个达到 (2) 的必要条件。以 \(\Pi_{L:N}\) 表示球谐系数截断，取上段最初的 L 与 N，则
\[
 \|\Pi_{L:N}(b+\gamma)\|_2=o(1).
\]
实 Hilbert 空间中 \(g\mapsto i b\) 是先乘 a，再投到反线性等距对合 \(f\mapsto\overline{f(-\cdot)}\) 的负实子空间。投影与球谐截断交换。故只要 \(\|g\|_2/n_e\to1/\sqrt2\)，即有
\[
   \left\|g+\frac12\Pi_{0:N}
       (\delta_d-\bar a^2\delta_{-d})\right\|_2=o(N).                \tag{3}
\]
确实已用的投影平方范数为 \(N^2/2+o(N^2)\)，正交余量为 \(o(N^2)\)，补上的低阶模范数至多 L。

## 三　单壁可达与双壁的区别

在任意固定原题单障碍上，取
\(e=\min_{|a|=1}\|\Im(aQ)\|_{\rm TV}\)。全角光滑密度中使此量不超过给定 e 的最小二范数下确界等于
\((1/\sqrt2+o(1))n_e\)。对固定光滑壁，外压在入射的局部 \(C^2\) 范数下连续到 \(L^2\)（固定光滑外域 Dirichlet 解算子及椭圆边界估计），故 \(\|Q\|_{\rm TV}\le C_O(1+\|g\|_2)\)。求下界时只须考虑 \(\|g\|_2=O(n_e)\) 的序列，(2) 的增长条件自动成立。

为给上界，取原纯束物理解 u，压力 \(Q_p\)。在全空间上有
\[
 \overline{\tilde u}=p_{-d}+(S^+-S^-)\overline{Q_p}
                              - S^+\overline{Q_p}.
\]
其中 \(S^-\) 换用入射基本解，差核为 \(2i\sin(k|x-y|)/(4\pi |x-y|)\)。于是 \(\Re u\) 对应入射
\(\mathcal H[(\delta_d+\delta_{-d})/2+c\,d\tau]\)，
\(c(\omega)=ik\int e^{-ik\omega\cdot y}\,d\overline{Q_p}(y)/(4\pi)\)。
其实压力不恒零，否则零 Cauchy 数据给 \(\Re u=0\) 于外域，与远处沿 d 的振荡矛盾。令
\[
       g_N=\Pi_{0:N}\left[\frac{\delta_{-d}-\delta_d}{2}
                                                   +c\,d\tau\right].
\]
则 \(\|g_N\|_2=N/\sqrt2+O(1)\)，入射 \(p+\mathcal H g_N\) 在固定盒的任意有限阶范数内与所需入射相差至多 \(\exp(-N\log N+O(N))\)。这是由第一节的球谐展开、加法公式及稍大盒内的内正则性所得。

外压的误差有同界。给足够小的 e，取
\(N=\lceil S/(\log S-2\log\log S)\rceil\sim n_e\)
即足够。相对相位误差也有同样结论，因所逼近的实压力非零，下界中的压力总量至多按 \(O(1+n_e)\) 增长，其因子不影响 (2)。同样论证适用于固定壁的压力 \(L^2\) 误差。

还有一个不需相位选择的对照。若要求 \(\|Q\|_{\rm TV}\le e\)，则最小代价主常数为 **1**。直接用 \(S^+Q=p+\mathcal Hg\) 于球内，截取 0 至 N 阶，得 \(\|g\|_2\ge N+1-C e\max_{0\le n\le N} w_n^{-1/2}\)。上界用 \(g_N=-\Pi_{0:N}\delta_d\)。可见只要求两实列的比值远离零不能控制整场消失。

本节的截断破坏另一壁的精确零迹。[双壁稿](attain-1442.md)从正则真根在逆时间反演压缩前修正这个截断。要达到 (2) 的锐常数，强制两张零壁同时存在时必须另查这种修正。固定一对障碍物的同测空间也不能直接用单壁截断。

## 四　限制纬度以后，失相的代价变为指数级

现在允许任意方位的有限复测度 \(\mu\) 替代 \(g\,d\tau\)，但支于 \(|d\cdot\omega|\le b<1,\ b>0\)。令
\(\theta_b=\operatorname{arcosh}(1/b)\)。假设 \(\epsilon\le Ce\) 且
\(\|A\|_{\rm TV}\le C\) 一致，则
\[
            \liminf\frac{\log\|\mu\|_{\rm TV}}{n_e}\ge\theta_b.     \tag{4}
\]
故带限概率球面二范数亦至少需此指数。这里只假设源强一致有界，未要求其角谱有界。此界在该对称带上可以达到。

仍取 \(N=\lfloor n_e\rfloor\)。在 \(t=d\cdot\omega\) 上取测试多项式
\(P=T_n(t/b)/T_n(1/b)\)，n 在 \(N,N-1\) 中选取，使
\(|a-(-1)^n\bar a|\ge\sqrt2\)。这是次数至多 N 的球谐组合，球面模不超过一。它与 \(\gamma\) 配对的模至少 \(1/\sqrt2\)，与反射后取虚部的辅助测度配对的模不超过 \(2e^{-n\theta_b}\|\mu\|_{\rm TV}\)。又 \(|c_A|\) 一致有界，P 在 \(-1<t<1\) 逐点趋零，所以 \(c_A\) 的配对为 \(o(1)\)。第一节球内估计给总配对误差至多 \(\epsilon\max_{0\le j\le N}w_j^{-1/2}=o(1)\)，即得 (4)。


上界可同时处理任意方位。构造线性算子 \(P_N\)，把全角测度 \(\lambda\) 送到带内二范数密度，保持 0 至 N 阶全部球谐矩，且
\[
       \|P_N\lambda\|_2\le C_b(N+1)^2 e^{N\theta_b}
                                                    \|\lambda\|_{\rm TV}.
\]
确实次数不超过 N 的球面多项式 f 在绕 d 的第 m 个 Fourier 模为
\((1-t^2)^{|m|/2}p_m(t)\)，其中 \(\deg p_m\le N-|m|\)。在带内去掉因子后，\(p_m\) 的二范数至多为带内 f 的二范数乘 \((1-b^2)^{-|m|/2}\)。在 \([-b,b]\) 用缩放 Legendre 正交，把二范数转成最大模至多损失 \(C_b(N+1)\)。带外按多项式外推界再损失 \(e^{(N-|m|)\theta_b}\)，但恢复因子时带外有 \((1-t^2)^{|m|/2}\le(1-b^2)^{|m|/2}\)。因此带外最大模由上式算子常数乘带内二范数控制。在带内直接用加权多项式的平方
\((1-t^2)^{|m|}|p_m(t)|^2\) 的次数至多 \(2N\)，Legendre 投影核的模至多 \(C_b(2N+1)^2\)，以该平方的一范数得同样控制。各模相加即足够。将 \(f\mapsto\int f\,d\lambda\) 在带内限制空间作 Riesz 表示即得 \(P_N\)，约定配对无共轭，代表密度取通常向量的共轭。最小范数代表与绕轴旋转可交换。

把 \(\Pi_{0:N}\) 换成 \(P_N\)，保留至 N 阶矩而算子变差范数至多 \(e^{O_b(N)}\)。于是对任何固定实盒和有限整数 q，
\[
 \|\mathcal H(1-P_N)\lambda\|_{C^q}
       \le e^{-N\log N+O_b(N)}\|\lambda\|_{\rm TV},
\]
按球谐尾或直接对每个导数作平面波 Taylor 展开即得。这里 \(P_N\) 的输出按密度乘 \(d\tau\) 解读。把它代入第三节的任意固定单壁构造，得 \(\|Q\|_{\rm TV}\asymp1\)，误差至多 e，
\(\log\|\mu\|_{\rm TV}\le\log\|d\mu/d\tau\|_2\le(\theta_b+o(1))n_e\)。

**完整双壁也可达。** 在[双壁证明第四节](attain-1442.md)将两个相邻全角投影逐一替换为此处相邻阶 \(P_n,P_{n+1}\)，依旧作光滑插值。新算子保轴对称，均保持至 n 阶矩。原式 (8) 对 D 及微分的证明仅需局部误差和一次图微分有上述阶乘界，故只增加 \(C_1\) 和选择 L 的常数。原式 (7) 及后面的压缩完全不变。最终辅助恰支于带内，压力按原式 (2) 收敛，辅助二范数至多 \(e^{(\theta_b+o(1))L_s}\)，即与 (4) 匹配。这个版本的密度只保证在带内为多项式，容许在带边缘跳跃。在单侧带 \([a,b]\subset(0,1)\) 上 (4) 仍给下界，但这个上界没有证明。
