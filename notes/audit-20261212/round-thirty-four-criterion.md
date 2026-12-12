# 第三十四轮附录　内壁简单复零点处挖入的最优残差

[双壁 Gram 矩阵](../../experiments/danus/signed-runs/round34-gram/b3b90cb1c25ec52b.md) · [局部挖入的变分恒等式](../../experiments/danus/signed-runs/round34-notch/b0ce0333b411d824.md) · [公开壁点与隐藏例外数](round-thirty-four-public.md)

[Danus 事实 d8ff319845a55ede](../../experiments/danus/signed-runs/round34-criterion/d8ff319845a55ede.md) · [核验 0010a620c4670d5e](../../experiments/danus/signed-runs/round34-criterion/receipt.json)。定理及证明已通过独立 AI 文字审稿，未作 Lean 内核验证。

## 1　固定几何、量词和结论

设三维非空有界连通光滑声软体 \(I,O\) 满足 \(\overline I\subset O\)，各自外域及夹层 \(\Omega=O\setminus\overline I\) 连通。对实 \(k>0,\ d\in S^2\)，入射为单位幅 \(e^{ikd\cdot x}\)，总场满足零 Dirichlet 壁值，散射修正出射，远场按 \(e^{ikR}/R\) 归一。用 \(F=A_I-A_O\) 表示两体的完整复远场之差。

假定原实验 \((k_0,d_0)\) 匹配，且附近有
\[
 \|F(k,d)\|_\infty\ge c\bigl(|k-k_0|+|d-d_0|\bigr).
\]
全程取观测球面上的一致范数。由[局部长度定理](round-thirty-three-length.md)，夹层在 \(k_0^2\) 的完整 Dirichlet 重数为 2 或 3 时，这个下界自动成立，匹配长度为 1。其他重数如有该线性下界也适用。

令 \(w=U_I(k_0,d_0)|_\Omega\)，\(M\) 是 \(\Re w,\Im w\) 在 \(L^2(\Omega)\) 中的实 Gram 矩阵。它正定，因为若 \(w\) 仅有一个实相，延拓到内体外域会与无穷远的行波矛盾。设 \(q(x;k,d)\) 为原内体总场沿实体外法向的导数，写 \(q_0(x)=q(x;k_0,d_0)\)。取 \(p\in\partial I\) 满足
\[
 q_0(p)=0,\qquad x\longmapsto y(x)=(\Re q_0(x),\Im q_0(x))
 \quad\text{在 }p\text{ 的切向微分可逆}.
\]
称此为简单复零点，用 \(y\) 作为原壁上固定的实坐标。另取以 \(d_0\) 为原点的实角坐标 \(\theta\)。记 \(F_k,F_{\theta_j}\) 为原实验处的导数，并定义观测函数
\[
 H_0(\omega)=q(p;k_0,-\omega),\qquad
 H_j(\omega)=\partial_{y_j}q(p;k_0,-\omega),\quad j=1,2 .
\]
把复值连续函数空间视为实向量空间，置
\[
 \mathcal S=\operatorname{span}_{\mathbb R}
       \{H_0,iH_0,F_{\theta_1},F_{\theta_2}\},\qquad
 \Psi(Q)=\sum_{j=1}^2(Q_{1j}+iQ_{2j})H_j,\qquad
 \mathcal Q=\{Q\in\operatorname{Sym}_2(\mathbb R):Q\succeq0,\
                         \operatorname{tr}Q=1\}.
\]

只挖入内体，\(I'\subsetneq I\) 与 \(I\) 在 \(B_r(p)\) 外一致，\(r\downarrow0\)。新体仍满足上述光滑性、连通性要求。任意调整实 \(k,d\) 趋向原匹配，记 \(F_{\rm new}=A_{I'}-A_O\)。在固定包围球 \(B\) 上，穿过各自实体将总场延拓为零。定义
\[
 \begin{split}
 W(k,d)&=U_{I'}(k,d)-U_I(k,d),\qquad W=W(k_0,d_0),\\
 b(u,v)&=\int_B(\nabla u\cdot\nabla v+uv)
             -\int_{\partial B}v\Lambda_0u,\qquad E=b(W,\bar W).
 \end{split}
\]
\(\Lambda_0\) 是包围球外衰减 Laplace 解的 Dirichlet 到 Neumann 算子。\(b\) 为对称双线性形式。\(E>0\) 按**原始照明**计算，若为零，则新总场在挖去的非空开集上恒零，违背唯一延拓。

**定理。** 对任意上述序列，有界的 \(4\pi F_{\rm new}/E\) 总有一致收敛子列。遍历全部允许的挖入与实参数调整，所有可能极限恰为
\[
 \boxed{
  \left\{\Psi(Q)+4\pi\tau F_k+s:
       Q\in\mathcal Q,\quad \tau\in\mathbb R,\quad s\in\mathcal S\right\}.
 }
\]
因此 \(4\pi\|F_{\rm new}\|_\infty/E\) 的最优渐近下界为
\[
 c_*=\min_{Q\in\mathcal Q,\,\tau\in\mathbb R}
         \operatorname{dist}_\infty\bigl(\Psi(Q)+4\pi\tau F_k,\mathcal S\bigr).
\]
以下是趋零到比 \(E\) 更高阶的充要条件，右端只用原始匹配几何的数据。
\[
 \boxed{\quad
 \exists\text{ 挖入及实参数调整序列使 }\|F_{\rm new}\|_\infty=o(E)
 \iff
 \Psi\left(\frac M{\operatorname{tr}M}\right)
      -\frac{4\pi}{2k_0\operatorname{tr}M} F_k\in\mathcal S .
 \quad}
\]
判据不成立时，对充分小的 \(r\) 和一个固定实验参数邻域，统一有 \(\|F_{\rm new}\|_\infty\ge c'E\)。无需 \(E\ge r^N\)，也无需控制挖入壁的曲率、斜率或拓扑类型。判据成立时给出的是可实现的渐近消去，不能由此推出新体有精确匹配。

## 2　变分恒等式与两个固定测试

设 \(a_k\) 由 \(b\) 将 \(+uv\) 换成 \(-k^2uv\)，将 \(\Lambda_0\) 换成出射 Helmholtz 算子 \(\Lambda_k\) 得到。令 \(V'=\{v\in H^1(B):v=0\text{ 于 }I'\}\)。由[前驱 b0ce0333b411d824](../../experiments/danus/signed-runs/round34-notch/b0ce0333b411d824.md) 和[前驱 b3b90cb1c25ec52b](../../experiments/danus/signed-runs/round34-gram/b3b90cb1c25ec52b.md)，有
\[
 \begin{split}
 a_k(W(k,d),v)&=\int_{\partial I}q(x;k,d)v(x)\,dS,\qquad v\in V',\\
 4\pi(F_{\rm new}-F)(\omega)&=a_k(W(k,d),W(k,-\omega)).
 \end{split}
\]
限制在 \(V'\) 的逆算子一致有界，\(a_k-b\) 紧，\(a_k\) 关于 \(k\) 在算子范数下局部 Lipschitz。\(E\to0,\ W/\sqrt E\rightharpoonup0\)。这是因为归一化后的差场有界，同时对原实体的空间 \(a_{k_0}\) 正交，弱极限属于原空间，只能为零。记 \(h=|k-k_0|+|\theta|\)，参数一阶导数的强收敛给出
\[
 W(k,d)=W+o(h),\quad
 \sup_\omega\|W(k,-\omega)\|_{H^1}=o(1),\quad
 W(k,-\omega)-W(k_0,-\omega)=o(|k-k_0|)
\]
且最后一式关于 \(\omega\) 一致，相同频率时差为零。

用两种固定入射测试
\[
 g=\delta_{d_0}
 \quad\text{或}\quad
 g_*=\delta_{-d_0}-\frac{ik_0}{2\pi}
       \overline{A_I(-\,\cdot\,;k_0,d_0)}\,dS .
\]
在原频率，第二种测试的总场就是原总场的共轭，因为 Herglotz 密度的入射球波项补足了共轭散射场的入射部分。原匹配保证对两体是同一份测试。定义复线性泛函 \(L_g(A)=\int A(-u)g(du)\)，积分不加共轭。由互易与夹层 Green 公式，
\[
 L_g(F(k_0,d))=0\quad(\forall d),\qquad
 4\pi L_g(F_k)=2k_0\int_\Omega w h_g ,
 \qquad h_{\delta_{d_0}}=w,\quad h_{g_*}=\bar w .
\]
两者对 \(H_0\) 都给零。对 \((H_1,H_2)\)，分别得到 \((1,i)\) 和 \((1,-i)\)，因为壁坐标按原压力的实、虚部选取。因此两者都消去 \(\mathcal S\)，而
\[
              4\pi L_{g_*}(F_k)=2k_0\operatorname{tr}M>0 .
\]

## 3　必要性，常数项须保留到投影之后

先考虑 \(\|F_{\rm new}\|_\infty=O(E)\)。乘积公式给 \(\|F_{\rm new}-F\|_\infty=o(\sqrt E+h)\)，结合原问题的线性下界得 \(h=o(\sqrt E)\)。在原频率，\(g_*\) 对应的差场范数为 \(O(\sqrt E)\)，因为其载荷是原载荷的共轭，二者对偶范数相同。调频后改变 \(o(|k-k_0|)\)。故
\(L_{g_*}(F_{\rm new}-F)=O(E)\)。对 \(L_{g_*}(F)\) 作 Taylor 展开，角导消失而频导非零，且 \(h^2=o(E)\)，从而
\[
                           |k-k_0|=O(E).
\]

在乘积公式里把 \(a_k\) 换成 \(a=a_{k_0}\)，第二因子换成 \(W(k_0,-\omega)\)，总误差为 \(o(E)\)。暂时保留第一因子 \(W(k,d)\)。对壁上载荷密度 \(f\) 记 \(R(f)\in V'\) 为
\[
                   a(R(f),v)=\int_{\partial I}fv\,dS
                    \quad (v\in V').
\]
测试函数的壁迹在挖入区域之外为零。原始坐标中接收方向的载荷写为
\[
 q(x;k_0,-\omega)=H_0+\sum_j H_jy_j+\sum_j\alpha_j(y,\omega)y_j ,
\]
其中 \(\alpha_j=O(|y|)\)，一阶导数一致有界。将它们按法投影延拓，乘上覆盖修改区、支在 \(B_{2r}(p)\) 且梯度为 \(O(1/r)\) 的截断。所得乘子上界 \(O(r)\)，梯度有界，借助
\[
 \|v\|_{L^2(B_{2r}(p))}\le Cr\|v\|_{H^1(B)}
\]
可知其 \(H^1\) 乘法算子范数为 \(O(r)\)，且保留 \(V'\)。把 \(y_j\) 按原压力的实部和虚部理解为全壁载荷，二者对偶范数都是 \(O(\sqrt E)\)。这是由原载荷恒等式及共轭测试得到。因此接收余项经 \(R\) 后只有 \(O(r\sqrt E)\)，无需用 \(E\) 的下界吸收某个固定的 \(r\) 幂。

又有
\[
 R(y_1)=\Re W+o(\sqrt E),\qquad R(y_2)=\Im W+o(\sqrt E).
\]
确实，原载荷是 \(a(W,\cdot)\)，其共轭载荷与 \(a(\bar W,\cdot)\) 相差 \(o(\sqrt E)\)，因为 \(b\) 在实函数上为实，\(a-b\) 紧，且 \(W/\sqrt E\) 弱趋零。应用一致逆界即可。

令 \(P\) 为 \(\Re W,\Im W\) 对 \(b\) 的实 Gram 矩阵，\(\operatorname{tr}P=E\)。接收载荷中一次项的解为 \(O(\sqrt E)\)，此时可将第一因子换回 \(W\)，误差 \(o(E)\)。同样由紧性把 \(a\) 换成 \(b\)，得到贡献 \(E\Psi(P/E)+o(E)\)。**常数载荷的解 \(R(1)\) 未必为 \(O(\sqrt E)\)**，故不能在这一项中直接将第一因子换回 \(W\)。完整展开为
\[
 \begin{split}
 \frac{4\pi F_{\rm new}}E
   ={}&\Psi(P/E)+4\pi\frac{k-k_0}E F_k \\
     &+H_0\frac{a(W(k,d),R(1))}E
         +4\pi\sum_j\frac{\theta_j}E F_{\theta_j}+o(1).
 \end{split}
\]
第二行中的两项合起来在 \(\mathcal S\) 中。即使分别的系数无界，它们的和仍由第一行和有界残差控制。这样保留了角度变化与常数载荷的全部交叉项，无需求得每一个系数的极限。由有限维紧性、\(P/E\in\mathcal Q\) 及频率比值有界，得到必要性和子列紧性。

## 4　充分性，构造每一个允许的极限

给定 \(Q\in\mathcal Q\)、\(\tau\in\mathbb R\) 及
\[
 s=\beta H_0+4\pi\sum_{j=1}^2 u_j F_{\theta_j},\qquad
                   \beta\in\mathbb C,\ u_j\in\mathbb R .
\]
令 \(t\downarrow0\)，取 \(Q_t=(1-t)Q+t\,\mathrm{Id}/2\)，它严格正定。在 \(y\) 坐标中，用一个均值为零、协方差为单位阵的光滑紧支概率密度，经线性变换 \(tQ_t^{1/2}\) 后平移 \(t^2(\Re\beta,\Im\beta)\)。除以壁面坐标的面积 Jacobian，得到实非负光滑壁密度 \(\rho_t\)，使 \(\rho_t\,dS\) 是概率测度，支集至 \(p\) 的距离为 \(O(t)\)。这同时覆盖秩一极限矩阵。

利用 \(q_0=y_1+i y_2\)，由均值、协方差和接收函数的 Taylor 展开得到
\[
 \begin{split}
 \int_{\partial I}\rho_t|q_0|^2\,dS&=t^2+t^4|\beta|^2,\\
 \int_{\partial I}\rho_t q_0 q(\cdot;k_0,-\omega)\,dS
        &=t^2(\beta H_0+\Psi(Q))+o(t^2)
 \end{split}
\]
且第二式关于观测方向一致。

对每个**固定的 \(t\)**，将内壁沿向内法线移动深度 \(\varepsilon\rho_t\)。取足够小的 \(\varepsilon>0\)，可由管状邻域内的微分同胚得到新体，保持光滑性和连通性。在原实验处有
\[
 W(k_0,d)|_{\partial I}
     =\varepsilon\rho_t q(\cdot;k_0,d)+o_t(\varepsilon),
\]
这里 \(o_t\) 表示固定 \(t\) 后让 \(\varepsilon\to0\)，对实单位入射方向一致。具体地，新总场在移动后的壁上为零，沿原法向线段向外积分到原壁即可。所需的一阶收敛可把图映射沿法向加截断后拉回固定域，保持包围球不动。拉回系数光滑收敛，由固定空间的变分逆先得 \(H^1\) 收敛。差场在固定壁上满足齐次 Dirichlet 条件，源项由系数差作用于原光滑总场得到，各固定阶局部 Sobolev 范数都趋零。光滑边界正则性把收敛提升到 \(C^1\)。这段论证只对固定 \(t\) 需要壁正则性。

把旧壁值代入原实验处的载荷和乘积恒等式，得到
\[
 \begin{split}
 4\pi(F_{\rm new}-F)(k_0,d_0)
    &=\varepsilon\int_{\partial I}\rho_t q_0 q(\cdot;k_0,-\omega)\,dS
                        +o_t(\varepsilon),\\
 a(W,\bar W)&=\varepsilon\int_{\partial I}\rho_t |q_0|^2\,dS
                        +o_t(\varepsilon).
 \end{split}
\]
由紧性，第二行左端是 \(E+o(E)\)。先固定 \(t\)，再逐个选择足够小的 \(\varepsilon(t)\)，使各个误差相对 \(\varepsilon t^2\) 趋零、壁的改动留在半径 \(O(t)\) 的球内，并有 \(E/(\varepsilon t^2)\to1\)。因此不需要关于所有剖面的统一形导数估计。

最后按已得到的原照明能量选
\[
                   k=k_0+\tau E,\qquad \theta_j=u_j E .
\]
这些调整满足 \(h=O(E)\)。新旧单壁差的参数一阶导数趋零，故它的改变量为 \(o(E)\)。对原 \(F\) Taylor 展开，恰在归一化极限中加上 \(4\pi\tau F_k+4\pi\sum_j u_j F_{\theta_j}\)。于是任意给定的 \(\Psi(Q)+4\pi\tau F_k+s\) 都由真实光滑挖入和实参数调整实现。

## 5　确定最优值及零残差判据

矩阵为实对称且迹为 1，因此两个固定测试给出
\[
 L_{g_*}(\Psi(Q))=1,\qquad
 L_{\delta_{d_0}}(\Psi(Q))=Q_{11}-Q_{22}+2iQ_{12}.
\]
第一式与 \(F_k\) 的对应测试值使有界残差上的 \(\tau\) 有界。再用 \(\mathcal Q\) 紧和 \(\mathcal S\) 有限维，得到最小值确实达到。若极限为零，第一个测试给
\(\tau=-1/(2k_0\operatorname{tr}M)\)，第二个测试给
\[
 Q_{11}-Q_{22}+2iQ_{12}
     =\frac{M_{11}-M_{22}+2iM_{12}}{\operatorname{tr}M}.
\]
结合迹条件，唯一可能的 \(Q\) 是 \(M/\operatorname{tr}M\)。代回极限集合便得到第 1 节的充要条件。若判据不成立而不存在固定正下界，可以依次缩小修改半径、参数邻域和下界常数，得到残差比趋零的序列，矛盾。

由[公开点与隐藏例外数的结果](round-thirty-four-public.md)还可在单壁列独立的基础上限制候选位置。本附录的判据只需到一阶的接收壁导数，并要求角度修正系数是实数。它尚未排除原匹配内壁上真有一个简单复零点恰好满足此条件。也没有把渐近消去提升到某个非零改动下的精确相等。
