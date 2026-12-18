# 第 376 轮　半空间内的截面共振、净通量和带相位的隐藏法导下界

[第 373 轮逐线插值](slice-373.md) · [第 371 轮半空间公式](weyl-371.md) · [真实隐藏层](cross-164.md) · [支撑间距](support-168.md)

## 1　固定对与两种截面

取原题任意假想不同同测对。\(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\)，\(T\) 为两件隐藏壁片 \(T_i\) 的并的闭包，记
\[
 d\mu=\sum_i q_i\,dS|_{T_i},\qquad \nu=\sum_i\int_{T_i}|q_i|\,dS .
\]
\(q_i\) 是各自真实总场的外法导。取固定实单位向量 \(e\)，令 \(b=h_H(e),\ h=h_T(e)\)。由第 168 轮，\(b>h\)。在半空间 \(e\cdot x>h\) 用
\[
 U=p+w,\qquad p=e^{ikd\cdot x},\qquad w=-\Phi_k*\mu,\qquad
             \Phi_k(x)=e^{ik|x|}/(4\pi|x|).
\]
这是无源解析解，在 \(G\) 中与真实总场一致，在该半空间内的 \(\partial G\) 上为零。以下只使用这一个延拓，未把公共口袋里的真实场等同起来。

在 \(x=Re+X,\ X\in e^\perp,\ h<R<b\) 写
\[
 C_R=\{X:Re+X\in\operatorname{int}H\},\qquad
 \Omega_R=\operatorname{int}H\cap\{e\cdot x>R\}.
\]
先取非空光滑截面，要求截平面与 \(\partial G\) 横截。靠近 \(b\) 时总有这样的整个区间，见 §4。令 \(a=k\,d\cdot e\)，下标 \(R\) 表示在该平面取值。定义
\[
 P_R=a^2p_R,\qquad F_R=(\Delta_X+k^2)w_R,\qquad
 Q_R=-ia(\partial_e w)_R .
\]
\(P_R\) 在涉及范数和配对时只取截面内的限制。内积第一槽共轭线性。以下有两种约束。

* 在 \(k^2\) 是 \(C_R\) 的 Dirichlet 特征值时，令 \(\Pi_R\) 为对应全部特征空间的正交投影。有精确复向量式
\[
                       \Pi_R(P_R+F_R)=0 .                            \tag{1}
\]
* 在 \(\lambda_1(C_R)>k^2\) 时，记 \(D_R=-\Delta_{C_R}^{D}-k^2\)，\(\|f\|_*^2=\langle f,D_R^{-1}f\rangle\)。有同一截面上的等式
\[
                \|2P_R+F_R+Q_R\|_*=\|F_R-Q_R\|_* .                    \tag{2}
\]
每个固定正频率都可用第二式，取 \(a\ne0\) 才含入射约束。固定几何与入射方向，若在充分高频有真匹配，取 \(e=-d\) 可用第一式，且其中入射投影必非零。

证明只用截面零边值与帽内方程。因 \(U_R\in H^1_0(C_R)\)，有
\[
             (\Delta_X+k^2)U_R=P_R+F_R .
\]
用特征函数测试即得 (1)。在第二种情形 \(U_R=-D_R^{-1}(P_R+F_R)\)。对 \(\Omega_R\) 用 Green 公式取虚部，侧壁上 \(U=0\)，平底外法向为 \(-e\)，故
\[
       \Im\int_{C_R}\bar U_R(\partial_e U)_R\,dX=0 .
\]
由 \(-ia(\partial_e U)_R=P_R+Q_R\) 得
\(\Re\langle P_R+F_R,D_R^{-1}(P_R+Q_R)\rangle=0\)，展开两范数平方即 (2)。这一步只需帽为分片光滑 Lipschitz 域，横截棱线没有额外通量。

## 2　从实远幅起步，保留截面相消

令 \(A\) 为给定同一束的共同远幅，采用平面上的酉 Fourier 变换
\[
 \widehat f(\eta)=(2\pi)^{-1}\int e^{-i\eta\cdot X}f(X)\,dX,\qquad
 \lambda=(k^2-|\eta|^2)^{1/2},\qquad \omega=(\eta+\lambda e)/k ,
\]
根取非负实数或正虚数。第 371 轮 §3 的 Weyl 公式给
\[
 \widehat w_R=i\lambda^{-1}e^{i\lambda R}A(\omega),\quad
 \widehat F_R=i\lambda e^{i\lambda R}A(\omega),\quad
 \widehat Q_R=ia e^{i\lambda R}A(\omega).                             \tag{3}
\]
首式可按分布理解。后两式在平面上都平方可积，法导和 \(\Delta_X+k^2\) 各自去掉了掠射处分母。特别 \(F_R\pm Q_R\) 保留同一份复相位，乘子为 \(i(\lambda\pm a)\)。当 \(e=-d\)，和式在正向 \(\omega=e\) 有 \(\lambda-k=0\)。

对 \(S\ge0\)，\(F_{R,S},Q_{R,S}\) 表示在 (3) 保留传播区及 \(0<s\le S\) 的倏逝区，后者用
\[
    \eta=k\sqrt{1+s^2}\theta,\quad \theta\in S^1_e,\quad
    \omega_s=\sqrt{1+s^2}\theta+is e,\quad \lambda=iks .
\]
取 \(S=0\) 时只用实远幅。正 \(S\) 用其唯一复延拓，不声称稳定。记 \(\delta=R-h>0\)。由隐藏层
\[
        A(\omega)=-\frac1{4\pi}\int e^{-ik\omega\cdot y}\,d\mu(y),
        \qquad |A(\omega_s)|\le(\nu/4\pi)e^{khs}.
\]
倏逝区 \(d\eta=k^2s\,ds\,d\theta\)。由 (1) 和 Plancherel 得
\[
 \boxed{\displaystyle
 \|\Pi_R(P_R+F_{R,S})\|_2
   \le \frac{k^2\nu}{4\pi}
      \left(2\pi\int_S^\infty s^3 e^{-2k\delta s}\,ds\right)^{1/2}.}   \tag{4}
\]
特别 \(S=0\) 的右侧是 \(\sqrt3\,\nu/(8\sqrt\pi\,\delta^2)\)。这里先将入射和同一远幅的复投影相加，最后才取模。若左侧可从候选几何与读数给出正下界，则 (4) 给真实隐藏法导的下界。固定 \(S>0\) 时右侧有因子 \(e^{-k\delta S}\)，其余积分因子由将 \(s=S+u\) 代入后逐项积分得到。

第二种截面取
\[
 \mathcal D_{R,S}=
   \left|\|2P_R+F_{R,S}+Q_{R,S}\|_*-\|F_{R,S}-Q_{R,S}\|_*\right|.
\]
则
\[
 \boxed{\displaystyle
 \mathcal D_{R,S}\le
 \frac{k^2\nu}{2\pi\sqrt{\lambda_1(C_R)-k^2}}
 \left(2\pi\int_S^\infty (s^3+(d\cdot e)^2s)e^{-2k\delta s}\,ds
                                                     \right)^{1/2}.}   \tag{5}
\]
确实由 (2) 用两次反三角不等式，再用
\(\|f\|_*\le\|f\|_{L^2(C_R)}/\sqrt{\lambda_1-k^2}\)。
两条尾部的平面二范数相同，因 \(|iks+a|^2=|iks-a|^2=k^2s^2+a^2\)。这一步未将两支乘子各自拆成绝对值之和。

## 3　多个共振截面只用一份尾部

固定 \(e\)，取任意有限组满足 (1) 的截面 \(R_j\)，可重复。每个取一个归一化特征函数 \(\phi_j\)，在其平面上补零。记
\[
 \begin{split}
 R_*&=\min_jR_j,\qquad
 b_j'=\langle\phi_j,P_{R_j}+F_{R_j,S}\rangle_{C_{R_j}},\\
 \psi_j(\eta)&=\mathbf 1_{\{|\eta|>k\sqrt{1+S^2}\}}
       e^{-ks(R_j-R_*)}\widehat\phi_j(\eta),\qquad
 M_{ij}=\langle\psi_i,\psi_j\rangle_{L^2(e^\perp)} .
 \end{split}
\]
指数中的 \(s\) 只在截断外取值。则 \(b'\in\operatorname{ran}M\)，且
\[
    (b')^*M^\dagger b'\le
       \frac{k^4\nu^2}{16\pi^2}\,2\pi
                \int_S^\infty s^3 e^{-2k(R_*-h)s}\,ds .                \tag{6}
\]
\(\dagger\) 仅在非零特征值上取逆。事实上令 \(f\) 为 \(R_*\) 平面上的 \(\widehat F_{R_*}\) 被删去的部分，(3) 给 \(\langle\psi_j,f\rangle=-b_j'\)。投影至全部 \(\psi_j\) 的张成，投影范数平方即左侧，完整范数平方由 (4) 同一计算控制。没有逐个截面重复使用独立法导预算。

## 4　实际支撑帽的正则性及首值过渡

固定对与 \(e\)。若此对存在任一真匹配，以下帽的几何性质就成立。对每个 \(x\in\partial G\) 满足 \(e\cdot x>h\)，它只在一张原壁上。确实两个原壁的公开交点由[第 168 轮 §1 所用的接触约化](support-168.md)只能横交，横交时邻近两侧都有隐藏片，交点属于 \(T\)，与高度矛盾。局部单壁外侧属于 \(G\)，内侧属于 \(H\)。所以 \(\partial G\) 在此处光滑，且是非零实解析函数 \(|U|^2\) 的零集中的光滑超曲面。\(U\) 在半空间内不恒零，因实无穷远入射模一且 \(w\) 衰减。按[光滑零图的解析性](../analytic-boundary.md)，整张这样的开壁局部实解析，即使法导有零点也可用。

在所有高度 \(b\) 的支撑点，外法向都是 \(e\)。由紧性，足够高的壁帽上外法向与 \(e\) 内积有统一正下界。每个支撑点附近可写成 \(e\cdot x=f(X)\) 的实解析图，\(H\) 在图下。图不可能在开集上恒为 \(b\)，否则 \(U\) 在整个 \(R=b\) 平面解析恒零，与实无穷远矛盾。

这里还要排除低于 \(b\) 的临界高度积聚到 \(b\)。在每个支撑点把 \(f\) 复化，取 \(\partial_1 f=\partial_2 f=0\) 的复解析芽。每个过该点的不可约分量上 \(f\) 恒为 \(b\)，因为正则部的微分恒为零并且该点在其闭包中。零维分量直接成立。由解析芽的局部有限分解，缩小邻域后一切临界点都在此同一高度。此处使用的局部解析集事实参见[第 359 轮 §1 的解析集依赖](monic-359.md)。有限覆盖加紧性给 \(h<R_0<b\)，使每个 \(R_0\le R<b\) 均为正则高度，帽如 §1 所需。对这个结论无需极值孤立、曲率严格正或假设截面连通。

这些截面非空，因支撑点下方的一小段纵线在内部。对任一这样的 \(R\)，\(\partial C_R\) 正是横截曲线，且 \(\overline{C_R}=H\cap P_R^{\rm plane}\)，这里 \(P_R^{\rm plane}=Re+e^\perp\)，作平移识别。首 Dirichlet 值 \(\lambda_1(C_R)\) 对 \(R\) 连续。具体在任一固定正则高度附近，正交投影到横平面的边界法向分量不为零。可沿边界取光滑速度场，使高度分量为一且场切于原壁，例如以壁内高度梯度除以其模平方。将其横向分量光滑延到邻域并截断，保留高度分量一。局部流给截面间趋于恒等的 \(C^1\) 微分同胚，由 Rayleigh 商双向比较即得连续性。紧边界外没有新边界突现，因 \(H\) 紧。

当 \(R\uparrow b\)，截面面积趋零。极限支撑集在有限个图中分别落在非恒定实解析函数 \(f-b\) 的零集，二维测度为零，紧性使截面最终落入该集任意邻域。为同时说明首值发散和首模的定量读数，对任意平面开集上的单位二范数 Dirichlet 函数 \(\phi\) 作零延拓，设 \(\|\nabla\phi\|_2^2=\lambda\)。对 \(L>0\) 有
\[
 L^2-\lambda\le
 \frac{\|\phi\|_1^2}{4\pi^2}
          \int_{|\eta|<L}(L^2-|\eta|^2)\,d\eta
     =\frac{L^4}{8\pi}\|\phi\|_1^2 .
\]
取 \(L^2=2\lambda\)，得 \(\lambda\|\phi\|_1^2\ge2\pi\)。在有界截面上不等式严格，否则 \(\widehat\phi\) 在圆盘外为零，与紧支非零矛盾。由 \(\|\phi\|_1^2\le |C_R|\) 即得 \(\lambda_1(C_R)\to\infty\)。

故任一固定 \(k>0\) 在充分高的截面有 (2)、(5)。对固定 \(d\) 取 \(e=-d\)，若同测频率满足 \(k^2>\lambda_1(C_{R_0})\)，由连续性必有 \(R\in(R_0,b)\) 使 \(\lambda_1(C_R)=k^2\)。取一份非负归一首模 \(\phi\)，允许仅支在一个分支上。由于 \(p_R=e^{-ikR}\)，
\[
    \|\Pi_R P_R\|_2\ \ge\ k^2\int_{C_R}\phi\,dX\ >\sqrt{2\pi}\,k .
\]
例如在这个截面，若 (3) 中只保留实远幅所得的
\(\|F_{R,0}\|_{L^2(C_R)}\le c k\)，\(0\le c<\sqrt{2\pi}\)，则
\[
                 \nu>\frac{8\sqrt\pi}{\sqrt3}(R-h)^2
                                     (\sqrt{2\pi}-c)k .                \tag{7}
\]
更准确的条件仍为 (4)，可在传播分量很大时直接检验复投影是否相消。

## 5　边界

首值过渡的阈值依赖固定几何及所选方向，未断言对无几何控制的变动障碍物统一。上述恒等式对有零壁及相同半空间延拓的单件也成立。对真实同测对，附加约束是隐藏层必须同时承担各截面的尾部，且使用的压力是两件实际隐藏法导。若完整读数本身使左侧极小，或实际压力足够大，本文没有排除匹配。以上为项目内纸笔证明，未作全面形式化或外部同行评审。
