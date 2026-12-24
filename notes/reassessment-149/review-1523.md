# 第 1523 轮　两次验证的核对和分歧

[初次回执](../../experiments/danus/signed-runs/round1523-contact/gateway-01.json) · [独立合稿](joint-1523.md) · [二次回执](../../experiments/danus/signed-runs/round1523-contact/gateway-02.json)

两次均未接受，未向事实图写入此命题。以下是主研究者的补证及判断。保留纸笔候选等级，不把反驳意见自行转作 Danus 通过。

## 一　实际外部输入

第二次要求给出边界正则性定理的准确出处。用 L. C. Evans, *Partial Differential Equations*, §6.3 的 [Theorem 5, Higher boundary regularity](https://www.cs.mcgill.ca/~akroit/math/diffeq/Evans%20Partial%20Differential%20Equations.pdf#page=329)，书页 323，取 \(m=1\)。其系数要求 \(C^2\)、边界 \(C^3\)，输入为齐次 Dirichlet 弱解、右端在 \(H^1\)；输出为 \(H^3\) 及受右端与解二范数控制的估计。这里先对实、虚部在原光滑帽上用 \(-\Delta-k^2\)。首根严格大于 \(k^2\) 给弱解唯一和二范数界。后续复 c 仅用原点的有界逆作扰动。没有对复参数直接引用正定实算子的结论。

更明确地，记帽变换为 \(\Psi_c\)，拉回物理解为 \(u_c\)。对实 c，帽底零值保持，非底变换恒等，故 \(u_c-U\in H^1_0\)，拉回的唯一解确为 \(U\circ\Psi_c\)。在 \(\eta=1\) 的真底点 \(P=Y(s,t_0)\) 定义
\[
 R_{s,t_0}(c)=\nu(s,t_0+c)^t (D\Psi_c(P))^{-t}\nabla u_c(P).
\]
实 c 时 \(\Psi_c(P)=Y(s,t_0+c)\)，由链式公式 \(R_{s,t_0}(c)=\partial_\nu U(Y(s,t_0+c))\)。右方的纯物理值只需在实 c 定义。左方由 \(H^3\) 解的一阶连续取值及解析矩阵给固定盘全纯。两列各用 \(R(c)\) 与 \(\overline{R(\bar c)}\) 作线性组合。对两个实中心 \(t_0,t_1\) 的重叠等半径盘，交集中必有非空实区间，代 \(c=t-t_j\) 给同一值，故两份全纯函数相合。缩盘后 s 的全部固定阶由合稿第 1 节的 Fourier 估计。其系数随实 s 可测性亦可由上式取值的连续性直接得到。

## 二　两行的角色和源的临界值

设 \(H=\nu+i e\)。在实底 \(\partial_\lambda F=dF(w) H/H_x\)，因 \(H_x\ne0\) 及失配，此列至少一个分量 \(c\ne0\)。选定此分量 F 的一行。其零值作为两实方程对 \((\Re\lambda,\Im\lambda)\) 的矩阵为
\(\left(\begin{smallmatrix}\Re c&-\Im c\\\Im c&\Re c\end{smallmatrix}\right)\)，行列式为 \(|c|^2\)。在所用接触族保持 u 的特征位移时，合稿第 2 节正规化对数给关于 \(\lambda\) 的全纯函数，导数即该环境射流。第二行只在已知共同实底上用零值再沿 t 延拓。对两个双零切向，\(R w_s=R w_t=0\)，\(N\cdot w_s\ne0=N\cdot w_t,\ T\cdot w_t\ne0\)。所以复线性映射 \(R:\mathbb C^3\to\mathbb C^2\) 的核维数至少二。\(R N\ne0\) 给秩恰一。

对 (5) 之整除，令 \(V\) 采用有标 \(\theta\) 的合稿 (1) 振幅，\(V^*(p)=V(p)(b(\sigma,\tau_*)^{-1}-b(\sigma,\tau(p))^{-1})\)，\(c_j=(-1)^j\binom{2j}j4^{-j}\)。逐**代理参数**有
\[
 \frac{A_\theta/b(\sigma,\tau_*)-\widetilde A_\theta}{D_\theta}
   =\frac{\kappa}{4\pi\sqrt{d_*}}
       \sum_{j\ge1}\frac{c_j D_\theta^{\,j-1}}{d_*^{\,j}}[p^{2j}]V^*(p).
\]
这是整个系数的恒等式，因为取波浪号只换振幅，\(Q,D,\tau_*,d_*,p\) 全相同，且 \(\tau(0)=\tau_*\) 恒成立。式右在第 4 节的球中用 \(|[p^{2j}]V^*|\le C(c d)^{-2j}\) 求和，得 \(Cd^{-2}\)。没有把 \(\theta=0\) 的可除性逐次直接除。有限代理的误差在固定 \(\delta>0\) 的无碰目标上对任何给定 n 到第 n 阶**完全为零**。合稿第 3 节的 \(C_n(1+|\log |r||)\) 控制的是代理在取边值时的共同对数，不用于对 n 一致的递推。取到边界后才用第 4 节独立槽 Taylor 系数。两种估计的量词不能交换。

指定复目标的根在材料上的选取是命题输入。在无碰侧，关于源的复核 \(K_X(y)=\cos(k\sqrt{Q_y(X)})/(4\pi\sqrt{Q_y(X)})\) 在闭材料邻域光滑且满足齐次 Helmholtz 方程，因连续根局部为两种解析支之一。若以光滑延入材料的物理 U 定体源，材料内按 Green 公式
\[
     \int_D K_X (\Delta+k^2)U
        =\int_{\partial D} K_X q_U
\]
由 \(U|_{\partial D}=0\) 得出。正弦项整解析，负指数行同理。这一等式只用于 \(\delta>0\)，不在碰圆处直接分部。由输入的环境射流和 (6) 的代理极限取得边值。根沿端段同一符号由无碰侧路径连通，近段的扇区和直移界见合稿第 2 节。

## 三　抽出的线性项

把合稿第 5 节两行代数写在一起。记 \(g_*=\sqrt{d_*}\)，先略降阶。取 \(\chi\) 前，实、复两个场方程为
\[
 \begin{split}
 0&\simeq qX_n/(2W)+(2G)^{-1}H_\beta(r_0 m X_n-Z_n),\\
 0&\simeq R_\epsilon\delta w_n+
       \frac{\kappa}{4g_*}(H_\beta-i\epsilon)
                      (a_\epsilon^{-1}m X_n-Z_n).
 \end{split}
\]
此处 \(\delta w_n=(X_n,0,0)+N L_n+\lambda dN[(\partial_t X_n,0,0)]\)。
梯度平均因单层解真内侧恒零、真外侧切向导数为零，故 \(\tfrac12(q\nu^t+0)(X_n,0,0)=qX_n/(2W)\)。源积分在实端 \(\log D\) 导数给 \(2r_0/(br)\)，A 给 \(bm/(4\pi G)\)，主值归一化给 \(\pi\)；荷分部给 \(-2/(4G)\)。复端同理，\(1/(r+i\epsilon0)\) 的 Dirac 质量 \(-i\epsilon\pi\) 只在中心取值。故第一式乘 \(2G\) 得式 (8) 第一行，第二式左乘 \(-4g_* \Pi_\epsilon/\kappa\)，\(R_\epsilon\) 被消掉，因 \(s_0m=B_0 q\) 得第二行。

归纳时假定合稿 (7) 仅对 \(1\le j<n\) 成立。n 阶当前输入 \(X_n,\partial_t X_n,L_n,\partial_\sigma Z_n\) 在单个 n 阶项中保留，线性余核分部，荷在扣主项前后各分部一次。多正阶项中只有 \(n-1\) 的密度、差商及 (6) 中核 C 的 \(\partial_\sigma Y\) 可能触及当前层，前二者在第 6 节分别用一次分部和不取导的主值差，末项直接分部。因此投影前的全部误差已经只含已知层。用两号及整线 H 恢复 \(X_n,Z_n\)，再缩 t 盘恢复 \(\partial_t X_n,L_n\)。前次关于 s 复化和 y 重标的分歧在合稿第 3、4、7 节处理，均无须假设标号的高阶估计。

**取舍。** 以上未发现可以直接证伪结论的反模型。两次复核均列出了未认可的分析步骤，故不以本证明作为后续一般结论的已验证前提。下一稿另走特征线传输和两条单独 Cauchy 弧，保留合稿的低阶积分分解和本稿的相应依据。

