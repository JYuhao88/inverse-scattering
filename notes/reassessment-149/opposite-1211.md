# 第 1211 轮　反号实零集的有界分支，双半径排除与两份负指标

[1209 实返回](limit-1209.md) · [1210 逆审](strategy-1210.md) · [549 余弦指标](index-549.md) · [636 前向实部](forward-636.md)

## 一　由一件产生的两个场

固定原题真件 J，法向从材料指向外部，\(p=e^{ikd\cdot x},\ q=\partial_\nu U_J\)。取 \(S^\pm=C\pm iH\) 为核 \(e^{\pm ik|x-y|}/(4\pi|x-y|)\) 的层势。令
\[
 \widetilde U=p-S^+q,\qquad A=p-iHq,\qquad V=2A-\widetilde U=p+S^-q .
\]
由 Green 公式 \(\widetilde U\) 是真总场的零延拓，\(Cq=A\) 在 J 及其边界上。V 连续，局部 \(H^1\)，在 J 内为 \(2A\)，在外部为负号返回检验的 \(F_-\)。全空间分布意义下
\[
 (-\Delta-k^2)V=q\,\delta_{\partial J}.
\]
写 \(f_J(\omega;d)=-\widehat{q\,dS}(k\omega)/(4\pi)\)，用负指数 Fourier 变换。A 等于 p 加入球谱 \(ik f_J/(4\pi)\) 的整波。

若有光滑外域连通的 E 包含 J，允许触壁，且 V 在其整壁为零，则在 E 外
\[
 \overline V=U_E^{-d},\qquad
 f_E(\omega;-d)=-\overline{f_J(-\omega;d)} .                         \tag{1}
\]
这是入射翻向、辐射取共轭的结果。反过来 (1) 由 Rellich 和唯一延拓给出两场在共同无界外域的等式，嵌套时恢复 V 在整张外壁的零迹。即使不嵌套，只要有 (1)，以下两件的检验都适用。切勿将 (1) 当作原题同测条件。它检验的是 [1209](limit-1209.md) 出现的另一份场能否闭合。

## 二　两件反号与一个可观测的实二次型

下标 \(\alpha\in\mathbb C\simeq\mathbb R^2\) 表示 \(\Re(\alpha\,\cdot)\)。定义
\[
 G(\alpha,\beta)=\langle q_\alpha,Cq_\beta\rangle
                =\langle q_\alpha,A_\beta\rangle .
\]
均为实双线性配对。G 对称，且只用 \(f_J\) 即可算出，因为 A 的两个实投影只含实球壳上的平面波，\(q_\alpha\) 的壳像由 q 的正反两向壳像确定。按基 \(1,i\) 取迹给 \(-4\pi\Re f_J(d;d)\)，这里 H 的实对称性消去了虚系数项。仅用真件前向实部的固定符号不可行，见 [636](forward-636.md)。

设 (1) 成立，取 \(b=\overline{\partial_{\nu_E}U_E^{-d}}\)。则 \(p=S^- b\) 在 E 壁上，且 \(q\,dS+b\,dS\) 的球壳 Fourier 像为零，故 \(Hb=-Hq\)。于是 \(Cb=A\) 在 E 壁上，同一整波给出
\[
 \langle b_\alpha,Cb_\beta\rangle=-G(\alpha,\beta).                   \tag{2}
\]
\(\alpha\mapsto q_\alpha\) 和 \(\alpha\mapsto b_\alpha\) 各自单射。否则相应非零实相由 Cauchy 唯一性在外域全零，与无穷远平面波主项矛盾。这里允许某实相的球壳像全零。

## 三　截球与任意频率的检验

取 \(J\Subset B_s(c)=B\)，\(k^2\) 避开球 Dirichlet 谱。以实正交归一球谐 \(Y_{\ell m}\) 定义
\[
 M_{\ell m}(\alpha)=\int_{\partial J}j_\ell(k|x-c|)Y_{\ell m}(\widehat{x-c})q_\alpha(x)\,dS,\qquad
 D_B(\alpha)=-k\sum_{\ell,m}\frac{y_\ell(ks)}{j_\ell(ks)}M_{\ell m}(\alpha)^2.
\]
此处 \(j_\ell,y_\ell\) 是球 Bessel 和 Neumann 函数。每一矩为球壳像的线性泛函。令 \(L_B q_\alpha\) 是球内零 Dirichlet 的同源解，源为 \(q_\alpha\delta_{\partial J}\)，令 \(a_B\) 为 \(\int_B\nabla u\cdot\nabla v-k^2uv\) 的实型。则记二次值为单参数，有
\[
 a_B(L_B q_\alpha)=G(\alpha)-D_B(\alpha).                            \tag{3}
\]
事实上，[余弦加法公式](https://dlmf.nist.gov/10.60#E1) 及球谐加法公式给 \(Cq_\alpha\) 在球壁的系数 \(-k y_\ell(ks)M_{\ell m}\)。减去 \(L_B q_\alpha\) 后在球内齐次，由对应正则径向解 \(j_\ell(k|x-c|)/j_\ell(ks)\) 延入，再对源配对即得 D。光滑球壁数据的球谐截断在迹空间收敛，非共振解算子连续进入 \(H^1(B)\)，回到内壁的迹连续。这也给出级数的正当性。对满足 (1) 的另一件用任意 \(E\Subset B'\) 同算，矩按新球心重算后与 q 的对应矩反号，二次值不变。即使新球不含 J，仍可以 q 计算矩，收敛性由 b 的存在保证。

对有界开集 T 记 \(N_T\) 为严格低于 \(k^2\) 的 Dirichlet 总重数，写
\[
 h(B,J)=N_B-N_J-N_{B\setminus\bar J}.
\]
则 (1) 必须满足
\[
 n_{\le0}(G-D_B)\le h(B,J),\qquad n_{\le0}(-G-D_{B'})\le h(B',E),
 \qquad n_{\ge0}(D_B+D_{B'})\le h(B,J)+h(B',E).                       \tag{4}
\]
左侧含零方向。因为同源解与两侧零边界函数按 a 正交，其任一非正子空间可与两侧严格负谱空间直和，交为零由严格负性和正交性可知。球无核，非正维数至多 \(N_B\)。解对实相单射，先各算一次，再对同一个实相的两解在两球直和上算一次，即为 (4)。无需排除 J、E 或夹层共振。

## 四　无正则性的割集

现在只给一个 J。设有任意有界开集 \(\Omega\supset J\)，在 \(\partial\Omega\) 上 V 为零，\(\Omega\Subset B'\)。则 (4) 的第三式仍成立，以 \(\Omega\) 代 E。令 \(w=1_\Omega V_\alpha\)。实函数正负部分各截去高度 \(\epsilon>0\) 后在 \(\Omega\) 内紧支，零延拓在 \(H^1\) 收敛到 w，所以 \(w\in H_0^1(\Omega)\)。由 J 内的值，内壁迹为 \(2A_\alpha\)，即使两壁相触也成立。分布方程由紧支测试稠密延到 w，故
\[
 a_{B'}(w)=a_{B'}(L_{B'}q_\alpha,w)=2G(\alpha),\qquad
 a_{B'}(L_{B'}q_\alpha-w)=-G(\alpha)-D_{B'}(\alpha).
\]
第二个试函数在 \(\Omega\) 和 \(B'\setminus\bar\Omega\) 各自齐次。第一球仍用 (3)，两球合起来仍单射。这里仅借用第三式，不需对第二个试函数单射作任何推断。

若 V 的非零集不连通，它有有界分支 T，因为 V 在无穷远等于 p 加一致 \(O(|x|^{-1})\)。逐支有以下二选一。

* \(T\cap J\ne\varnothing\)。由 [364 §3](open-364.md)，A 没有实二维零片。因此 \(J\cap\{A\ne0\}\) 连通稠密，全部落在 T 中。取 \(\Omega=T\cup J\) 即可，因 \(J\subset\bar T\)，新增点不引入非零边界值。
* \(T\cap J=\varnothing\)。则 T 在真外域。取 V 的两实相作同样截断，得 T 的两个独立 Dirichlet 本征函数。独立性由真外域连通、解析延拓和远处主项保证。因此 \(k^2\ge\lambda_2(T)\)。

第一项的连通性可初等核实。用一个非平凡实相，在每个零点按首个非零导数分层，取低一阶导数的正则零面。按多重指标和坐标图可数覆盖。每个连通解析面图上至少一个实相限制不恒零，再做一次相同分层，得到可数光滑曲线覆盖。曲线族不能挡住三维开连通域的折线路径。具体地，每个球内从任一允许端点射向曲线的锥为零体积，可在球中选中间点同时避开两个锥，再用有限球链连接。

## 五　两个包围半径的显式下界

对 (1) 的两件，或 §四含 J 的割集，取同心严格包围开球 \(B_r,B_R\)，分别包住 J 和 E 或 \(\Omega\)。则必要条件为
\[
 \boxed{\ \phi(kr)+\phi(kR)>\pi,\qquad \phi(t)=t-\arctan t\ }.           \tag{5}
\]
特别同半径时 \(kR\) 须超过 \(\phi(t)=\pi/2\) 的唯一正根（约 2.7984）。若只取闭球包围，结论先按放大取非严格号。

证明。反设相位和不超过 \(\pi\)，微缩两球保留包围且使不等号严格，避开球谱。记两无量纲半径按大小为 \(a\le b\)。从零连续展开
\[
 j_\ell(t)=\rho_\ell\sin\phi_\ell(t),\qquad
 y_\ell(t)=-\rho_\ell\cos\phi_\ell(t),\qquad \rho_\ell>0,\quad \phi_\ell(0+)=0.
\]
Wronskian 给 \(\rho_\ell^2\phi_\ell'=1/t^2\)。递推给
\(j_{\ell+1}y_\ell-j_\ell y_{\ell+1}=1/t^2\)，所以
\(\sin(\phi_\ell-\phi_{\ell+1})>0\)，由零端连续性知相位随阶数严格下降。直接代入 \(\phi_0=t,\ \phi_1=\phi\)。故 \(a<\pi,\ b<\phi^{-1}(\pi)<3\pi/2,\ a+b<2\pi\)。各 \(\ell\ge1\) 有
\[
 \cot\phi_\ell(a)+\cot\phi_\ell(b)=
 \frac{\sin(\phi_\ell(a)+\phi_\ell(b))}{\sin\phi_\ell(a)\sin\phi_\ell(b)}>0 .
\]
若 \(b<\pi\)，两球无负模，消去一个实矩 \(M_{00}\) 后尚有非零实相使 \(D_{B_r}+D_{B_R}\ge0\)，违反 (4)。若 \(b>\pi\)，恰有一个球基态负模，而 \(\pi<a+b<2\pi\)，零阶余切之和也为正，故 D 之和在整个二维实相空间非负，仍违反 (4)。证毕。

例如由 J 的包围及已知远幅能在 \(B_R\) 外验证 V 无零点，且 (5) 不过关，就可排除 V 的任何有界非零分支。此时分离型 T 也被第二球模门槛排除，等号情形可用零集紧包含或略放大第二球并微缩第一球。若要从一张开片出发，还须处理该片是否分离。所有这些结论均未断言原总场 \(\widetilde U\) 的外部非零集连通。

