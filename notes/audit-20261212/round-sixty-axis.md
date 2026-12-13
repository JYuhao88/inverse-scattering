# 第六十轮　从远场模长恢复连续旋转轴与多项式约束

[研究报告](round-sixty.md) · [两列的方向分类](round-sixty-projective.md) · [完整拼接](round-thirty-eight-assembly.md)

## 1　无先验对称性的单体定理

设 \(D\) 是有界连通非空光滑三维域，外域连通。在 \(k>0,\ d\in S^2\) 实、\(p=e^{ikd\cdot x}\) 入射下，令 \(p+s\) 满足声软零迹，\(s\) 出射，远场 \(A\) 用 \(e^{ikr}/r\) 归一。给定任意实单位向量 \(n\)，有

\[
 |A(R_\theta\omega)|=|A(\omega)|\quad(\forall\theta,\omega)
 \quad\Longleftrightarrow\quad
 d\parallel n,\quad D\text{ 绕某条 }o+\mathbb R n\text{ 旋转不变}.
\]

\(R_\theta\) 为绕 \(n\) 的旋转。取 \(o\perp n\)，则 \(A=e^{-ik o\cdot\omega}a_0(n\cdot\omega)\)，**复**远场唯一确定 \(o\)。仅模长不能定平移。尤其两体同测时若满足左式，两体必须共轴。未假设球谐截断或有限阶旋转对称。

### 复球面上的因子

取 \(n=e_3\)。法导 \(q=\partial_\nu(p+s)\)，\(\nu\) 指向外域。单层公式
\[
 A(\omega)=-(4\pi)^{-1}\int_{\partial D}e^{-ik\omega\cdot y}q(y)\,dS_y
\]
在 \(\omega\cdot\omega=1\) 上全纯，受 \(C e^{C|\omega|}\) 控制。由 Rellich 和 \(|p|=1\)，\(A\not\equiv0\)。令
\(t=\omega_3,\ z=\omega_1+i\omega_2,\ w=\omega_1-i\omega_2=(1-t^2)/z\)。
用 \(f(t,z)\) 表示 \(A\)，以 \(\widetilde f\) 表示 \(\overline{A(\bar\omega)}\)。这里共轭不含对径变换。对实 \(-1<t<1\)，乘积在 \(|z|=\sqrt{1-t^2}\) 上恒定。先沿 \(\mathbb C^*\) 延拓再沿 \(t\) 延拓，得
\[
 f(t,z)\widetilde f(t,z)=a(t)
\]
其中 \(a\) 整且不恒零。

除去 \(a\) 的离散零点，\(f(t,\cdot)\) 无零，分解为 \(z^m e^{L_t(z)}\)，其中 \(L_t\) 在穿孔平面全纯。绕数 \(m\) 由连通性恒定。对 \(f\) 及倒数分别用两因子的增长界，得
\[
 |\Re L_t|\le C_t+C(R+|1-t^2|/R)+|m|\,|\log R|,\qquad |z|=R ,
\]
其中 \(C\) 与 \(t\) 无关。设 \(L_t=\sum l_j z^j\)，其**实部**第 \(j>0\) 阶 Fourier 系数为
\((l_jR^j+\overline{l_{-j}}R^{-j})/2\)。
让半径分别趋于无穷及零，得 \(|j|\ge2\) 的项全零，且 \(|l_1|\le2C\)。作为 \(f_z/f\) 的 Laurent 常数项，\(l_1\) 在非例外 \(t\) 上全纯。可去奇点定理和 Liouville 给出 \(l_1=B\) 为常数。实纬圈上的等模又给出 \(l_{-1}=-(1-t^2)\bar B\)，故在普通实纬圈上
\[
 f(t,z)=c(t)z^m \exp(Bz-\bar B w).
\]
最后的指数恰为 \(-ik o\cdot\omega\)，其中 \(o=-(2/k)(\Im B,\Re B,0)\)。将实体平移 \(-o\)，新远场除常相位外乘 \(e^{ik o\cdot\omega}\)，在旋转下按单一特征标 \(e^{im\theta}\) 变换。连续性补足例外纬圈和两极。

### 由出射场迫使壁上切向性

仍用 \(s\) 表示平移后的散射场。先在公共大球外用 Rellich 得 \(s(R_\theta x)=e^{im\theta}s(x)\)。在那里微分，再在连通外域解析延拓，得旋转生成元 \(X=(n\times x)\cdot\nabla\) 满足 \(Xs=im s\)。这一步未预设旋转后外域相同。

于是 \(X|s|^2=0\)，而壁上 \(|s|^2=1\)。若 \(X\) 在一点横切壁，一小片壁沿适当时间方向流入外域，扫出三维开集。沿轨道积分及壁迹连续性给出该开集内 \(|s|^2=1\)。实解析性使之外域恒等，违反远区衰减。因此生成元处处切壁，其流保持整个壁和实体。任取一条非退化壁圆，\(s=-p\) 的相位有单值实提升，故绕数零。由沿圆的微分方程 \(m=0\)，再由 \(p\) 沿圆恒定得 \(d\parallel n\)。

逆向由直接问题唯一性及平移公式。若有两个平移中心，取非极点且远场非零的纬圈，两指数之比必须在圆上恒定，故两横向位移相同。

[Danus 事实 29ff3ac1273ac691](../../experiments/danus/signed-runs/round60-axis/29ff3ac1273ac691.md) · [审稿记录](../../experiments/danus/signed-runs/round60-axis/verification.json)

## 2　内场一阶向量允许的全部多项式关系

取 \(F_1=S^+\Re q,\ F_2=S^+\Im q\) 于 \(D\) 内，\(S^\pm\) 分别取出射、入射单层。令
\[
 W=F_1\nabla F_2-F_2\nabla F_1,\quad J=i W\times\bar W,\qquad
 A^\#(\omega)=\overline{A(-\omega)} .
\]
此处 \(A^\#\) 含对径变换。下表给出在任一非空内开集上 \(P(x)\cdot J(x)\equiv0\) 的所有实多项式向量 \(P\)，其中 \(f,g\) 是任意实多项式。

|真实情形|允许的 \(P\)|
|---|---|
|绕 \(o+\mathbb R d\) 旋转不变|\(fd+g(x-o)\)|
|无此对称且 \(A,A^\#\) 复相关|\(fd\)|
|无此对称且二远幅独立|仅零|

特别地，存在非平凡关系就存在次数不超过一的关系。换任意常系数复基使 \(J\) 乘行列式模平方，关系不变。

**证明。** [常向量分类](round-sixty-projective.md)给出 \(J\) 的值至少张成 \(d^\perp\)，并处理了 \(P\parallel d\) 的分支。令 \(g_0=-S^+\bar q,\ h=(S^+-S^-)\bar q\)。在内部 \(F_1+iF_2=p,\ F_1-iF_2=\bar p+h\)，在外部 \(h=-g_0+\bar s\)。因此比值
\[
 \phi=(F_1-iF_2)/(F_1+iF_2)=p^{-2}+p^{-1}h
\]
有全空间解析表示。由商法则，假设给出全空间恒等式 \(iP\cdot(\nabla\phi\times\overline{\nabla\phi})=0\)。写 \(V=d\times P,\ L=\nabla h-ikdh\)，则 \(p^2\nabla\phi=-2ikd+pL\)，展开得
\[
 -2k V\cdot(p\nabla h+\bar p\nabla\bar h)+i P\cdot(L\times\bar L)=0.
\]

沿 \(x=r\omega,\ 0<|t|=|d\cdot\omega|<1\)，第一项的四个频率为 \(k(\pm1\pm t)\)，第二项只有 \(0,\pm2k\)。频率 \(k(1-t)\) 只来自 \(-2k\bar p V\cdot\nabla s\)。紧支单层的核在提出 \(e^{ikr}/r\) 后可在 \(1/r=0\) 展开，角向微分也成立。从两项中的最高幂逐阶下降，每阶不同频率的系数分别为零，可乘反向指数取长平均。即使 \(\deg P>\deg V\)，上述分离仍成立。

若 \(V\ne0\)，取 \(N=\deg V\)，写 \(V_j\) 为其齐次部分，缺项取零。将 \(s=e^{ikr}(A/r+A_1/r^2+\cdots)\) 代入，可得
\[
 ik A V_N(\omega)\cdot\omega=0,\qquad
 V_N(\omega)\cdot\nabla_S A+ik A V_{N-1}(\omega)\cdot\omega=0 .
\]
第二式已由第一式和稠密性消掉 \((ik A_1-A)V_N\cdot\omega\)。\(V_N\) 同时垂直于 \(d,\omega\)，在稠密开集上非零。第二式乘 \(\bar A\) 取实部给 \(V_N\cdot\nabla_S|A|^2=0\)，故 \(|A|\) 绕 \(d\) 连续旋转不变。由第 1 节，实体共轴。若 \(V=0\)，非零的 \(P=fd\) 可在 \(f\ne0\) 处约去标量，再用常向量分类。

在轴对称情形，两个实密度的层势均绕该轴不变，\(J\) 在轴外沿 \(d\times(x-o)\) 且不恒零。故关系等价于 \(P\cdot(d\times(x-o))\) 为零多项式。中心化且取 \(d=e_3\)，即 \(x_1P_2=x_2P_1\)，由互素性得表中第一行。反向直接验证。

## 3　用于双壁时的量词

要求第 38 轮的完整拼接，\(K\) 连通且无暴露共同开片。若 \(m=2\) 且存在真实匹配，物理实、虚元组构成实基。两个实体的 \(J\) 关系在 \(K\) 上传递，同一复远场固定相同的轴。因此，若存在 \(d\times P\ne0\) 的恒等关系而两体不共轴，可排除这个指定方向。高重数时须在承载入射的同一实二平面检验，不能任取两列代替。没有证明每个候选都产生关系。若实方向已经在完整空间内，所得几何是必要条件，不能由此否认该方向的存在。

[多项式稿](../../experiments/danus/signed-runs/round60-poly/proposal.json)经独立代理反驳审查和 [Danus 文字复核](../../experiments/danus/signed-runs/round60-poly/verification.json)，后者判 correct，但[网关 HTTP 500](../../experiments/danus/signed-runs/round60-poly/receipt.json)，未入图。两节均未作 PDE 的 Lean 验证。
