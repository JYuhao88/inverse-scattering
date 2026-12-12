# 第三十二轮　相对散射算子的两条谱支及入射方向集中

[本轮报告](round-thirty-two.md) · [局部恢复与横交](round-thirty-two-local.md) · [固定波数的两壁试验](round-thirty-two-joint.md)

**进展边界。** 仓库之前已有[相对分解](../relative-factorization.md)、[线性交叉速率](../relative-phase-crossing-rates.md)和[镜面对称、轴向入射、每个奇偶扇区恰二重的原子速率](../atomic-relative-phase-rate.md)。这里把两条奇异入射放在同一个无对称性空间，给出完整二重时的两条首项、入射子空间本身的极限和任意重数的反向延拓条件。第一节和外壁取迹写法用来衔接旧结果。谱参数的变化是对两张候选壁做辅助计算。原问题只假定一个波数、一个方向处有一次匹配。

## 1　从两壁到可计算的自伴算子

在三维取两个非空有界连通光滑声软体 \(I\Subset O\)，各自外域连通，夹层 \(\Omega=O\setminus\bar I\) 连通。所有实体法向由固体指向流体。令 \(\lambda=k^2,\lambda_0=k_0^2>0\)，后者是重数为 \(m\) 的夹层 Dirichlet 特征值。球面用总面积 \(4\pi\) 的面积元，密度 \(g\) 的入射场是 \(\int e^{ikd\cdot x}g(d)\,dS_d\)，总场在实体壁上为零，散射修正出射。令 \(F_i,F_o\) 给出 \(e^{ikr}/r\) 的远场系数。在入射坐标取
\[
 S_o=1+\frac{ik}{2\pi}F_o,\qquad B=S_o^*(F_i-F_o),\qquad
 C_\sigma(\lambda)=\operatorname{Re} B+\sigma\operatorname{Im} B .
\]
这里取算子的 Hermitian 实部和虚部。与旧稿右乘 \(S_o^*\) 的算子酉等价，因为 \(S_o\) 由通量守恒和 Fredholm 性为酉。下文固定充分大的正 \(\sigma\)。

令 \(\Gamma=\partial O,\ X=H^{-1/2}(\Gamma)\)，\(Q(\lambda)g\) 是外体物理总场的法导。对 \(p\in X\) 在内体外域解出射问题 \((-\Delta-\lambda)Y_p=p\,\delta_\Gamma\)，内壁零迹，记 \(A p=Y_p|_\Gamma\)。\(G\) 把外壁 Dirichlet 数据送到辅助出射远场。内体总场与两侧总场之差分别在夹层与外部拼成 \(Y_{Qg}\)，故
\[
 F_i-F_o=GAQ,\qquad Q=4\pi G^\dagger S_o,\qquad
 4\pi(C_\sigma g,g)=L_\sigma[Qg],\qquad
 L_\sigma[p]=(\Re+\sigma\Im)\langle Ap,p\rangle .
\]
配对对第一变量线性。第二式将外壁出射解与外体总场的共轭配对，利用总场出射系数 \(2\pi S_o g/(ik)\)。\(G\) 由 Rellich 单射，故 \(Q\) 像稠密。

外源单层势先在内壁校正到零迹，由两壁相离可知 \(A\) 是自由单层迹加光滑化项，随正 \(\lambda\) 局部解析。自由层减去 Laplace 层后的核在壁面乘积空间为 Lipschitz，属于混合 \(H^{1/2,1/2}\)，因而给紧扰动。Laplace 层的能量是全空间梯度平方积分，利用紧支迹提升测试其分布 Laplacian 可得对 \(X\) 范数平方的正下界。再有
\[
 \Im\langle Ap,p\rangle=k\|GAp\|^2,\qquad
 T=\ker A(\lambda_0)=\{\partial_{\nu_O}v:v\text{ 是夹层模态}\}.
\]
后式由外部零迹唯一性与模态延零双向得到。虚部半正定且零空间为 \(T\)，故两 Hermitian 部分均消去 \(T\)。\(L_\sigma(\lambda_0)\) 在 \(T^\perp\) 上一致正定。否则可令 \(\sigma\to\infty\)，取使二次型至多 \(o(1)\) 的单位向量列，其虚部趋零，弱极限同时在 \(T,T^\perp\)，与 Laplace 层正性加紧扰动矛盾。

设 \(p\in T\) 对应唯一模态 \(v_p\)，\(r\perp T\)。固定 \(p\) 对 \(\lambda\) 微分，夹层内 \((\Delta+\lambda_0)Y'_p=-v_p\)，对 \(\bar v_p\) 用 Green 公式得 \(\langle A'p,p\rangle=\|v_p\|^2\)。于是
\[
 L_\sigma(\lambda_0-t)[p+r]=-t\|v_p\|^2+L_\sigma(\lambda_0)[r]
 +O(t^2\|p\|^2+|t|\|p\|\|r\|+|t|\|r\|^2).
 \tag{1}
\]
\(t>0\) 充分小时恰有 \(m\) 个负方向，\(t<0\) 充分小时无负方向。稠密像将严格负的有限维空间保留下来，故紧自伴算子 \(C_\sigma\) 也有同样的负指数。记其负特征值的模为 \(\mu_1(t)\ge\cdots\ge\mu_m(t)>0\)。在整个负谱子空间上，\(g\mapsto P_TQ(\lambda_0-t)g=p\) 为同构，并且
\[
 \|r\|\le C\sqrt{t}\|p\|,\qquad
 -4\pi(C_\sigma g,g)\le t\left(\|v_p\|^2+O(\sqrt t)\|p\|^2\right).
 \tag{2}
\]
这里没有假定角变量紧算子在零点有谱隙。

[Danus 事实 e5ed33f332f147fb](../../experiments/danus/signed-runs/round32-pencil/e5ed33f332f147fb.md) · [审稿](../../experiments/danus/signed-runs/round32-pencil/verification.json)

## 2　两种入射的最小代价

把原点取在 \(O\) 内。对 \(z\cdot z=1\) 的复方向，\(\delta_z\) 仅指按实正交球谐的齐次多项式延拓后在 \(z\) 处取值的形式系数。非实方向不被当作球面分布。以 \(Q_z\) 表示指数入射的实际法导，\(P_L\) 表示截至 \(L\) 阶的球谐投影。对固定 \(h\in L^2(S^2)\) 写
\[
 a(\beta)=\beta_1\delta_z+\beta_2(\delta_{-\bar z}+h),\qquad
 p(\beta)=\beta_1 Q_z+\beta_2(Q_{-\bar z}+Q(\lambda_0)h).
\]
设 \(2N\log N=\log(1/t),\ N>1,\ L_\pm=\lfloor N\pm N/\sqrt{\log N}\rfloor\)。加法公式和 Legendre 积分表示给出
\[
 \begin{split}
 \|P_La(\beta)\|^2&=(1+o(1))D_L^2|\beta|^2,\\
 D_L^2&=\sum_{\ell=0}^L\frac{2\ell+1}{4\pi}\,P_\ell^{\rm Leg}(1+2|\Im z|^2),\\
 D_L&=(L+1)/\sqrt{4\pi}\quad(z\text{ 实}),\\
 \log D_L&=L\operatorname{arsinh}|\Im z|+O(\log(L+2))\quad(z\text{ 非实}).
 \end{split}
\]
非实对角项取 \(z\cdot\bar z\)，交叉项只取 \(z\cdot(-z)=-1\)，故交叉和为 \((-1)^L(L+1)/(4\pi)\)。固定的 \(h\) 不改变主阶。

以下两式把同一对双壁模式与角向有限维检验连接起来。对某个 \(c>0\)，记 \(\eta_N=\exp(-cN\sqrt{\log N})\)。
\[
 \begin{split}
 \|Q(\lambda_0)P_{L_+}a(\beta)-p(\beta)\|_X &\le \sqrt t\,\eta_N |\beta|,\\
 \|Q(\lambda_0)g-p(\beta)\|_X\le C\sqrt t
       &\Longrightarrow \|P_{L_-}(g-a(\beta))\|_2\le\eta_N .
 \end{split} \tag{3}
\]
球面展开的径向项 \(j_\ell(k_0r)\) 在固定有界半径上是 \((k_0r)^\ell(1+O(1/\ell))/(2\ell+1)!!\)。因而在包围球内截断的场误差为 \(e^{-L\log L+O(L)}|\beta|\)，内部估计和外域 DtN 连续性给第一式。反向用外壁法导的出射单层势在 \(O\) 内恢复入射波。取内球，在外半段半径上积分径向项平方，正交性使低频系数误差至多为 \(e^{L\log(L+1)+O(L+1)}\) 乘迹误差。取两种截断，即得 (3)。这个代价估计本身只用一壁。

[Danus 事实 aa7b4c8da7301a39](../../experiments/danus/signed-runs/round32-price/aa7b4c8da7301a39.md) · [审稿](../../experiments/danus/signed-runs/round32-price/verification.json) · [首次网关失败](../../experiments/danus/signed-runs/round32-price/gateway-error/receipt.json)

## 3　无对称性时完整的两条速率

假设在 \(k_0\) 处两体对同一束真实平面波 \(e^{ik_0d\cdot x}\) 给出全方向相等的复远场。记内体总场在夹层的限制为 \(w\)，
\[
 M=\int_\Omega |w|^2,\qquad B_0=\int_\Omega w^2 .
\]
对任意 \(m\)，必有
\[
 \liminf_{t\downarrow0}\frac{N^2\mu_j(t)}t
      \ge M+(-1)^{j-1}|B_0|>0,\qquad j=1,2. \tag{4}
\]
**若完整重数为二，两个下极限都是真极限且取等号。** 令 \(\mathcal P_t\) 为合并的负谱正交投影，\(\mathcal K_N\) 为截至 \(\lfloor N\rfloor\) 阶的两列 \(\delta_d,\delta_{-d}\) 所张空间的正交投影，则
\[
             \|\mathcal P_t-\mathcal K_N\|_{\rm op}\longrightarrow0 . \tag{5}
\]
任取该负空间的正交归一基，其密度模平方之和乘球面面积元，弱收敛到 \(\delta_d+\delta_{-d}\)。没有规定单个特征向量如何选相，也不要求两个首项互异。

若在 \(m=2\) 处改为非实 \(z\) 的单指数匹配，结果为
\[
   \lim_{t\downarrow0} \frac{\log(\mu_j(t)/t)}N=-2\operatorname{arsinh}|\Im z|,
   \qquad j=1,2 . \tag{6}
\]
因此在 \(m=2,r=1\) 候选，谱支能区分稳定线的实、复两种情形。它仍需另外证明实速率和集中规律无法同时实现。

**证明。** \(\bar w\) 对应的入射是 \(e^{-ik_0\bar z\cdot x}\) 加光滑 Herglotz 波。取密度 \(h\) 使入射球面项 \(-2\pi h(-\omega)/(ik_0)\) 消去共轭散射场的入射球面项，剩余修正出射。两侧使用同一 \(h\)，来自原有远场的相等。若 \(w,\bar w\) 相关，沿与 \(\Re z\) 不垂直且与 \(\Im z\) 点积非正的射线，比对无穷远振荡即矛盾。故 \(\beta\mapsto\beta_1 w+\beta_2\bar w\) 的质量矩阵严格正定，特征值即 \(M\pm |B_0|\)。

取 \(g=P_{L_+}a(\beta)\) 作试探。由 (3) 及 \(Q\) 的变化为 \(O(t)\)，迹误差为 \(o(\sqrt t)|\beta|\)。于是
\[
 -4\pi(C_\sigma g,g)=t\left(\|\beta_1w+\beta_2\bar w\|^2+o(1)|\beta|^2\right).
\]
对最佳直线及整个平面用极小极大原理得 (4) 及 (6) 的下界。若 \(m=2\)，负谱空间任一单位向量在 (2) 中的 \(p\) 都可写成 \(p(\beta)\)，\(\beta\) 有界。由 (3) 反向得 \(D_{L_-}|\beta|\le1+o(1)\)。在 (2) 中对全空间取上界，再限制 \(\beta\) 垂直于一个最大质量特征向量取上界，分别给出两条逆向不等式。

实方向下设 \(P\) 为两试探张成空间的投影。其上 \(-C_\sigma\) 的迹是 \(t(2M+o(1))/N^2\)。若 \(g_j\) 是负谱正交归一特征基，这个迹至多为 \(\sum\mu_j\|Pg_j\|^2\)，而 \(\mu_2\ge ct/N^2\)。故 \(\sum\|(1-P)g_j\|^2=o(1)\)，两秩相同给出投影差范数收敛。将 \(L_+\) 换为 \(\lfloor N\rfloor\) 且舍去 \(h\) 只引起 \(o(1)\) 投影差。最后用
\[
 (1-x)\sum_{\ell=0}^{L}(2\ell+1)P_\ell^{\rm Leg}(x)
       =(L+1)(P_L^{\rm Leg}(x)-P_{L+1}^{\rm Leg}(x))
\]
说明归一化评价核的质量集中在自己的极点，两个核渐近正交。平移坐标引起的光滑单位相位在各集中核上渐近等于一常数，因此结论与坐标中心无关。

[Danus 事实 3a2ef7744c8d8224](../../experiments/danus/signed-runs/round32-cusp/3a2ef7744c8d8224.md) · [审稿](../../experiments/danus/signed-runs/round32-cusp/verification.json)

## 4　任意重数的反向定理

给定 \(s\ge0\)。对所有小 \(t>0\) 有 \(\mu_m(t)\ge c\,t(1+N)^{-2s}\)，当且仅当**每个**夹层模态 \(v\) 都有唯一的球面分布入射 \(a_v\)，能使内体总场限制为 \(v\) 且两体远场相同，并满足
\(\|P_La_v\|_2=O_v((1+L)^s)\)。\(s=0\) 等价于全部可由 \(L^2\) 密度实现。\(s=1\) 容许点质量，也容许其它分布。

从入射到谱下界，用任意一组正交归一模态的入射截断作 \(m\) 维试探即可。反过来用 (2) 中的同构，对每个单位模态 \(v\) 取唯一 \(g_t\) 使 \(p=\partial_{\nu_O}v\)，则
\[
 \|g_t\|=O((1+N)^s),\qquad
 \|Q(\lambda_0)g_t-p\|_X=O(\sqrt t).
\]
用 (3) 的低频反演估计比较任意两个 \(g_t\)，每一阶系数均有极限。记其序列为 \(a_v\)。在 \(N=2L\) 与极限比较，低阶差至多为 \(e^{-L\log L+O(L)}\)，所以极限系数有要求的多项式部分和界。它给出真正的分布，尾部对物理场的影响按阶乘衰减，故 \(Q(\lambda_0)a_v=p\)。[物理延拓定理](index.html#38a289491f02e7c9)给出唯一性和两壁匹配。

若进一步所有 \(a_v\) 都是有限复测度，把
\[
 H[v]=\sum_{\xi\in S^2}|a_v(\{\xi\})|^2
\]
视为夹层质量内积下的二次型，特征值按递增记为 \(\gamma_j\)，则
\[
             \boxed{\qquad \frac{t}{N^2\mu_j(t)}\longrightarrow\gamma_j,
                 \qquad j=1,\ldots,m .\qquad}                        \tag{7}
\]
事实上由 Legendre 恒等式，除以 \(N^2\) 的两种截断核均一致有界，在对角线上趋于 \(1/(4\pi)\)，其余点趋于零。对乘积测度积分，得到两个截断 Gram 型同时趋于 \(H/(4\pi)\)。试探空间上的商 \(t\|g\|^2/[-N^2(C_\sigma g,g)]\) 给各项上界。真实负谱空间的逆像 \(g_t(v)\) 在 \(L_-\) 以下与 \(a_v\) 相差 \(o(1)\)，(2) 给该商下界 \(H[v]-o(1)\)。有限维单位球上估计一致，故可用极小极大原理，包括 \(\gamma_j=0\) 的情形。若全部模态已知有测度入射，而 (7) 只有一项正，则单平面波和它的校正时间反演所需的两个独立原子列不能同时存在。

[Danus 事实 8871c9f0acffa300](../../experiments/danus/signed-runs/round32-inverse/8871c9f0acffa300.md) · [审稿](../../experiments/danus/signed-runs/round32-inverse/verification.json) · [初稿退回](../../experiments/danus/signed-runs/round32-inverse/original/verification.json)。初稿依赖前驱定义，修订后在命题内列全几何、算子及归一化，并在末端范数比较显写加性误差。

[Lean](../../InverseScattering/RelativeSpectralFloor.lean)验证负空间投影后的单射性、加权投影缺失量、两次恢复差、混合余项吸收、谱下界到逆像代价及 Legendre 递推求和。层势、解析依赖、极小极大及渐近极限为纸笔证明。
