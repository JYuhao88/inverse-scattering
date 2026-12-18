# 第 250 轮　撤去遗漏片后，单束逼近与容量饱和

[第 248 轮](screen-248.md) · [第 249 轮](exceptional-249.md) · [第 55 轮局部容量](../audit-20261212/round-fifty-five-counter.md) · [第 139 轮 §3](../audit-20261212/round-139-window.md)

## 1　等价性和定量上界

任取光滑有界真参考体 \(B\)，内外连通，\(\Gamma=\partial B\)。选固定开球 \(D\) 留有充分外环，所有实际真体 \(I\) 均在一个固定较小球内。记牛顿容量核为 \(1/(4\pi |x|)\)，实体的容量指其闭包。正参数 \(\delta\) 及几何量取
\[
 E_\delta=\bar I\setminus N_\delta(\Gamma),\qquad
 \tau=\operatorname{cap}(E_\delta),\qquad h=\delta+\tau,\qquad
 D_*=(\operatorname{cap} B-\operatorname{cap} I)_++h .
\]
只限制 \(h\) 小。允许内外双侧、交叉、穿孔薄层和小容量分枝。没有固定遗漏片，不要求 \(I\) 的形状紧致或在 \(B\) 内。

**定理。** 若 \(k^2\) 非 \(B\) 内 Dirichlet 值，沿 \(h_j\to0\) 的任意序列，下列三条等价。

1. 对任意预选的一束 \(d\)，在任一预选非空开片 \(V\) 有 \(A_{I_j}(\cdot,d)-A_B(\cdot,d)\to0\) 于 \(\mathcal D'(V)\)。只要一束、一片即可，方向允许逐项变化。
2. \(\operatorname{cap} I_j\to\operatorname{cap}B\)。
3. 全双角远幅核在每个 \(C^m\) 范数中逼近。

定量地，对于任意固定 \(m\)，一旦 \(h\) 足够小便有
\[
 \max_{|\beta|\le m}\sup_d
    \|\partial_d^\beta(U_I-U_B)\|_{H^1(D)}\le C_m\sqrt{D_*},\qquad
 \|A_I-A_B\|_{C^m(S^2\times S^2)}\le C_m D_* .                     \tag{1}
\]
总场在各自实体内补零。常数对 \(k\) 的非共振正紧集统一。方向导数用有限张固定光滑图。共振分支的必要条件见 §5。

这给真实单束和静态量的互推。第 245 轮的实对称非局部模型虽能整核逼近，却不满足下面使用的补零弱式。不能把 (1) 当成任意尺度的逆向稳定性或一般同测排除。

## 2　静电势和零迹测试

记 \(p_J\) 为紧集 \(J\) 的平衡势，属于齐次能量空间，拟处处在 \(J\) 为一，\(0\le p_J\le1\)，能量等于容量，\(-\Delta p_J\) 是总质量为容量的平衡测度。对 \(J\subset K\)，梯度内积为 \(\operatorname{cap}J\)，因 \(p_K=1\) 在其电荷支撑拟处处成立。光滑 \(\Gamma\) 上
\(-\Delta p_B=\rho\,dS\)，由 Hopf 引理 \(\min_\Gamma\rho>0\)，\(\rho\) 光滑。

令 \(C=\bar B\cup\bar I\)。由容量次可加性及光滑外平行体的容量增量，
\[
 0\le\operatorname{cap} C-\operatorname{cap}B\le C_0 h,\qquad
 \|\nabla(p_C-p_I)\|_2^2=\operatorname{cap}C-\operatorname{cap}I
                              \le C_1 D_* .                        \tag{2}
\]
外平行体估计可将 \(\Gamma\) 的法线坐标在固定领内以位移 \(\delta\) 向外推，平滑截断到恒等，梯度和 Jacobian 改变 \(O(\delta)\)，将原平衡势送过去作试验。三角不等式给
\(\|\nabla(p_B-p_I)\|_2\le C_2\sqrt{D_*}\)。

对任一在 \(I\) 内为零的 \(H^1(D)\) 测试 \(\phi\) 和光滑密度 \(q\)，取 \(a\) 在 \(\Gamma\) 上等于 \(q/\rho\)，紧支于 \(D\)。则
\[
 \int_\Gamma q\phi=\int\nabla(p_B-p_I)\cdot\nabla(a\phi),\qquad
 \left|\int_\Gamma q\phi\right|
       \le C\|q\|_{C^1}\sqrt{D_*}\|\phi\|_{H^1(D)} .                \tag{3}
\]
第一式用 \(I\) 真光滑壁上的零迹。并非声称任意 \(H^1\) 迹都受同一小量控制。

## 3　无共振时的统一出射估计

记 \(P_k=\Delta+k^2\)。考虑 \(H^1_{\rm loc}\) 出射场 \(v\)，在 \(I\) 内为零，固定内球外解齐次方程，且对 \(I\) 内为零的全部 \(H^1(D)\) 测试有
\[
                  |\langle P_k v,\phi\rangle|
                         \le b\|\phi\|_{H^1(D)} .
\]
分布配对默认在源区插入固定截断。则对充分小 \(h\)，
\(\|v\|_{H^1(D)}\le C b\)，常数与 \(I\) 无关。若失败，取 \(h_j\to0\)，归一化后残差趋零。沿用[第 248 轮 §2](screen-248.md)的外球紧性、容量截断和能量等式，极限外域出射且外球虚通量为零，故在 \(B\) 外为零。与该轮不同，整张 \(\Gamma\) 可能隔开内部。由跨壁 \(H^1\) 及在 \(B\) 内的齐次方程，内部只可能是 Dirichlet 模。非共振使之为零，能量实部给归一化矛盾。若 \(k\) 变化只需极限频率非共振。

取 \(0\le\kappa\le1\) 在 \(\bar I\) 附近和 \(\Gamma\) 附近为一，支于固定内球。构造为
\(1-(1-\chi_\delta)(1-\eta)\)，其中 \(\chi_\delta\) 截去宽 \(\delta\) 管，在宽 \(2\delta\) 管外为零，\(\|\nabla\chi_\delta\|_\infty\le C/\delta\)。\(\eta\) 为 \(E_\delta\) 的容量截断，局部 \(H^1\) 范数至多 \(C\sqrt{\tau+\delta}\)。取 \(u=U_B^a\) 为任一方向的总场或其固定有限阶方向导数，\(u_I\) 为同一输入在 \(I\) 上的对应场。因 \(u\) 全壁零、分侧光滑，\(\|\kappa u\|_{H^1}\le C_m\sqrt h\)，包括交叉项 \(u\eta\nabla\chi_\delta\)。于是
\[
  e_a=u_I-u,\qquad v_a=e_a+\kappa u
\]
均出射，\(v_a\) 在 \(I\) 内为零。对上述测试，
\(P_kv_a\) 由 \(-q_B^a dS_\Gamma\) 和 \(P_k(\kappa u)\) 构成，\(I\) 壁项消失。由 (3) 有 \(b\le C_m\sqrt{D_*}\)，得 (1) 的场界。

取第二方向 \(b=-\omega\)。双线性外球 Green 公式和各自整壁零迹给
\[
 -4\pi(A_I-A_B)(\omega,a)
   =-\langle P_k e_a,e_b\rangle
       -\int_\Gamma q_B^a e_b-\int_\Gamma q_B^b e_a .             \tag{4}
\]
确实左侧等于 \(\langle P_k e_a,U_B^b\rangle-\langle P_k U_B^b,e_a\rangle\)，再用 \(\langle P_k U_I^a,U_I^b\rangle=0\) 展开。首项由局部 \(H^{-1}\) 和 \(H^1\) 界为 \(O(D_*)\)。两个积分均可把 \(e\) 换成 \(v\)，因 \(\kappa u\) 在 \(\Gamma\) 零迹，故再用 (3) 得同阶。分别对两输入微分同证，得到全核结论。

## 4　由任一单束向容量反推

沿一列单束远幅差在 \(V\) 分布收敛到零的序列，取方向和波数的收敛子列。§3 给补零场 \(u_j=U_{I_j}^{d_j}\) 有界，取弱 \(H^1\) 极限。外球光滑收敛与解析性给外部恰为极限 \(U_B^d\)。内部极限为零模或零，非共振时为零。极限场在整壁零迹，故能量式在极限仍取等。由强 \(L^2\)、外球 Cauchy 收敛及能量实部，得强 \(H^1\)，从而 \(P_{k_j}u_j\) 在局部 \(H^{-1}\) 强收敛至 \(q_B^d\,dS_\Gamma\)。

令 \(p_{I_j}\) 在齐次能量空间弱收敛至 \(p\)。对每个紧支光滑 \(\phi\)，
\[
 0=\langle P_{k_j}u_j,\phi(1-p_{I_j})\rangle
               \longrightarrow \int_\Gamma q_B^d\phi(1-p) .
\]
真壁平衡势给左侧为零。由[边界有限阶](exceptional-249.md)和单行波实相不恒零，\(q_B^d\) 零集的面积为零。正面积零集的密度点会消去每阶 Taylor 首项。故 \(p|_\Gamma=1\) 面积几乎处处。电荷配对及 Cauchy 不等式给
\[
 \operatorname{cap}B=\int_\Gamma\rho p
 =\int\nabla p_B\cdot\nabla p\le
     \sqrt{\operatorname{cap}B}\liminf_j\sqrt{\operatorname{cap} I_j}.
\]
取下极限实现子列即可。上界由 (2)，必要性得证。结合 (1) 得三项等价。

## 5　共振时仍然成立的必要条件

若极限频率为内特征值且单束仍然逼近，先分两种情况。

* 局部场无界。在固定外球内除以其 \(H^1\) 范数并取子列。归一化外极限零，内极限为非零内模 \(w\)。非零性由能量实部保证。仍有强 \(H^1\) 收敛。极限源现在是 \(-\partial_\nu w\,dS\)，由内侧边界有限阶其密度零集面积零。故容量饱和。
* 局部场有界。未归一化的内极限为某个内模 \(w\)，极限源密度为 \(q_B^d-\partial_\nu w\)。若它的零集面积为零，容量照旧饱和。全解析壁时，密度解析且不恒零。简单内根时可取一个消去 \(w\) 的实相，外场同相法导的零集面积零。非全解析重根时，若密度零集有正面积，某点有全阶相合，故方向在[第 249 轮 §4](exceptional-249.md)的全阶例外集中。该集上盒维数零。

**共振时逆向蕴含确实会失败。** [第 13 轮 §1 (2)](../audit-20261212/round-thirteen-shield.md)在第一内频的真实开孔薄壳序列给非零远幅差极限，同时闭包趋于整壁，除趋零小球外共壁。因 \(\operatorname{cap}\Gamma=\operatorname{cap}B\) 及容量次可加性，容量仍然饱和。无界能量和真实内模相消必须保留。这些是定性必要条件，下一步检验单束逼近如何控制容量误差。

**核查。** 独立 AI 复核了真实零迹测试的选取、互易符号、爆破的极限源和面积零要求。第 55、123、139 轮已用过平衡势测强荷的思路。本页把它用于不预设同测的单束闭包和双角估计，不将强荷测试本身算作新增原理。

**共振例外还有总量上界。** 固定非全解析 \(B,k\)。对每个不同的方向 \(d\) 可分别选自己的逼近列，取相对容量缺口上极限 \(\sigma_d\)。对任意有限组有
\[
                          \sum_d\sigma_d\le\lfloor r/2\rfloor ,
                     \qquad r=\dim E_B .
\]
只计正缺口并分别取实现子列，故 §5 只有有界分支。对各弱极限 \(p_d\)，由与 \(p_B\) 的梯度配对 \(\int_\Gamma\rho p_d=\lim\int p_B\,d(-\Delta p_{I_j})\le (1-\sigma_d)\operatorname{cap}B\)。故 \(\{p_d|_\Gamma<1\}\) 的归一化平衡质量至少 \(\sigma_d\)。在此集合几乎处处有 \(q_B^d=\partial_\nu w_d\)。同时取各个集合的面积密度点给全阶相等。由[第 249 轮 (2)](exceptional-249.md)任一点同时覆盖至多 \(\lfloor r/2\rfloor\) 个方向。积分即得结论，故正缺口的例外至多可数。这里 \(p_d\) 表示平衡势极限，不是入射。
