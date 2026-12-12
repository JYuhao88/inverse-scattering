# 第三十轮　两壁辅助出射解的辐射耗散差

[上轮横截面](round-twenty-nine-slice.md) · [原子与 Herglotz 通道](round-three-pressure.md) · [前一项有限阶实性检验](round-twenty-seven-filter.md)

**结论。** 对严格嵌套并且夹层恰二重共振的两体，把两份实模态在两壁分别取微分后的值迹。以这些值迹作辅助出射 Dirichlet 问题，得到两个远场 Gram 矩阵。二者之差给出一列不输入照明方向的实对称矩阵 \(H_N\)。若匹配成立，每一阶的正、负惯性指数都相等，且二者都趋于无穷。第一与第三个奇异值 \(s_1,s_3\) 满足
\[
 \begin{array}{ll}
 s_1(H_N)s_3(H_N)\asymp (N+1)^2
     &\text{实方向匹配},\\[2mm]
 \displaystyle\lim_{N\to\infty}
 [s_1(H_N)s_3(H_N)]^{1/(2N)}
 =\exp(\operatorname{arsinh}|\Im z|)
     &\text{复方向指数匹配}.
 \end{array}                                                     \tag{1}
\]
奇异值按非增顺序计重数。用 \(s_1s_3\) 是为了涵盖最高次评价系数恰好为零的分支。还有逐阶可检验的上界，见 (9)。

[英文命题与证明](../../experiments/danus/signed-runs/round30-slice/proposal.json) · [Danus 事实 44619a1ba715f368](../../experiments/danus/signed-runs/round30-slice/44619a1ba715f368.md) · [独立 AI 核验 fc9f437951061ca1](../../experiments/danus/signed-runs/round30-slice/verification.json) · [首次 HTTP 500 回执](../../experiments/danus/signed-runs/round30-slice/gateway-error/receipt.json)

第 1 至 5 节为 Danus 文本核验通过的数学推导，未作 Lean 内核验证。第 6 节标明另外推得的结论。

这里保留原题的单束照明。辅助 Dirichlet 问题只依赖假想的两张壁和夹层模态，无法直接从一组远场观测读取。构造避开了上轮沿横截面的高频余项，但没有推出那些局部读数的误差为零。下文始终固定波数 \(k\)，增长的是试验多项式的阶数 \(N\)。

## 1　矩阵的定义

取三维有界连通光滑体 \(I\Subset O\)，两者各自外域连通，夹层 \(\Omega=O\setminus\bar I\) 连通。固定 \(k>0\)，设 \(k^2\) 处的完整实 Dirichlet 特征空间二维，取任意实基 \(w_1,w_2\)。各自实体法向 \(\nu_D\) 指向其外域，两壁均取夹层侧模态的导数。记 \(\gamma_D\) 为值迹，\(\Lambda_D\) 为同一法向约定的外部出射 Dirichlet 到 Neumann 算子。

取任意有限一列实常系数微分算子 \(P\)，对每个算子都保留 \(P w_1,P w_2\) 两项。给定其中任意 \(f\)，求取外部出射场，使它在 \(\partial D\) 的 Dirichlet 迹为 \(\gamma_D f\)。记其远场为 \(A_D[f]\)，归一化用 \(e^{ikr}/r\)。壁值只用原模态的法向一阶迹、其切向导数、零 Dirichlet 条件与 Helmholtz 方程递推即可恢复。定义
\[
 H(f,g)=k\Re\int_{S^2}
   \left(\overline{A_O[f]} A_O[g]-\overline{A_I[f]} A_I[g]\right)\,dS.
                                                                    \tag{2}
\]
取正交归一于球面面积元 \(dS\) 的实球谐，对应的齐次调和多项式为 \(Y_{lm}\)。对
\[
 P=k^{-l}Y_{lm}(\partial),\quad 0\le l\le N,\quad -l\le m\le l
\]
构成的矩阵记为 \(H_N\)，维度 \(2(N+1)^2\)。零阶对应原模态的零迹，可以保留全零行列。

为同时检查实、复指数，设两体就同一入射 \(p_z(x)=e^{ikz\cdot x}\)，\(z\cdot z=1\)（双线性平方）匹配，均为零 Dirichlet 迹、Sommerfeld 出射修正，完整复远场相同。原题取 \(z=d\in S^2\)。内体总场 \(U=p_z+s\)，远场 \(A\)。Rellich 与唯一延拓给出 \(U\) 在 \(O\) 外也是对应总场，故在 \(\Omega\) 内
\[
 U=c_1w_1+c_2w_2,\qquad J=[\Re c,\Im c].
\]
\(J\) 可逆。沿 \(\Re z/|\Re z|\) 的实射线，\(U,\bar U\) 的振荡首项为 \(e^{\pm ik|\Re z|r}\)。这排除任何非零复组合在无穷远趋零，再用唯一延拓即可。\(A\) 解析且非零，否则 \(U=p_z\) 在物理壁上不能为零。由总场向实体补零的单层势表示，
\[
      A(\omega)=-\frac1{4\pi}\int_{\partial O}
         e^{-ik\omega\cdot x}\partial_{\nu_O}(c_1w_1+c_2w_2)\,dS_x .       \tag{3}
\]

## 2　为什么正负惯性必相等

对夹层内的复 Helmholtz 解，设其至壁光滑，取**复双线性**型
\[
 K(f,g)=
 \left[\int_{\partial D}\gamma_D f
     (\Lambda_D\gamma_Dg-\partial_{\nu_D}g)\,dS\right]_{D=I}^{D=O}.
                                                                  \tag{4}
\]
方括号取外壁值减内壁值。外部 Green 互易与夹层 Green 公式使 \(K\) 对称。由出射通量与实极化，对实 \(f,g\) 有 \(H(f,g)=\Im K(f,g)\)。

因两壁零迹与对称性，\(K(f,U)=K(f,\bar U)=0\)。对实常系数 \(P\)，场
\(P U-P(ikz)U\) 消去入射，在两体的外域均出射，值迹和 \(P U\) 相同。这里 \(P(\lambda)\) 指将微分变量换成 \(\lambda\) 所得多项式。因此
\[
                 K(f,PU)=0\quad\text{对每个 }P .
\]
写 \(u=\Re U,\ v=\Im U\)。令 \(p(\omega)=P(ik\omega)\)，另一算子 \(Q\) 对应 \(q\)。记
\(B(p,q)=K(P\bar U,Q\bar U)\)。按先 \(u\) 再 \(v\) 排列，用 \(K(f,Pv)=iK(f,Pu)\) 得
\[
 K=\tfrac14\begin{pmatrix} B&iB\\iB&-B\end{pmatrix},\qquad
 H=\tfrac14\begin{pmatrix} \Im B&\Re B\\\Re B&-\Im B\end{pmatrix}.       \tag{5}
\]
右侧实矩阵与 \((x,y)\mapsto(-y,x)\) 反交换，故正、负惯性指数相等。把 \((x,y)\) 视为 \(x+iy\)，它对应反线性映射
\((i/4)\bar B(x-iy)\)。平方时用 \(B^\mathsf T=B\)，得到 \(B^*B/16\)。所以 \(H\) 在这一基中每个奇异值是 \(B\) 的奇异值除以四并重复两次。回到原实基，作 \(J^{-1}\) 在模态指标上的合同变换，惯性不变，逐个奇异值的比例落在
\([\|J\|^{-2},\|J^{-1}\|^2]\) 内。这里无需假设基正交。

## 3　两壁之差为什么有无限秩

对 \(h\in L^2(S^2)\)，记 \(F_D h\) 为入射
\(H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega\)
对应的散射远场，写 \(F=F_I-F_O\)。

首先，\(F\) 单射。否则存在非零 \(h\) 匹配。相应内体总场在 \(\Omega\) 中属于
\(\operatorname{span}_{\mathbb C}\{U,\bar U\}\)，从而在内体的整个外域都是同一组合。对此入射，实无穷远的场一致趋零，因为光滑密度时球面积分衰减，一般 \(L^2\) 密度可用光滑近似控制一致误差。第 1 节的射线排除了非零组合。于是 \(H_h\) 为整出射解而恒零，Fourier 单射给 \(h=0\)。

其次，
\[
                           \|F\|\le4\pi/k .
\]
光滑密度的入射在大球上出、入两项振幅分别为
\((2\pi/(ik))h(\omega)\) 与 \(-(2\pi/(ik))h(-\omega)\)，相应径向展开由球面驻相得到。总场虚通量为零，故 \(1+ik F_D/(2\pi)\) 为等距映射，相减并用稠密性即可。

令
\[
 W(\omega)=\overline{A(-\omega)},\qquad \eta=-\bar z,\qquad
 h_p(\omega)=-\frac{ik}{2\pi}W(\omega)(p(\omega)-p(\eta)).
\]
由共轭紧支单层势微分，
\(V_p=P\bar U-p(\eta)\bar U\)
只有入射型球波，其振幅为
\((p(-\omega)-p(\eta))\overline{A(\omega)}\)。
因此 \(V_p-H_{h_p}\) 出射。在 \(D\) 外，\(V_p\) 减去 \(H_{h_p}\) 对应的物理总场，正是迹为 \(\gamma_D(P\bar U)\) 的辅助出射解。

在 (4) 中把两个自变量换成 \(V_q,V_p\)。相应的第二项残差为物理总场法导的负值。由于此物理总场有零迹，积分成为内壁减外壁的双线性 Green 通量。移至同一个大球，第二项的场差为远场 \(Fh_p\) 的出射场，第一项的出射部分不贡献。对入射 \(e^{ik\omega\cdot x}\) 与远场 \(A_0\) 的出射解，按 \(\int(v\partial_\nu w-w\partial_\nu v)\) 的顺序，Green 通量为 \(-4\pi A_0(-\omega)\)。于是
\[
         B(p,q)=-4\pi\int_{S^2}h_q(\omega)(Fh_p)(-\omega)\,dS_\omega.   \tag{6}
\]
此处是双线性配对，不能将 \(h_q\) 取共轭。

把 (6) 中 \(h_p,h_q\) 换为
\(-ikWp/(2\pi),-ikWq/(2\pi)\)，得有界复双线性型 \(C\)。
球面多项式中在 \(\eta\) 取零的子空间稠密，因为它包含 \((\omega_1-\eta_1)\) 乘全体多项式，乘子几乎处处非零。在该子空间上 \(B=C\)，所以 \(C\) 对称。又 \(W\) 解析非零，乘法算子单射且值域稠密。用 \(F\) 的单射性可知 \(C\) 无非零根基。

记 \(\ell(p)=p(\eta),\,L(p)=C(1,p),\,b=C(1,1)\)。式 (6) 等价于
\[
          B=C-\ell\otimes L-L\otimes\ell+b\ell\otimes\ell .           \tag{7}
\]
在每个多项式截断上，修正项的秩至多二。由于 \(C\) 无非零根基且球面多项式稠密，有限截断秩趋于无穷。事实上，任一有限非奇异子式都可用两组多项式近似。因此 \(B\) 的截断秩也趋于无穷，(5) 的正负惯性指数均无界。

## 4　两项奇异值乘积消除首项退化

球谐算子对应的 \(p=i^lY_{lm}\) 在复 \(L^2\) 下正交归一。记 \(E_N=\|\ell|_{\deg\le N}\|\)。实 \(\eta\) 时由加法公式
\[
                          E_N=(N+1)/\sqrt{4\pi}.
\]
若 \(\eta\) 非实，取实正交坐标写作
\(\eta=\cosh\tau\,e_1+i\sinh\tau\,e_2,\ \tau=\operatorname{arsinh}|\Im z|\)。
测试 \((\omega\cdot e_1-i\omega\cdot e_2)^N\)，其球面模不超过一，在 \(\eta\) 取 \(e^{N\tau}\)。反向将任意 \(p\) 限于大圆
\(\omega=\cos t\,e_1+\sin t\,e_2\)。至多 \(2N+1\) 个 Fourier 系数，每个不超过球面模上界，后者由实点评价公式控制。取 \(t=i\tau\)，得
\[
 \frac{e^{N\tau}}{\sqrt{4\pi}}\le E_N\le
 \frac{(2N+1)(N+1)}{\sqrt{4\pi}} e^{N\tau}.                         \tag{8}
\]
两种情形都有 \(E_N\to\infty\)。

令 \(\sigma_j\) 为 \(B\) 的 \(N\) 阶截断奇异值。由 (7) 有 \(\sigma_3=O(1)\)。在单位球上选 \(\ell(u_N)=E_N\) 的多项式 \(u_N\)。

* 若 \(b\ne0\)，可写
\[
 B=b(\ell-L/b)\otimes(\ell-L/b)+C-L\otimes L/b .
\]
故 \(\sigma_1=O(E_N^2),\ \sigma_2=O(1)\)。在 \(\ker\ell\cap\ker L\) 中可取两个固定单位多项式 \(x,y\)，使 \(C(x,y)\ne0\)。否则余维至多二的子空间上两侧全消失将迫使 \(C\) 为有限秩。以 \(u_N,x\) 和 \(u_N,y\) 为两边试验，所得二阶行列式为
\(bE_N^2 C(x,y)+O(E_N)\)。

* 若 \(b=0\)，则 \(\sigma_1,\sigma_2=O(E_N)\)。由于 \(L\) 有界非零而 \(\ell\) 无界，在 \(\ker\ell\) 中有固定单位多项式 \(x\) 满足 \(L(x)\ne0\)。两边均取 \(u_N,x\)，二阶行列式为
\(-E_N^2 L(x)^2+O(E_N)\)。

两种情形下的行列式模均至多 \(\sigma_1\sigma_2\)，因为二阶外幂的范数等于这两个最大奇异值的乘积，试验向量都是单位向量，双线性写法只需在行端取共轭。因此
\(\sigma_1\sigma_2\asymp E_N^2\)。由 (5) 的奇异值配对及实基变换，
\[
               s_1(H_N)s_3(H_N)\asymp E_N^2,\qquad s_5(H_N)=O(1).
\]
结合 (8) 证明 (1)。

## 5　逐阶检验和边界

从 (6) 用 \(\|F\|\le4\pi/k\) 与
\(\|h_p\|_2\le(k/(2\pi))(\|A\|_\infty+E_N\|A\|_2)\|p\|_2\)，再用 (5)，得到
\[
 s_1(H_N)\le k\|J^{-1}\|^2(\|A\|_\infty+E_N\|A\|_2)^2 .
\]
若为原题的真实单波，每个 \(N\) 都必须满足
\[
 \boxed{\quad s_1(H_N)\le k\|J^{-1}\|^2
   \left(\|A\|_\infty+\frac{N+1}{\sqrt{4\pi}}\|A\|_2\right)^2.\quad}         \tag{9}
\]
给定候选复模态直线，任选其非零代表 \(c\)，再从 (3) 计算 \(A\)。将 \(c\) 乘一非零复数时，\(J\) 右乘按相同模长缩放的正交矩阵，\(A\) 同时缩放，所以 (9) 右边不变。

可从全局基底的任一有限列表开始。若惯性不平衡，实、复指数匹配都排除。惯性平衡本身不区分二者。若 [稳定核](differential-core.md) 给出唯一的指数候选线，(9) 的任一失败就排除该线上的真实单波。若该线确实对应非实指数，(1) 保证有限某阶会失败，因为 \(s_1^2\ge s_1s_3\)。这里不提供统一的终止阶数，也不把无限次未失败作为原题证明。

该检验同时使用两壁的出射响应。单壁的正辐射和夹层自身的 Green 公式都不能直接给出 (6) 中的差算子及其单射性。双壁解若已知是实稳定指数，(1)、(9) 是它必须满足的后果，尚无理由让它们在所有几何下矛盾。尤其不能凭高阶读数的增长本身判定每条稳定线都非实。

## 6　结合两实相高频界的书面推论

本节从上述证明及[双实相下界 92995bb9b64c3c5c](../../experiments/danus/signed-runs/round30-beam/92995bb9b64c3c5c.md)（[独立核验 8016322c8aa22245](../../experiments/danus/signed-runs/round30-beam/verification.json)）推出，没有另行送审。

只取实 \(z=d\)。第 3 节的推导还给出两侧各自的向量恒等式
\[
\begin{aligned}
 A_D[PU]&=(p-p(d))A,\\
 A_D[P\bar U]&=\left(1+\frac{ik}{2\pi}F_D\right)
                         \big[ W(p-p(-d))\big] .
\end{aligned}                                                        \tag{10}
\]
第二式来自 \(V_p\) 的纯入射型球波减去 \(H_{h_p}\) 的对应物理总场，故出射系数为
\(-2\pi h_p/(ik)-F_D h_p\)。对任一实模态 \(w=\alpha U+\bar\alpha\bar U\)，相减可得
\[
 A_O[Pw]-A_I[Pw]=-\frac{ik}{2\pi}\bar\alpha\,
                   F\big[W(p-p(-d))\big].                           \tag{11}
\]
只要 \(w\ne0\)，该向量对球面上非常数的 \(p\) 就不能为零。因为此时 \(\alpha\ne0\)，且 \(F\) 单射，\(W\) 几乎处处非零。也就是说，给定任一非零实模态，如果某一非常数球面符号的两份辅助出射解恰好同远场，就可排除真实双壁匹配。这里要求模态为实的，不能把实际的复物理解 \(U\) 代入这个排除条件。

从有界球面测试的角度看，(11) 正好保留一个方向原子。\(F\) 的核是两体对各个平面波方向的远场差，依入射方向光滑，这是平面波边值光滑依赖和固定频率外部解算子的连续性所给。因此该算子作为函数 \(p\) 的向量值积分，第一项为光滑密度，第二项是 \(-d\) 处权重 \(ik\bar\alpha F W/(2\pi)\) 的原子，权重不为零。对此只用任意阶的球面多项式已足够，因为它们在连续函数中一致稠密。

现在固定一对严格嵌套几何，考虑可能的匹配频率 \(k\to\infty\)，每次都假设完整实重数二，并取 \(L^2(\Omega)\) 正交归一实基。若外壁物理法导有 \(\|q_O\|_1\le k^M\)（\(M\) 固定），则两实相下界保证某个 \(a>0\) 使
\[
 \inf_{|\gamma|=1}\|\Re(\gamma q_I)\|_{L^1(\partial I)}\ge e^{ak}.
\]
对任一夹层本征函数，固定光滑夹层的 Dirichlet 椭圆估计和迹估计给
\(\|\partial_{\nu_I}w\|_1\le C(1+k^2)\|w\|_{L^2(\Omega)}\)。
实相模态 \(\Re(\gamma U)\) 的系数恰为 \(J(\Re\gamma,-\Im\gamma)^\mathsf T\)，故
\[
 \|J^{-1}\|\le C(1+k^2)e^{-ak},\qquad
 \|A\|_\infty\le k^M/(4\pi).
\]
由 (9)，某个 \(a'>0\) 使所有 \(N\le e^{a'k}\) 都同时有
\[
                          \|H_N\|\le e^{-a'k}.
\]
更直接地，从 (10) 的等距因子与三角不等式，对每个归一化实模态 \(w=\alpha U+\bar\alpha\bar U\) 有 \(2|\alpha|\le\|J^{-1}\|\)，因而
\[
 \boxed{\ \max_{D=I,O}\|A_D[Pw]\|_2
     \le2\|J^{-1}\|\,\|A\|_2\,\|p\|_{L^\infty(S^2)}
     \le e^{-a'k}\|p\|_{L^\infty(S^2)}.\ }                            \tag{12}
\]
缩小 \(a'\) 后最后一步对充分大的每次匹配成立。按实球面符号上确界归一时，(12) 对**全部阶数同时成立**。它约束两份出射解本身，而不只约束其相减。对于固定 \(k\) 考察 \(N\to\infty\) 的 (1) 和此处的结论并不冲突，因为 (1) 以球面 \(L^2\) 归一，且其中的比较常数依赖 \(k\)。

同一推论也适用于另一组前提。若在一列匹配中**另已证得**
\(\inf_{|\gamma|=1}\|\Re(\gamma q_I)\|_1\ge e^{ak}\)，且仅知
\(\log(1+\|q_O\|_1)=o(k)\)，则仍有 \(\|J^{-1}\|\le C(1+k^2)e^{-ak}\) 和
\(\|A\|_\infty\le e^{o(k)}\)。取更小的 \(a'>0\)，两侧的 (12) 及 \(N\le e^{a'k}\) 上的矩阵界同时成立。这个独立输入现在由[解析反射版实相下界](round-thirty-beam.md)提供。
