# 第 1375 轮　任意窄的例外锥外，真实单束可以同时有全部下游零帽

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1368 固定对](fixed-1368.md) · [1006 反射体](screen-1006.md) · [1068 屏审计](audit-focus-1068.md) · [1068 中心装配审计](audit-meridian-1068.md) · [1036 半线因子](factor-1036.md)

## 一　检验目标与结论

严格嵌套 \(I\Subset O\) 若真同测，内件总场在 \(\partial O\) 上为零。对每个 \(a\in S^2,\ a\cdot d\ge0\)，超过内件在 a 方向的支撑平面后，纯束沿 a 不逆行，散射场只有顺行传播谱和衰减倏逝谱。若这个事实就能禁止外壁顶帽上的复零迹，将给出整支排除。本稿给出同时保留所有这些方向的反模型。依赖第 990、1004、1006 轮的中心装配，沿用 [1068 复核](restart-1068.md) 的纸笔定理状态。新步骤是用长度和距离同阶的**斜放有限屏**在一侧合成目标波，且不让它进入上述任一半空间。

**命题。** 取任意 \(k>0,d\in S^2\)，给定 \(0<\eta<\pi/2\)、\(D>0\)。记 \(h_K(a)=\sup_{x\in K}a\cdot x\)。存在同轴的有界实解析实心环体 \(I\Subset O,\ C\cap\bar O=\varnothing\)，可取 \(\bar C\cap\bar O=\varnothing\)，使
\[
 \begin{split}
 A_{I\cup C}^{k,d} &= A_{O\cup C}^{k,d}\ne0 ,\\
 h_C(a)+D &<h_I(a)<h_O(a)
                   \qquad(\angle(a,-d)\ge\eta).                      \tag{1}
 \end{split}
\]
两个外域均连通。另可把例外锥中心由 \(-d\) 改为 \(+d\)，此时一般是另一组实体。两组选择中，各障碍物**均有两个分量**。特别是 (1) 中 C 可以远在 I 的整个上游，仍由位于 I 外、与真反射体分开的完整闭壁 \(\partial O\) 提供精确零迹。在 \(\operatorname{conv}\bar I\) 的外部不能任意删除 C。

真实含义如下。固定 (1) 的第一种选择，记 \(U=U_{I\cup C}^{k,d}\)。在所有 \(a\cdot d\ge0\) 的半空间 \(x\cdot a>h_I(a)\) 中，U 满足自由方程，具有上述单向谱性质，且每个方向同时存在非空的外壁零帽 \(\partial O\cap\{a\cdot x>h_I(a)\}\)。每个正则截高 \(h_I(a)<t<h_O(a)\) 还满足
\[
 \int_{O\cap\{a\cdot x=t\}}\Im(\bar U\,\partial_a U)\,dS=0 .          \tag{2}
\]
这是对帽内体积 \(O\cap\{a\cdot x>t\}\) 用散度公式，弯曲壁的复零迹使其流量为零。单向谱的精确定义是令 \(x=y+ta,\ y\perp a\)，对 y 取负指数 Fourier 变换。散射部分为
\[
       -\frac{i}{2\beta_k(\xi)}e^{i\beta_k(\xi)t}
                   \widehat q(\xi+\beta_k(\xi)a),\quad
       \beta_k(\xi)=\sqrt{k^2-|\xi|^2},\quad
                   \Re\beta_k,\Im\beta_k\ge0 ,                      \tag{3}
\]
q 是两分量总场的实体外法导面测度。由出射单层在超出两分量的半空间作切向 Fourier 变换即得，圆上按局部可积奇性理解。纯束另有频率 \(kd\cdot a\ge0\)。这组结论不含把 q 的支撑预先限于 \(\bar I\) 的条件。

## 二　二维位置及所需输入

以下先令 \(k=1,\ d=e_z\)。在平面坐标 \((x,z)\) 上取
\[
       T=(1,1)/\sqrt2,\qquad N=(-1,1)/\sqrt2,\qquad
       \alpha=d\cdot T=\beta=d\cdot N=1/\sqrt2 .
\]
在以 T、N 为基的坐标中写点 \(X=(X_1,X_2)\)，入射 \(P(X)=e^{i\alpha X_1+i\beta X_2}\)。令
\[
 J=(-1-2\epsilon,-1-\epsilon),\quad I_L=LJ=(A,B),\qquad
 Z_h(t)=tT+(L+h(t))N,\quad t\in I_L .
\]
取 \(\epsilon>0\) 足够小，只依赖 \(\eta\)。还可改用 \(J=(-1+\epsilon,-1+2\epsilon)\)，对应例外锥在 \(+d\)。均使 \(\bar J\subset(-\infty,0)\)，且 \(-1\notin\bar J\)。设
\[
 r(u)=\sqrt{1+u^2},\qquad \theta(u)=r(u)+\alpha u+\beta,\qquad
 b(u)=(uT+N)/r(u).
\]
则 \(\min_{\bar J}|\theta'|>0\)。所有常数允许依赖固定 J 及中心的任一预先固定实闭盘 K。下文令 L 趋正无穷，\(h\) 实、光滑紧支于 \(I_L\)，\(\|h\|_{C^3}\le C_*L^{-1/2}\)。

需要的二维结论是在 K 上令远处屏对 P 的真实总场任意接近 \(U_0=J_1(|X|)e^{i\arg(x+iz)}\)，同时使对出射点源 \(G(|X-Y|)=i H_0^{(1)}(|X-Y|)/4\) 的**散射核**在 \(K\times K\) 任意小。可先将 K 加大几圈，故实一致逼近足够。以下给出屏截断误差，关键是不能沿用 [1006 第三节](screen-1006.md) 中要求 \(M=L^6\) 的远尾估计。

## 三　截屏和点源逆

记 \(V_h\) 为 \(G(|Z_h(t)-Z_h(s)|)\) 对 ds 的单层，弧长因子已吸入密度。取 \(E_L=\widetilde H^{-1/2}(I_L)\)，即 \(C_c^\infty(I_L)\) 在全线 \(H^{-1/2}\) 的闭包，范数为补零到全线的负半阶。配对写成双线性。用 [1006 第二节](screen-1006.md) 和 [1068 屏审计](audit-focus-1068.md) 的结论
\[
 \|V_0^{-1}\|_{E_L'\to E_L}\le C,\qquad
 \|V_h-V_0\|_{E_L\to E_L'}\le C\|h\|_{C^3}^2\le C/L.                 \tag{4}
\]
前者用平屏全线乘子 \(i/(2\sqrt{1-\xi^2})\) 对 Hermite 配对乘 \(e^{-i\pi/4}\) 后的实部强制性，后者由弧长已吸收后的距离二次差给出，平移区间不影响常数。区间上一阶范数控制 \(E_L'\) 范数，常数一致，可在端点附近各反射一段并截断。置
\[
 g_X(t)=G(|tT+LN-X|),\quad
 P_0(t)=e^{i(\alpha t+\beta L)},\quad
 q_X=V_0^{-1}g_X,\qquad q_P=V_0^{-1}P_0 .
\]
有 \(\|g_X\|_{H^1(I_L)}\le C\)。用全线点源和纯束密度
\[
 Q_X=-2\partial_L g_X,\qquad Q_P=-2i\beta P_0.
\]
导数固定 t 求取。全线等式 \(V_\mathbb R Q_X=g_X,\ V_\mathbb R Q_P=P_0\) 由同一乘子及一维出射公式得到，平面波式亦可用振荡尾积分取极限。下文在 \(I_L\) 使用时把 Q 限制在该段。记
\[
 R_X=g_X-V_0 Q_X,\qquad R_P=P_0-V_0 Q_P .
\]
则
\[
 \|R_X\|_{H^1(I_L)}\le C\sqrt{\log L/L},\qquad
 \|R_P\|_{H^1(I_L)}\le C\sqrt{\log L}.                               \tag{5}
\]

**点源尾项。** 考察右端尾 \(v=B+s,\ s>0\)，内点到端点距离 \(b=B-t\)。左端则用 \(v=A-s,\ b=t-A\)。两项都为
\[
 \int_0^\infty G(b+s)e^{i\phi_X(v)}a_X(v)\,ds,\qquad
 \phi_X(v)=\sqrt{(v-X_1)^2+(L-X_2)^2} .
\]
由 Hankel 大参数式及其固定阶微分，\(Q_X(v)=e^{i\phi_X(v)}a_X(v)\) 满足
\[
 |a_X(v)|\le C L(L+s)^{-3/2},\qquad
 |a_X'(v)|\le C L(L+s)^{-5/2}
\]
在两尾成立。此处 \(\phi_X(v)\asymp L+s\)，常数只依赖固定的区间比例及 K。对 \(G(\sigma)=e^{i\sigma}a(\sigma)\)，\(\sigma\ge1\)，有 \(|a^{(j)}|\le C_j\sigma^{-1/2-j}\)。合相位导数 \(1+\partial_s\phi_X(v)\) 在两尾都有正下界，因起点处已有正下界且它随 s 单增。其倒数的总变差有界。在 \(b+s\ge1\) 分部一次，边界项和总变差都受 \(C L^{-1/2}(1+b)^{-1/2}\) 控制。对 b 微分后仍成立，只需把 G 换成 \(G'\)。在 \(b+s<1\) 则用 \(G=O(1+|\log(b+s)|)\)、\(G'=O((b+s)^{-1})\) 积分，导数至多 \(C L^{-1/2}(1+|\log b|)\)。这证明第一个界。

**纯束尾项。** 两端分别是
\[
 -2i\beta P_0(t)\int_b^\infty G(s)e^{\pm i\alpha s}\,ds ,
\]
上号为右端。两相位频率 \(1\pm\alpha>0\)，同样分部及端点估计给第二个界。另记
\[
 E_\pm(b)= e^{-i(1\pm\alpha)b}\int_b^\infty G(s)e^{\pm i\alpha s}\,ds .
\]
它们在正半轴有界且总变差有界。确实在 \(b\ge1\) 用 \(a(s)\) 分部两次给
\(E_\pm(b)=-a(b)/(i(1\pm\alpha))+O(b^{-3/2})\)，代入导数式得 \(E_\pm'=O(b^{-3/2})\)；原点附近导数至多对数。故 \(R_P\) 是两个 \(e^{\mp it}E_\pm(b)\) 乘有界常数之和，常数允许依赖 L。

## 四　用双线性配对消去增长项

由 (4)(5)，\(q_X-Q_X=O_{E_L}(\sqrt{\log L/L})\)，\(q_P-Q_P=O_{E_L}(\sqrt{\log L})\)。若直接把前一误差与纯束配对，会损失 \(\sqrt L\)。改用平屏的双线性对称性
\[
 \langle g_X,q_P\rangle
    =\langle g_X,Q_P\rangle+\langle Q_X,R_P\rangle
                            +\langle q_X-Q_X,R_P\rangle .           \tag{6}
\]
最后一项 \(O(\log L/\sqrt L)\)。第一项相位为 \(\phi_X(t)+\alpha t\) 加常数，导数在 \(I_L\) 一致离零，因 \(-1\notin\bar J\)。第二项按上节末段有相位 \(\phi_X(t)\mp t\)，导数亦一致离零。各项振幅上界和总变差均为 \(O(L^{-1/2})\)，且相位导数单调，故分部一次各得 \(O(L^{-1/2})\)。因此裸平屏对纯束在 K 上的散射为 \(o(1)\)。

点源反馈 \(\langle g_X,q_Y\rangle\) 与 \(\langle g_X,Q_Y\rangle\) 差 \(O(\sqrt{\log L/L})\)。后一项相位 \(\phi_X(t)+\phi_Y(t)\) 导数一致为负且离零，因 \(\bar J\) 紧含在负半轴。振幅及总变差 \(O(L^{-1})\)，故反馈也是 \(o(1)\)。

## 五　真实调制和频弧控制

将 \(Z_h(t)\) 代入 g、P 得 \(g_{X,h},P_h\)，并置 \(q_{P,h}=V_h^{-1}P_h\)。在区间一阶范数下
\[
 P_h=P_0+i\beta hP_0+O(L^{-1/2}),\qquad
 g_{X,h}=g_X+h\partial_Lg_X+O(L^{-1}).
\]
一阶修正分别为 \(O(1),O(L^{-1/2})\)。这是长度 \(O(L)\) 及距离 \(\asymp L\) 上逐点 Taylor 估计的结果。由 (4) 及 \(\|q_P\|_{E_L}=O(\sqrt L)\)，
\[
        q_{P,h}=q_P+V_0^{-1}(i\beta hP_0)+O_{E_L}(L^{-1/2}).
\]
用 (5)(6) 和 \(Q_X=-2\partial_Lg_X,\ Q_P=-2i\beta P_0\) 得
\[
 \begin{split}
 \langle g_{X,h},q_{P,h}\rangle
   &=\langle h\partial_Lg_X,Q_P\rangle
                   +i\beta\langle Q_X,hP_0\rangle+o(1)\\
   &=-4i\beta\int_{I_L}h P_0 \partial_Lg_X\,dt+o(1).                 \tag{7}
 \end{split}
\]
两份一阶变化同号。用 \(Q_P\) 换 \(q_P\) 产生 \(O(\sqrt{\log L/L})\) 误差，用 \(Q_X\) 换 \(q_X\) 亦然。真点源反馈仍为 \(o(1)\)，因为 \(\|g_{X,h}-g_X\|_{E_L'}=O(L^{-1/2})\)，逆及两个点源输入有界，逆之差 \(O(L^{-1})\)。

取 \(A_0\in C_c^\infty(J;\mathbb C)\) 并取实高
\[
 h(Lu)=L^{-1/2}\big(A_0(u)e^{-iL\theta(u)}
                          +\overline{A_0(u)}e^{iL\theta(u)}\big).
\]
满足第二节的界，常数可依赖 \(A_0\)。对 \(X\in K\) 有
\[
 \partial_L g_X(Lu)=i\gamma L^{-1/2}r(u)^{-3/2}
                  e^{iLr(u)-i b(u)\cdot X}+O(L^{-3/2}),\qquad
 \gamma=e^{i\pi/4}/\sqrt{8\pi},
\]
其中导数先在固定 t 下取，再令 \(t=Lu\)。坐标无关的点积 \(b(u)\cdot X\) 也等于 \((uX_1+X_2)/r(u)\)。代入 (7)，第二项的快相位 \(2L\theta(u)\) 无驻点，故屏上的真实零迹解在中心盘一致趋于
\[
           P(X)-4\beta\gamma\int_J
                  A_0(u)r(u)^{-3/2}e^{-i b(u)\cdot X}\,du .          \tag{8}
\]
积分项的闭线性空间包含每个实方向的平面波。确实消掉全部积分的连续复线性泛函先在一段开角弧上消掉每个方向，再由角变量实解析性消掉全圆。由 Hahn–Banach 及 Bessel 平面波积分，可使 (8) 任意逼近 \(U_0\)。每次先固定 \(\eta,\epsilon,K\) 及精度，再取一份 \(A_0\)，最后才令 L 足够大。没有把小角弧上的控制代价视为统一常数。

## 六　恢复有限光滑体和支撑不等式

至此对一张固定的有限开屏，已经同时取得 [1068 中心装配审计第一节的输入 A](audit-meridian-1068.md) 所需的两项逼近，且 K 可先任意加大。将屏加厚为真盘的步骤与 [1006 第五节](screen-1006.md) 相同。具体地在 T、N 坐标取以区间中点为横坐标中心、横半径 \((B-A)/2\) 的薄椭圆，纵向平移 \(L+h_j(t)\)，其中多项式 \(h_j\) 对 h 的一致误差小于纵半径的平方。每个开弧紧段最终被包含，新增部分收在闭屏的任意小邻域。固定截断大圆上施加出射条件，弱下界由弧迹给出，强恢复由两端点对数截断和开弧双侧零迹截断给出。截断问题唯一性使逆沿加厚列一致有界，故对入射和 K 中点源的散射部分均收敛，后者的提升形成紧集。此步在固定 L 下选足够薄的有限解析盘，厚化误差也可取小于一。

对这一远盘，实盘估计提升到稍小固定复管，使用 [1006 第六节](screen-1006.md) 的多次反馈、[1004 第六节](focus-1004.md) 的有限轴距转移和 [990 第二至三节](meridian-proposal.md) 的中心解算。为明确依赖，所用装配命题是 [1068 中心审计](audit-meridian-1068.md) 中以 A 为唯一远端输入的结论。用点源散射核控制反馈算子及其关于中心带权 Banach 空间图参数的一阶 Fréchet 导数，先求完整反馈，再取绕轴半径 R 足够大，最后由带权同构与净通量在有限几何上给两张精确中心零壁。所需远端条件只是固定解析盘、与辅助圈正距、两项上述小误差及平面外域连通。选取 R 时须容纳**整个**远盘。选中心图参数小球在先，使两张中心曲线在一个固定半径盘内，且相互严格分离。所得结论是一束真实三维平面波 \(e^{iz}\) 下 \(I\cup C\) 的总场在 \(\partial O\) 上为零。外域唯一性得同测，零远幅会使纯束在壁上为零，不可能。

最后核对几何。把平面坐标解释为 \(x=\rho-R,\ z=z\)，其中 \(\rho\) 为绕轴半径。远盘每点都在
\[
        (x,z)=\frac L{\sqrt2}(u-1,u+1)+O(1),\qquad u\in\bar J
\]
的集合中。第一种选择有 \(-x\ge\sqrt2 L-O(1)\)，\(-z\in[\epsilon L/\sqrt2,\sqrt2\epsilon L]+O(1)\)。两中心截面均在 \(x,z=O(1)\) 内。令 \(a\cdot d=\zeta,\ |a-(a\cdot d)d|=\sigma\)。由旋转支撑函数
\[
 h_I(a)=R\sigma+O(1),\qquad
 h_C(a)=R\sigma+\max_{(x,z)\ {\rm 在远盘闭包中}}(\sigma x+\zeta z).
\]
在 \(\zeta\ge0\) 上，括号一致至多 \(-c_\epsilon L+O(1)\)。若 \(\zeta<0,\ \angle(a,-d)\ge\eta\)，则
\(\sigma\ge\sin\eta,\ |\zeta|\le\sigma\cot\eta\)。
取 \(\epsilon<\min(1/8,\tan\eta/4)\)，仍有 \(-c_\eta L+O(1)\) 上界。改用第二种 J 后 \(z>0,\ -x\ge\sqrt2(1-\epsilon)L-O(1)\)，同理得到例外锥中心为 \(+d\) 的版本。因而屏远离中央两壁，并可使 (1) 对任意预定 D 成立。相似缩放和旋转时先把 D 改为 \(kD\)，即可恢复任意 \(k,d\)。

## 七　排除范围

对任意避开 \(-d\) 的固定紧方向集，可把例外锥取得与之不交。所有这些半空间的自由外场来自**同一**有限反射体，且外零壁和内中心壁均为完整闭面。对非逆行半空间，即使有整个光滑零帽和所有截面的零净流量，也不能仅从单向传播及上式的物理谱得出矛盾。结论并不只给某个截面上构造的反向局部能流。

这一路反查没有把 C 变为 I 的一部分。若进一步使用所有方向的同一支撑限制、外场通过上游例外锥的完整自由延拓、实际实体的连通性或只由两个中心壁产生的全部源，则 (1) 没有验证这些前提。尤其不能推出 (3) 中 q 可换成仅支于中心内件的真压力。原题严格嵌套分支仍待决定。
