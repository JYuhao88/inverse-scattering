# 第三十八轮　横向二次型与整簇不辐射邻域

[研究报告](round-thirty-eight.md) · [动量切点](round-thirty-eight-physical.md) · [对抗实例](round-thirty-eight-attack.md) · [任意接触的两壁拼接](round-thirty-eight-assembly.md)

## 1　一个实方向上的必要条件

[事实 e452c334e7049cdf](../../experiments/danus/signed-runs/round38-trans/e452c334e7049cdf.md) · [文字核验 994f64c840c87f30](../../experiments/danus/signed-runs/round38-trans/verification.json)

用真实的光滑实体 \(D\)，外域连通，外法向为 \(\nu\)。\(G_D\) 把出射外域 Dirichlet 数据映到按 \(e^{ik|x|}/|x|\) 归一的振幅。对实密度空间 \(X\) 中的 \(f\) 定义
\[
 A_f(\omega)=-\frac1{4\pi}\int_{\partial D}e^{-ik\omega\cdot x}f(x)\,dS,
 \qquad
 C_b(f)=k^{-2}\|G_D((b\cdot\nu)f)\|_2^2-\|(\omega\cdot b)A_f\|_2^2.
\]
所有范数都在实观测球上。对任一实 \(b\)，这是 \(X\) 上的实二次型。固定 \(f\) 时也写成 \(b^TC(f)b\)。第一项由实际外域算子 \(K_D=kG_D^*G_D\) 确定。不能用自由选取的正核替代。

设入射 \(p_z=e^{ikz\cdot x}\)，\(z=x_0+iy_0,\ z\cdot z=1\) 双线性。若物理总场 \(U\) 的法导 \(q=u+iv\) 的两相都属于 \(X\)，则 \(u,v\) 独立。旋相后若有一相法导恒零，该实相的 Cauchy 数据全零，延拓后与沿 \(x_0\) 射线上的纯振荡矛盾。由内侧入射场、外侧负散射修正拼接，实际散射远幅为 \(A_q\)。记
\[
 t=\int|A_q|^2>0,\qquad M=\int\omega |A_q|^2,\qquad |M|<t .
\]
前一严格性来自 Rellich 及指数处处不为零，后一严格性来自振幅非零的开集。

对实 \(b\)，场 \((\partial_b-ikb\cdot z)U\) 出射，在壁上取值 \((b\cdot\nu)q\)，振幅为 \(ik b\cdot(\omega-z)A_q\)。将其平方积分。左边的两相交叉项为零，因为 \(G_D^*G_D\) 是实对称的。右边二阶角矩中的交叉项也为零，因为实源有反足共轭性且权重为偶。一次角矩通常没有这一性质。因此
\[
 C_b(u)+C_b(v)=t[(b\cdot x_0)^2+(b\cdot y_0)^2]
                          -2(b\cdot x_0)(b\cdot M).
\]
凡 \(b\perp x_0,y_0\)，左边恒零。取由两相组成的基，限制矩阵无迹，故只能为零或不定。

* 指定实轴 \(d\) 时，一个 \(0\ne b\perp d\) 使 \(C_b\) 半定且核维数不超过一，已能排除匹配。若这样的 \(b\) 遇到每个过原点平面，则排除全部实轴。若每个非零 \(b\) 都符合，则连复方向也排除。
* 两壁把同一模态向量送到各自物理壁上的实密度。将各 \(C_b\) 拉回后，以上检验还允许在不同横向、不同壁上取任意实线性组合。同一个 \(S=uu^T+vv^T\) 必须在迹配对下消去它们，\(S\) 为秩二半正定。这里用的是模态坐标。二重时 \(S\) 正定，横向二次型的所有系数矩阵合起来至多张成二维。无法为不同的 \(b\) 换用不同的相位平面。
* 已知匹配时，还能取到全部二阶角矩而无需要求 \(b\) 横向。令 \(L=t(C(u)+C(v))+MM^T\)，则
\[
 L=(M-tx_0)(M-tx_0)^T+t^2y_0y_0^T .
\]
\(M-tx_0\) 沿 \(x_0\) 的分量非零，故实方向秩一，非实方向秩二。若 \(y_0\ne0\)，以两列围成的面积平方除以迹给出第二个非零特征值的下界
\[
 \lambda_2(L)\ge
 t^2 |y_0|^2\frac{(|x_0|-1)^2}{(|x_0|+1)^2+|y_0|^2}.
\]
对[上轮交替型](round-thirty-seven-skew.md)的任意有序实二模态基，令 \(\delta=\det[u,v]\)。直接取两个方向的主子式得
\[
 k^6\{L(b,b)L(c,c)-L(b,c)^2\}
    = t^2\delta^2\Omega_D(T_b,T_c)^2.
\]
**在已经假定有稳定线时，最后的秩判据与交替量判据等价。** 本轮可以额外排除的对象来自对实际模态空间逐方向检验，以及下节直接排除稳定线。没有证明给定任意严格嵌套双壁都能找到所需的半定组合。[Lean 证明](../../InverseScattering/TransverseRadiation.lean)以两类辐射配对式为前提。

## 2　不用知道 \(z\) 的一致排除

[事实 cc43ca1adefd8508](../../experiments/danus/signed-runs/round38-uniform/cc43ca1adefd8508.md) · [文字核验 ae174c30474f5f40](../../experiments/danus/signed-runs/round38-uniform/verification.json)

在光滑严格嵌套 \(I\Subset O\) 及其连通夹层上，\(w\) 遍历完整复 Dirichlet 本征空间，\(f_w\) 为外实体法导，\(F_w=S_O^+f_w|_O\)，\(A_w\) 为负单层远幅。取 \(B_0\Subset O\) 内球，在 \(w\) 的体积 \(L^2\) 单位球面和 \(a\in\mathbb C^3\) 的 Hermitian 单位球面上分别取极值。设有模态时令
\[
 \sigma=\min_{a,w}\|G_O((a\cdot\nu)f_w)\|_2,\quad
 \tau=\max_w\|A_w\|_2,\qquad
 B=\frac{\max_{a,w}\|\partial_a F_w\|_{L^2(B_0)}}
         {\min_w\|F_w\|_{L^2(B_0)}} .
\]
\(B\) 的分母正，因为内部零单层势给外域零解再给零法导。\(\sigma>0\) 来自实际出射解的单射性及壁片 Cauchy 唯一性。任一非零复方向的实部或虚部沿支撑法向有非零分量。

如果 \(\partial_a F_w=F_v\)，那么 \(\|v\|\le B\)。在外域取单层势之差 \(S_O^+ f_v-\partial_a S_O^+ f_w\)。法向跳跃给它的边值为 \((a\cdot\nu) f_w\)，振幅为 \(-A_v+ik(a\cdot\omega) A_w\)。于是
\[
 \boxed{\quad\sigma>(k+B)\tau\quad\Longrightarrow\quad
   \{F\in E:\partial_a F\in E\}=0 \quad (0\ne a\in\mathbb C^3).\quad}
\]
这排除了任何一次非零方向的返回，包含返回到别的列的情况。比只排除纯平面波强。

**整簇结论。** 若基准双壁在 \(k_0^2\) 的全部夹层模态单层远幅都为零，则上述排除对两张壁与波数的一个联合邻域成立。允许任意小光滑图扰动和完整重数跳变。若新夹层不共振则直接排除。

证明时把归一模态拉回同一光滑夹层。固定 Dirichlet 估计逐阶吸收微扰算子，紧嵌入与对角子列给出闭域上光滑收敛到基准单位模态。不需追踪穿过重根的一支本征函数。于是 \(\tau\to0\)，\(B\) 一致有界。若 \(\sigma\to0\)，抽方向和模态子列，真实出射振幅收敛到基准壁上相应非零输入的振幅，与单射性矛盾。这里的连续性可在固定大球上用精确球面 DtN 截断证明。其第 \(l\) 级乘子为 \(-(l+1)/R+O((l+1)^{-1})\)，误差在正紧频带一致，故随频率在迹到对偶迹的范数下连续。拉回后的变分算子在极限为可逆 Fredholm 算子，逆扰动、边界提升和球面 Green 表示给所需振幅收敛。上方的事实原文给出级数估计。

[两类严格构造](round-thirty-eight-attack.md)和[大椭圆构造](round-thirty-eight-physical.md)的球壳起点都满足整簇假设。因而只要扰动足够小，均没有任何复平移返回。**用这些起点作局部调形，虽能校准多项低阶物理量，却不可能找到稳定线。** 这给反例搜索划出了实际禁区。只知道基准处一部分模态不辐射时，\(\tau\to0\) 的理由消失，不能照用。
