# 第 1267 轮　双接点的有限阶只允许单零，且两处壁的三阶量相消

[1266 三点排除](triple-1266.md) · [1127 终点](landing-1127.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

沿用 1266 的真实实验和复延拓。以下结论在所有**恰有两个不同接点、两者均二阶非退化、两行中至少一行并非全阶平坦**的终点上，除去一个 \(\mathcal H^3\) 零测集成立。因此对任一给定投影方向 v，例外终点给出的射线角集零测。没有把这三项限制当作自动成立。

取 \(Z=A+iB,\ r=|B|\)，两接点标为 \(y_j\)，\(j=1,2\)。采用 1127 的取向
\[
 Z-y_j=\alpha_j N_j,\quad N_j=\nu_j+i n_j,\quad
 T_j=\nu_j\times n_j,\quad
 a_j=1/\alpha_j,\quad \mu_j=\Im a_j .
\]
\(\nu_j\) 为原件外法向，\(n_j\) 实单位切向。令 \(\mathrm{II}\) 为外正有向距离的切向 Hessian，\(\nabla^\partial\) 为壁上协变导数，记
\[
 \kappa_j=\mathrm{II}(T_j,T_j),\quad
 \tau_j=\mathrm{II}(T_j,n_j),\quad
 k'_j=(\nabla^\partial_{T_j}\mathrm{II})(T_j,T_j),\qquad
 \lambda_j=\kappa_j+\Re a_j>0 .
\]

**结论。** 每一个有限阶的行 \(H_\pm\) 在该点恰为单零，复微分正比于
\[
                    (\lambda_1N_1-\lambda_2N_2)\cdot dZ .            \tag{1}
\]
其双线性平方非零。几何上必须满足复等式
\[
 \boxed{\quad
   \sum_{j=1}^2 a_j\left(
       \frac{k'_j+3\mu_j\tau_j}{\lambda_j^2}
                         +\frac{3i\tau_j}{\lambda_j}\right)=0 .\quad} \tag{2}
\]
在下述四维双接触流形 M 上，公共复切线作为实二维分布，取全部迭代 Lie 括号后在这些点的秩恰为三。正测度的这种终点还必须在两边分别占用正三维测度的单位切向标记 \((y_j,n_j)\)。特别，离散地找到几个抵消位置，并不足以支持正测度的射线角族。两片球面上的 (2) 自动成立，不能仅凭这条等式推出普遍排除。

## 一　四维交集上的真实几何

两处非退化，故各自圆上局部最小值给光滑定义函数，微分为 \(\Re(N_j\cdot dZ)\)。两 N 复独立，无碰区域局部为两个正侧之交，M 是两零面横交，实维四。其公共复切线
\(L=\{w:N_1\cdot w=N_2\cdot w=0\}\)
有一条方便的基。令 \(e_j=(A-y_j)/r,\ s_1=1,s_2=-1\)。则 \(T_j=e_j\times (B/r)\)，存在唯一实 c 使 \(T_1+T_2=-c(e_1-e_2)\)。于是
\[
              V=s_j T_j+(c/r)(Z-y_j)                                  \tag{3}
\]
两写法相同，且 \(V\in L,\ V\cdot V=1\)。对常数 \(h\in\mathbb C\)，用 \(X_h\) 表示 \(dZ(X_h)=hV\) 的实切向量场，记 \(W=[X_1,X_i]\)。

以下微分均在 M 上，暂省去接点下标。定义
\[
 \theta=n\cdot dy=\Im(N\cdot dZ),\qquad u=T\cdot dy,\qquad
 q=a T\cdot dZ,\qquad \omega=T\cdot dn.
\]
由 \(Z=y+\alpha N\) 和正交标架微分，
\[
 q=(\lambda+i\mu)u+\tau\theta+i\omega,\qquad
 d\theta=\omega\wedge u
         =\lambda^{-1}\Im q\wedge(\Re q-\tau\theta).                 \tag{4}
\]
所以 \(u(X_h)=\Re(s h a)/\lambda\)，\(\theta(X_h)=0\)，且
\[
           \theta_j(W)=1/(r^2\lambda_j)>0 .                          \tag{5}
\]
特别 \(X_1,X_i,W\) 实线性无关。两实形式 \(\theta_j\) 在 M 上独立，因为 \(N_1,N_2\) 复独立，二者的共同核就是 L 的实平面。

## 二　有限阶与实三维零迹

对固定的两处接触盒和可达锚号，由 [1127 §六](landing-1127.md) 每个全纯导数均连续到局部闭角，沿 M 限制为光滑函数，微分为下一阶全纯导数的限制。可在两定义函数坐标中同时内移小正量，任意阶链式法则右端在紧集一致收敛，再取极限。每行在开侧满足 Helmholtz 方程，恒等式及其全部导数仍成立于 M。

按行和有限消失阶 m 分层，取一项 \(f=\partial^\gamma H\)，\(|\gamma|=m-1\)，使 \(df\ne0\)。在该层所有同阶导数都为零。\(df|_{TM}\) 的实秩不能为零，因为 M 的实切空间复张成整个 \(\mathbb C^3\)。实秩为二处仅有至多二维的零迹。实秩为一处，取 f 的一个非临界实投影，其零迹为 M 中一个光滑三维面 S。取在 S 上该层的密度点。这里也可取包含终点的对应阶数零迹集作可测集，不用假设落点选择可测。所有局部选择取可数覆盖，删去的集合 \(\mathcal H^3\) 零测。

在这些密度点，所有 \(m-1\) 阶导数的微分均消去 \(TS\)。\(df\) 复线性，故 \(TS\) 的复张成维数至多二。于是 \(TS\) 含有复直线，必为 L。因此 \(X_1,X_i\) 在密度点集上切于 S。二者沿 S 的法向分量在这一集合的密度点全阶平坦（若某阶首项非零，Taylor 展开给正比例缺失锥）。由此每个迭代括号都在该点切于 S。具体在 \(S=\{x_4=0\}\) 坐标，两向量场的第四分量的形式级数都可被 \(x_4\) 整除，这一性质对括号封闭。此处必要时再删去一次零测集。由 (5)，\(TS\) 恰由 \(X_1,X_i,W\) 张成。

消去 \(TS\) 的复线性泛函只能是 (1) 的倍数，因为消去 L 给两个 N 的组合，而 (5) 确定系数比。由各个 \(m-1\) 阶导数的微分与对称性，H 的 m 阶首项是 (1) 对增量取值的 m 次幂乘非零复数。该余向量的平方为 \(-2\lambda_1\lambda_2 N_1\cdot N_2\ne0\)，因
\[
              2\alpha_1\alpha_2 N_1\cdot N_2=-|y_1-y_2|^2.
\]
若 \(m\ge2\)，首项必须调和，矛盾。逐行应用证明了单零限制。本论证不排除另一行全阶平坦。

## 三　算出第一个能离开三维切面的括号

给出 (2) 的复算以保留符号。仍省略接点下标。由 (3) 和 \(dN(X_h)=-i\tau u(X_h)N+(\kappa u(X_h)+i\omega(X_h))T\)，有
\[
 X_h\alpha=hc\alpha/r+i\alpha\tau u(X_h),\qquad
 X_h r=c\Re h,\qquad \omega(X_h)=\Im(s h a)-\mu u(X_h).
\]
微分 \(\kappa\) 时标架 T 的切向变化为 \(-\omega n\)，故
\[
 X_h\lambda=(k'+3\mu\tau)u(X_h)
                 -2\tau\Im(s h a)-(c/r)\Re(h a).                   \tag{6}
\]
又
\[
 T\cdot X_h V=(c/r)(sh-u(X_h)),\qquad
 q(W)=a T\cdot(iX_1 V-X_i V)=-i c s/(r^3\lambda).
\]
将这些代回 (4)，得
\[
 \begin{split}
 \frac{\theta([X_h,W])}{\theta(W)}
 &=X_h\log(\theta(W))-\frac{d\theta(X_h,W)}{\theta(W)}\\
 &=-\frac{2c}{r}\Re h
     -s\Re\left\{h a\left(
        \frac{k'+3\mu\tau}{\lambda^2}+\frac{3i\tau}{\lambda}
                                    \right)\right\}.                \tag{7}
 \end{split}
\]
两点的这个比值相同正是 \([X_h,W]\) 属于三维张成的条件。取 \(h=1,i\) 即得 (2)。因此即使在一个任意光滑真件上，不借助同测假设，式 (2) 失败处该分布经两层括号的秩就是四。

最后在每一标记上，\(X_h\) 给 \(dy=u(X_h)T\)。选 \(h\) 使 \(sha=i\)，则 \(dy=0,\ \omega(X_h)=1\)，给单位切向纤维的非零速度。另选 \(sha=1\) 给 T 方向，W 由 (5) 补上 n 方向。因此从 S 到每侧单位切向标记的微分均满秩，局部逆映射给正测度结论。这里选 h 只为计算点上的微分。

**尚缺。** (2) 是固定几何的必要检验。双接点中两行都全阶平坦、至少有一个接点二阶退化以及单接点均未被此稿控制。即便双接触分布全秩，也不排除全部射线落在这些其它情形。
