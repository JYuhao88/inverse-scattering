# 第 325 轮　任意固定对的局部相位余量，允许缺失窗口

[上一轮逐格转移](copy-324.md) · [投影面积](area-324.md) · [实核估计](sparse-322.md)

## 1　不设稀疏性的测度不等式

尺度、真实 \(q,p,\Phi,Y,H\) 同上轮。给参考件取半径 \(B\ge2\) 的直柱，轴坐标 \(t\)。任意有界参考件均可取这样的柱，不要求控制其长宽比。对每个整数 \(j\) 可自选实际测试集
\[
       E_j\subset(\partial H\cup\partial D)
                  \cap\{|t-j|\le M,\ |x|\le MB\},\qquad M\ge2.
\]
取有限多格，允许跳过任意格。若想扩大横向取样范围，可同时增大 \(B\)。给 \(E_j\) 上任意有限正测度 \(\sigma_j\)，取
\[
 \begin{aligned}
 a&=\sup_j \sigma_j(E_j),\qquad
 A=\sup_j\sup_{y\in\operatorname{supp}\sigma_j}(Y*\sigma_j)(y)<\infty,\\
 m_j^2&=\inf_{c_\pm\in\mathbb C}
       \int|p-c_+e^{it}-c_-e^{-it}|^2\,d\sigma_j,\qquad
 m^2=\sum_j m_j^2 .
 \end{aligned}
\]
可取带截断的平面投影面积，或取壁片上的平衡测度。无需 Gram 矩阵可逆。以 \(N=\|q\|_{H^{-1}}\) 记真实源量。若有同测，则
\[
   \boxed{\quad m\le C_M(\sqrt A+D_*\sqrt a\log B)\,N .\quad}                 \tag{1}
\]
一般可取 \(D_*=C B\)。若每个高四轴片壁容量至多 \(\eta\le1\)，则可取 \(D_*=C\sqrt\eta\)，无需先验 \(\eta\log B\) 小。特别在后者且 \(\eta\log B\) 足够小时，
\[
        m^2\le C_M(A+\eta a\log^2 B)\eta(2+l),                              \tag{2}
\]
其中 \(l\) 为参考件轴向跨度。绝对常数尚未优化。(1) 的一般形式用于估算方向及尺度代价，不保证在大 \(B\) 时非平凡。下文给能实际排除匹配的覆盖范围及可无隐常数核查的版本。

## 2　对偶测试与正交剩余

以 \(r_j\) 为 \(p\) 在 \(L^2(\sigma_j)\) 对上述两项之张成空间的正交余项，置 \(dg_j=r_j\,d\sigma_j\)。无论秩如何，
\[
 \langle g_j,e^{\pm it}\rangle=0,\qquad
 \langle g_j,p\rangle=m_j^2,\quad
 \|g_j\|_{\rm TV}\le\sqrt a\,m_j,\quad
 \|g_j\|_{H^{-1}}\le\sqrt A\,m_j .
\]
末式对 Yukawa 配对取绝对值，用 \(2|r_j(y)r_j(y')|\le |r_j(y)|^2+|r_j(y')|^2\) 即得。有限重叠给 \(\|\sum_j g_j\|_{H^{-1}}\le C_M\sqrt A\,m\)。因此完整复迹给
\[
       m^2 =\left\langle\sum_j g_j,\Phi*q\right\rangle,\qquad
       \left|\left\langle\sum_j g_j,Y*q\right\rangle\right|
                         \le C_M\sqrt A\,mN .                                 \tag{3}
\]

对 \(q_h=\theta_h q\) 沿用[三矩稿 (3)](copy-324.md)。没有小容量假设时用支于半径 \(B+1\) 的普通径向截断乘 \(\theta_h\)，其 \(H^1\) 范数及二范数均为 \(O(B)\)。两种情形都得 \(\|A_{0h}\|_1+\|A_{1h}\|_1\le D_* n_h\)，且 \(\sum n_h^2\le C N^2\)。记 \(n=|j-h|\)。对 \(W=\Phi-Y\) 采用上轮远格冻结分母的估计，\(n>C_M' B^2\) 时主项严格被 \(g_j\) 消掉。近格只有源侧一个弱导数，没有 \(1/r\) 的二阶问题。于是
\[
 |\langle g_j,W*q_h\rangle|\le C_M\sqrt a\,m_j D_* n_h\, w_{jh},\qquad
 w_{jh}=\begin{cases}
       (1+n)^{-1}, & n\le C_M' B^2,\\
       B^2/n^2,& n>C_M' B^2 .
    \end{cases}                                                            \tag{4}
\]
行和与列和均至多 \(C_M\log B\)，与缺失格的个数、位置无关。用带权 Cauchy 再交换求和，
\[
   \sum_j\Big(\sum_h w_{jh}n_h\Big)^2
       \le\left(\max_j\sum_h w_{jh}\right)
           \left(\max_h\sum_j w_{jh}\right)\sum_h n_h^2 .
\]
结合 (3) 即得 (1)。当 \(m=0\) 时不除以它。(2) 再用[第 322 轮实核界](sparse-322.md)的 \(N^2\le C\eta(2+l)\)，坐标平移改变片容量至多绝对倍数。

## 3　直接排除及角度代价

取[上轮面积稿](area-324.md)的投影窗口与归一化面积提升，只需在任意所选的格上满足其面积和盒条件。这里无需覆盖参考件相应片的横投影，也允许所选格在参考件轴向区间之外。写 \(d=\alpha e+bw\)，取 \(W_j\ge\eta\)。对每个这类窗口都有
\[
 m_j\ge c\,s_j,\qquad s_j=\min(1,bW_j+1-\alpha).
\]
当 \(b>0\) 时，去常相位的 \(p\) 是第一基向量加 \(s_j\) 倍第三基向量。扣掉任意前两项后，系数欧氏长度至少 \(s_j\)，故由统一 Gram 下界成立。\(b=0\) 时该式退化。面积稿的投影能量估计实际上对每个势值都一致，只要把一侧投影点固定，故 \(A\le C(1+\log_+(1/W_{\min}))\)。由 (2)
\[
 \boxed{\quad
 \frac{\sum_{\rm selected}s_j^2}{2+l}\le
     C(C_0,\gamma)\big(\eta(1+\log_+(1/W_{\min}))
                                 +(\eta\log B)^2\big).\quad}                 \tag{5}
\]
因而若 \(\eta\log B\to0\)，有正比例窗口的 \(bW_j\) 一致离零就排除同测。其余窗口可以全部没有投影，甚至局部真迹被完全遮蔽。当 \(\eta\log B\to0\)，并有比例一致离零的窗口满足 \(W_j\asymp B\) 时，假想同测方向仍须满足
\[
                         b B=O(\sqrt\eta+\eta\log B).
\]
这对非凸、横交和口袋均适用。相对上一轮撤去的是每格都要有测试片的要求，在近轴极限牺牲了强度。纯轴向 \(m=0\)，不能把此结论用连续性延到轴向。

## 4　可逐项算常数的固定对形式

在所选 \(E_j\) 上取任意有限复测度 \(g_j\) 满足两轴矩为零、Yukawa 能量有限。按任意方式选常数 \(c_{jh}^\pm\)，用真实 \(q_h\) 计算或界定
\[
 E_{jh}=\sup_{y\in E_j}
  \big| (W*q_h)(y)-c_{jh}^+ e^{it_y}-c_{jh}^- e^{-it_y}\big|.
\]
同测必须满足
\[
 \left|\left\langle\sum g_j,p\right\rangle\right|
 \le \left\|\sum g_j\right\|_{H^{-1}} N
                +\sum_{j,h}\|g_j\|_{\rm TV} E_{jh}.                          \tag{6}
\]
由 (3) 的第一步和逐项相消直接成立。此式的实用性取决于能否严谨包围 \(N,E_{jh}\)。可以取整片上的统一近似，不能把若干采样点误差视为上确界。对于任意固定几何，这给一个保留入射正交余量的必要条件。尚无理由认为每对不同障碍物都会违反它。

## 5　形式化核对的边界

[AxialMomentTest.lean](../../InverseScattering/AxialMomentTest.lean) 中 `probe` 只核验以实坐标写出的有限两符号轴向消去和归一化入射响应，`row`、`windows` 核验 (4) 后的有限权重行估计及双向和估计。[远端回执](../../experiments/devcloud/README.md)保留首次缺少导入的编译失败、补齐后的全量 4259 项通过和三项公理查询。迹、存在测度、弱导数、正交投影和散射结论均未形式化。上一轮两稿也已由另一份项目内 AI 审查复核相位、Gram 退化、纤维提升及远近误差。无外部同行评审。
