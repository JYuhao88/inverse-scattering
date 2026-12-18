# 第 381 轮　单端零迹、整帽零通量与纯倏逝尾

[第 373 轮逐线插值](slice-373.md) · [第 376 轮帽内截面及 Fourier 归一](slicemode-376.md) · [第 164 轮隐藏层](cross-164.md)

## 1　固定同测对上的结论

沿用第 376 轮记号。取任意固定不同同测对，\(G\) 是无界公共外域，\(H=\mathbb R^3\setminus G\)，\(T\) 为真实隐藏壁片并的闭包，\(\mu\) 为这些片上的真实法导层，\(\nu\) 为各片法导绝对积分之和。取 \(e=d\)，
\[
 h=h_T(e)<b=h_H(e),\qquad h<R<b,\qquad D=b-R,\qquad
 \Omega=\operatorname{int}H\cap\{z>R\},\qquad X+ze,\quad X\perp e .
\]
在 \(z>h\) 用同一个解析解 \(U=p+w,\ p=e^{ikz},\ w=-\Phi_k*\mu\)。它在此半空间的 \(\partial G\) 上为零。\(A\) 为共同远幅。所有下界都只用这一束入射。

对几乎每个 \(X\)，把 \(\Omega\) 的竖直纤维分成开区间 \(I\)，长度记为 \(L\)。顶端总是零壁。底端为 \(R\) 时称为单端段，底端高于 \(R\) 时称为双端段。有界的段间外部间隙记为 \(J'\)。取 \(0<t<\pi/D\)，置
\[
\begin{aligned}
 B_1(t,L)&=\frac{k^2t}{k+t}
 \left[L-\frac{\sin(kL)+(1+\cos(kL))\tan(tL/2)}{k+t}\right],\\
 B_2(t,L)&=\frac{k^2t}{k+t}
 \left[L+\frac{\sin(kL)+(1-\cos(kL))\cot(tL/2)}{k+t}\right].
\end{aligned}                                                        \tag{1}
\]
则有纯几何下界
\[
\boxed{\displaystyle
 \int_{e^\perp}\left(\sum_{I} B_{\#}(t,|I|)
          +\sum_{J'}\frac{4\sin^2(k|J'|/2)}{|J'|}\right)dX
 < \int_R^b\int_{e^\perp}|w_z|^2\,dX\,dz .}                           \tag{2}
\]
下标按单端或双端取 \(1,2\)。可逐段舍去双端底部条件改取 \(B_1\)，间隙项也可舍去。不得逐段独立改变 \(t\)，所用零通量是截面积分约束。右端有同一列远幅的精确表达，§4 还可把传播部分移到左端，只给倏逝尾留下能量预算。

若 \(kD\le\pi\)，可以取 \(t=k\)，此时
\[
 B_1(k,L)=\tfrac{k^2}2(L-\sin(kL)/k),\qquad
 B_2(k,L)=\tfrac{k^2}2(L+\sin(kL)/k).                                  \tag{3}
\]
这两个常数在只用各段给定零端点和全部逐高度净通量为零的竖线问题中同时最优。特别是**只有顶端零迹的段也有严格正的代价**。若全无通量条件，单端段取 \(U=p-p(\text{顶端})\) 就没有任何导数代价。

## 2　净通量与一维二次型

由第 376 轮 §4，\(z>h\) 上公开壁局部光滑。每个正则高度 \(r\in(R,b)\) 依该文 §1 对上帽取 Green 公式虚部，得
\[
                 \int_{\{X:X+re\in\operatorname{int}H\}}
                     \Im(\bar U U_z)\,dX=0 .                           \tag{4}
\]
由 Sard 定理正则高度占满测度。因此对任意有界实可测 \(\alpha(z)\)，有 \(\int_\Omega\alpha(z)\Im(\bar U U_z)=0\)，底高 \(R\) 本身无需正则。竖线上的公开点在 \([R,b]\) 有限，因 \(U\) 在实竖线上解析且实无穷远入射模一、散射衰减。向 \(e^\perp\) 投影的临界值集也为零测，故几乎处处各交点横截，段及间隙可按次序取。可测性例如由紧壁交点的有限有序选择得到，规定相邻高度差至少 \(1/j\) 后先作紧投影再令 \(j\to\infty\)。

在一段上以底端为 \(x=0\)、顶端为 \(x=L\)，记 \(f=U_z\)，
\[
 (Kf)(x)=-\int_x^L f(s)\,ds=U(x),\quad
 H_L=\frac{K^*-K}{2i},\quad
 (H_L f)(x)=\frac1{2i}\left(\int_x^L f(s)\,ds-\int_0^x f(s)\,ds\right).
\]
这里 \(U(x)\) 表示该线段的限制，内积第一槽共轭线性。直接代入得
\[
 J_L(f)=\Im\int_0^L\bar U f=\langle f,H_L f\rangle .
\]
特别地，令 \(p=p_0e^{ikx}\)，\(|p_0|=1\)，则
\[
 Kp'=p-p(L),\qquad H_Lp'=\frac{p(L)+p(0)-2p}{2i},\qquad
 J_L(p')=\int_0^L k(1-\cos(k(x-L)))\,dx=kL-\sin(kL)>0.
\]
将 \(H_Lp'\) 与首槽的 \(p'\) 配对也得同一个正数。由 \((H_L f)'=if\) 和 \(H_L f(0)+H_L f(L)=0\)，正交基 \(L^{-1/2}\exp(i(2n+1)\pi x/L)\)，\(n\in\mathbb Z\)，给特征值 \(L/((2n+1)\pi)\)。

对任意目标导数 \(g\)，单端段的
\[
 \|f-g\|^2+tJ_L(f)
\]
最小值为
\[
 B_1(t;g)=\|g\|^2-\langle g,M^{-1}g\rangle,\qquad
 M=\mathrm{Id}+tH_L,\qquad M\ge (1-tD/\pi)\,\mathrm{Id}.               \tag{5}
\]
双端要求 \(\langle 1,f\rangle=0\)，在 \(M\) 内积中投影即得
\[
 B_2(t;g)=B_1(t;g)+
       \frac{|\langle 1,M^{-1}g\rangle|^2}{\langle 1,M^{-1}1\rangle},
 \qquad
 M^{-1}1=\frac{2e^{-itx}}{1+e^{-itL}},\qquad
 \langle 1,M^{-1}1\rangle=\frac2t\tan(tL/2).                           \tag{6}
\]
在间隙上不加流项，两端零迹给 \(\int_{J'}|f-g|^2\ge|\int_{J'}g|^2/|J'|\)。将各项相加再用 (4)，得到
\[
 \mathcal B_t(g):=\int_{e^\perp}\left(\sum_I B_{\#}(t;g|_I)
                 +\sum_{J'}\frac{|\int_{J'} g|^2}{|J'|}\right)dX
 \ \le\int_{\text{各段及间隙}}|U_z-g|^2\,dX\,dz .                      \tag{7}
\]
左侧的求和可积，因 \(M^{-1}\) 一致有界，而双端最小值介于单端值与试取 \(f=0\) 的 \(\|g\|^2\) 之间。所有段和间隙都落在有界圆柱中，所用 \(g\) 在此有界。

## 3　纯入射公式、最优性与大频率

取 \(g=p_z=ikp_0 e^{ikx}\)，其中 \(p_0\) 为底端入射值。单端极小导数 \(f_1=M^{-1}g\) 满足 \(f_1'+it f_1=g'\) 和 \(f_1(0)+f_1(L)=g(0)+g(L)\)，故
\[
 f_1=\frac{k}{k+t}g+
      \frac{t}{k+t}\frac{g(0)+g(L)}{1+e^{-itL}}e^{-itx}.
\]
双端极小导数 \(f_2\) 使 \(Mf_2-g\) 为常数，满足相同的一阶方程及 \(\int_0^L f_2=0\)，故
\[
 f_2=\frac{k}{k+t}\left(g-
          \frac{\int_0^L g}{\int_0^L e^{-itx}dx}e^{-itx}\right).
\]
用 \(\int_0^L e^{-i\gamma x}dx=2e^{-i\gamma L/2}\sin(\gamma L/2)/\gamma\) 计算
\(\|g\|^2-\Re\langle g,f_j\rangle\)，提取因子 \(k^2t/(k+t)\) 后，首项均为 \(L\)，余项分别为
\[
 -\frac{2\cos(kL/2)\sin((k+t)L/2)}{(k+t)\cos(tL/2)},\qquad
 \frac{2\sin(kL/2)\sin((k+t)L/2)}{(k+t)\sin(tL/2)} .
\]
展开即 (1)。任意固定 \(k,D\) 都能令积分下界为正，因 \(B_1(0,L)=0,\ \partial_t B_1(0,L)=kL-\sin(kL)>0\) 对每个 \(L>0\) 成立，且 \(t\) 近零时导数由 \(C(k,D)L\) 控制。帽有正体积，先全取单端再在积分后求导即可。

当 \(kD\le\pi\)，两个极小导数在 \(t=k\) 分别是
\[
        f_{1,2}(x)=\frac{ikp_0}2
             \left(e^{ikx}\ \mathbin{\pm}\ e^{ik(L-x)}\right).
\]
每个均为固定复常数乘实函数，故 \(U=Kf_j\) 逐点满足 \(\Im(\bar U f_j)=0\)。双端时积分确为零。代入能量得 (3)。若 \(kL=\pi\) 使 \(M\) 半正定，以上两式仍分别满足 \(Mf_1=g\)、\(Mf_2-g\) 为常数，可直接完成平方。这给出 (3) 的端点结论，也证明即使保留全部 (4)，仅对各竖线独立的绝对连续函数仍无法加强 (3)。间隙上加常数校正 \(g\) 使其积分为零也可达最小值。此最优性没有要求这些试函数横向光滑或满足 Helmholtz 方程。

对任意固定几何、固定 \(R\)，若检验大频率，取 \(t=(\pi-\varepsilon)/D\)，\(0<\varepsilon<\pi\)，舍去双端及间隙改进。(1) 给 \(B_1(t,L)/k\to tL\)。由 \(|\sin(kL)|\le kL,\ |\tan(tL/2)|\le C(t,D)L\) 有可积支配 \(C(t,D)L\)，故沿任何同测频率 \(k\to\infty\) 都有
\[
          \liminf \frac1k\int_{\Omega}|w_z|^2
                 \ \ge\ \frac{\pi}{D}|\Omega| .                        \tag{8}
\]
此处先固定 \(\varepsilon\) 后令其趋零。若投影纤维的最长段有更小的一致上界，可以用它替换 (1)、(3)、(5)、(8) 中限制 \(t\) 或 \(k\) 所需的 \(D\)。

## 4　实传播谱、纯倏逝尾及隐藏法导

沿用第 376 轮的平面酉变换，\(\lambda=\sqrt{k^2-|\eta|^2}\) 取非负实部、非负虚部，\(\omega=(\eta+\lambda e)/k\)。则
\[
 \widehat{w_z}(\eta,z)=-e^{i\lambda z}A(\omega),\qquad
 \omega_s=\sqrt{1+s^2}\theta+is e,\quad\theta\in S^1_e .
\]
这里已消去掠射分母。全平面能量为
\[
 \int_R^b\!\int_{e^\perp}|w_z|^2\,dX\,dz
 =Dk^2\int_{\omega\cdot e>0}(\omega\cdot e)|A(\omega)|^2\,d\omega
    +\mathcal T_0 ,
\]
其中
\[
 \mathcal T_S=\frac{k}{2}\int_{S^1_e}\int_S^\infty
                (e^{-2ksR}-e^{-2ksb})|A(\omega_s)|^2\,ds\,d\theta .
\]
取 \(S\ge0\)，令 \(g_S=p_z+(w_z)_{\le S}\)，下标保留全部传播区及 \(0<s\le S\) 的倏逝区。则
\[
\boxed{\displaystyle
 \mathcal B_t(g_S)<\mathcal T_S\le
   \frac{\nu^2}{32\pi}
       \left[\frac{e^{-2kS(R-h)}}{R-h}
                   -\frac{e^{-2kS(b-h)}}{b-h}\right].}                 \tag{9}
\]
确实被删部分的平面面积元为 \(k^2 s\,ds\,d\theta\)，在 \(z\) 积分后即得 \(\mathcal T_S\)。再用 \(|A(\omega_s)|\le(\nu/4\pi)e^{khs}\) 积分得右界。对 \(S=0\)，左端按 (5)–(7) 只用实远幅和几何，且保留入射与传播成分的复相消。正 \(S\) 需要同一列的唯一复延拓，未声称对噪声稳定。

说明 (2)、(9) 的严格性。对每个 \(z>h\)，整份 \(w_z\) 及任何上述被删尾部都在实横平面解析，后者由指数衰减得到。尾部不可能恒零，否则由 Fourier 唯一性及连续性，\(A(\omega_s)=0\) 对所有 \(\theta,\ s>S\)。沿每个固定实 \(\theta\) 解析续到 \(s=0\) 再到 \(s=-i\tau,\ 0<\tau<1\)，可知整个实上半球远幅为零。这迫使散射恒零，与入射模一及真壁零迹矛盾。故从 (7) 中的有界圆柱扩到整平面时必严格增加能量。对 (9) 的一般 \(g_S\) 仍取 \(tD<\pi\)，没有把纯行波的临界简式代到截断场上。

## 5　保留所有截面的测试

若希望用到不同高度间的变化，可直接把 (5) 换成带权版本。取有界可测实函数 \(\alpha(z)\) 及有正下界的有界正权 \(m(z)\)，记 \(M_\beta\) 为逐点乘子。每段的允许导数空间 \(V\) 在单端为 \(L^2(I)\)，双端为常数的正交补，\(P\) 是相应正交投影。取
\[
 N=P\left(M_m+\frac{K^*M_\alpha-M_\alpha K}{2i}\right)\big|_V .
\]
只要 \(N\) 在各段上一致严格正定，最小值即为
\[
    \int_I m|g|^2-
       \langle P(mg),N^{-1}P(mg)\rangle .
\]
间隙项改为 \(|\int_{J'}g|^2/\int_{J'}m^{-1}\)。证明仍是完成平方，用 (4) 消去 \(\alpha\) 项。右侧按 \(m(z)\) 加权积分平面能量，例如 (9) 中的 \(\mathcal T_S\) 改用乘子 \(k^2s\int_R^b m(z)e^{-2ksz}\,dz\) 乘 \(|A(\omega_s)|^2\) 后对 \(s,\theta\) 积分。统一正定的简单充分条件是 \(D\|\alpha\|_\infty<\operatorname*{ess\,inf}m\)，由 \(\|K\|\le D\) 即得。常权 \(m=1,\alpha=t\) 以 (5) 的精确谱为准。

## 6　严格加强固定帽的大频率系数

记 \(a(r)=|\{X:X+re\in\operatorname{int}H\}|\)。对每个非负 \(C^1[R,b]\) 函数 \(\alpha\)，要求
\[
 \frac14\int_R^b \alpha^2|v|^2\le\int_R^b |v'|^2
      \qquad (v\in H^1(R,b),\ v(b)=0).                               \tag{10}
\]
则沿 (8) 的任何同测频率序列有
\[
 \liminf \frac1k\int_{\Omega}|w_z|^2
 \ \ge\ \sup_{\alpha\text{ 满足 (10)}}\int_R^b\alpha(r)a(r)\,dr
 \ >\ \frac{\pi}{D}|\Omega| .                                         \tag{11}
\]

先在每段把双端都放宽成单端。将顶端为零的段函数在段上方补零、下方延成常数，故 (10) 在段上仍成立。令 \(H_\alpha=(K^*M_\alpha-M_\alpha K)/(2i)\)。对 \(U=Kf\) 取 \(v=e^{i\int^z\alpha/2}U\)，则
\[
 \|f\|^2+\langle f,H_\alpha f\rangle
     =\int_I\left(|v'|^2-\alpha^2|v|^2/4\right)\ge0.
\]
于是 \(M_\sigma=\mathrm{Id}+\sigma H_\alpha\ge(1-\sigma)\mathrm{Id}\) 对 \(0<\sigma<1\) 一致成立。令 \(g=p_z\)，把 §5 的最小值写成
\[
 \sigma\langle g,H_\alpha g\rangle
   -\sigma^2\langle H_\alpha g,M_\sigma^{-1}H_\alpha g\rangle .
\]
第二项的绝对值不超过 \(C(\alpha,D,\sigma)L\)。确实 \(Kg=p-p(\text{顶端})\)，而 \(K^*M_\alpha g\) 是从段底到当前点的 \(-\alpha p_z\) 积分，分部积分后两者均一致有界。首项除以 \(k\) 后是
\[
     \sigma\int_I \alpha(z)\big(1-\cos(k(z-z_{\rm top}))\big)\,dz .
\]
每个固定段的余弦积分趋零，且有可积支配 \(C(\alpha)L\)。用 (4) 消去加权净通量，先过大频率极限再令 \(\sigma\uparrow1\)，得 (11) 的第一步。例如 \(\alpha=1/(b-r+\delta)\) 对 \(\delta>0\) 均可用，因 \(v(b)=0\) 时对 \(|v|^2/(b-r+\delta)^2\) 分部积分，底端贡献非正，Cauchy 不等式即给 (10)。故也有下界 \(\int_R^b a(r)/(b-r)\,dr\)。

证明严格改进。常数 \(\alpha=\pi/D\) 来自底端 Neumann、顶端 Dirichlet 的首频率 \(\lambda_0=\pi/(2D)\)，其单位首模 \(\psi=\sqrt{2/D}\cos(\lambda_0(r-R))\)。固定一个最高壁点，局部以 \(z=F(X)\) 表示上壁，内侧在下。因 \(\nabla F=0\) 于最高点且二阶导有界，近顶截面含半径 \(c\sqrt{b-r}\) 的圆盘。故 \(a(r)\ge c'(b-r)\)，而 \(\psi(r)^2=O((b-r)^2)\)。存在非负光滑函数 \(\beta\) 支在近顶小区间，使
\[
           \int_R^b a\beta>|\Omega|\int_R^b\psi^2\beta .
\]
取 \(\lambda_\epsilon=\inf_{v\ne0,\ v(b)=0}
\|v'\|_2/\|(1+\epsilon\beta)v\|_2\) 及
\(\alpha_\epsilon=2\lambda_\epsilon(1+\epsilon\beta)\)，自动满足 (10)。当 \(\epsilon\downarrow0\) 时
\[
 \lambda_\epsilon=\lambda_0\left(1-\epsilon\int_R^b\psi^2\beta+
                                                       o(\epsilon)\right).
\]
上界试 \(\psi\)。下界取非负、普通 \(L^2\) 归一极小函数，因一维紧嵌入及常权首模简单，这些函数在 \(L^2\) 趋于 \(\psi\)。分子不小于 \(\lambda_0\)，分母一次展开即得。故 \(\int a\alpha_\epsilon\) 在零点右导数为正，证得 (11)。这一加强不要求截面连通或最高点非退化。

反向帽 \(e=-d\) 只需在一维问题中同时共轭 \(f,g\)，因 (4) 变号后仍为零，平面谱继续对原 \(w_z\) 取能量。任意斜向 \(e\) 也可用此法，把 (1)、(3) 的入射频率换成 \(|k d\cdot e|\)，横向固定相位并入 \(p_0\)，平面谱的波数仍是原 \(k\)。正交方向的纯入射导数为零，仅保留一般目标的二次型。

以上条件适用于任意固定真匹配，未排除具有足够传播能量或足够隐藏法导的候选。单件若也有相同的无源帽延拓及零迹，通量论证同样成立。双件的额外约束在于整个帽和所有截止都由同一隐藏层承担。本文为项目内纸笔推导，未作 Lean 核验或外部评审。
