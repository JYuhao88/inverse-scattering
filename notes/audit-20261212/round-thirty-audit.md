# 第三十轮　指定入射的二相散射能量与移相矩

[原单室半体积下界](../traveling-chamber-scattered-mass.md) · [上一轮第三特征值](round-twenty-nine-nodal.md) · [上一轮 Herglotz 真匹配](round-twenty-nine-model.md) · [本轮英文提案](../../experiments/danus/signed-runs/round30-audit/proposal.json)

## 1　固定参考体的必要条件

取三维非空有界连通光滑障碍物 \(D\)，外域 \(X\) 连通。波数 \(k>0\)、实方向 \(d\in S^2\) 固定，写
\[
 P=e^{ikd\cdot x},\qquad U=P+s,\qquad
 (\Delta+k^2)U=0\ \text{于 }X,\quad U|_{\partial D}=0,
\]
其中 \(s\) 满足 Sommerfeld 出射条件。设另一不同的同类障碍物 \(C\) 对这一束波具有相同的全方向复远场。取公共外域的无界分支 \(G\)，\(K=\mathbb R^3\setminus G\)。在 \(\operatorname{int}K\setminus\bar D\) 的**任一非空连通分支** \(\Omega\) 上，令
\[
  V=\frac{4\pi^4}{3k^3},\qquad
  W=\frac{|\Omega|}V>2.004,\qquad
  W=W(\tau)=1+\frac{2}{\sqrt{27\tau}(1-\tau)},\qquad \tfrac13<\tau<1 .
\]
这里 \(V\) 是首 Dirichlet 特征值等于 \(k^2\) 的球体积。严格下界来自[上一轮](round-twenty-nine-nodal.md)。\(W(\tau)\) 在所选分支上从 2 严格增至正无穷。

对复数 \(z\) 记 \([z]=(\Re z,\Im z)^{\mathsf T}\)，\(J(a,b)^{\mathsf T}=(-b,a)^{\mathsf T}\)。定义实对称矩阵
\[
 S=\int_\Omega [s][s]^{\mathsf T},\qquad L=\int_\Omega [P][P]^{\mathsf T}.
\]
则必须有
\[
 \boxed{ S+\tau J S J^{\mathsf T}-L\succ0. }                                           \tag{1}
\]
它等价于保留二倍相位的复数不等式
\[
 (1+\tau)\int_\Omega|s|^2-|\Omega|
       > \left|\int_\Omega\left(P^2-(1-\tau)s^2\right)\right|,\qquad
 \int_\Omega|s|^2>\frac{11}{8}V.                                                  \tag{2}
\]
后一个下界是前式的推论。另有独立的移相矩。令 \(g=e^{-ikd\cdot x}s\)，则对每个复多项式 \(Q\) 和每个 \(\omega\in S^2\)，
\[
 \boxed{\int_\Omega e^{ik(d+\omega)\cdot x}Q(g)
             \sum_{j=1}^{3}(\partial_j g)^2=0.}                                   \tag{3}
\]
平方是复双线性平方。\(\omega\) 仅用作分析探针，所有量均来自同一束真实入射。

式 (1) 至 (3) 不要求等距对称、严格嵌套、夹层简单连通、共振重数上界或交线正则。若参考侧有室即可使用。另一侧也有室时，两侧各用各自的散射场。

## 2　每个实相的方向能量有共同上界

Rellich 和延拓给出两场在 \(G\) 中一致。\(\partial\Omega\) 位于 \(\partial D\cup\partial K\)，而 \(\partial K\) 上至少有一张真实壁，因此总场在室边界连续为零。每个实分量保留符号，将绝对值减去小正数后取正部，便有室内紧支近似。由一阶导数有界及支配收敛，实部和虚部均在 \(H^1_0(\Omega)\)。它们线性独立，否则实线性关系延拓到整个连通外域，与远处往复出现的两相和散射衰减冲突。室连通，第一模态正且简单，因而 \(k^2\ge\lambda_3(\Omega)\)，并且每个非零实组合 \(u\) 都与正基态正交，必须变号。

取 \(f=u_+\) 或 \(u_-\)，开正集体积记为 \(wV\)。由弱方程及同样的截断，\(f\) 在正集上为零迹，Rayleigh 商为 \(k^2\)。Faber–Krahn 保证每个符号至少占 \(V\)，故每个符号至多占 \((W-1)V\)。因 \(W>2\)，两者至少一个严格小于此上界。

考虑梯度的实矩阵
\[
 B=\frac{\int_\Omega\nabla f(\nabla f)^{\mathsf T}}{k^2\int_\Omega f^2},
             \qquad \operatorname{tr} B=1.
\]
若某个方向导数为零，把 \(f\) 补零后将得到在该方向几乎每条平行线上恒定的 \(L^2(\mathbb R^3)\) 函数，只能为零。故 \(B\succ0\)。取行列式为 1 的矩阵 \(T=(\det B)^{1/6}B^{-1/2}\)，在变换后的正集上对 \(f(Tx)\) 使用 Faber–Krahn，得到
\[
       3(\det B)^{1/3}=\operatorname{tr}(T^{\mathsf T}BT)\ge w^{-2/3}.
\]
在以 \(d\) 开头的正交标架中记 \(t=d^{\mathsf T}Bd\)。由 Hadamard 行列式界及迹为一，
\[
 \frac{t(1-t)^2}4\ge\det B\ge\frac1{27w^2}
                        \ge\frac1{27(W-1)^2}=\frac{\tau(1-\tau)^2}4 .
\]
在 \((1/3,1)\) 上 \(t(1-t)^2\) 严格递减，故 \(t\le\tau\)。较小的符号集上有严格不等式。按两个符号的正质量相加，得到
\[
                 \|\partial_d u\|^2<\tau k^2\|u\|^2.                                \tag{4}
\]
此处仍只用到内域两实相的独立性，不能单独用来区别平面波与 Herglotz 波。

## 3　指定行波的作用

对于室内特征值 \(k^2\) 的两个实模态 \(u,v\)，有 \(\int_\Omega v\partial_d u=0\)。用 \((d\cdot x)v\)、\((d\cdot x)u\) 相互测试两个弱方程再相减，两项一阶积分相等。又由 \(H^1_0\) 分部积分两者相反，故都为零。

取任一实单位向量 \(e\in\mathbb R^2\)，写
\[
 a=e^{\mathsf T}[P],\qquad b=(Je)^{\mathsf T}[P],\qquad
 u=e^{\mathsf T}[U],\quad v=(Je)^{\mathsf T}[U],\quad s_2=(Je)^{\mathsf T}[s].
\]
关键是同一个指定方向给出 \(\partial_d b=k a\)。由 \(b=v-s_2\)，可将入射相关项完全改成散射场与本征模态的一阶配对，
\[
 \int_\Omega ua=-\frac1k\int_\Omega b\partial_d u
              =\frac1k\int_\Omega s_2\partial_d u .
\]
现在有精确式
\[
 e^{\mathsf T}(S+\tau JSJ^{\mathsf T}-L)e
   = \|u\|^2-\frac{\|\partial_d u\|^2}{\tau k^2}
               +\tau\left\|s_2-\frac{\partial_d u}{\tau k}\right\|^2>0 ,
\]
末步使用 (4)。这给出 (1)。对称二阶实矩阵 \(M\) 正定等价于
\(\operatorname{tr}M>|M_{11}-M_{22}+2iM_{12}|\)。对 \([s][s]^{\mathsf T}\) 该复数正是 \(s^2\)，旋转 \(J\) 后变号，即得 (2) 首式。

只取迹也有 \(\int_\Omega|s|^2/V>W(\tau)/(1+\tau)>11/8\)。最后一个严格比较等价于
\[
        27\tau(1-\tau)^2(11\tau+3)^2<256.
\]
左端在 \([0,1]\) 上的最大值位于 \(3+24\tau-55\tau^2=0\) 的正根。该根在 \((0.537,0.538)\) 中，代入上界 \(27\cdot0.538\cdot(1-0.537)^2(11\cdot0.538+3)^2<256\) 即可。

## 4　仅由参考散射场计算的零矩

写 \(F=U/P=1+g\)，则
\[
              (\Delta+2ik\partial_d)g=0,\qquad F\in H^1_0(\Omega).
\]
取 \(R''=Q\)，以 \(R(-1)=R'(-1)=0\) 定出二次原函数。由因子 \(F\)，\(R(g),R'(g)\) 都属于 \(H^1_0(\Omega)\)。每个 \(\partial_jR(g)=R'(g)\partial_jg\) 也属于 \(H^1_0\)，因为在这个有界室内直到其自身的物理壁，\(g\) 的二阶导数有界。这里用到了乘以有界且一阶导数有界的光滑函数保留 \(H^1_0\)，可从室内紧支逼近直接得到。

故 \(R(g)\) 的零延拓有一阶和二阶分布导数，均是相应内部导数的零延拓。于是
\[
 (\Delta+2ik\partial_d)\widetilde{R(g)}
        ={\bf1}_{\Omega}\, Q(g)\sum_j(\partial_jg)^2 .
\]
逐项分部积分，双线性转置 \(\Delta-2ik\partial_d\) 消去 \(e^{ik(d+\omega)\cdot x}\)，即得 (3)。常数项 \(g=-1\) 是从真实平面波的零总场迹取得的。移相后 \(\nabla g\) 在远区衰减，整个式子只用 \(s\) 和给定入射方向。

## 5　不预设比较体的单侧判据

对每个 \(1/3<\tau<1\)、\(W(\tau)>2.004\)，可分别选取实对称正定矩阵 \(A\)、\(0<h<\lambda_{\min}(A)\) 和任意有限组 \((\omega_l,Q_l)\)，其中也允许空组。记
\[
 \begin{aligned}
 B_{\tau,A}(x)&=[s]^{\mathsf T}(A+\tau J^{\mathsf T}AJ)[s]-[P]^{\mathsf T}A[P],\\
 Z(x)&=\Re\sum_l e^{ik(d+\omega_l)\cdot x}Q_l(g)\sum_{j=1}^3(\partial_jg)^2.
 \end{aligned}
\]
若每个上述 \(\tau\) 都能选到使
\[
                \int_X (h+B_{\tau,A}+Z)_+\,dx\le h W(\tau)V                        \tag{5}
\]
成立的参数，则任意匹配体 \(C\subseteq D\)。若还有 \(|D|\le2.004 V\)，则唯一。

的确，若 \(C\) 不含于 \(D\)，必有一室，取它对应的 \(\tau\)。式 (1) 与 \(A\) 配对，再加上 (3)，已经使左侧仅在该室上的积分严格大于右侧。真子体的情形则由[第三特征值界](round-twenty-nine-nodal.md)交换参考侧后排除。因为入射模为一，\(s\) 和一阶导在远处都是 \(O(1/|x|)\)，式 (5) 的正部有界且在足够远处为零。\(\tau\) 接近 1 时，固定 \(A=I_2,h=1/2\)，不用零矩，左侧至多为 \(\int_X(2|s|^2-1/2)_+\)，右侧趋于无穷大。

这条检验适用于固定参考场。它不假定存在一组对所有参考体都成功的参数，尚未证明矩检验单独就能排除所有可能的室。

## 6　真实 Herglotz 同测对使两个特征值同时反号

改用光滑密度的 Herglotz 入射。按[上一轮解析双壁模型](round-twenty-nine-model.md)取 \(k=1\)，这次将内球半径 \(R\) 改为任一充分大的球 Bessel 函数 \(j_1\) 的正根。记 \(r=|x|,\omega=x/r\)，
\[
 \begin{aligned}
 \xi&=\omega_1+i\omega_2,\qquad f(\omega)=\omega_3^2-1/5,\\
 v_l(r)&=R[j_l(R)y_l(r)-y_l(R)j_l(r)],\qquad T_l=r v_l,\quad l=1,3,\\
 U&=\xi\big(v_1(r)+\varepsilon f(\omega)v_3(r)\big),\qquad r\ge R .
 \end{aligned}
\]
这里 \(y_l\) 为球 Neumann 函数。两角因子 \(\xi,\xi f\) 分别是一、三阶球谐。\(T_l(R)=0,T_l'(R)=1\)，且 \(T_l''+(1-l(l+1)/r^2)T_l=0\)。由正弦积分方程，\(T_l(R+t)=\sin t+O(R^{-2})\) 在固定有界正区间上连同一阶导数成立。令 \(S_0\) 为 \(T_1\) 的下一零点，则 \(S_0-R=\pi+O(R^{-2})\)。由
\[
         (T_3'T_1-T_3T_1')'=10T_3T_1/r^2
\]
在两者正的区间上积分可知 \(T_3(S_0)>0\)。用括号在 \(S_0\) 附近的解析零图为外壁。充分小的非零实 \(\varepsilon\) 保证严格凸和严格嵌套。

夹层在 \(\varepsilon=0\) 处恰有 \(v_1\omega_j\) 三个实模态。按 \(l\) 分离径向 Dirichlet 算子，\(l=1\) 首层为 1，\(l\ge2\) 的首层更高，\(l=0\) 首层在 1 以下且第二层在 1 以上。外壁一阶速度为 \(-v_3(S_0)f/v_1'(S_0)\)，Hadamard 矩阵为 \(\int\omega_i\omega_j f\,dS\) 的非零倍数，对角且只有第三项非零。故一支离开目标特征值，显式解的两个独立实相保持在 1，完整实重数恰二。

写 \(h_l=j_l+iy_l\)。用
\[
        v_l=R(ij_l(R)-y_l(R))j_l-iR j_l(R)h_l
\]
将 \(U\) 分为正则入射 \(H\) 和出射修正 \(s\)。由平面波的球谐展开，\(H\) 是有限球谐密度的 Herglotz 波。由于 \(j_1(R)=0\)，出射部分只剩 \(\varepsilon\) 项，递推关系给出
\[
 j_3(R)=-5j_0(R)/R\ne0 .
\]
因此只要 \(\varepsilon\ne0\)，两壁确实给出同一个非零散射远场。

两部分都有方位因子 \(e^{i\varphi}\)。在轴对称夹层内积分，\(\int[H][H]^{\mathsf T}\) 和 \(\int[s][s]^{\mathsf T}\) 都是标量矩阵。固定 \(R\)，令 \(\varepsilon\to0\)，前者的迹有正极限，后者趋于零。用同一个正系数缩放三场使 \(\int|H|^2=|\Omega|\)，此系数保持有界。于是
\[
 \int_\Omega[H][H]^{\mathsf T}=\tfrac12|\Omega|I_2,\qquad
 S+\tau JSJ^{\mathsf T}-\int_\Omega[H][H]^{\mathsf T}\prec0
\]
对所有 \(0<\tau<1\) 同时成立。即使将两相质量调平，(1) 仍会严格反号。真正失效的是第 3 节的 \(\partial_d b=k a\)。对照改变了入射谱，原题仍未得到反例。

## 7　已知包络上的对偶表述，未单独送审

可先选固定大球，使 \(\bar D\) 在球内且球面及球外 \(|U|>1/2\)。任意匹配比较体也必在球内，否则其离球心最远的壁点位于参考体外，从该点沿径向可达无穷，公共外域中的匹配迫使在那里 \(U=0\)。于是任一差异室均包含于 \(B=X\cap B_R\)。也可用更小的已知有界包络。

式 (3) 的检验函数可由平面指数换成定义在 \(\bar B\) 邻域、满足 \((\Delta-2ik\partial_d)h_0=0\) 的任意光滑函数。将这个函数在 \(\bar B\) 邻域之外截断，再与第 4 节的紧支分布等式配对即可。例如任取 \(z\in D\)，可用
\[
         h_0(x)=e^{ikd\cdot x}\frac{e^{ik|x-z|}}{4\pi|x-z|}
\]
及其关于源点的任意导数。此处 \(h_0\) 的奇点与闭参考外域分离。令 \(\mathcal Z\) 表示所有此类零矩被积函数的实部及其有限实线性组合，包含原来的平面指数探针。定义
\[
    M_\tau(x)=[s][s]^{\mathsf T}
       +\tau J[s][s]^{\mathsf T}J^{\mathsf T}-[P][P]^{\mathsf T}.
\]

固定 \(\tau\)，记 \(m=W(\tau)V\)。每个真实的室都给出 \(\chi={\bf1}_\Omega\)。放松几何限制后，考虑存在 \(\chi\in L^\infty(B)\) 满足
\[
 0\le\chi\le1,\qquad \int_B\chi=m,\qquad
 \int_B\chi M_\tau\succeq\eta I_2,\qquad
 \int_B\chi Z=0\quad(Z\in\mathcal Z),                                            \tag{6}
\]
其中 \(\eta>0\) 为给定数。真匹配在对应的 \(\tau\) 上至少对某个 \(\eta>0\) 可行。对固定 \(\eta\)，(6) 可行当且仅当每个 \(A\succeq0\)、每个实数 \(h\)、每个 \(Z\in\mathcal Z\) 都满足
\[
 \int_B\left(h+\operatorname{tr}(AM_\tau)+Z\right)_+
          \ge h m +\eta\operatorname{tr}A .                                      \tag{7}
\]
正向由 \(0\le\chi\le1\) 逐点比较。反向用 \(0\le\chi\le1\) 的弱星紧性，全部系数在有限测度集 \(B\) 上可积。若不可行，已有有限多个 \(Z\) 足够使问题不可行。将 \(\chi\) 送到质量、矩阵积分和这有限个零矩组成的向量空间，其像紧凸，与 \(\{m\}\times(\eta I_2+\mathrm{PSD})\times\{0\}\) 严格分离。取方向使前者的上确界小于后者的下确界，矩阵系数必须半正定。将零矩系数合成 \(Z\)，对 \(0\le\chi\le1\) 的上确界恰为 (7) 左端，对后者的下确界恰为右端，矛盾。

因此无可行密度时，有限多个矩和一个矩阵即可给出反证。还不能将可行密度当作物理候选。密度未必是集合的指标函数，更未必给出两张光滑声软壁。

## 8　核验范围

第 1 至 6 节见 [Danus 事实 cafad4201573bf1e](../../experiments/danus/signed-runs/round30-audit/cafad4201573bf1e.md)、[独立 AI 审稿 4d1b2dbd8a2d8b9d](../../experiments/danus/signed-runs/round30-audit/verification.json)和[原生回执](../../experiments/danus/signed-runs/round30-audit/receipt.json)。前驱为第三特征值下界及上一轮 Herglotz 构造。第 7 节为书面推论，未单独送审。物理和连续分析步骤未作 Lean 内核验证。
