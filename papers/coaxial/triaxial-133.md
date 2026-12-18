# 第 133 轮　三轴共焦窄带，只在一张截面上传到无穷远

[旋转情形](review-133.md) · [全椭球上的坐标式](../../notes/confocal-scattering-commutation.md) · [原始物理命题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论和局部性

固定 \(a_1<a_2<a_3<\lambda_1<\lambda_2\)。参考坐标由平移旋转任选。记
\[
 E_l=\{x:\sum x_i^2/(l-a_i)=1\},\qquad P(z)=\prod_{i=1}^3(z-a_i).
\]
在最大根 \(\lambda>a_3\) 的区域，用另外两根 \(\nu\in[a_1,a_2]\)、\(\mu\in[a_2,a_3]\) 作角坐标。坐标平面上的根用清分母后的多项式定义。取 \(a_1\le\nu_0<a_2\)。取截面 \(S\) 为 \(\nu=\nu_0\) 的一张双叶双曲面（选定 \(x_1\) 的符号），端点 \(\nu_0=a_1\) 时取平面 \(x_1=0\)。下文只用 \(\lambda>a_3\) 的部分。记 \(\Gamma_j=E_{\lambda_j}\cap S\)。

取原题两件 \(D,C\)，每件在带外均可无对称、非解析。假设

1. \(\partial D\) 在整圈 \(\Gamma_1\) 的邻域与 \(E_{\lambda_1}\) 重合，向 \(\lambda\) 增大为外侧。
2. \(S\) 在 \(\lambda_1<\lambda\le\lambda_2\) 的闭外端环带均在 \(X_D=\mathbb R^3\setminus\bar D\)。该环带在 \(S\cap X_D\cap\{\lambda>\lambda_1\}\) 中的分支无界。这里无需整张截面的射线无阻。
3. 在 \(\partial C\cap E_{\lambda_2}\) 有一点 \(p\) 位于公共外域无界分支的闭包中，且与 \(E_{\lambda_2}\) 的局部图全阶相切。它在 \(E_{\lambda_2}\cap X_D\) 与 \(\Gamma_2\) 同一连通分支。可特别取 \(p\in\Gamma_2\)。

则任意 \(k>0\)、任意入射单位方向 \(d\) 下两件的完整远幅都不同。两件无需嵌套。平面版例如只需内件有长轴法平面上的整圈三轴带且该平面上外侧干净，比较件在更大的共焦圈上有一处可达的全阶接触。双曲面版的带甚至可以避开三张主平面的公共轴。这里只要求该圈附近的两维带。可在两圈以外各加独立的光滑小鼓包，保留严格嵌套与上述条件并破坏全部刚体对称。

**同测的后果。** 假设同测。Rellich 与唯一延拓给公共无界分支上的同一总场。因 \(p\) 在 \(D\) 外，近处 \(C\) 的整片外侧由局部光滑图连通，故总场 \(U=U_D\) 在该图上为零。以椭球图替换后其复合解析且全部喷射为零，由假设 3 沿椭球传播得到 \(\Gamma_2\) 旁的整带零。第一带由自身的 Dirichlet 及局部解析边界正则性给解析的 \(U\) 和零迹。因而在两圈之间连同端点的紧环带附近，\(U\) 解析，且在端点两张椭球上均有一条开带的零迹。

## 2　选取使径向与周期角一同给出椭圆算子的截面

在本环带附近取
\[
 ds=d\lambda/\sqrt{P(\lambda)},\qquad
 dt=\pm d\mu/\sqrt{-P(\mu)},\qquad
 dv=\pm d\nu/\sqrt{P(\nu)} .
\]
用 \(t\) 的整周期依次走遍 \((x_2,x_3)\) 的四个象限。\(v\) 仅取 \(\nu_0\) 附近，在 \(a_1\) 处跨过 \(x_1=0\) 时改号。事实上
\[
 x_i^2=\frac{(\lambda-a_i)(\mu-a_i)(\nu-a_i)}{P'(a_i)} .
\]
每个单根端点处用带号平方根作局部自变量，积分坐标对它有非零导数。因 \(\nu<a_2,\ \mu<\lambda\)，无根相撞，所得正交解析坐标在各接缝仍正则。记 \(s_j=s(\lambda_j)\)，\(s_\infty=s(\infty)<\infty\)，\(v_0\) 对应 \(S\)。置 \(p(z)=k^2z^2/4\)，
\[
 D_\lambda=\partial_s^2+p(\lambda),\quad
 D_\mu=-\partial_t^2+p(\mu),\quad D_\nu=\partial_v^2+p(\nu).
\]
由上式微分可得 \(s,t,v\) 的度量对角元依次为
\((\lambda-\mu)(\lambda-\nu)/4,\ (\lambda-\mu)(\mu-\nu)/4,\ (\lambda-\nu)(\mu-\nu)/4\)，故 Helmholtz 方程等价于
\[
 (\mu-\nu)D_\lambda U+(\nu-\lambda)D_\mu U+(\lambda-\mu)D_\nu U=0 .
\]
在柱面 \(Z=[s_1,s_2]\times\mathbb T_t\) 定义
\[
 w=\lambda-\mu,\quad A=(D_\lambda-D_\mu)/w,\qquad
 B=D_\mu-\mu A .
\]
分母一律左乘。\(D_\nu U=(\nu A+B)U\)。有 \([A,B]=0\)，因为 \([A,D_\mu]=-w^{-1}[D_\mu,\mu]A\) 且 \([A,\mu]=-w^{-1}[D_\mu,\mu]\)。所以 \(AU\) 仍解同一方程。在两端开带上
\[
                 (\nu-\mu)AU=(D_\nu-D_\mu)U=0
\]
只用纯切向导数。归纳得 \(f=U(\cdot,\cdot,v_0)\) 满足 \(A^n f|_{\partial Z}=0\) 对全部 \(n\ge0\) 成立。若只有单圈零迹而无开带，不能作这一步。

## 3　联合展开和衰减

在 \(L^2(Z,w\,ds\,dt)\) 取 \(L=-A\) 的径向 Dirichlet 实现。因
\[
 wL=-\partial_s^2-\partial_t^2+p(\mu)-p(\lambda),
\]
它自伴、下有界、紧预解，特征函数光滑。按重数计，特征值 \(\Lambda_j\) 满足 \(1+\max(0,\Lambda_j)\asymp 1+j\)，将二次型加常数并与矩形周期柱上的正弦及 Fourier 基比较即可。\(B\) 保持每个光滑特征空间，因交换性及在此空间 \(B=D_\mu+\Lambda_j\mu\) 保留零迹。又 \(wB=\lambda D_\mu-\mu D_\lambda\) 对称。于有限维空间中对角化，取实联合正交规范基，\(B\) 的特征值记 \(b_j\)。

每个基函数 \(e_j\) 是 \(\phi_j(s)\psi_j(t)\)，因为对每个固定 \(t\)，径向普通方程与左端零迹给至多一维解。令两因子各自按无权二范数归一，另乘一致上下有界的常数。省下标，
\[
 \phi''+K(\lambda)\phi=0,\qquad
 K(z)=p(z)+\Lambda z-b,\qquad
 -\psi''+(p(\mu)+\Lambda\mu)\psi=b\psi .
\]
由两端零迹和角周期，
\[
 \min_{[a_2,a_3]}(p(z)+\Lambda z)\le b
 \le\max_{[\lambda_1,\lambda_2]}(p(z)+\Lambda z)-\pi^2/(s_2-s_1)^2 .
\]
所以 \(|b|\lesssim1+|\Lambda|\)。在原区间，两式给出函数与一阶导数的上确界均至多按 \(1+|\Lambda|\) 的固定幂增长，直接用一维二阶 Sobolev 估计即可。

由于 \(f\) 在紧柱面解析，复邻域上 \(1/w\) 及系数一致有界，Cauchy 估计在 \(n\) 个等宽嵌套邻域上给 \(\|L^n f\|\le C^{n+1}n^{2n}\)。§2 的全阶相容性允许逐次分部积分，所以 \(c_j=(f,e_j)\) 满足
\[
          |c_j|\le C_0 \exp(-c_0\sqrt{1+\max(0,\Lambda_j)}) .
\]
对大正 \(\Lambda_j\) 取 \(n=\lfloor c\sqrt{\Lambda_j}\rfloor\) 且 \(c\) 充分小即可。

## 4　沿真实截面走到无穷远

对每个 \(j\) 将 \(\phi\) 的普通方程沿实轴延至 \(s_\infty\) 前。充分高的 \(\Lambda\) 使 \(K\) 在 \(\lambda\ge\lambda_1\) 单调增加，特别是 \(K(\lambda_2)\ge\pi^2/(s_2-s_1)^2\)。在 \(s\ge s_2\)
\[
   \frac{d}{ds}\left(\phi^2+\frac{(\phi')^2}{K}\right)
             =-\frac{K_s(\phi')^2}{K^2}\le0.
\]
故 \(\phi\) 至无穷远有一致的多项式界，每个实紧段上 \(\phi'\) 也有多项式界。低模只有有限项。

每个固定模都趋零。确实置 \(r=\sqrt\lambda\)，在充分大的 \(r\) 上有 \(dr/ds=\sqrt{P(r^2)}/(2r)\)。方程变为
\[
 \phi_{rr}+(2/r+O(r^{-3}))\phi_r+(k^2+O_j(r^{-2}))\phi=0 .
\]
因此 \(r\phi\) 和其导数满足常频振子加可积扰动。对振子正定能量作 Gronwall 估计即得 \(\phi=O_j(r^{-1})\)。从而级数 \(\sum c_j e_j\) 在整个实半柱面上一致绝对收敛，趋零对 \(t\) 一致。

最后须确认延伸的级数在原柱面以外仍代表物理值。每个实紧段上从实点向复邻域积分两个普通方程，将一阶导数分量除以 \(N_j=\sqrt{1+|\Lambda_j|}\) 后系统矩阵范数至多 \(C N_j\)。故在小复管内每项除系数外至多是多项式乘 \(\exp(C N_j(|\Im s|+|\Im t|))\)。§3 给局部正规收敛，级数在整个 \(s_1<s<s_\infty\) 实解析。在开环带内由谱展开等于 \(U|_S\)。由假设 2 和实解析延拓，到同一分支的无界序列上仍等于 \(U\)。这与 \(|U|=1+O(|x|^{-1})\) 矛盾。

**适用界线。** 这里选最小角根作横向变量。若固定另一个角根，则剩余角与径向的二阶项同号，上述 \(L\) 失去椭圆性。已知完整椭球的分离变量证明用全球面角算子，本证明在一张物理截面上联合展开，并由局部零带强制两个有限径向端点的相容性。尚无一般非共焦壁的相容性，未将此稿计入已编译论文。纸笔推导，AI 交叉反查，未作 Lean 或外部同行评审。
