# 第 1470 轮　把正极小弱极限的静态代价限制从一次放宽到任意低于二次的幂

[极限方程](limit-1469.md) · [静态近似](measure-1469.md) · [正极小假设](loss-1468.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部纸笔候选。** 使用极限稿第五节的同一环境（含光滑实心旋转环极限内件 K），只改变静态能量与失配的相对大小。仍须该稿给出的中圈与底圈两种正交性。取 \(a_j=\sqrt{E_j}\downarrow0\)，\(\sigma_j\) 为该节两项静态能量之和。不要求逐项内件是法图或光滑。若有某个 \(1<\gamma<2\) 使
\[
                         \sigma_j^\gamma=O(a_j),
\]
则 \(v_j\rightharpoonup0\)。具体地，沿有非零弱极限的子列，对**每个** \(\gamma<2,\gamma>1\)，必有
\[
                      a_j=o(\sigma_j^\gamma).                         \tag{1}
\]
不对 \(\gamma=2\) 作断言。尚未证明任何这样的列存在。

实质是两种消去。先把真实场的对称响应写成二次型的临界值，首次乘法逼近的误差只以平方进入。然后两份乘子的内壁点积和法导点积同时消失，故只须控制带距离平方的静态能量。以下均在真实三维能量中，利用旋转不变性取得二维估计。省略 j。

## 一　固定内件附近的两个强估计

沿用[极限稿第五节](limit-1469.md)的 B、\(\Sigma=\partial K,\mathcal V=\mathcal V_j\)、\(r,\phi,b,\mathfrak a\)。\(\sigma\to0\) 已由假设给出。取 \(\tau\) 为到 \(\Sigma\) 的有号距离，在固定薄领外平滑地截成正负常数，K 外为正。下证每个充分小 \(\epsilon>0\) 都有
\[
     \|r\|_2+\|\phi\|_2\le C_\epsilon \sigma^{1-\epsilon},
 \quad
     \int_B \tau^2 (|\nabla r|^2+|\nabla\phi|^2)
                   \le C_\epsilon\sigma^{2-2\epsilon}.                \tag{2}
\]
先取 \(\sigma>0\)，等于零的项函数本身为零。所有靠 \(\Sigma\) 的估计在一条离轴的固定领内，截面一阶范数与三维轴对称一阶范数等价。

**固定域的对偶。** 为估计轴对称函数的二范数，取 B 上轴对称单位二范数右端 g，补零到全球，以尺度 \(\ell=\sigma\) 的光滑径向核卷积成 \(g_\ell\)。误差配任一 \(H^1(B)\) 函数至多 \(C\ell^{1/2}\) 乘其一阶范数。可先将函数按有界算子延拓，再算平移差；零延拓在球边的额外薄层用统一迹界得二范数 \(O(\sqrt\ell)\)。相应地，对有零球迹者有 \(O(\ell)\) 界。固定域 K 或 \(B\setminus\bar K\) 上解
\[
        (-\Delta+1)v=g_\ell,\quad v|_\Sigma=0,
\]
外侧在球面取齐次 Dirichlet 或 Neumann。二阶二范数一致有界。取 \(p>2\) 足够近 2，三维卷积界和固定域椭圆估计给 \(\|v\|_{W^{2,p}}\le C_\epsilon \sigma^{-\epsilon}\)。在离轴截面用二维嵌入和
\(v/\tau=\int_0^1\partial_\tau v(y,\lambda\tau)d\lambda\)，其中 y 为壁坐标，便有
\[
       \|v\|_{C^1(\text{领})}
          +\|v/\tau\|_{W^{1,p}(\text{领})}\le C_\epsilon\sigma^{-\epsilon}.
\]
法坐标积分中因子 \(\lambda^{-1/p}\) 可积。

**提升。** 取外侧球面 Dirichlet 的 v，补零入 K，在外领取 \(\rho=v/\tau\) 并在外沿以内截断。逐项材料 \(K_j\subset K^{+o(1)}\)，故 \(v-\rho\phi\) 为提升的允许变分。实际上在近壁用 \(\phi-\tau_+\in\mathcal V\) 的局部版本及光滑乘法，在 K 内为零，在其余远离 \(K_j\) 的地方不受限。由提升正交性及光滑近似
\[
        \int_B\phi g_\ell=b(\phi,v)=b(\phi,\rho\phi).
\]
截面 \(H^1\) 控制每个固定有限的 Lebesgue 范数，故 \(\|\rho\phi\|_{H^1}\le C_\epsilon \sigma^{1/2-\epsilon}\)。移回 g 得 \(\|\phi\|_2\le C_\epsilon\sigma^{1-\epsilon}\)。特别球面外法导也有此一致界，因为 \(\phi\) 在固定球领解齐次方程且球面零。

**r。** 用 \(|r|\in\mathcal V\) 入其方程得 \(\int_\Sigma |r|\le2\sigma\)。在 K 内和 \(B\setminus\bar K\) 分别取 D 解齐次 \(-\Delta+1\)，给定 \(\Sigma\) 迹 \(|r|\)，球上取 Neumann 数据 \(|\partial_\nu\phi|\)，故 \(D\ge0,\ \|D\|_{H^1}\le C_\epsilon\sqrt\sigma\)。则 \(|r|\le D\)。确实 \(\eta=(\pm r-D)_+\) 在 \(\Sigma\) 迹零且属于 \(\mathcal V\)，因可先逼近 r 再取正部。其外侧部分补零入 K 仍属 \(\mathcal V\)，在 \(\Sigma\) 邻域截断后以 Hardy 取极限。拆出靠球面一项分部，提升正交性给
\[
             b(\pm r,\eta)=\pm b(\phi,\eta)
                  =\pm\int_{\partial B}\eta\,\partial_\nu\phi\le b(D,\eta).
\]
故正部为零。用上述固定域对偶解（球上 Neumann）分部，\(\int D g_\ell\) 由两侧 \(\partial_\nu v\) 乘 \(|r|\) 的壁积分与球面 v 乘 \(|\partial_\nu\phi|\) 控制，不超过 \(C_\epsilon\sigma^{1-\epsilon}\)。移回 g 即得 r 的界。
**高度及加权能量。** 子午截面中的逐项闭材料连通且直径有正下界。后者也由 \(\sup_{\eta\in\mathcal V,\|\eta\|_{H^1}\le1}|\int_\Sigma\eta|\le 2\sqrt\sigma\) 得出，因任一固定壁点的开邻域必须最终遇到材料。令 \(d=\max_{K_j}\tau_+\to0\)。若 \(d>0\)，以达最大值点的子午投影为心，半径在 \(d/4,d/2\) 的每条圆都遇材料，其上 \(\tau\ge d/2\)。因此
\[
     c d^2\le \int_{B_{d/2}^{(2)}}(|\nabla\phi|^2+d^{-2}\phi^2)
               \le C\int_{B_{3d}^{(2)}}|\nabla\phi|^2\le C\sigma .
\]
首步按圆周的一维 Sobolev 缩放积分。可先对在逐项材料邻域等于 \(\tau_+\) 的轴对称逼近函数使用，故裂缝不例外。右步用 \(\phi=0\) 在 K 内及固定光滑壁在大盘内的正面积比例。此处二维盘只用在固定离轴领。

在提升方程取 \((\tau-2d)_+^2\phi\) 作变分，Cauchy 不等式得外侧 \(\tau>4d\) 的加权梯度平方积分至多 \(C\|\phi\|_2^2\)，较近部分至多 \(16d^2\sigma\)。\(d=0\) 时 \(\phi=0\)。在 r 式测试 \(\tau^2 r\)，壁项为零，右边用 \(\|\tau\nabla\phi\|_2,\|\phi\|_2,\|r\|_2\) 控制，吸收左侧一半。得 (2)。

## 二　对称响应与内壁二阶消失

任取两个固定件 K 的入射解或离壁面源解 u,v，在 \(\Sigma\) 外侧某固定领解真空方程、零迹。可为复值。令 \(\rho_u\) 为 \(u/\tau\) 在外领的光滑截断与向内延拓，记 \(q_u=\partial_\nu u\)，v 同理。只需固定有限阶光滑界，以下常数对这些界一致。记 \(w_u\) 为相应单独换 K 到 \(K_j\) 的响应，即
\[
 w_u+\rho_u\phi\in\mathcal V,\qquad
 \mathfrak a(w_u,\eta)=\int_\Sigma q_u\eta,\quad \eta\in\mathcal V .
\]
有唯一解，由[极限稿](limit-1469.md)的统一逆。取 \(f=r-\phi,\ \epsilon_u=w_u-\rho_u f\in\mathcal V\)，则
\[
             \|\epsilon_u\|_{H^1}\le C\|f\|_2
                                   \le C_\epsilon\sigma^{1-\epsilon}.             \tag{3}
\]
确实 \(b(f,\rho_u\eta)=\int_\Sigma q_u\eta\)，故残差只含乘法交换子和零阶项，梯度落于 f 的项分部到光滑乘子和测试函数上，无球项。此步不用逐项边界正则性。

写两种测试的响应
\[
 \begin{split}
 L(u,v)&=\int_\Sigma q_v w_u+\mathfrak a(w_u,\rho_v\phi)\\
       &=\int_\Sigma(q_v w_u+q_u w_v)-\mathfrak a(w_u,w_v)\\
       &=2\int_\Sigma q_u q_v f-\mathfrak a(\rho_u f,\rho_v f)
                                       +\mathfrak a(\epsilon_u,\epsilon_v).       \tag{4}
 \end{split}
\]
首个等号用 \(w_v+\rho_v\phi\) 测试；最后一行等价于在精确临界点两槽同时减掉误差，两个线性变分各为零。各配对均无共轭。因 \(\int_\Sigma |r|\le2\sigma,\ \phi|_\Sigma=0\)，有 \(|L|\le C\sigma\)。进一步
\[
 \boxed{\quad \Re(q_u q_v)=0\ \text{于 }\Sigma
       \quad\Longrightarrow\quad
         |\Re L(u,v)|\le C_\epsilon\sigma^{2-2\epsilon} .\quad}                   \tag{5}
\]
事实上在法坐标上 \(\partial_\nu\rho_u|_\Sigma=-(\Delta\tau)q_u/2\)，因两解均满足零 Dirichlet 齐次方程。故 \(\Re(\rho_u\rho_v)=O(\tau^2)\)，两侧皆成立。展开乘积梯度，除乘 \(|\nabla f|^2\) 的项外，一次项 \(\frac12\nabla(f^2)\cdot\nabla(\rho_u\rho_v)\) 分部后只需 \(\|f\|_2^2\)。结合 (2)(3) 即得 (5)。对一般光滑乘子不能照用上面的法向二阶关系。
## 三　回到移动真外壁

使用[极限稿第五节](limit-1469.md)的符号，u 固定为 K 的指定平面波总场，\(\Gamma_j\) 是中圈，按 \(\Gamma\) 的法图配准，图高记 h，移动面积元 \(m_j^*d\theta\)。w 是该稿含失配源的场差，与上节 \(w_u\) 有别。精确拆成 \(w=w_u+a Z\)，其中 \(Z\in\mathcal V\) 解 \(\mathfrak a(Z,\eta)=\int_{\Gamma_j}v_j^*\eta\)，一致一阶有界。以 \(P=P_{j,F}\) 记固定 K 上、面源 F 放在 \(\Gamma_j\) 的出射解，F 的范数取配准后 \(H^{-1}\)。由该稿 (11) 首行
\[
       \int_{\Gamma_j} w F
       =a\int_{\Gamma_j}v_j^* P + L(u,P)+O(a\sqrt\sigma)\|F\|_{H^{-1}}.            \tag{6}
\]
因新增的两项为 \(a b(f,\rho_P Z)+a\mathfrak a(Z,\rho_P\phi)\)。负阶密度先由光滑近似，所用 P 的中圈二范数迹和内领任意固定光滑范数均有相应界。故 (4) 给
\[
       \|w|_{\Gamma_j}\|_{H^1}\le C\kappa,\qquad \kappa=a+\sigma .
\]
这里一阶指中圈配准后一维范数。又 \(w|_{\Gamma_j}=-h x+h^2 R_j,\ R_j\) 光滑一致有界。即使 x 有零点，仍有
\[
              \|h\|_{C^1}\le C_\epsilon\kappa^{1-\epsilon} .                       \tag{7}
\]
确实 \(H=\|h\|_\infty\)，最大零阶为 s，任取充分大 N，光滑有界给 \(\|h'\|_\infty\le C_N H^{1-1/N}\)。故长 \(c_N H^{1/N}\) 的弧有 \(|h|\ge H/2\)，x 的有限零点给
\(H^{1+(s+1/2)/N}\le C_N(\kappa+H^2)\)。吸收后取 N 足够大即得。

取[极限稿](limit-1469.md)的实际弱极限 v 和其面源 J。以下 s 恢复半密度尺度 \(\sqrt\rho |G'|\)。置 \(F_j=(m/m_j^*)\overline J/s,\ P_j=P_{j,F_j}\)，极限解记 \(P_0=\bar p/\sqrt{\rho}\)。由固定 K 的 Green 核在内领与中圈间光滑（在内领取任意固定阶的壁侧导数亦然），
\[
         \|P_j-P_0\|_{C^3(\text{内领})}\le C\|h\|_{C^1}.
\]
确实面积元已约掉，源点变动时只须将两核之差与负一阶的固定 J 配对。也可由光滑壁层势解写出 Green 核。故 \(|L(u,P_j-P_0)|\le C\sigma\|h\|_{C^1}\)。底端正交性给 \(\Re(q_u q_{P_0})=0\) 在 \(\Sigma\)，适用 (5)。另一方面 \(q\cdot J=0\) 在中圈，故 (6) 左侧的实部只有 \(O(\|h\|_{C^1}^2)\)。于是
\[
 a\left|\Re\int_{\Gamma_j}v_j^* P_j\right|
     \le C_\epsilon \kappa^{2-2\epsilon}+C a\sqrt\sigma .
\]
左侧除 a 后极限为 \(4\pi\int m W|v|^2\,d\theta\)，沿用极限稿的负阶面源迹收敛。若 \(\sigma^\gamma=O(a)\)，取 \(2-2\epsilon>\gamma\)，得到 \(v=0\)。任一非零弱极限子列若违反 (1)，可再提取上述有界比子列，矛盾。

**未闭合处。** 这里即使得到零弱极限也可能所有质量向高频移动。未证明存在任何允许的正极小逼近列，也没有从粗糙内件的弱极限自动取得光滑边界。在 \(\sigma\) 相对 a 更大时，不可把本稿误差强行除以 a。
