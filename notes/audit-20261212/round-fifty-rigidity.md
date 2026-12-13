# 第五十轮 · 允许背侧非凸的高频单波排除

[上轮凸体结果](round-forty-nine-flat.md) · [有向直线与迎波面恢复](round-forty-nine-front.md) · [固定壁波前传播](round-eleven-reach.md#4波动方程输入与真实振幅)

## 1　比较体只要求迎波顶图凹

固定任意非空有界 \(C^\infty\) 凸域 \(D\subset\mathbb R^3\)，不要求主曲率有正下界。\(O\) 是任意非空有界、连通、\(C^\infty\)、外域连通的声软域。取 \(k>0\)，实单位向量 \(d\)，只用同一束 \(p(X)=e^{ikd\cdot X}\)。记 \(U_E=p+w_E\) 为零 Dirichlet 总场，\(w_E\) 满足 Sommerfeld 出射条件，\(q_E=\partial_{\nu_E}U_E\) 按实体外法向取值。等数据指完整复散射远场相同。

用沿入射方向从物体出发的所有半射线组成闭集
\[
                 J=\bar O+[0,\infty)d,\qquad P_d=I-d\otimes d .
\]
它对每条入射线只保留首碰高度和之后的全部位置。取 \(-d\) 为竖直向上，\(J\) 凸等价于投影底面 \(P_d\bar O\) 凸、顶面高度为凹函数。沿射线首碰之后的截面可断开，\(O\) 本身可以非凸。\(J\) 不是另一个求解散射问题的声软体。

**排除定理。** 在下述固定壁传播输入下，对任意固定 \(C>0,\ 0\le\beta<1/66\)，存在阈值 \(k_0(D,C,\beta)\)。若 \(k\ge k_0\)，对任一实单位 \(d\)，不同体 \(O\ne D\) 同时满足
\[
       J\text{ 凸},\qquad \|U_O\|_{L^2(D\setminus J)}\le C k^\beta
 \tag{1}
\]
则不可能等数据。没有要求变化的 \(O\) 具有一致尺寸、厚度、场的梯度界、导数界或任何谱重数。尤其不要求 \(J\setminus\bar O\) 内的场有界。等价地，若 \(J\) 凸且沿某列 \(k\to\infty\) 确有不同匹配，则对每个固定 \(\beta<1/66\)，上述范数除以 \(k^\beta\) 都趋于无穷。此处没有断言 \(1/66\) 的端点或最优性。

**不预设任何场界的两种情形。** 以下各项仍要求 \(J\) 凸，各自已有只依赖 \(D\) 的统一高频阈值。

1. \(P_d\bar D\subset P_d\bar O\)。这种情况下未对背侧隐蔽壁加星形、导数或逃逸条件。
2. \(\bar O\subset D\)，且 \(O\) 弱星形，即某 \(z\in\bar O\) 满足 \((x-z)\cdot\nu_O(x)\ge0\) 于整壁。不要求有正裕量。第 3 节还允许更一般的乘子。

**固定参考体传播输入。** 采用 [72e97ac795ed59b4](../../experiments/danus/signed-runs/round11-reach/72e97ac795ed59b4.md) 中的假设。在固定 \(D\) 上，对局部 \(H^1\)、具有零 Dirichlet 迹且 \((\partial_t^2-\Delta)u\) 光滑至壁的分布，能量 \(b\) 波前位于压缩特征集并沿方程开时空区域内极大广义折射线双向传播。内点自由传播，横截碰撞为保持时间频率和切向动量的镜面反射，掠切时在严格绕射点按自由直线延续，在贴壁区间按边界测地线延续。局部无能量 \(b\) 波前使所有切向和时间导数局部在 \(H^1\) 中。只在固定参考体应用这一输入，本篇不重证传播定理。

## 2　只用盖体外部能量的体源和局部试验

本节的基本引理更一般。允许 \(D\subset B_R\) 非凸，要求它是固定光滑有界连通域且外域连通，\(w_D\) 在 \(B_{R+3}\setminus\bar B_R\) 有固定多项式的 \(H^1\) 界。允许 \(J\supset\bar O\) 是任意闭凸集，可无界。假设在每个固定球的 \(J\) 外部
\[
                 \|U_O\|_2+\|\nabla U_O/k\|_2\le C_{\rm ball}.
 \tag{2}
\]
在这一段不需传播输入。第 4 节说明如何只用 (1) 且容许小幂损失。

### 2.1　源从何处来

对于同时在 \(\bar B_R\) 和 \(J\) 外的点，可分别作严格分离平面，一条同时垂直于两平面法向的射线避开两个凸集。故在该区域由 Rellich 和唯一延拓得到 \(w_O=w_D\)。取固定光滑 \(\chi=1\) 于 \(B_{R+1}\)，在 \(B_{R+2}\) 外为零。令
\[
           s=k^{-1+\delta},\qquad L=ks,\qquad 0<\delta<1/9 .
\]
任取固定小 \(\gamma>0\)，在距 \(J\) 为 \(\gamma s/4\) 以内取 \(\eta=0\)，超过 \(\gamma s/2\) 取一，用距离邻域示性函数的光滑卷积使 \(l\) 阶导数至多 \(C_l s^{-l}\)。构造
\[
     V=\chi\eta w_O+(1-\chi)w_D .
\]
第一项在 \(J\) 上延零，第二项在内球延零。\(V\) 光滑、出射，在距 \(J\) 超过 \(\gamma s\) 的点等于 \(w_O\)。体源 \(-(\Delta+k^2)V\) 支于 \(B_{R+2}\) 内距 \(J\) 不超过 \(\gamma s\) 的区域。其总变差至多多项式，因为只有截断交换子，含 \(w_O\) 的各项都在 \(J\) 外，环带内的 \(w_D\) 项也有给定界。由自由空间出射唯一性，体源出射势即 \(V\)。同理可改用固定厚度。这一步没有用隐藏腔体的场，也没把未知 \(q_O\) 当成全壁受控的源。

### 2.2　哪些壁面可以使用

若 \(J\) 是第 1 节的半射线集合，每个投影内点所对应的上端点都由 \(\bar O\) 的紧性取到，且是物理壁点。任何支撑法向也支撑 \(O\)，所以等于该点的物理外法向。该法向竖直分量严格正，因为水平支撑不可能发生在投影内部。隐函数定理给出的光滑物理图和连续的凹顶图局部相同。更一般地，若 \(x\in\partial J\) 有支撑法向 \(n\) 且 \(n\cdot d<0\)，由 \(x=y+t d,\ y\in\bar O,\ t\ge0\) 知 \(t=0\)。因此整个严格迎波支撑片均是真壁。**没有在 \(J\) 的人工竖侧面上使用零迹。**

以下可对任意凸盖 \(J\) 的实际物理壁片使用。设固定有边距的上图为 \(Y(u)=(u,h(u))\)。在图上方用平滑截断乘竖直向量测试无散度应力
\[
   S_{il}=2\Re(\partial_i U_O\,\overline{\partial_l U_O})
                 -\delta_{il}(|\nabla U_O|^2-k^2|U_O|^2).
\]
流体外法向通量是负的截断乘法向竖直分量乘 \(|q_O|^2\)，故若斜率有界，(2) 给内盘 \(\|q_O/k\|_2\le C\)。

### 2.3　可变短程尺度

设实相位 \(\psi\) 在固定邻域内光滑且各固定阶导数一致有界，\(|\nabla\psi|=1,\ \nabla\psi\cdot\nu_O\ge c>0\)。图斜率相对横截余量足够小。振幅 \(a\) 水平支撑留边距，\(|a|\le C,\ |D^l a|\le C_l s^{1-l}\ (l\ge1)\)。把真图用尺度 \(s\) 光滑偶概率核卷积为 \(h_s\)，并记
\[
 B(u)=s+|h_s-h|/s+|Dh_s-Dh|
       +s\fint_{|u'-u|<Cs}|D^2h(u')|\,du' .
\]
由凹性 \(|D^2h|\le-\Delta h\)，在盘上积分和应用偶核积分 Taylor 余项，得到
\[
 \int B\le Cs,\qquad B(u)\le C(s+\operatorname{osc}_{B_{Cs}(u)}Dh).
\]
第二式的平均项先在小盘边界通量中减去常梯度。由 [第 49 轮的短程反射构造](round-forty-nine-rigidity.md#2任意凸体顶面的短程试验) 可得
\[
 \begin{split}
 \int q_O a e^{-ik\psi}\,dS
  &=ik\int a(d-\nabla\psi)\cdot\nu_O\,e^{ik(d\cdot X-\psi)}\,dS+\mathcal E,\\
 \mathcal E&=\int e^{-ik\psi}[(ik(d\cdot\nu_O)p-q_O)e_0-kp e_1]\,dS
                  +O(k^{-4}),\\
 |e_0|+|e_1|&\le C L B(u).
 \end{split}                                                      \tag{3}
\]
若 \(Y(u)\) 的整个 \(Cs\) 邻域内振幅的各项界都可乘 \(W_0(u)\in[0,1]\)，则最后一式右侧也乘此权。这里 \(C\) 固定充分大。

核查改动如下。缩放 \(X=X_*+sZ\)，\(X_*\) 在光滑化的图上，这张图与切面的各固定阶差为 \(O_l(B)\)。相位 \(P=(\psi(X)-\psi(X_*))/s\) 的非线性部分是 \(O_l(s)\)。自光滑图 \(Y_s\) 以法向 \(N\) 发射
\[
 R_s=-\nabla P+2(N\cdot\nabla P)N,\quad
 Z=Y_s(v)+tR_s(v),\quad \Phi=-P(Y_s(v))+t.
\]
小斜率和横截给固定短管内一致逆界，且 \(\nabla_Z\Phi=R_s\)。真图的缩放时间和标签偏移为 \(O(B)\)。仅从真图上方积分，负端不需任何实体厚度。试验 \(e^{-ik\psi(X_*)}e^{iL\Phi}\sum_{l=0}^N L^{-l}b_l\) 用
\[
 (2\partial_t+\Delta_Z\Phi)b_l=i\Delta_Z b_{l-1},\qquad
 b_{-1}=0,\quad b_0(0)=a,\quad b_l(0)=0\ (l>0).
\]
逐线积分使 \(b_0\) 的正阶导数和所有高阶振幅为 \(O_l(B)\)，权重只需控制局部发射邻域。截断之外残差 \(O_N(s^{-2} L^{-N})\)。正端截断带比对应的真支撑面高至少 \(c_2 s\)。在第 2.1 节取 \(\gamma<c_2/2\)，支撑面仍隔开所有源，故试验相位与核相位的梯度和有正下界。在尺度 \(s\) 的光滑分片上，每次分部积分得 \(L^{-1}=k^{-\delta}\)，增大固定阶数吸收多项式损失。真壁缩放相位偏差 \(O(B)\) 给指数差至多 \(C L B\)，振幅归一法导至多 \(CB/L\)。先用总场再用入射作双线性 Green 配对，即得 (3)。

若 \(\psi=\omega\cdot X\) 且振幅空间和角度混合导数有固定界，四阶以内角误差至多 \(C L^4 B\)。因在光滑化点逆坐标的发射标签和零时间对所有角度相同，真点偏移只有 \(O(B)\)，可在提出振荡后求导。对 (3) 误差与主项的角度内积，先积分主项侧变量 \(u'\)，核 \((1+k|u-u'|)^{-4}\) 给 \(k^{-2}\) 增益。误差侧用 \(\|B\|_2\le C\sqrt{s}\) 和压强界，得到 \(O(L^4\sqrt{s})+o(1)=o(1)\)。

### 2.4　直达相交叉项

若 \(J\) 沿 \(-d\) 的上方高度有一致上界，则对竖轴 \(-d\) 的真顶片、水平紧支的光滑试验 \(b\)，
\[
           \int b\,Q\,\bar p\,dS=\int b\,du+O(k^{-1}),
              \qquad Q=q_O/(-2ik).
 \tag{4}
\]
用 \(b\bar p\) 在高于所有固定厚度源的带内截断。总相位 \(-d\cdot X+|X-Z'|\) 竖导数至少一，反复分部积分使高处项快速小。余项只有 \(\Delta_{\rm hor} b\,\bar p\)，与散射场配对有界。Green 公式给入射壁 Wronskian，除以 \(-2ik\) 并用 \((-d\cdot\nu_O)dS=du\) 即得。

## 3　哪些几何条件能自动给出场界

本节恢复 \(D\) 凸、\(J=\bar O+[0,\infty)d\) 凸和同一束等数据。下列三种条件各自推出 (2)。

* (a) \(P_d\bar D\subset P_d\bar O\)。
* (b) \(D\cap\operatorname{int}J\ne\varnothing\)，且 \(D\cap\partial J\subset\partial O\)。
* (c) \(\bar O\subset D\)。在 \(\overline{D\setminus\bar O}\) 有实 \(C^3\) 向量场 \(V\)，对于固定 \(a>0,\ M<\infty\) 满足
\[
 \operatorname{sym} DV\ge aI,\quad V\cdot\nu_O\ge0\ \text{于 }\partial O,
 \quad\sup_{\partial D}|V|\le M,\quad
 \sup_{D\setminus\bar O}|\Delta\operatorname{div} V|\le M .
 \tag{5}
\]

前两种的常数仅依赖固定球和 \(D\)，后一种还依赖 \(a,M\)。由[固定凸体能量估计](../../experiments/danus/signed-runs/round6-star/61a3dbb0edd2975b.md)，\(U_D\) 在固定球内外域的相应能量有界，以固定内球球心做乘子得到 \(\|q_D\|_2\le C_D k\)。同第 2.1 节，对同时在 \(\bar D,J\) 外的点能沿直线逃逸，故该处 \(U_O=U_D\)。只需处理 \(D\setminus J\)。

### 3.1　真实顶片和任意接触

两闭实体必有公共点 \(z\)。否则先在 \(O\) 的连通外域内连路，若穿过 \(D\)，可在比 \(D\) 略大的光滑平行曲面上绕开，因而公共外域连通。相等的出射场便能拼成全空间出射解，恒零与入射场在壁上不消失矛盾。

条件 (a) 下落在 \(D\) 内的 \(\partial J\) 点都投影到 \(P_d\bar O\) 内部，故均是真壁点。条件 (b) 直接假定这些是真壁点。两种情况下该处 \(\partial J\) 都光滑。因为支撑法向唯一并等于 \(\nu_O\)，沿此法向做图时投影点在内部，连续凸体边界图局部落在光滑真壁上，故两者相同。

先设 \(D\cap\operatorname{int}J\ne\varnothing\)，取 \(D\) 向内平移距离 \(t\) 的平行域 \(D_t\)。沿趋于零的 Sard 正则值使 \(\partial D_t,\partial J\) 横截。在 \(D_t\setminus J\) 对 \(U=U_O,\ Y=X-z\) 用
\[
 \operatorname{div}\!\left[2\Re(\overline{Y\cdot\nabla U+U}\,\nabla U)
 +(k^2|U|^2-|\nabla U|^2)Y\right]=|\nabla U|^2+k^2|U|^2 .
 \tag{6}
\]
真壁通量为 \(-Y\cdot\nu_O|q_O|^2\le0\)，因 \(z\in J\)。\(\partial D_t\) 项用从 \(\partial D\) 作法向内移的参数。对于每一次固定实验，闭外域紧集上的场和一阶导数有界，故可取积分上极限，无需先有关于 \(k,O\) 的界。

若 \(x\in\partial D\cap\operatorname{int}J\)，移入后该点最终无贡献。若 \(x\notin J\)，按公共外域延拓取到 \(D\) 的完整 Cauchy 数据。若 \(x\in\partial D\cap\partial J\)，任取 \(J\) 的支撑法向与 \(D\) 的法向，它们不可能相反，否则两者内部不交。故沿两单位法向之和可从共同外侧逼近，得到同一 Cauchy 数据。由此上极限的积分至多 \(C_D\int|q_D|^2\)。用 (6) 耗尽 \(D\setminus J\) 即得所需界。此处没假设实际交集有光滑边缘。

条件 (a) 还需考虑 \(D\cap\operatorname{int}J=\varnothing\)。这时 \(D\) 完全避开 \(J\)，有过 \(z\) 的分离平面，令单位法向 \(n\) 从 \(J\) 指向 \(D\)。有 \(n\cdot d\le0\)，若取等就横向分开两个投影，与 (a) 及 \(D\) 非空相矛盾。因此 \(n\cdot d<0\)，所有公共点都是 \(\bar O\) 上的真实支撑点。此处 \(U=0\)，梯度平行于 \(n\)，\(Y\cdot n=0\)，在 \(D\) 上应用 (6) 的接触通量为零。其余部分使用 \(D\) 的 Cauchy 数据即可。

### 3.2　严格内嵌时的整夹层乘子

条件 (c) 下，整个 \(D\setminus\bar O\) 内 \(U_O\) 在两面均为零迹，外壁法导正是 \(q_D\)。因此 \(\int|\nabla U_O|^2=k^2\int|U_O|^2\)。第 2.2 节的应力满足
\[
 M\int_{\partial D}|q_D|^2dS
 \ \ge\ \int_{D\setminus\bar O} S:DV
 \ \ge\ 2a\int|\nabla U_O|^2-\frac{M}{2}\int|U_O|^2 .
 \tag{7}
\]
左侧用内壁通量非正，右侧用 \(\Delta|U_O|^2=2(|\nabla U_O|^2-k^2|U_O|^2)\)，将拉普拉斯分部两次移到 \(\operatorname{div}V\)。两壁上 \(|U_O|^2\) 及其法导都为零。(7) 在高频给整个夹层的场界，这一步本身甚至不要求 \(J\) 凸。

若 \(O\) 弱星形，取 \(V=X-z,\ z\in\bar O\)，则 \(a=1,\Delta\operatorname{div}V=0,\ M=\operatorname{diam}D\) 可用。完全没有对 \((X-z)\cdot\nu_O\) 作除法，故允许此量在壁上为零。将 (7) 用于排除时仍要求 \(J\) 凸。

## 4　能量允许增长时的迎波面恢复

反设有满足 (1) 的反例列，\(k\to\infty,\ d\to d_0\)。[横向支撑估计](../../experiments/danus/signed-runs/round6-star/61a3dbb0edd2975b.md)和[第 45 轮迎波支撑退距](../../experiments/danus/signed-runs/round45-rigidity/0f22026231117439.md)允许比较体非凸。取 \(J\) 不改变 \(d\cdot n\le0\) 时的支撑高度 \(h_O(n)\)。故
\[
 |P_d X|\le M,\quad -d\cdot X\le M\quad(X\in J),\qquad
 h_D(n)-h_J(n)>b_k=(\log k/k)^{2/3}\quad(-d\cdot n\ge\eta)
 \tag{8}
\]
对每个固定 \(\eta>0\) 最终成立。调用第 1 节传播输入的地方都在固定 \(D\) 上，包括 [e280888e00bc0b10 的固定壁反射展开](../../experiments/danus/signed-runs/round44-rigidity/e280888e00bc0b10.md)。

### 4.1　对短程试验的更改

由第 3 节开头的公共外域等式，(1) 使 \(U_O\) 在任意固定球的 \(J\) 外部有 \(O(k^\beta)\) 的 \(L^2\) 界。在真图上方，方程乘截断平方和 \(\bar U_O\)，因真壁零迹得到内盘 \(\|\nabla U_O/k\|_2\le Ck^\beta\)，故局部压强 \(\|q_O/k\|_2\le C k^\beta\)。在第 2.1 节体源需要截断之处，支撑离 \(J\) 至少常数倍 \(s\)，同样用较大一圈截断，得 \(\|\nabla U_O\|_2\le C(k+s^{-1}) k^\beta\)。体源总变差仍为多项式，不在人工侧面分部。

于是 (3) 的逐点误差不变，角度内积误差变成 \(O(k^\beta L^4\sqrt s)+o(1)\)。取 \(4\delta+\beta<(1-\delta)/2\) 即得 \(o(1)\)。(4) 的输出误差改为 \(O(k^{-1+\beta})\)。

### 4.2　有向直线分布的比较

沿用[第 49 轮有向直线的证明](round-forty-nine-front.md#3用有向直线作读数)，不能把其中要求整个比较体凸的结论直接用于 \(O\)。以下列出证明如何转移到 \(J\)。

由 \(J\cap\bar D\ne\varnothing\) 和距离函数的局部一致紧性，取子列得到 \(J\) 的局部闭凸极限 \(K\)，由 (8) 及横向支撑估计有 \(\overline{P_{d_0}K}\subset P_{d_0}\bar D\)。不预设 \(K\) 有内部或有界。取支于一小组横截直线的光滑试验 \(F(\omega,P_\omega X)\)，在一个真实小斜率图上测量
\[
 I_E(\omega)=\int_{\rm patch} q_E(X) F(\omega,P_\omega X)e^{-ik\omega\cdot X}\,dS_X .
\]
凸支撑使前向的管在 \(J\) 或 \(\bar D\) 外。纵向截止把 \(I_E\) 转为远截面项，未吸收的 \(\Delta_X F\) 项在角度 \(L^2\) 中至多 \(O(k^{-1+\beta})\)。这是因为按图的竖轴分层，平方范数的核由 \(C(1+k|u-u'|)^{-4}\) 控制，平面算子范数至多 \(C/k\)。靠壁部分只需与角度无关的图上方示性函数。

在固定 \(D\) 上有
\[
 \lim \|I_D\|_2^2
 =4(2\pi)^2\int_{\rm patch}
 |F(v_X,P_{v_X}X)|^2\,|d_0\cdot\nu_D|\,dS_X,\quad
 v_X=d_0-2(d_0\cdot\nu_D)\nu_D .
 \tag{9}
\]
在 \(K\) 上相应公式作为 \(I_O\) 的平方范数下极限之下界。具体地，\(D\) 用固定法导展开，\(O\) 用 (3)，因误差与主项内积趋零，误差平方可舍弃。主项平方中令 \(u'=u+\xi/k\)，先作角积分，核至多 \(C(1+|\xi|)^{-4}\)，图增量用可微点附近割线夹逼，再以 \(DY(u)^T(\omega-d_0)\) 为变量作 Fourier 反演。唯一横截根为反射方向，Jacobian 是图面积因子乘 \(|\omega\cdot\nu|\)。

若投影有缺口，取 \(n_0\perp d_0\) 使 \(h_K(n_0)<h_D(n_0)\)。以 \(n=\sqrt{1-\epsilon^2}n_0-\epsilon d_0\) 取固定小 \(\epsilon>0\)，选 \(D\) 的 \(n\) 支撑点 \(x\)。直线 \(x+t(d_0+2\epsilon n)\) 在充分负的 \(t\) 处由高度界避开 \(K\)，其余由横向缺口避开。因此固定长段周围的小管最终在 \(J\) 外，两端截面可选在 \(\bar D\) 外。双端试验没有壁项，负端用 \(D\) 的入射项及固定层势非驻相，故正端读数趋零，与 (9) 矛盾。于是两者投影闭包相等。

在公共投影开集 \(Q_*\) 内，用有限个逼近 \(K\) 的点的凸组合给出局部顶面高度下界，与 (8) 一起得到凹顶面局部一致收敛。可微点用双侧割线使附近全部支撑法向逼近极限法向，于是小盘上法向严格迎波，是真实 \(O\) 图，可在该法向标架取得 (9) 要求的小斜率。这就验证了下极限所需条件。若可微点 \(X\) 的反射线在 \(D\) 上没有同法向发射点，则在该线的远前向截面，\(D\) 的直达、反射两相位均与该方向分离。非驻相与 (9) 的正下界矛盾。

将 \(Q_*\) 的平面面积按 \((v_X,P_{v_X} X)\) 推前。因两侧前向截面相同，(9) 给 \(K\) 的推前测度局部受 \(D\) 支配。此处一条线 \((\omega,b)\) 的发射位置只能是
\[
 b+\omega\frac{h_E(n)-n\cdot b}{-d_0\cdot n},\qquad
 n=\frac{\omega-d_0}{|\omega-d_0|}.
\]
在严格迎波方向上 (8) 保证支撑高度连续，故小线邻域可局限于相应小壁片。用可数覆盖和两侧总质量 \(|Q_*|\) 相等得到两测度相等。

由方向边缘分布得到顶图的梯度同分布。取两顶图的相反数 \(f,f_0\)，其中 \(f_0\) 对应 \(D\)。沿水平弦的凸性及 \(f_0\) 有界给 \(\nabla f_0\in L^1\)，故 \(\nabla f\in L^1\)。由 \(f\) 有下界和切平面不等式知 \(f\) 可积。共轭 \(f^*\) 至多线性增长，
\[
 \int u\cdot\nabla f_0\le\int(f+f^*(\nabla f_0))
   =\int(f+f^*(\nabla f))=\int u\cdot\nabla f.
\]
互换得等号，故几乎处处梯度相等。若两高度差常数为 \(C_*\)，再对相等测度积分 \(b\cdot P_\omega(-d_0)\)，便有 \(C_*\int_{Q_*}|P_{v_X}d_0|^2 du=0\)，正积分来自任一严格迎波且非中心法向的小片。因此高度完全一致。双侧割线把凹顶面收敛提升为紧内集上的 \(C^1\) 收敛，收敛的移动坐标架中亦然。

## 5　中心压力和小幂次阈值

由[第 11 轮](round-eleven-reach.md)的迎波解析性，假设的序列使 \(D\) 的每个严格迎波支撑点唯一。否则支撑平面内的最长闭弦端点仍为严格迎波解析点，零高度沿直线延拓越过端点，矛盾。以 \(-d\) 为竖轴，\(D\) 相应支撑点为原点。在固定小缓冲盘上记 \(D,O\) 的真顶图为 \(g,h\)，令
\[
 H=g-h,\qquad G=-g,\quad c=(1+|\nabla g|^2)^{-1/2},
 \quad m=c(-\nabla g,1).
\]
据 (8) 用 \(D\) 的实际法向比较支撑高度，再用第 4 节的收敛，有
\[
 H\ge b_k,\qquad H=o(1)\text{ 于 }C^1 .
\]
在间隙 \(h<z<g\) 中 \(U=U_O\) 上下均零迹，上壁法导 \(q_D/(-2ik)=cp+O(k^{-1})\)，因上壁严格在 \(J\) 外且可从公共外域抵达。

### 5.1　厚度权

选取
\[
 1/3<\alpha<4/11,\qquad \beta<\alpha/2-1/6 .
\]
取固定小 \(r>0\)，使 \(\{G\le4r\}\) 留在内盘。取 \(\phi=\chi(G)\)，\(\chi\) 非增，在 \(r\) 以内为一、从 \(2r\) 开始为零，各正幂均光滑。设
\[
 \zeta=k^{-1/2},\qquad W=\frac{|\nabla G|^2}{\sqrt{G+\zeta}},
 \qquad A=\int W\phi^{1.01}H\,du .
\]
因 \(G/C\le|\nabla G|\le C\sqrt G\)，在固定一小片上 \(G\) 离开零、低于 \(r\)，故 \(c_1 b_k\le A=o(1)\)。[第 49 轮厚度估计](round-forty-nine-flat.md#2曲率退化时如何控制间隙)可取为
\[
 \sup\phi^{.42}H\le C A^\alpha,\qquad
 \sup\phi^{.23}|\nabla H|\le C A^{\alpha/2}.                        \tag{10}
\]
为核对指数，取 \(b=H(u)>0\)。由 \(\nabla^2H\ge-CI\)，在顺梯度的半径 \(c_2\sqrt b\,\phi(u)^{.01}\) 半盘上 \(H\ge b/2\)，且 \(\phi\ge c_3\phi(u)\)。若 \(G(u)\ge r/2\)，得 \(A\ge c_3 b^2\phi(u)^{1.03}\)。其余情形只需考察 \(b\ge\zeta\)。若 \(G(u)\ge\sqrt b\)，半盘内 \(G\ge G(u)/2\)，得 \(A\ge c_3 b^{11/4}\)。若 \(G(u)<\sqrt b\)，沿全部使 \(h\) 初始方向导数非正的射线，至 \(G\) 首次达到 \(G(u)+b/2\)。利用 \(h\) 凹，此段 \(H\ge b/2\)。在距离 \(c_4 b\) 之后的 \(G\) 总变差至少 \(b/4\)，径向加权 Cauchy 不等式给
\[
 \int|\nabla G|^2 t\,dt\ \ge\ c_5 b^2/\log(C/b).
\]
因 \(\sqrt{G+\zeta}\le Cb^{1/4}\)，至少半圆方向积分给 \(A\ge c_6 b^{11/4}/\log(C/b)\)，足以取任意 \(\alpha<4/11\)。顺 \(\nabla H\) 走 \(c_7\phi^{.01}|\nabla H|\)，用半凸性和第一界得第二界。

### 5.2　两个夹层乘子

[第 49 轮的竖直比较](../../experiments/danus/signed-runs/round49-pressure/5b6309196dc8491c.md)现在给
\[
 \int_{O_{\rm top}}\phi^{.8}|Q-cp|^2\,dS
 \ \le\ C k^{2\beta} A^\alpha .                                   \tag{11}
\]
具体而言，对第 2.2 节应力配 \(V=\phi^{.7}(z-g)m\)，除以 \(k^2\)。应力中的对角标量项用两侧零迹和一次分部为 \(O(k^{-1+2\beta})\)。上壁通量为零，下壁和低阶项由本地压强与体能量乘 \(\sup\phi^{.6}H\) 控制，得
\[
 \int_{\rm gap}\phi^{.7}|m\cdot\nabla U/k|^2
       \le C k^{2\beta} A^\alpha .
\]
再配 \(V=\phi^{.8}e_z\)。二次项为
\[
 -2(\chi^{.8})'(G)\Re[(\nabla g\cdot\nabla_u U)\overline{U_z}]/k^2.
\]
系数在零与 \(C\phi^{.7}\) 之间。把 \(U_z=\nabla g\cdot\nabla_u U+(m\cdot\nabla U)/c\) 代入配方，可得积分下界 \(-C k^{2\beta}A^\alpha\)。竖直通量以水平面积计，因而
\[
 \int\phi^{.8}|Q|^2\,du\le\int\phi^{.8}c^2\,du+C k^{2\beta}A^\alpha.
\]
取 \(b=\phi^{.8}c^2\) 用第 4.1 节的交叉项。将 \(c^2dS_O\) 换为 \(c\,du\) 的差由光滑系数乘 \(\nabla H\) 和 \(O(|\nabla H|^2)\) 组成。对 \(Q=cp+(Q-cp)\) 的前项可把线性项分部，后项用 Young 不等式和 (10)，付任意小系数乘所求平方加 \(O(A^\alpha)\)。展开平方并吸收小项得 (11)。

## 6　严查最后一项的幂次

在 \(D\) 顶图的反射管取
\[
 Y=(y,g(y)),\quad v=d+2cm,\quad X=Y+tv,\quad \psi=d\cdot Y+t,\quad
 A_0=\det(I+t L_y)^{-1/2},\quad L_y(P_v l)=D_l v
\]
其中 \(l\) 为壁切向。坐标保留绝对相位。令
\[
 a=A_0\phi(y)(C_0-\sqrt{G(y)+\zeta}),\qquad F=a(v-d)
\]
且 \(C_0\) 充分大。反射管中 \(\nabla\psi=v,\ 2v\cdot\nabla a+a\operatorname{div} v=0\)，\(l\ge1\) 时 \(|D^l a|\le C_l k^{(l-1)/4}\)。间隙中 \(t\le0,\ |t|\le C(g(u)-z)\)，且 \(u=y+2tc^2\nabla G(y)\)。Taylor 公式给 \(G(u)\le G(y)\)、两点的 \(W\) 可比、\(\phi(y)\le\phi(u)\)。

选固定充分小的 \(\delta>0\)，使
\[
          \beta+\tfrac32\delta<\alpha/2-1/6,\qquad
          4\delta+\beta<(1-\delta)/2 .
\]
由 (10) 和 \(\phi^{.23}\) 的 Lipschitz 界，
\(\sup\phi^{.23}B\le C(A^{\alpha/2}+s)\)。振幅导数界在 \(Y_O(u)\) 的 \(Cs\) 邻域内还能乘 \(C(\phi(u)^{.99}+s^4)\)。这是因为 \(\phi\) 的任意固定阶导数为 \(O_l(\phi^{.99})\)，且反射标签变化 \(O(s)\)，可用 \(\phi^{.99/4}\) 的 Lipschitz 界。将 (3) 的加权误差除以 \(k\)，代入 (11) 得
\[
 \begin{aligned}
 |\mathcal E|/k
 &\le C\left(k^{-5}+Ls+k^\beta Ls^4+
 k^\beta L A^{\alpha/2}\left(\int\phi^{1.18}B^2du\right)^{1/2}\right)\\
 &\le C\big(k^{-5}+Ls+k^\beta Ls^4+
 k^\beta L\sqrt s\, A^{3\alpha/4}\big)=o(A).
 \end{aligned}                                                     \tag{12}
\]
最后一项与 \(A\) 之比的 \(k\) 指数至多
\[
 \beta-\tfrac12+\tfrac32\delta+\tfrac23(1-3\alpha/4)
       =\beta+\tfrac32\delta+\tfrac16-\alpha/2<0.
\]
这解释了 \(\beta<2/11-1/6=1/66\) 的来历。固定壁的相应归一误差为 \(O(k^{-1})\)。

在两边用同一 \(a e^{-ik\psi}\) 于固定小正 \(t\) 带截断，因两顶面 \(C^1\) 接近，射线离开各自支撑面后直接逃逸，带内是公共外域。剩余体残差 \(\Delta a\) 配对至多 \(O(k^{1/4+\beta})=o(kA)\)。在 \(D\) 上相位差为零，在 \(O\) 上 \(F\cdot\nu_O\ge0\)。三角不等式与 (12) 因而给
\[
       \int_{D_{\rm top}}F\cdot\nu_D\,dS-
       \int_{O_{\rm top}}F\cdot\nu_O\,dS\le o(A).                   \tag{13}
\]

最后沿用[第 49 轮通量计算](round-forty-nine-flat.md#5通量矛盾)。有 \(\operatorname{div}(A_0(v-d))=-(v+d)\cdot\nabla A_0=O(|t||\nabla G(y)|)\)，因为 \(v+d\) 在起点切向而 \(A_0=1\)。反射坐标微分给 \(D_X y[d]=2c^2\nabla G+O(|t||\nabla G|)\)，故
\[
 \operatorname{div}F\ge\phi(y)(c_8W(y)-C|t||\nabla G(y)|).
\]
在 \(G(u)\ge r/2\) 时负项可逐点吸收，其余负项总量至多
\[
 C\int_{G<r/2}|\nabla G|H^2\,du
 \le C\sqrt A\,(\sup_{G<r/2}H)^{3/2}
 \le C A^{1/2+3\alpha/2}=o(A).
\]
每列只取 \(0\le g(u)-z\le c_9\phi(u)^{.01}H(u)\) 的上段，\(\phi^{.01}\) 的 Lipschitz 界保证 \(\phi(y)\ge c_{10}\phi(u)\)。这些段的正项至少给 \(c_{11} A\)，侧边由 \(\phi(y)\le\phi(u)\) 无通量。散度定理与 (13) 矛盾，得证。

## 7　两个未另送审的推论

### 7.1　严格内嵌时有不具星心的光滑例子

取 \(d=-e_z\) 和
\[
 O_*=\{F=x^2+y^2+(z+5x^2)^2<1\}.
\]
这是单位球的多项式微分同胚像，竖直投影是圆盘，顶图 \(-5x^2+\sqrt{1-x^2-y^2}\) 凹，故 \(J\) 凸。取 \(V=(x,y,2z)\)，有 \(V\cdot\nabla F=2(x^2+y^2)+4(z+5x^2)^2>0\) 于壁上。另一方面，若 \(Z\in\bar O_*\) 是弱星心，则 \(Z_z\le1\)。在两点 \((\pm1/\sqrt2,0,-5/2-1/\sqrt2)\) 处，量 \((X-Z)\cdot\nabla F(X)/2\) 的均值为
\[
 1-\frac{5}{2\sqrt2}+\frac{Z_z}{\sqrt2}\le1-\frac3{2\sqrt2}<0.
\]
故不可能有弱星心，特别是 \(O_*\) 非凸。将其缩放和平移至 \(D\) 内，让 \(V\) 以平移后的原点为中心，即满足 (5)，可取 \(a=1,\ M=2\operatorname{diam}D\)。这一类真实比较体展示了第 3 节 (c) 超过弱星形的适用范围。

### 7.2　弱星心在 \(\bar D\) 内时也允许横交

若 \(O\) 有满足 \((X-z)\cdot\nu_O\ge0\) 的 \(z\in\bar O\cap\bar D\)，则闭体 \(\bar O\) 关于 \(z\) 星形。确实，流 \(\dot X=z-X\) 在边界指向内侧或相切。在光滑有向距离管内，距离正部的导数几乎处处至多为其自身乘一个常数，由 Gronwall 不等式知流不会离开闭体。这里无需距离管宽度对不同 \(O\) 一致。

于是 \(\bar D\cup\bar O\) 也关于 \(z\) 星形，公共外域连通。在包住 \(D\) 的任一大球外的流体中 \(U_O=U_D\)。用 (6) 在更大的球内的整个 \(O\) 外域积分，物理壁通量均非正，球面流体部分的绝对通量用 \(U_D\) 代入。将半径在固定长度一的区间上平均，由固定体能量界可选正则半径使该通量 \(O(k^2)\)，常数只依赖 \(D\) 和固定半径区间。这给 (2)。所以在 \(J\) 凸时，即使两体相交而不嵌套，存在这样的共同星心也不可能在高频不同同测。

## 8　核验与缺口

| 内容 | Danus 事实 | 独立审稿 | 回执 |
|---|---|---|---|
| 凸盖外体源与短程试验 | [a1fd31e40a7718f5](../../experiments/danus/signed-runs/round50-rigid-source/a1fd31e40a7718f5.md) | [93747c9062fbd52b](../../experiments/danus/signed-runs/round50-rigid-source/verification.json) | [记录](../../experiments/danus/signed-runs/round50-rigid-source/receipt.json) |
| 由几何获得场界 | [5ef60a10c77d86b8](../../experiments/danus/signed-runs/round50-rigid-energy/5ef60a10c77d86b8.md) | [799ead9462171583](../../experiments/danus/signed-runs/round50-rigid-energy/verification.json) | [记录](../../experiments/danus/signed-runs/round50-rigid-energy/receipt.json) |
| 外部小幂次排除 | [8621f25baad2bc58](../../experiments/danus/signed-runs/round50-rigid/8621f25baad2bc58.md) | [80c405a0bac58e89](../../experiments/danus/signed-runs/round50-rigid/verification.json) | [记录](../../experiments/danus/signed-runs/round50-rigid/receipt.json) |

第三项首次[文字审稿](../../experiments/danus/signed-runs/round50-rigid/gateway-error/verification.json)判为 correct，随后[网关 HTTP 500](../../experiments/danus/signed-runs/round50-rigid/gateway-error/receipt.json)，当次未入图。未改原稿重试得到表中事实。三项均为独立 AI 数学文本审稿，未做 Lean 内核验证。第 7 节为本稿的纸面推论。

这里只处理固定参考体的高频问题，保留第 1 节的传播输入。未涵盖迎波半射线集合非凸、凸盖外局部场沿反例列增长过快或固定有限频率的一般情况。第 2 节可单独用于非凸固定参考体，其余部分使用了参考体凸性。
