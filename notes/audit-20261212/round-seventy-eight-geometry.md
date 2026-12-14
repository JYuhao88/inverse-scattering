# 第 78 轮　横交点的消失阶怎样限制整个差室

设 \(X,Y\) 是三维有界非空连通光滑障碍物，各自外域连通。波数 \(k>0\)，实单位向量 \(d\)，入射波同为 \(e^{ikd\cdot x}\)。声软总场在各自壁上为零，散射部分满足出射条件。考虑两体互不包含且全复远场相同的假设。令 \(G\) 为公共开外域的无界连通分量，选取任意一侧，例如 \(X\)，令 \(C\) 为

\[
 \operatorname{int}(\mathbb R^3\setminus G)\setminus\overline X
\]

的任一连通分量。以下结论对每个这样的差室均成立，允许公共外域另有不通无穷远的空腔。

## 一、一个可以直接代入的排除

取任一公开交点 \(p\in\partial C\cap\partial X\cap\partial Y\cap\overline G\)。[第六轮的横交归约](../../experiments/danus/signed-runs/round6-edge/ca0fab4b1afd114f.md)和[角点首项计数](../../experiments/danus/signed-runs/round6-edge/frequency/212087e03406c919.md)表明，两张壁在此横截，两外法向的夹角为 \(\pi a/b\)，其中 \(0<a<b\)，分数既约。

若 \((x-p)\cdot\nu_C(x)\ge0\) 在差室几乎处处的光滑壁上成立，置 \(R_p=\max_{\overline C}|x-p|\)，则

\[
 \boxed{(kR_p)^2\ \ge\ (b+1)(b+4).}                                      \tag{1}
\]

不需要另外求真实场或差室本征函数。任一凸差室自动满足这一法向符号。下节的多球版本只在被切除部分要求一个经坐标变换后的局部符号，剩余室可以任意弯折。

[第 77 轮奇环](round-seventy-seven-volume.md)只用到室内有两独立实模态。这里还用到它们来自同一束真平面波的两个实相，因而在横交棱边处具有来自原壁的光滑性。一般角域的弱本征函数没有这个保证。式 (1) 给出了交角分母的显式全局上界，第六轮的局部频率判据则需要计算未知模态上的频率商矩阵。

## 二、切掉若干块后，低谱还要留得住

取有限个截球，数目至少为一。每个中心 \(p_i\) 是上述公开交点或差室光滑壁点。赋给它消失阶 \(L_i\ge1\)。在交点记

\[
 d_i=\sum_{\ell=0}^{L_i-1}\left\lfloor\frac{\ell}{b_i}\right\rfloor ,
\]

在光滑面只取 \(L_i=1,d_i=0\)。设 \(h=2-\sum_i d_i\ge1\)。所有交点同时取 \(L_i=b_i\) 时不损失维数。任一处提高到 \(b_i+1\) 还保留一维。若有 \(m\) 个独立实 Dirichlet 模态均光滑至各棱边，有足够的光滑延拓来取 Taylor 项，则可改取 \(h=m-\sum_i d_i\)。单凭 \(k^2\) 的弱谱重数为 \(m\) 不能这样替换。

以下参数逐球选取，暂略编号。取 \(c\in\mathbb R^3\)，\(R>0\)，\(|c|R<1\)，用球变换

\[
 D=1+2c\cdot z+|c|^2|z|^2,\qquad
 T(z)=p+\frac{z+c|z|^2}{D},\qquad \lambda=D^{-1}.
\]

令 \(A=T(B_R)\)，\(\Sigma=C\cap T(\partial B_R)\)。各 \(A_i\) 的闭包互不相交，切割球面与遇到的各原面及交曲线横截，完全不碰 \(\overline C\) 也允许。在 \(B_R\) 内要求变换后原壁具有 \(z\cdot N\ge0\)，\(N\) 是 \(T^{-1}(C)\) 的外法向。这个条件在每个横交点及光滑面点都可在足够小尺度实现。对内侧为负的单位法向定义函数，变换后在该点的切向 Hessian 增加 \(2(c\cdot\nu_C)I\)，两外法向非对径，故可以同时严格凸化。检验较大球仍须逐面核对符号。

记 \(s=L+1/2\)，取

\[
 \frac{1+|c|R}{2(1-|c|R)}\le\beta<s,\qquad
 \kappa^2:=\frac{k^2R^2}{(1-|c|R)^4}<(s-\beta)(s+\beta+2).
                                                               \tag{2}
\]
在 \(\Sigma\) 上取非负权
\[
 \rho(Tz)=\frac{\beta D(z)-(1-|c|^2R^2)/2}{R}.
\]
则剩余室 \(W=C\setminus\bigcup_i\overline{A_i}\) 非空，而且下式在原壁保留部分零迹的实 \(H^1(W)\) 函数中，至少有 \(h\) 维严格负子空间，
\[
 \mathcal Q(w)=\int_W(|\nabla w|^2-k^2w^2)\,dx
          +\sum_i\int_{\Sigma_i}\rho_i w^2\,dS .                            \tag{3}
\]
换言之，按重数计，剩余室上原壁 Dirichlet、切面 Robin 的本征值至少有 \(h\) 个严格小于 \(k^2\)。横截条件确保分片 Lipschitz，允许剩余室不连通。普通坐标 \(c=0\)、\(\beta=1/2\) 时，切面是 Neumann，(2) 为 \((kR)^2<L(L+3)\)。有严格余量时稍微增大 \(\beta\) 可给每个切面加正的 Robin 项。

## 三、证明

### 1. 实物两相能同时在多个点消去低阶项

[室谱归约](../../experiments/danus/signed-runs/round74-work/a6247b687b954fa5.md)保证 \(X\) 总场的实部和虚部限制在每室都是独立的零迹模态。因为原场在自己的光滑壁上光滑、在外域内部解析，这两项在差室角点具有同一侧光滑 Taylor 展开。若实相在某个室恒零，则唯一延拓和远处平面波主项给出矛盾。

在指定点依次把前面保留的实子空间限制到低阶 Taylor 项为零的核。若低于 \(\ell\) 阶都消失，\(\ell\) 阶齐次项调和且在两个切平面上消失。沿两平面交线取第三坐标，再按该坐标的最高次 \(j\) 过滤。其系数是二维 \(\ell-j\) 次齐次调和多项式，在两条横线消失。由正弦余弦表示，仅当 \(\ell-j\) 为 \(b_i\) 的正整数倍时有一维可选。故第 \(\ell\) 层至多损失 \(\lfloor\ell/b_i\rfloor\) 维。得到至少 \(h\) 维的公共实子空间，每个非零元 \(u\) 在每个中心消失阶 \(\ell\ge L\)。

棱边的有限阶由第六轮的角点频率下界保证。光滑壁点也可直接验证。把 \(u(x)e^{ky}\) 提升至四维调和函数，在中心用同型球变换、四维 Kelvin 权 \(D^{-1}\) 令单面局部严格凸。变换后调和函数 \(w\) 在壁上零迹。以 \(H(r)\) 表示域内球面平方积分，\(J(r)\) 表示域内球中梯度平方积分。小半径有 \(H>0\)，否则小截域由零 Dirichlet 边值推出恒零。分部积分和径向 Rellich 恒等式给出
\[
 J=\int w w_r,\quad H'=3H/r+2J,\quad
 rJ'=2J+2r\int w_r^2+\int_{\rm wall}(z\cdot N)|\partial_N w|^2.
\]
由 Cauchy 不等式，\(rJ/H\) 不减，于是 \(H/r^3\) 的对数导数不超过常数乘 \(1/r\)，排除无限阶消失。

### 2. 半径方向的精确能量

只看一个截球。三维变换的微分为 \(\lambda\) 乘正交阵，由两次反演的 Kelvin 恒等式可得
\[
 g(z)=\lambda^{1/2}u(Tz),\qquad \Delta g+Vg=0,\qquad V=k^2\lambda^2 .
\]
在坐标邻域越过原壁把 \(g\) 补零。令 \(r=|z|,\ t=\log r,\ v=r^{1/2}g(r\omega)\)，点号表示 \(t\) 导数。球面积分统一用单位球面测度。设
\[
 a=\|v\|_2,\quad n=v/a,\quad \mu=\dot a/a,\quad
 K=r^2V,\quad K_*=\frac{k^2r^2}{(1-|c|r)^4}.
\]
只在 \(a>0\) 处作除法。因 \(\dot K=2K(1-|c|^2r^2)/D\)，有 \(K\le K_*,\ \dot K\le\dot K_*,\ \dot K_*\ge2K_*\)。

定义
\[
 E=\int_{S^2}\left(|\nabla_S v|^2+\frac{v^2}4-\dot v^2-Kv^2\right),\qquad
 F(r)=\int_{\partial(T^{-1} C)\cap B_r}(z\cdot N)|\partial_Ng|^2.
\]
向量场
\[
 2(z\cdot\nabla g)\nabla g-z(|\nabla g|^2-Vg^2)+g\nabla g
\]
的散度是 \((2V+z\cdot\nabla V)g^2\)，切球外通量为 \(-E\)，原壁通量为 \(F\)。故
\[
 E=F-\int_{T^{-1} C\cap B_r}(2V+z\cdot\nabla V)g^2,\qquad
 \dot E=\dot F-\int_{S^2}\dot K v^2.
\]
最后一式为测度恒等式，\(\dot F\ge0\)。用光滑径向截断后逐半径微分即可，无需假定每个中间球面都横截。

域内有 \(\ddot v+\Delta_Sv-v/4+Kv=0\)。\(v^2\) 补零后与其一阶导数在壁上都为零，故
\[
 \tfrac12\frac{d^2}{dt^2}(a^2)=
 \int_{S^2}(\dot v^2+|\nabla_S v|^2+v^2/4-Kv^2).
\]
在紧的 \(t\) 区间上 \(a^2\) 局部 \(C^{1,1}\)，\(a>0\) 时 \(\mu\) 局部 Lipschitz。代入 \(\|\dot v\|_2^2/a^2=\mu^2+\|\dot n\|_2^2\)，定义
\[
 M=E/a^2+\mu^2+K_* .
\]
直接展开得
\[
 \dot\mu+\mu^2=M-K_*+2\|\dot n\|_2^2,\qquad
 \dot M=\dot F/a^2+\dot K_*-\int_{S^2}\dot K n^2+4\mu\|\dot n\|_2^2 .
\]
因此仅在 \(\mu\ge0\) 的上升段使用 \(M\) 的单调性。没有把它延伸到后续下降段。

### 3. 从消失阶比较到切面压力

在 \(t\to-\infty\) 时，\(v,\dot v,\nabla_Sv\) 同除 \(r^{\ell+1/2}\)，由 Taylor 和控制收敛分别趋于切锥上的首项、其 \(\ell+1/2\) 倍及其角梯度，锥外均补零。首项的角 Dirichlet 商是 \(\ell(\ell+1)\)。于是
\[
 \mu\to\ell+1/2,\qquad M\to(\ell+1/2)^2.
\]
起初 \(a,\mu\) 均正，故 \(\dot\mu+\mu^2\ge s^2-K_*\)。用
\[
 B(t)=s-\frac{K_*}{s+\beta+2}
\]
作比较。由 (2) 有 \(B>\beta\)，且由 \(\dot K_*\ge2K_*\) 得 \(\dot B+B^2\le s^2-K_*\)。对差乘上对数导数为 \(\mu+B\) 的积分因子，让起点趋于负无穷，得到 \(\mu\ge B\)。因 \(a\) 递增且 \(\mu\) 始终大于正数，这个比较一直成立至 \(R\)。

切面外法向取从截球指向余室的方向。由保角性，
\[
 dS_x=(R\lambda)^2 d\omega,\qquad
 \dot v=\frac{1-|c|^2R^2}{2D}v+(R\lambda)^{3/2}\partial_{\nu_A} u .
\]
故
\[
 \int_\Sigma u\partial_{\nu_A}u-\int_\Sigma \rho u^2
       =a^2(\mu-\beta)>0 .
\]
若截球包含整个差室且切面不碰差室，这已给出矛盾。否则每个截球内的能量差 \(\int_{C\cap A}(|\nabla u|^2-k^2u^2)\) 等于第一项通量。从总室能量差零中减去各球的贡献，得到 (3) 严格为负，且限制到余室仍为单射。这证明多球结论。若 (1) 不成立，取单个 \(L=b+1\)，普通坐标，半径略大于 \(R_p\) 而仍满足 (2)，就与截球不能覆盖全室矛盾。

## 四、纯室谱为何不足

以下例子是书面核查，未单独送审。令 \(X\) 的上边界在半径二的圆盘取平面 \(x_3=0\)，下部足够深。可具体取
\[
 X=\{(x',x_3):\ \phi(|x'|^2)+(x_3+2)^2<4\},
\]
其中 \(\phi\) 光滑凸非降，在 \([0,4]\) 恒零，之后严格递增至无穷。取 \(Y\) 为半径一、中心 \((0,0,-\cos\theta_j)\) 的球，\(\theta_j=\pi j/(2j+1)\)。两体凸且交叠，公共外域连通，交线的外法向夹角为 \(\theta_j\)。\(X\) 侧差室就是 \(C_j=Y\cap\{x_3>0\}\)，对每一交点星形，\(R_p\le2\)。

取方位角频率一子空间的最低 Dirichlet 本征值为 \(k_j^2\)。该子空间由绕轴转动的 Fourier 投影得到，变分极小模态也是全室模态。余弦和正弦给出两独立实列。对全部充分大 \(j\)，在室内一块固定离轴环带用同一个非零紧支试函数乘 \(\cos\varphi\)，便得 \(k_j\) 一致有上界。故这一侧普通双模和奇环条件都成立，而 (1) 右端随 \(b=2j+1\) 发散。若要固定任意 \(k>0\)，把两体一同按 \(k_j/k\) 缩放即可。

这一对照只说明从局部角点光滑性得到了在该室普通双模之外的排除。它不要求另一侧也通过全部已知检验，更不是同测反例。本结果不处理严格嵌套，也没有排除小分母且高频的所有横交问题。

## 五、核查记录

第 1 至第 3 节对应 [原生 Danus 事实 1fe8473c3e88d1de](../../experiments/danus/signed-runs/round78-geometry/1fe8473c3e88d1de.md)，[独立审稿 dceb1968314260b5](../../experiments/danus/signed-runs/round78-geometry/verification.json) 判为 correct，[入图回执](../../experiments/danus/signed-runs/round78-geometry/receipt.json)及 [SHA-256 清单](../../experiments/danus/signed-runs/round78-geometry/SHA256SUMS)已归档。三项直接前驱为 `ca0fab4b1afd114f`、`212087e03406c919`、`a6247b687b954fa5`。这是 AI 文字审查，未作 Lean 内核验证或具体域的数值谱认证。
