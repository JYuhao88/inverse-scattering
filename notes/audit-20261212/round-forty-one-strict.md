# 第四十一轮　从真实辐射映射直接构造严格正定证书

[总报告](round-forty-one.md) · [半正定原定理](round-forty-one-cross.md) · [任意秩的充分条件](round-forty-one-dual.md) · [体内恢复](round-forty-one-pencil.md)

以下始终使用完整拼接空间。\(m\) 是其复维数，\(\rho\) 是共同负单层远幅 \(B\) 的复秩，\(r\) 是微分稳定空间的维数。三者不同。取任何一张原始光滑壁，\(T_j\) 是
\[
  T_j v=\omega_j Bv-G_D(\nu_j q_v)/(ik),\qquad
  M=B^*B+\sum_j T_j^*T_j,\qquad K_j=B^*T_j+T_j^*B .
\]
读数用完整球面或任一非空开窗。定义 \(T\) 为三个 \(T_j\) 的竖直堆叠。所有换基对四块同时作合同变换。所求 \(Z\succ0\) 须满足
\[
            \sum_{i=0}^3 Z_{ii}=M,\qquad Z_{0j}+Z_{j0}=-K_j.         \tag{1}
\]
每次构造都用同一收尾步骤。找一个分为四段的行算子 \(R\)，使交叉约束成立，且 \(L=M-\sum_i R_i^*R_i\succ0\)，再取
\[
              Z=R^*R+\tfrac14\operatorname{diag}(L,L,L,L).
\]
此时在所用坐标中最小特征值至少 \(\lambda_{\min}(L)/4\)。若 \(\rho=0\)，直接取 \(R=0\)。

## 1　\(\rho=1\)，完整重数任意

[原命题 bc821b7ad5a60f40](../../experiments/danus/signed-runs/round41-rankone/bc821b7ad5a60f40.md) · [重审 d14edbe67ab1a6c1](../../experiments/danus/signed-runs/round41-rankone/verification.json) · [首次退回](../../experiments/danus/signed-runs/round41-rankone/original/verification.json)

由真实单层跳跃，\(B,ik T_j\) 分别是内场值迹、内场偏导迹的负出射远幅。\(T\) 在 \(\ker B\) 上单射，否则相应内场有零 Cauchy 数据。取坐标 \(v=(x,y)\)，使
\[
 Bv=g x,\quad \|g\|=1,\qquad Tv=u x+Vy,\quad V^*V=I,\quad V^*u=0 .
\]
这只需把 \(T\) 限制在 \(\ker B\) 上的列正交归一，再从首列减去它们的投影。\(m=1\) 时 \(y\) 空。令
\[
 G_0 a=(g a_j)_{j=1}^3,\quad H=V^*G_0,\quad
 W=(I-VV^*)G_0,\quad Q=W^*W=I-H^*H,\quad
 a=\Re(G_0^*u),\quad \gamma=1+\|u\|^2 .
\]
这里 \(G_0\) 是列复制映射，与物理解算器 \(G_D\) 不同。

**严格物理输入。** \(Q\succ0\)。若 \(G_0 v=V y\) 且 \(v\in\mathbb C^3\setminus0\)，出射唯一性给
\(\nabla f_{(0,y)}=ik v f_{(1,0)}\) 于整壁。左边的场有零值迹，其梯度沿法线。法导非零点稠密，否则开片 Cauchy 唯一性与 \(V y\ne0\) 矛盾。于是所有法线都平行同一个复向量。沿各方向取支撑点即可否定。这个论证允许 \(B\) 有任意大核。

直接计算得
\[
   M=\operatorname{diag}(\gamma,I),\qquad
   K_j=\begin{pmatrix}2a_j&h_j^*\\h_j&0\end{pmatrix},
\]
其中 \(h_j\) 是 \(H\) 的第 \(j\) 列。求实三变量最小二乘
\[
 d_*=(\Re Q)^{-1}a,\qquad
 e=\min_{d\in\mathbb R^3}\|u-Wd\|^2=\|u\|^2-a^\mathsf T d_* .
\]
若 \(e=0,\ |d_*|=1\)，则 \(v=(1,Hd_*)\) 满足 \(T_j v=d_{*j}Bv\)，由[体内恢复](round-forty-one-pencil.md)及拼接给出真实方向。反过来任何真实方向必如此，故至多一个。对指定方向仍须比较符号及全部坐标。

其余情形作如下直接构造。取 \(t>\|H\|^2\)，令
\[
 Q_t=tI-H^*H,\quad d_t=(\Re Q_t)^{-1}a,\quad
 \beta=Q_t d_t,\qquad \psi(t)=\gamma-t-a^\mathsf T d_t.
\]
\(\Re\beta=a,\ \psi(1)=e,\ \psi'(1)=|d_*|^2-1\)。若 \(e>0\) 就取 \(t=1\)。否则沿导数符号从 1 移动 \(2^{-n}\)，逐次减半直到 \(t>\|H\|^2,\ \psi(t)>0\)。该过程有限终止。取
\[
 R_0=(\sqrt t,0),\qquad
 R_j=-(\beta_j,h_j^*)/\sqrt t .
\]
由 \(\Re\beta=a\) 满足 (1) 中的交叉约束。对任意 \(x,y\) 令 \(v=y-Hd_t x\)。此时
\[
 \begin{aligned}
 \beta x+H^*y &=t d_t x+H^*v,\\
 t\langle L(x,y),(x,y)\rangle
 &= t\psi(t)|x|^2+t\|v\|^2-\|H^*v\|^2>0
                  \quad ((x,y)\ne0).
 \end{aligned}                                                       \tag{2}
\]
首次审稿找到了 \(R_j\) 首项多写的一次复共轭。下左块必须是 \(H\beta/t\)，写成 \(H\bar\beta/t\) 时 (2) 一般不成立。修订已重审，另由独立代理复算。[Lean 文件](../../InverseScattering/RadiationCertificate.lean)处理底层实内积上的配方，\(x\ne0\) 时先除以 \(x\)，\(x=0\) 时单独用算子范数界。

**已经能保证严格的范围。** 完整拼接方程在实系数下定义，故 \(B\) 的全球像在反足共轭下不变，开窗和全球的复秩相同。若 \(\rho=1\)，真实匹配的非零 \(A\) 必满足 \(A^\#=cA,\ |c|=1\)。由[实相位排除](round-forty-one-phase.md)，下列两种情形中上述构造必给严格证书。

* 任意一体的任一非空开壁片落在非零实多项式的零集，任意正频率、任意实方向。更一般的定向弧条件在该稿第 2 节。
* 任意一体固定，充分高频时在与方向、比较体无关的例外集外。对每个 \(N\)，例外集在 \([L,L+1]\) 中的长度为 \(O_N(L^{-N})\)。

这两点均保留完整拼接辐射秩一条件。其证明不要求预先找出真实的两相平面。

## 2　单壁物理限制，包含高重数

[原命题 2f5767d6337c9567](../../experiments/danus/signed-runs/round41-escape/2f5767d6337c9567.md) · [审稿 1d1c47df701bafa1](../../experiments/danus/signed-runs/round41-escape/verification.json)

在一张真实声软壁，设真实法导 \(q\)，入射 \(p=e^{z\cdot x},\ z=ikd\)，散射远幅 \(A\)，\(A^\#(\omega)=\overline{A(-\omega)}\)。暂把 \(T_j\) 直接作用于密度。若 \(A,A^\#\) 线性独立，记 \(n_D\) 为实体内 Dirichlet 重数，则
\[
  \dim_\mathbb C\langle A,A^\#,T_1\bar q,T_2\bar q,T_3\bar q\rangle
                  \ge 2+\max(1,3-n_D).                               \tag{3}
\]
尤其，即使内部高度共振，也至少有一个共轭响应离开原两列的复平面。

单层势的两个内场分别是 \(p\) 和
\[
 f=\bar p+H,\qquad H=-\frac{ik}{2\pi}\int_{S^2}
                    e^{ik\omega\cdot x} A^\#(\omega)\,dS_\omega .
\]
这来自出射核减入射核，两个内场都整延拓。\(p,f,\partial_j f\) 五个整函数独立。若相关，沿 \(d\) 射线分开不衰减的两个原子，再由 Fourier 唯一性得一个仿射函数乘 \(A^\#\) 恒零，只能是平凡关系。取值迹至多损失 \(n_D\) 维。

余下要证明秩不能为二。若秩二，出射解的单射性给常复向量 \(a,b\) 使整壁上
\(\nabla f=a p+b f\)。记 \(g=f/p\)，则 \(\nabla g=a+(b-z)g\)。只对拉回到曲面的微分形式取外微分，得
\((a\times(b-z))\cdot\nu=0\)。支撑法线遍历实球面。

* 若 \(b\ne z\)，写 \(a=t(b-z)\)，则 \(h=f+t p\) 满足 \(\nabla h=b h\) 于壁上。\(b\ne0\) 时由[体内恢复](round-forty-one-pencil.md)得同式在实体内成立，与五函数独立矛盾。\(b=0\) 时 \(h\) 在连通壁上为非零常数且法导为零，常数归一后由 Cauchy 唯一性可知整场实值。沿射线比较两原子，再对连续部分用 Fourier 唯一性，得 \(A^\#\) 与 \(A\) 成比例，矛盾。
* 若 \(b=z\)，\(g-a\cdot x-c\) 有零 Cauchy 数据。用 \(\Delta g+2z\cdot\nabla g=0\) 在域内积分得 \(z\cdot a=0\)。于是该差解齐次方程，乘回 \(p\) 后唯一延拓，壁上关系再次成为体内关系，矛盾。

若完整拼接 \(\rho=2\)，且能保证任何可能的匹配振幅有 \(A,A^\#\) 独立，(3) 直接给出 \([B,T_1,T_2,T_3]\) 的秩下界。任一张壁违反即可排除。特别地 \(m=\rho=2\) 自动满足独立性，因为实际元组与共轭元组的内场有不同的不衰减原子，且 \(B\) 单射。在更高重数时不可凭 \(\rho=2\) 自动断言候选对独立。

## 3　\(m=\rho=2\) 的直接证书及唯一尚未排除的情形

在 \(B^*B=I\) 的坐标中置
\[
 D_j=B^* T_j,\qquad A_j=T_j-BD_j,\qquad N=\bigcap_j\ker A_j.
\]
这里 \(N\) 是三个响应回到辐射像的列空间。取正定 \(S\) 及 \(\beta_j+\beta_j^*=D_j+D_j^*\)，
\[
 R_0=S^{1/2},\quad R_j=-S^{-1/2}\beta_j,\quad
 L=M-S-\sum_j\beta_j^*S^{-1}\beta_j.
\]
在 \(S=I,\beta_j=D_j\) 处，\(L=\sum A_j^*A_j\)，核为 \(N\)。若 \(N=0\)，已经严格。否则令 \(S=I+tE,\ \beta_j=D_j+tJ_j\)，其中 \(E^*=E,\ J_j^*=-J_j\)。在 \(N\) 上只须使下列一阶型严格正定，随后用 Schur 补取足够小的 \(t>0\)。
\[
 l(x)=\sum_j (D_j x)^*E(D_j x)-x^*Ex-
                     2\Re\sum_j (D_j x)^*J_jx.                       \tag{4}
\]

**\(N\) 为一条线。** 取其单位生成元 \(x\)。若某个 \(D_jx\) 不在 \(\mathbb R x\)，令 \(J_jx\) 等于它在实内积下垂直于 \(x\) 的分量的负值，其余扰动为零。该取值可由斜厄米矩阵实现，在首个基向量为 \(x\) 的坐标中只要求首个分量为纯虚。若所有 \(D_jx=d_jx,\ d_j\in\mathbb R\)，则取 \(E=(|d|^2-1)I\) 即使 (4) 正，唯一例外是 \(|d|=1\)。该例外正给实际匹配，不能擅自删去。

**\(N\) 二维。** 三个响应全部返回，已由 (3) 排除真实匹配。还可直接构造证书。记内场行为 \(F\)，则壁上 \(\partial_j F=ik F D_j\)。沿曲线的线性方程使 \(F\) 无共同零点，否则全壁皆零，违反单射。交换切向导数得 \(F C(\nu)=0\)，其中 \(C(y)=\sum_{\rm cyc}y_i[D_j,D_l]\)。法线遍历实球面，故复参数上行列式也恒零。无迹二阶复矩阵的行列式是三变量非退化二次型，其全零线性子空间至多一维。若恰一维，在有曲率、且 \(C(\nu)\ne0\) 的小片上，\(F\) 的行都在同一条固定线。这样的小片来自外接球接触点及法向图局部开性。求切导知该线在所有切向组合下不变。两张不同切平面张满三维，于是各 \(D_j\) 都保留它。沿壁传播后与两列独立矛盾。因此三个矩阵交换。

同时上三角化。任一联合对角三元组 \(\lambda\) 都有共同特征向量，若某个矩阵有不同对角元，则可同时对角化，反之用第一列。没有实单位三元组，否则已有匹配。作额外对角相似使严格上三角元任意小。对角极限中每个坐标选
\[
        E_{\lambda\lambda}=\sum_j|\lambda_j|^2-1,\qquad
        (J_j)_{\lambda\lambda}=-i\Im\lambda_j .
\]
则 (4) 对应的系数是 \((\sum|\lambda_j|^2-1)^2+2\sum(\Im\lambda_j)^2>0\)。足够小的上三角项仍可保留严格性。若相似坐标 \(x=P y\)，按 \(P^{-*}E P^{-1}\) 及同样方式拉回 \(J_j\)，即在原坐标实现严格扰动。

**关键边界。** 一维 \(N\) 的例外正是目前无法普遍排除的情形。两壁检验必须用同一条元组线；各自有线并不足够。若两壁的 \(N\) 都是一维但不同，直接将两份初始余量 \(\sum A_j^*A_j\) 拉回共同坐标并相加，核交为零，即得严格的双壁合并证书。合并证书及后一句是线性代数推论，未单独送审。对于 \(m=2,r=1,\rho=2\)，实际的稳定指数已使两壁都至少有一条返回线。若两壁都只剩同一条线，上面的严格性仍取决于指数是否真有非零实部。
