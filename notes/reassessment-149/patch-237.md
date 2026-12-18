# 第 237 轮　内壁只漏任意小片时，有限复点检验和精确光学定理仍可误判

[第 236 轮自由源](mimic-236.md) · [第 235 轮一阶检验](hidden-235.md) · [解析零壁](../analytic-boundary.md)

## 1　固定几何，允许内共振

固定原题的 \(I,k,d\)，写 \(\Gamma=\partial I,\ P=e^{ikd\cdot x}\)，真实总场、远幅和从实体朝外的法导分别为 \(U_I,A_I,q_I\)。在 \(\Gamma\) 取任意小非空相对开片 \(\Sigma\)。若 \(\Gamma\) 不是全局实解析且 \(k^2\) 是内 Dirichlet 特征值，要求 \(\Sigma\) 含一个非解析点。固定单位实向量 \(e\)，定义
\[
 \mathcal U_e=\{X\in\mathbb C^3:e\cdot\Re X>h_I(e)+|\Im X|\}.
\]
存在有限集 \(E_e\subset\mathcal U_e\)，与下列点数、阶数和误差无关。对任意有限多个不同 \(X_j\in\mathcal U_e\setminus E_e\)，可预定每点任意有限阶 Helmholtz 射流。任给整数 \(m\ge0,\epsilon>0\)，存在光滑复密度 \(q\)，使
\[
 \begin{gathered}
 F=P-S_I^+q,\qquad F|_\Gamma\in C_c^\infty(\Sigma),\qquad
 j^{l_j}_{X_j} F=\text{预定值},\\
 \|A-A_I\|_{C^m(S^2)}<\epsilon,\qquad
 k\|A\|_{L^2(dS)}^2=4\pi\Im A(d).
 \end{gathered}
\]
这里 \(A\) 是 \(F-P\) 的出射幅，复点使用平方根主支。若真实远幅的反足共轭两列独立，可令模型也保持此性质。非共振或 \(\Sigma\) 含非解析点时可取 \(E_e=\varnothing\)。

缩小的是**值迹残差**的支撑，密度本身可遍及全壁，也没有给残差范数上界。可在额外一个非例外实外点指定值不同于 \(U_I\)，确保残差非零。故没有得到另一件同测的真实障碍物。

## 2　内谱相容性和对偶

记 \(\mathcal N\) 为内 Dirichlet 核，\(\dim_\mathbb C\mathcal N=r\)。在 \(C_c^\infty(\Sigma)\) 中只用满足
\[
       \int_\Gamma g\,\partial_\nu\phi=0\qquad(\phi\in\mathcal N)
\]
的边值。因核对共轭封闭，这恰是内域同迹解存在的 Fredholm 条件。令 \(v_g\) 为外域出射同迹解，\(a_g\) 为其远幅。将内解与 \(v_g\) 拼合，法导跳跃给出单层表示，故 \(U_I+v_g=P-S_I^+q\)。换内解只改变非辐射核分量。外域 Green 表示与单层在 \(\mathcal U_e\) 上解析相合。

考虑线性像 \((j^{l_j}_{X_j}v_g,a_g)\)，远幅取 \(C^m\) 范数。所有对偶配对都用复双线性。若一组多极算子 \(P_j(\partial_{X_j})\) 和连续泛函 \(T\in(C^m)^*\) 消去该像，置
\[
 W(w)=\sum_j P_j(\partial_{X_j})\Phi_k(X_j-w)
      +\frac1{4\pi}\langle T(\omega),e^{-ik\omega\cdot w}\rangle .
\]
这里 \(\Phi_k(Z)=e^{ik\sqrt{Z\cdot Z}}/(4\pi\sqrt{Z\cdot Z})\)，点积复双线性。第二项是整波。\(W\) 在包住 \(\bar I\) 的实左半空间内解析。令 \(w^s\) 是外域出射解，迹为 \(-W\)。外域 Green 公式和两个出射解之间的互易给
\[
       0=\int_\Gamma(g\,\partial_\nu W-W\,\partial_\nu v_g)
         =\int_\Gamma g\,\partial_\nu(W+w^s).
\]
因此在 \(\Sigma\) 上 \(\partial_\nu(W+w^s)=\partial_\nu\phi\)，其中 \(\phi\in\mathcal N\) 唯一，由有限余维和零 Cauchy 唯一性得到。法导的相等沿用从实体指向流体的同一法向。

## 3　为何全部阶数共用一个有限例外集

把所有有限支撑的射流对偶（模 Helmholtz 关系）与全部球面分布作代数直和。沿用上式，考察对所有允许的 \(g\) 为零的子空间。证明该空间到 \(\mathcal N\) 的线性映射单射。

若 \(\phi=0\)，零 Cauchy 数据给 \(W+w^s=0\) 于外侧开片。左半空间可取为 \(e\cdot w<c\)，其中 \(h_I(e)<c<\min_j(e\cdot\Re X_j-|\Im X_j|)\)。去掉 \(\bar I\) 后仍连通，因任意外域路径过高的部分可压低到 \(h_I(e)\) 与 \(c\) 之间。故等式延到左侧远区，继而延到整个充分大球外。这里大球外全部 \(\Re((X_j-w)\cdot(X_j-w))>0\)，与左半空间是同一主支。复点多极在实远区出射，因此整波出射，必为零。由紧支分布的 Fourier 单射性，\(T=0\)。

还必须排除多极与 \(w^s\) 在远区抵消。取实正交标架 \(\omega_0,a,e'\)，\(e'\) 充分接近 \(e\)。沿复球直线 \(\omega=\omega_0+t(a+i e')\)，\(t\to+\infty\)，由真实球面远幅等式全纯延拓得到
\[
  \frac1{4\pi}\sum_j P_j(-ik\omega)e^{-ik\omega\cdot X_j}
                    =-(w^s)^\infty(\omega).
\]
右端由紧壁 Green 表示，连同每个固定阶 \(t\) 导数，至多 \(O((1+t)e^{k h_I(e')t})\)。各左端项指数增长率
\(k(e'\cdot\Re X_j+a\cdot\Im X_j)>k h_I(e')\)。
泛型标架给互异复指数。确实对每一非零点差 \(Y\)，\((a+i e')\cdot Y=0\) 要求 \((\omega_0\cdot Y)^2=Y\cdot Y\)，该条件不能在球面开片恒立。用常系数微分算子杀掉其他指数多项式，余下一项上该算子除去指数后在多项式空间可逆。因此各多项式系数都为零。标架在开集内变化，故 \(P_j(-ik\omega_0)\) 在实球上恒零。按[第 236 轮 §1](mimic-236.md)的二次除法，原射流泛函为零。

于是全部阶数的障碍空间维数至多 \(r\)。取其一组基，所有基元素涉及的点的并就是可选的 \(E_e\)。若 \(\Sigma\) 含非解析点，则把 \(\phi\) 与 \(W+w^s\) 沿该片拼接，等迹和等法导给局部解析 Helmholtz 解。非平凡时其光滑零图必解析，矛盾。因此此时障碍空间为零。非共振时由单射性直接得零。

## 4　精确射流、近真实远幅与光学等式

去掉 \(E_e\) 后所有联合对偶障碍只含远幅分量。因此由 Hahn–Banach，线性像的闭包为全部允许射流空间与 \(\overline{\{a_g\}}^{C^m}\) 的直积。有限坐标满射，选有限组原像给右逆，便能在保持任意远幅逼近精度的同时精确校正射流。故总场的可逼近远幅包含整个 \(A_I+\overline{\{a_g\}}^{C^m}\)。

为精确取光学等式，令 \(\mathcal L(A)=k\|A\|_2^2-4\pi\Im A(d)\)。球面虚通量减去内壁通量，由 \(v_g\) 的出射性给实参数 \(t\) 下
\[
        \mathcal L(A_I+t a_g)
        =t\Im\!\int_\Gamma\bar g q_I +t^2 k\|a_g\|_2^2 .
\]
线性项对某个允许的 \(g\) 非零。否则再用 \(ig\)，得到 \(q_I\) 在 \(\Sigma\) 上等于某个内核法导。非共振时直接违背唯一性。非解析点情形与 §3 的拼接矛盾。若 \(\Gamma\) 全局解析，内外解由[解析边界正则性](../equatorial-section-escape.md)直到壁都解析，两法导的相等延至整张连通壁。拼接后得到整总场，减入射为整出射解，故为零，入射不可能在壁上为零。

取足够小的正负 \(t\) 使两个目标都在所需开球内且 \(\mathcal L\) 异号。用相同预定射流分别逼近二者，保留严格符号。两模型之间取实线段，精确射流和片外零迹保持，远幅仍在开球内，连续取等即得结论。

因此在允许的点对上可重做[第 236 轮 §2](mimic-236.md)的高阶伪穿越。漏片虽可任意小，内壁上缺失的复零迹仍未补齐。此结果是纸笔推导，未作 Lean 核验或外部评议。

## 5　内共振例外不能总删去

令 \(R=\pi/k,\ X_\pm=Y\pm i\tau v\)，其中 \(Y,v\) 均为实向量，\(|v|=1,\ \tau\ge0,\ e\cdot Y>R+2\tau\)。取 \(j_0(z)=\sin z/z\)，在球邻域考虑
\[
 W(w)=j_0(k|w|)+\eta\Re\Phi_k(X_+-w),\qquad 0<|\eta|\ll1,\quad\eta\in\mathbb R .
\]
因 \(R\) 是首个简单径向零点，隐函数定理给一张近球解析径向零壁，所围内件 \(I\) 满足 \(X_\pm\in\mathcal U_e\)。在稍小闭球上正性及窄领中径导严格负均稳定，故 \(W\) 在内为正，\(k^2\) 已是第一 Dirichlet 特征值。由
\[
 \Re\Phi_k(X_+-w)=\tfrac12[\Phi_k(X_+-w)+\Phi_k(X_--w)]
       -\frac{ik}{4\pi}j_0\!\left(k\sqrt{(X_--w)\cdot(X_--w)}\right)
\]
及 \(j_0\) 的球面均值表示，\(W\) 是两多极与光滑角密度整波之和。把壁上恒等式 \(W=0\) 直接对单层差密度积分，得 \(f=F-U_I\) 必须满足 \(\eta[f(X_+)+f(X_-)]/2+T(A-A_I)=0\)，其中 \(T\) 由整波的光滑密度给出。故两值增量均指定为一时，远幅不能趋于 \(A_I\)。取 \(\tau=0\) 则单个异常实点已不可省略。
