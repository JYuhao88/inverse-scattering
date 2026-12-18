# 第 168 轮　任意固定对的隐藏壁支撑差与分片指数代价

[隐藏层的表示](cross-164.md) · [两件联合空间](hidden-164.md) · [第 112 轮共同复根](../audit-20261212/round-112-tilt.md) · [接触约化](../audit-20261212/high2.md)

保留物理坐标和 \(k>0\)。任意固定不同对，同一实方向 \(d\) 的单平面波。若同测，以下结论同时成立。**没有星形、直径上界、曲率上界、局部群或非陷获假设。** 一般高频结论是必要增长率，尚非排除所有高频同测。对单一给定频率，式 (1) 和 §4 可以单独检验。

## 1　哪个位置必须提供多大的法导

用 \(G,H=\mathbb R^3\setminus G,\Gamma=\partial G\)，\(T_i=\partial D_i\cap\operatorname{int}H\)，\(q_i=\partial_{n_i}U_i\)。记 \(T=\overline{T_1\cup T_2}\)，按两壁分别积分，重合隐藏片也如此。公开相切先由旧结论排除，余下只需严格嵌套或公开横交。若 \(T\) 为空则[隐藏层表示](cross-164.md)在 \(G\) 给零散射，不可能。对单位 \(e\perp d\) 定义
\[
 h=\max_T e\cdot y,\quad g=h_H(e)-h,\quad
 D_y=\max_{z\in T}|y-z|,\quad
 u_y=h_H(e)-e\cdot y,\qquad
 \gamma_e(y)=\frac{g}{8\sqrt2}\left(\frac{u_y}{u_y+D_y}\right)^2.
\]
则 \(g>0\) 且
\[
      \boxed{\quad \sum_{i=1}^2\int_{T_i}
             e^{-k\gamma_e(y)}|q_i(y)|\,dS_y\ \ge\ 2\sqrt2\,\pi g .\quad}   \tag{1}
\]
可以同时对任意多个 \(e\) 取非负加权和，使用的是**同一**两件法导。深藏在支撑平面之后的片按其实际深度衰减。不是说每一片都必须单独超过右端。

严格间距的证明如下。任何在 \(H\) 上最大化 \(e\cdot x\) 的点都在 \(\Gamma\) 上。在 \(T\) 上又在 \(\Gamma\) 的点必同时属于两件壁，否则局部单张壁整个都公开。若该点为支撑点，两件各自的外法向必须同时为 \(e\)，与公开横交矛盾。紧性给严格间距。事实上
\[
 g_0:=\min_{|e|=1}(h_H(e)-h_T(e))>0
\]
与入射无关。此处严格的是隐藏壁与整个填充体的支撑差，两件实体本身可以在同一方向等高。

因此，令 \(D=\operatorname{diam}T\)，则
\[
 \sum_i\int_{T_i}|q_i|
      \ \ge\ 2\sqrt2\,\pi g_0\,
          \exp\!\left(k\,\frac{g_0^3}{8\sqrt2(g_0+D)^2}\right).          \tag{2}
\]
第 112 轮若只把 \(K\) 取成一件实体，两个凸包互不包含时只能比较相应支撑方向，甚至可能对给定照射的横向投影看不出差异。这里取两件的**隐藏层**作为唯一源，不需先挑出一件在某横向严格缩进。

## 2　共同复根，保留每个源点的指数

令 \(K=\operatorname{conv}T\)，\(\mu=\sum_i q_i\,dS|_{T_i}\)，\(M=(4\pi)^{-1}\sum_i\int_{T_i}|q_i|\)。从两件整层相加减去公开层，如[第 164 轮式 (2)](cross-164.md)，有
\[
     e^{ikd\cdot x}=\frac1{4\pi}\int_K\frac{e^{ik|x-y|}}{|x-y|}\,d\mu(y)
          \qquad (x\in\Gamma,\ e\cdot x>h).
\]
证明只在 \(G\) 比较三份散射场再取迹。未要求 \(K\) 包住任一实体，未把 \(p-\mathcal S\mu\) 当成口袋中的总场。

取 \(X\in d^\perp,\ \delta=e\cdot X-h>0,\ x=X+zd,\ z=s+i\tau\)，令
\[
 b_y=s-d\cdot y,\quad \rho_y=|X-\pi_d y|,\qquad
 r_y^2=\rho_y^2+(b_y+i\tau)^2,\quad m=\min_K|r_y|.
\]
\(\pi_d\) 是正交投影到 \(d^\perp\)。取在整个 \(K\) 连续的根。平方距离无零时，凸集 \(K\) 可缩，连续平方根存在，整体仅差正负号。复化横坐标时将平方长度按双线性平方延拓。考察两方程
\[
 e^{ikz}=\frac1{4\pi}\int_K r_y^{-1}e^{ikr_y}\,d\mu,\qquad
 e^{-ikz}=\frac1{4\pi}\int_K r_y^{-1}e^{-ikr_y}\,d\bar\mu,\qquad
                         m\ge\delta/\sqrt2 .                         \tag{3}
\]
两式用同一张根。实零点有正根且 \(m\ge\delta\)。设 \(r_y=A_y+iB_y\)，则
\[
 (\tau^2-B_y^2)(\tau^2+A_y^2)=\tau^2\rho_y^2,\quad
 |B_y|\le|\tau|,\qquad A_y^2\le\rho_y^2+b_y^2 .
\]
取入射模较大的一式即有 \(m\le M\)。

在截断取等 \(m=\delta/\sqrt2\) 时取极小点 \(y_*\in K\)。该点未必是真实源点。平方根的实虚部给
\[
 |\tau|\ge\delta/\sqrt2,\quad |b_*|\le\delta/(2\sqrt2),\qquad
 \tau^2\le\rho_*^2+5\delta^2/8 .
\]
对每一 \(y\in T\)，凸包并不增大从 \(y\) 到最远点的距离。故
\[
 \rho_*\le\rho_y+D_y,\quad |b_y|\le D_y+\delta/(2\sqrt2),\quad
 \tau^2+A_y^2\le4(\rho_y+D_y)^2 .
\]
由 \(\rho_y\ge\delta+h-e\cdot y\ge\delta\)，
\[
 |\tau|-|B_y|\ge
       \frac{|\tau|\rho_y^2}{2(\tau^2+A_y^2)}
 \ge \frac{\delta}{8\sqrt2}
         \left(\frac{\delta+h-e\cdot y}{\delta+h-e\cdot y+D_y}\right)^2
       =:\gamma(y,\delta).
\]
再次选入射模大的一式，除去 \(e^{k|\tau|}\)，得
\[
                 2\sqrt2\,\pi\delta\le
                    \sum_i\int_{T_i} e^{-k\gamma(y,\delta)}|q_i|.      \tag{4}
\]
这里不用横截平面内到 \(K\) 的最短欧氏距离作截断，改用到固定支撑线的距离。因此对支撑线外整个半平面同时有效。

## 3　为什么实壁迫使 (4) 在极限成立

若 (1) 失败，连续性和 \(\gamma(y,\delta)\) 的单调性给 \(0<a<g\)，使整个连通半平面 \(\delta>a\) 上 (4) 失败，故所有 (3) 的解都严格离开截断等号。第 112 轮的开投影证明在这里所需的细节如下。

* 在半平面的任意紧子集上，\(m\le M\) 给 \(z\) 有界，因为极小点满足 \(|z-d\cdot y_*|^2\le M^2+\rho_*^2\)。平方距离离零一致有界，下取收敛子列时，以某一尾项为基准取平方距离比值的近一根，连通的 \(K\) 上只有整体正负两种选择。根也可一致收敛，故解在该紧集上方紧。这里只需局部紧性，不声称 \(e\cdot X\) 有界能控制 \(X\) 的另一个坐标。
* 在任一解附近，对复化横坐标和 \(z\) 使用同一个近一比值根作全纯坐标。固定 \(X\) 时共同根只可能有有限多个。否则在一个坐标中聚集，二式都恒等，沿 \(z\) 平面一条射线续行。有限端点具有根的连续延拓，因为未到截断，且到截断会违反 (4)。无限延拓违反 \(z\) 有界。
* 对每个根坐标至少有一式在该纤维不恒零。Weierstrass 预备、用该首一多项式除另一式取余并取结式，刻画邻域里是否有共同复根。缩小后所有多项式根都在该坐标内且严格满足截断。由紧性无额外根从外进入。因此实投影局部为有限个实解析零集之并。若投影有内点，其内部相对闭，由结式乘积的恒等性即可看出。连通性将迫使覆盖全半平面，违反 \(\delta\le\sqrt2 M\)。

但 \(h_H(e)>h+a\)，所以 \(\operatorname{int}H\) 的投影在该半平面里含开集。对其中每条线取 \(H\) 的末点，必是前述有真实零迹的公开点，因而给出 (3)。矛盾。这个论证从始至终只取原照射方向，第二方程来自同一复零迹。

## 4　直接在给定频率上核验

本节改用波数一的缩放坐标，同时缩放所有长度和法导。令
\[
 B_e=\left(\sum_i\int_{T_i}e^{-2\gamma_e(y)}dS_y\right)^{1/2}.
\]
(1) 给 \(B_e\|q_T\|_2\ge2\sqrt2\pi g\)，其中 \(q_T\) 为按两壁计的隐藏法导。下面给出三个上界接口，均无需附加物理入射。

**两件内室检验。** 取[第 164 轮双壁 §2](hidden-164.md) 的完整空间、范数 \(X\) 和 \(h_{\rm dual},K_0,\tau\)（该处记 \(h,K,\tau\)）。令 \(b_{\rm tr}\) 为限制到隐藏片从 \(X\) 到面二范数的算子范数。真元必有
\[
                2\sqrt2\pi g < B_e\, b_{\rm tr}(K_0+\tau)h_{\rm dual}.
\]
真元 \(X>0\)，这是该文严格上界的直接推论。允许将各个 \(e\) 的核按非负系数（至少一项正）加和后再取二范数，同时将左侧的 \(g\) 按相同系数求和。仍然是固定空间上的一次检验。该结果不要求公开片或隐藏片的支撑数为正。

**只需公开法导代价。** 若 \(q_\Gamma\) 的范数有上界 \(C_\Gamma\)，在真实匹配时
\[
 \inf_{v:\,\|D_Tv\|_2\ne0}\frac{\|D_\Gamma v\|_2}{\|D_Tv\|_2}
                  \le\frac{C_\Gamma B_e}{2\sqrt2\pi g}.
\]
同一整室元组给出两迹。可取[第 164 轮式 (5) 前的范数界](coercivity-164.md)中的 \(M_\lambda/c\)，若公开壁严格星形则不用截断角矩。若某模无公开法导而有隐藏法导，商可以为零，不能丢掉这种自由度。

**只在隐藏片要求正支撑。** 取中心 \(c\)，\(H\subset\bar B_b(c)\)，仅要求 \(w_i=(y-c)\cdot n_i\ge a>0\) 于每个 \(T_i\)。记 \(v_i=U_i|_{Q_i}\)，\(Q_i=\operatorname{int}H\setminus\bar D_i\)，
\[
       U_T=\sum_i\int_{T_i}\frac{1+(b-d\cdot(y-c))^2}{w_i},\quad
       S_0=|D_1|+|D_2|+4\pi\,\operatorname{cap}(H).
\]
则真元须有
\[
 U_T>S_0,\qquad
 2\sqrt2\pi g\le
    (\sqrt{U_T}+\sqrt{U_T-S_0})
     \left(\sum_i\int_{T_i} e^{-2\gamma_e(y)}/w_i\right)^{1/2}.         \tag{5}
\]
下证只要求 \(T_i\) 的符号，公开片可以背向所选中心。

## 5　保留两差室，允许倾斜相位

取实向量 \(\zeta\)，\(|\zeta|<1\)，令 \(x'=x-c\)，
\[
 b\ge\sup_{x\in H}(|x'|-\zeta\cdot x'),\quad t=1-\zeta\cdot d,\quad
 \Delta(x)=b+(\zeta-d)\cdot x',\quad
 \phi(x)=\max\{b+\zeta\cdot x',|x'|\}.
\]
定义
\[
 L_T=\sum_i\int_{T_i}(1+i\Delta)\bar p q_i,\qquad
 N_T=\sum_i\int_{T_i}w_i|q_i|^2 .
\]
令 \(\Pi_i\) 为频率一的整室 Dirichlet 空间的体积投影。真实匹配给
\[
 2\Re L_T-N_T>
    4\pi\,\operatorname{cap}(H)+2t|H|
     -2t^2\sum_i\|\Pi_i p\|^2+2\sum_i\|v_i-t\Pi_i p\|^2.              \tag{6}
\]

在各自外域向 \(G\) 的公共场和两件分别用[第 164 轮体积恒等式](nested-164.md)的乘子，三次都用同一 \(\phi,c\)。\(\phi\) 在无穷远等于半径，在 \(H\) 上仿射。体积分的被积函数为
\[
 \mathcal E(s)=|\nabla(e^{-i\phi}s)|^2+(1-|\nabla\phi|^2)|s|^2 .
\]
在任一真壁上 \(J\cdot n=w|q|^2-2\Re[(1+i\Delta)\bar p q]-2\Delta\,d\cdot n\)，末项积分为 \(2t\) 乘实体体积。对 \(H\) 用分片 Lipschitz 分部，公开棱处真实梯度有界。两件相加减 \(H\) 一次，留下
\[
 2\Re L_T-N_T=
   2t(|D_1|+|D_2|-|H|)+\int_G\mathcal E(s)+
                          \sum_i\int_{Q_i}\mathcal E(v_i-p).
\]
\(G\) 上的项严格大于 \(4\pi\operatorname{cap}(H)\)。如[同轮体积证明](nested-164.md)，取模和静电势；等号要求相位 \(d\cdot x-\phi(x)\) 在壁上模 \(2\pi\) 恒定。非零线性函数 \((d-\zeta)\cdot x\) 不可能在有界 Lipschitz 实体的整壁上只取离散值，例如用散度定理积分该方向的线性函数，逐个闭边界分量的常数通量则全为零。

对零迹本征模 \(v_i\)，有 \(\int\Im(\bar v_i\nabla v_i)=0\)（以坐标乘自身测试）。用 \(v_i\) 的零迹作分部积分，得
\[
 \int_{Q_i}|\nabla(v_i-p)|^2=\|v_i-p\|^2,\quad
 \int_{Q_i}\Im(\overline{v_i-p}\nabla(v_i-p))
               =d\left(|Q_i|-2\Re\int_{Q_i}\bar p v_i\right).
\]
因此差室能量为
\(2\|v_i-t\Pi_i p\|^2+2t|Q_i|-2t^2\|\Pi_i p\|^2\)，得到 (6)。口袋有两份，各自计算。

取 \(\zeta=0\)。由[第 159 轮 (4)](dominant-159.md)，\(\|\Pi_i p\|^2\le |Q_i|/2\)。故 (6) 左端大于 \(S_0\)。仅在隐藏片有正支撑时，\(|L_T|\le\sqrt{U_TN_T}\)，配方得 \(U_T>S_0\) 及 \(\sqrt{N_T}<\sqrt{U_T}+\sqrt{U_T-S_0}\)。代 (1) 即 (5)。若 \(\zeta\perp d\)，仍有 \(t=1\)，(5) 中的 \(b-d\cdot x'\) 可换成 \(\Delta\)，且 \(b\) 只需满足本节的倾斜包络。这项允许依几何调整，不能改变真实入射。

## 6　范围反查

* 在固定几何和物理坐标下，上段的 \(N_T\) 上界给隐藏法导总变差至多 \(O(1+k)\)。在波数一坐标中 \(U_T=O(k+k^3)\)，\(\sum_i\int_{T_i}w_i^{-1}=O(k)\)，用 Cauchy 后将总变差除以 \(k\) 即得。与 (2) 冲突，故只有有限多个可能匹配的正波数，最后一步用固定非空室的离散 Dirichlet 谱。这个高频子类已包含在[第 32 轮拼接乘子](../audit-20261212/round-thirty-two-drift.md)的覆盖中，新增的是每一给定波数的分片权重、可选相位和对一般几何的必要增长率。
* 对固定几何，即使完全没有支撑符号，(2) 仍与两件的**隐藏**法导总和沿匹配列次指数增长冲突。若有一侧隐藏片的总变差次指数，则另一侧必须承担指数代价。两侧都可能有陷获。一般截断解算子只有指数上界时，常数没有自然顺序，不能据此排除匹配。
* 这不是对任意局部片的独立下界。加权和允许振幅集中在某个隐藏区，最靠外的片不必承担全部代价。对固定 \(k\)，应检验是否能从两室的完整谱得到不同方向指数权的**联合**上界。若仍只是逐方向二范数放松，换去反例内壁控制线。

以上为纸笔推导。第 112 轮的全纯分支与公开迹约化是旧依赖，关键的截断面、根紧性和局部消元已在本稿给出。
