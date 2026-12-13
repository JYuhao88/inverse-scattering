# 第六十八轮　用屏蔽平衡测度排除任意比较体

[第 67 轮分散小簇](round-sixty-seven-positive.md) · [第 66 轮可见压力](round-sixty-six-positive.md) · [第 56 轮屏蔽势](round-fifty-six-local.md)

**新结论。** 只用参考体的一个静态边值问题检验第 7 节的单积分条件 (11)，即可得到单束唯一性。参考体可以整壁实解析，体内可以有任意精细的结构，没有预设格点、颗粒分解、间距、连管或统一曲率界。条件要求低频相消，局部质量的控制可由同一积分推出。不能由此断言任意光滑体的唯一性。

## 1　条件与结论

缩放 \(x\mapsto kx\) 到波数一。参考体 \(I\) 为三维非空有界连通光滑域，外域 \(X\) 连通，\(\bar I\subset B_L,\ L\ge20\)。定义
\[
 V=1\quad\text{于 }\bar I,\qquad
 (-\Delta+1)V=0\quad\text{于 }X,\qquad V\to0\quad\text{于无穷远},
 \qquad \mu=\frac{(-\Delta+1)V}{4\pi}.
\]
令 \(n\) 指向实体外。这个正测度含体积项和面项，
\[
 d\mu=\frac{1_I\,dx-\partial_n V|_X\,dS_{\partial I}}{4\pi},\qquad
 \widehat\mu(\xi)=\int e^{-i\xi\cdot x}\,d\mu(x),\qquad
 \eta=\sup_y\mu(B_2(y)).
\]
球 \(B_r\) 未写中心时均以原点为心。下文 \(C,c\) 是可逐式改变的绝对正常数。

* [原生事实 3f412b973193feef](../../experiments/danus/signed-runs/round68-positive/3f412b973193feef.md) · [复核 81d9c41a5cc65211](../../experiments/danus/signed-runs/round68-positive/receipt.json)。只要
  \[
                      L\int_{B_6}|\widehat\mu(\xi)|\,d\xi<c,               \tag{1}
  \]
  即得下述结论。这里正性给 \(\eta\le C\int_{B_6}|\widehat\mu|\)，因为存在非负 Schwartz 函数在 \(B_2\) 上至少为一、Fourier 支撑在 \(B_6\) 中，取低频缓变函数的模平方再放大即可。对每个平移作 Fourier 反演。
* [原生事实 a303c6041738e139](../../experiments/danus/signed-runs/round68-positive-mixed/a303c6041738e139.md) · [复核 d4b2c7070fc09e1c](../../experiments/danus/signed-runs/round68-positive-mixed/receipt.json)。在 \(B_6\) 上可任意分解 \(\widehat\mu=g+h\)，只要
  \[
                 \delta=L\eta+L\|g\|_{1}+\sqrt L\,\|h\|_{2}<c .           \tag{2}
  \]
  这里没有给 \(g,h\) 要求正性或空间来源。由前一条中的局部质量估计，(1) 的证明可取 \(g=\widehat\mu,\ h=0\)。

**结论。** 对每个实单位方向 \(d\)，同一束 \(p=e^{id\cdot x}\) 的真实声软总场 \(U\)，在 \(X\) 中的非零集没有有界分支。还必有 \(\lambda_1^D(I)>1\)。因此在全方向复远幅相等、散射修正 Sommerfeld 出射、总场壁值为零时，任意另一非空有界连通光滑实体且外域连通，都须等于 \(I\)。比较体不受 (1)、(2) 或相对位置的限制。证明不借用同一物体的第二次入射。

## 2　将真实法导和静态测度配对

记
\[
 Y(x)=e^{-|x|}/|x|,\quad G(x)=e^{i|x|}/|x|,\quad
 dq=\partial_n U\,dS/(4\pi),\qquad
 M=\sup_x\|U\|_{L^2(B_1(x))}.
\]
将 \(U\) 补零入体，\(V=Y*\mu,\ U=p-G*q\)，均连续到壁。固定单次实验的 \(M\) 有限，但必须建立几何一致的界。由球覆盖，\(\mu(\mathbb R^3)\le C L^3\eta\)。由核的局部可积和指数尾，\(V,\nabla V\) 在任意固定大小球上的 \(L^1\) 范数至多 \(C\eta\)。

Kato 不等式和模的法导跳跃给 \((\Delta+1)|U|\ge4\pi |q|\)。具体地，壁外用光滑凸模逼近，壁上从外侧有 \(|U|=s|\partial_n U|+O(s^2)\)，其中 \(s\) 是外距离。取近壁截断再放回壁，得到正的面项。四维提升 \(e^t|U(x)|\) 次调和，故 \(\sup|U|\le C M\)。用 \(V\) 乘在 \(B_2(y)\) 上为一、支于 \(B_3(y)\) 的非负截断测试。由
\((\Delta+1)V=2V-4\pi\mu\) 可舍去非正项，得到
\[
 |q|(B_2(y))\le C\eta M,\qquad
 \|Y*q\|_{L^2(B_1(y))}\le C\eta M,\qquad
                         Y*|q|\le C M V.                               \tag{3}
\]
第二式用 \(1/r\) 的局部平方可积和指数尾。第三式先以 \(Y(x-\cdot)\) 测试，得 \(Y*|q|\le C M\)。这些测试均可先正卷积，核的远端截断再送无穷。在 \(X\) 用屏蔽齐次方程及壁上界比较得到第三式，体内因 \(V=1\) 也成立。

**关键相消。** 取径向光滑截断 \(\chi\) 在 \(B_8\) 上为一、支于 \(B_{16}\)，\(\theta\) 在 \(B_{3/2}\) 上为一、支于 \(B_2\)。用带 \((2\pi)^{-3}\) 的逆 Fourier 变换，置
\[
 P=\check\theta*(G\chi(\cdot/L)),\quad
 s=p-P*q,\quad f=p-(G-Y)*q,\quad \sigma=q-s\mu .
\]
在 \(\bar I\) 上 \(f=Y*q\)，且 \(V=1\) 在 \(q\) 支集上。交换次序给精确配对
\[
 \int u\,d\sigma=
 \iint Y(x-y)[u(y)-u(x)]\,d\mu(x)\,dq(y)
                   +\int u(f-s)\,d\mu .                               \tag{4}
\]
双积分绝对可积由 \(V=1\) 得到。第一项的测试函数差消去了 \(Y\) 的奇性。因此一般连通体上无须先把壁分解成各自可解的孤立散射体。

## 3　传播核和局部误差的尺度

有
\[
 \begin{gathered}
 \operatorname{supp}\widehat P\subset B_2,\qquad
 \|\widehat P\|_\infty\le CL,\quad \|\widehat P\|_2\le C\sqrt L,\qquad
 |P(x)|+|\nabla P(x)|\le C/(1+|x|),\\
 |G-Y-P|(x)\le C_N(1+|x|)^{-N}\quad (|x|\le5L).                        \tag{5}
 \end{gathered}
\]
在 \(|\xi|\ge1/2\) 用径向 Fourier 公式
\[
 \widehat{G\chi(\cdot/L)}(\xi)=
       \frac{4\pi}{|\xi|}\int_0^\infty e^{ir}\chi(r/L)\sin(r|\xi|)\,dr .
\]
低于 \(1/2\) 时在取角平均前沿半径分部两次，零端边界项有界。平方范数界由 Plancherel，逐点界用 Schwartz 核及其导数卷积。最后一式的依据是
\(\widehat{G-\check\theta*G}=4\pi(1-\theta)/(|\xi|^2-1)\)，它在特征球附近为零且任意充分高阶导数可积，故逆变换离开原点后快速衰减。原点附近 \(G-Y\) 有界。辅助空间截断造成的卷积误差在五倍球内为 \(O_N(L^{-N})\)。

当 \(|x|\le4L\)，由 (3)、(5) 得 \(|s-f|\le C\eta M\)。(4) 给出
\[
                      \|\widehat\sigma\|_{L^2(B_2)}
                                    \le C\eta^2 M L^{3/2}.             \tag{6}
\]
具体地，把源球分成 \(O(L^3)\) 个单位格，纯为覆盖。每格的 \(\mu,|q|\) 质量分别至多 \(C\eta,C\eta M\)。距离小于一的点对由测试函数梯度和 (4) 中的一阶差控制。远对用指数尾求和。故绝对配对至多 \(C\eta^2 M\) 乘这些格子固定放大后 \(|u|+|\nabla u|\) 的局部上确界之和。若 \(u\) 是任意 \(L^2(B_2)\) 频率测试的逆变换，该上确界的平方和由局部 Sobolev、重叠有界和带宽限制控制为 \(C\|u\|_2^2\)。Cauchy–Schwarz 再对偶即得 (6)。

## 4　两次反演分别处理主项与余项

定义 \(Tv=P*(v\mu)\)。频率球到空间测度的映射
\[
 E v(x)=\int_{B_2}e^{i\xi\cdot x}v(\xi)\,d\xi
\]
有 \(\|E\|_{L^2(B_2)\to L^2(\mu)}\le C\sqrt\eta\)，由上述局部上确界平方和估计逐格乘质量上界而得。由
\(T=(2\pi)^{-3}E\,\widehat P\,E^*\) 在 \(L^2(\mu)\) 上的分解，\(\|T\|\le CL\eta\)。

另在带限测度合成空间上写 \(v(x)=\int_{\bar B_2}e^{i\xi\cdot x}\,d\nu(\xi)\)，范数取 \(\|\nu\|_{\rm TV}\)。有限测度表示唯一，空间完备。令 \(T_g\) 将该测度送到具有如下密度的测度
\[
                 (2\pi)^{-3}\widehat P(\xi)\int g(\xi-\zeta)\,d\nu(\zeta).
\]
其范数至多 \(CL\|g\|_1\)。以 \(p\) 的单位原子作输入，用 Neumann 级数得
\(s_0=(1+T_g)^{-1}p\) 的合成测度 \(\nu_0\) 满足 \(\|\nu_0\|_{\rm TV}\le2,\ \|s_0-p\|_\infty\le C\delta\)。无需在空间中寻找对应于 \(g\) 的某种实体。

把 \(s-s_0\) 限制于 \(L^2(\mu)\) 得
\[
 (1+T)(s-s_0)=-P*\sigma-(T-T_g)s_0 .
\]
右侧频率表达为 \(-\widehat P(\widehat\sigma+h*\nu_0)\)，因为只涉及 \(|\xi-\zeta|\le4\)。置 \(J=C\eta^2 M L^{3/2}+2\|h\|_2\)。用 \(E\) 和其后小范数反演，以及全空间 Fourier 反演，分别得
\[
 \|s-s_0\|_{L^2(\mu)}\le C\sqrt\eta L J,\qquad
 \|s-s_0\|_\infty\le C\sqrt L J+
           C\sqrt{\eta L}\|s-s_0\|_{L^2(\mu)}
           \le C(\delta+\delta^2 M).                                  \tag{7}
\]
这里第二式将 \(T(s-s_0)\) 移到右侧，\(\|P(x-\cdot)\|_{L^2(\mu)}\le C\sqrt{\eta L}\) 由倒距离衰减及壳层计数给出。因 \(U=f-Y*q\)，在 \(|x|\le4L\) 已得
\[
                 |U-p|\le C(\delta+\delta^2 M+\eta M)+|Y*q|.           \tag{8}
\]

## 5　远处逃逸与单束唯一性

### 5.1　不能直接用截断后的核控制远处

对 \(R=|x|>4L\)，写
\[
       G*q=G*(s_0\mu)+G*((s-s_0)\mu)+G*\sigma .
\]
第二项用 \(\|G(x-\cdot)\|_{L^2(\mu)}\le C\sqrt{\eta L}\) 及 (7)。第三项以 \(G(x-\cdot)\) 作 (4) 的测试，在源球及其邻域值与一阶导数均至多 \(C/R\)，故至多 \(C\eta^2 ML^3/R\)。

对首项令 \(\chi_0\) 在单位球为一、支于二球，
\(H_x(y)=\chi_0(y/L)G(x-y)\)。有
\[
 \|\widehat H_x\|_\infty\le C L,\quad
 \|\widehat H_x\|_2\le C L^{3/2}/R,\quad
 |\widehat H_x(\xi)|\le C_N(L^3/R)(L|\xi|)^{-N}\quad(|\xi|\ge2).
\]
第二式由 Plancherel，第三式在变量 \(y/L\) 中对相位 \(|x-y|-\xi\cdot y\) 分部，因对 \(y\) 的梯度至少为 \(|\xi|/2\)。第一式须注意 \(R\) 可远大于 \(L\)。在 \(G\) 中先加半径 \(R\) 的光滑环带截断，在 \([R/2,3R/2]\) 上取一。由 (5) 的径向公式得环带 Fourier 变换在 \(|\zeta|\ge1/2\) 的上界
\(C_N R(1+R\left||\zeta|-1\right|)^{-N}\)，在低频区为 \(O_N(R^{-N})\)。该上界有一致的整体积分，并在任意半径 \(u\le1\) 的频率球内积分至多 \(C u^2\)，因为径向峰的总积分有界，半径在 \([1/2,2]\) 中的球面与小球相交面积至多 \(C u^2\)。空间中乘 \(\chi_0(y/L)\) 对应频率中用绝对值至多 \(C_N L^3(1+L|\zeta|)^{-N}\) 的核卷积。自 \(1/L\) 起作二进制求和给出 \(CL\)。

对 \(H_x\) 与 \(s_0\mu\) 作 Fourier 配对。在 \(|\xi|\le2\) 内用 \(g\) 部分和 \(h\) 部分分别配对上确界和平方范数，代价为 \(C L\|g\|_1+C\sqrt L\|h\|_2\)。其余频率用高频尾与 \(\mu(\mathbb R^3)\le C\eta L^3\)。因此 (8) 去掉最后一项后在远处也成立。

对所有单位球取 \(L^2\) 范数，跨越半径 \(4L\) 时分开处理，用 (3) 吸收
\(M\le C+C(\delta^2+\eta)M\)。回代得
\[
                   M\le C,\qquad |U-p|\le C\delta+C V.                \tag{9}
\]
尤其在整个外域的任意零点以及实体壁上，\(V\ge\tau\)，其中 \(\tau\in(0,1)\) 为绝对常数。

### 5.2　用体积分数代替路径假设

用 \(V\) 乘平方截断作测试，因 \(0\le V\le1\)，得
\[
                   \int_{B_1(y)}(V^2+|\nabla V|^2)\le C\eta .
\]
若 \(W\) 是外域中总场的一个有界非零分支，\(\partial W\subset\{V\ge\tau\}\)。令
\(v=1_W(1-V/\tau)_+\)。截断因子在 \(\partial W\) 上消失，且对固定光滑体局部 Lipschitz，故补零后仍局部 Lipschitz，\(|\nabla v|\le|\nabla V|/\tau\)。无需对节点集假定正则性。每个单位球上 \(v-1_W\) 的 \(L^2\) 范数至多 \(C\sqrt\eta\)，Poincaré 又给 \(v\) 到其球平均的同阶上界。写 \(\alpha(y)=|W\cap B_1(y)|/|B_1|\)，即
\[
                    \alpha(y)(1-\alpha(y))\le C\eta .
\]
平移时 \(\alpha\) 连续，远处为零，因此处处 \(\alpha\le C'\eta\)。\(I\) 的分数由 \(V=1\) 也有同样上界。

对支撑在任一集合内的 \(H^1(\mathbb R^3)\) 函数用局部 Hölder 和 \(H^1\to L^6\) 得
\[
             \|u\|_2^2\le C\eta^{2/3}(\|\nabla u\|_2^2+\|u\|_2^2),
\]
其中求和取有界重叠的单位球覆盖。故 \(I\) 的首特征值严格大于一。若存在 \(W\)，限制场 \(U|_W\) 补零后 Rayleigh 商为一。确实，用模低于 \(t\) 截零、高于 \(2t\) 保留的光滑乘子可在 \(H^1_0(W)\) 中逼近，乘积梯度由 \(C|\nabla U|\) 控制。这与上述不等式矛盾。

若同测体 \(O\) 有开部位于 \(\bar I\) 外，用唯一延拓在其中取 \(U\ne0\) 的点。沿非零分支到达远区的路径最后一次离开 \(O\) 后进入无界公共外域。Rellich 迫使离开点 \(U=0\)，矛盾。故 \(O\subseteq I\)。若两体不同，\(O\) 的真实总场在 \(I\setminus\bar O\) 上非平凡、壁值为零，模截断后补零给 \(H^1_0(I)\) 的 Rayleigh 商一，亦矛盾。

## 6　真实可实现性与两条判据的区别

下面只在构造例子时使用离散点。判据本身只对实际连通实体的测度作检验。

### 6.1　指定连续屏蔽密度

固定 \(L\)，给非负非零 \(f_0\in C_c^\infty(B_{3L/4})\)，满足 \(\|Y*f_0\|_\infty<1/2\)。用网格 \(\ell\mathbb Z^3\) 上 \(m_i=\ell^3 f_0(x_i)>0\) 的点，令
\[
 z_i=\sum_{j\ne i}m_jY(x_i-x_j),\qquad
                 m_i e^{-r_i}/r_i=1-z_i .                              \tag{10}
\]
按壳计数，原点半径 \(t\) 的奇性代价为 \(O_{f_0}(t^2)\)。其余部分可光滑截断并用一致 Riemann 逼近。因此 \(z_i-(Y*f_0)(x_i)\to0\) 一致，每个 \(r_i\) 存在，且 \(r_i\le C m_i=O_{f_0}(\ell^3)\)。球两两分离。

置 \(H=\sum_i m_iY(\cdot-x_i)\)。因其他点源的绝对梯度和在本球上一致有界，由 (10) 得 \(H=1+O_{f_0,L}(\ell^3)\) 于各球面。于球外作比较，球并的真实屏蔽势夹在 \(H\) 的 \(1+O(\ell^3)\) 倍之间。球内 \(H\) 积分趋零，因为本极点贡献至多 \(C m_i r_i^2\)，其余项有界且球的总体积趋零。由平移的局部 \(L^1\) 连续性和 Riemann 逼近，\(H\to Y*f_0\) 于局部 \(L^1\)。施加 \((-\Delta+1)/(4\pi)\) 后得屏蔽测度趋于 \(f_0\,dx\)。测度非负且支撑在共同紧集，故为弱收敛。

每个有限构型用线段连成紧集，取光滑连通薄邻域并保持外域连通。可由卷积正则超水平集取包含紧集的分量、填平有界补集，因紧集补集连通，从离开紧集固定距离的紧区域可用有限组安全通路逃逸，故填平后仍任意薄。用光滑定义函数的 \(C^1\) 实解析逼近保留严格包含和拓扑。屏蔽势是 \(H^1\) 范数平方在体内至少为一的约束下的极小元。线段由横向对数截断知 \(H^1\) 容量为零，故把球并势略放大，在段附近加任意小 \(H^1\) 代价的非负截断，即得薄邻域能量的上界。单调性给下界。由弱收敛、唯一极小和范数收敛，势在 \(H^1\) 强收敛至球并势。沿对角线选择即可得到整壁实解析的连通实体，体积任意小，屏蔽测度弱逼近 \(f_0\,dx\)，且 \(\{f_0>0\}\) 的每个紧子集上的点都可离实体任意近。固定 \(L\) 后共同紧支撑和质量有界还使 Fourier 逼近在 \(B_6\) 上一致。

### 6.2　(2) 严格超出 (1)

取 \(\gamma\) 为支在 \(B_{2/3}\) 且在闭三分之一球严格正的光滑非负函数，\(\psi\) 为单位球内非零光滑非负函数，\(y_j\) 在 \(B_{L/2}\) 中两两相距至少五。令
\[
 f_0(x)=\frac{\alpha}{L}\gamma(x/L)
      +\frac{\alpha}{L}\sum_{j=1}^{\lfloor L\rfloor}(1+\sigma_j)\psi(x-y_j),
                    \qquad \sigma_j=\pm1 .
\]
其中 \(\alpha>0\) 固定且充分小。则 \(\|f_0\|_\infty\le C\alpha/L\)。首项的 Fourier \(L^1\) 范数至多 \(C\alpha/L\)，第二项的 Fourier \(L^2\) 范数至多 \(C\alpha/\sqrt L\)，后者用支集不交和 Plancherel。

有一组符号使第二项的 Fourier 变换在 \(B_6\) 上 \(L^1\) 范数至少 \(c\alpha/\sqrt L\)。取独立均匀符号，去掉确定性均值由凸性和对称性只会减小绝对值期望。每个频率处的中心化调制和二阶矩为 \(n=\lfloor L\rfloor\)，四阶矩至多 \(3n^2\)，插值给绝对值期望至少 \(c\sqrt n\)。乘 \(|\widehat\psi|\) 积分后选取一组实现即可。首项不能抵消这个量级。

取上述实际构型使 Fourier 一致误差不超过 \(\alpha/L^2\)，并用有限球覆盖和弱逼近保证 \(\eta\le C\alpha/L\)。将首项 Fourier 变换归入 \(g\)，其余都归 \(h\)，则 (2) 成立，而 (1) 的左边趋于无穷。去掉第二项则可直接满足 (1)。实际测度质量与 \(\alpha L^2\) 同阶。Newton 自能至多 \(C\alpha L^2+C\alpha^2L^3\)，因为距离小于一时 \(1/r\le eY(r)\) 且 \(V\le1\)，其余用有界连续核 \(1/\max(1,r)\) 和弱逼近。将该测度化为概率，得 Newton 容量至少 \(c_\alpha L\)，包围球给反向上界。

故这些参考体的总容量可任意大，甚至可以使整个 \(B_{L/3}\) 离实体任意近，同时材料总体积任意小。这里的密指空间距离，不指体积分数。所有例子都先固定 \(L\) 再选微观尺度。没有得到对 \(L\) 一致的几何逼近速率或阈值数值。

## 7　去掉单列的局部屏蔽质量限制

[原生事实 ab63ae20e9b1a35c](../../experiments/danus/signed-runs/round68-positive-single/ab63ae20e9b1a35c.md) · [复核 0024040f51861d7e](../../experiments/danus/signed-runs/round68-positive-single/receipt.json)

可进一步把充分条件压成**一个静态积分**
\[
       \boxed{L\int_{B_6}\min\{|\widehat\mu|,|\widehat\mu|^2\}<c .}          \tag{11}
\]
结论与第 1 节相同。先在 \(B_6\) 上写 \(\widehat\mu=g+h\)，只要求
\(\delta=L\|g\|_1+\sqrt L\|h\|_2\) 足够小。取 \(g=\widehat\mu\,1_{\{|\widehat\mu|>1\}}\) 即有 \(\delta\le c+\sqrt c\)。

**关键变化。** 设 \(e_i\) 是每个半开单位方格的真实 \(\mu\) 质量。第 1 节的带限非负覆盖函数平移测试给
\[
 e_i\le C\|g\|_1+\beta_i,\qquad \beta_i\ge0,\qquad
                 \|\beta\|_{\ell^2}\le C\|h\|_2.
\]
后一项为 \(h\) 乘固定 Fourier 截断后的逆变换在格点取值的模，平方和由带宽和局部 Sobolev 得到。仅 \(O(L^3)\) 格会有质量，故
\[
 \|e\|_4^2\le C\delta^2/\sqrt L,\quad
 \|e\|_\infty\le C\delta/\sqrt L,\quad
 \|e\|_1\le C\delta L^2 .
\]
各格至多留 \(C\|g\|_1\) 的质量作为 \(\mu_0\)，其余为 \(\mu_1\)。对实体上的有界函数 \(b\)，
\[
           \|\widehat{b\mu_1}\|_{L^2(B_2)}
                       \le C\|b\|_\infty\|\beta\|_2.                      \tag{12}
\]
同样由逆 Fourier 测试的格上确界平方和估计得到。

**按局部质量求和。** 令 \(E_i=\sum_j e^{-|i-j|/4}e_j\)。第 2 节中局部 \(V,\nabla V\) 的 \(L^1\) 估计直接给 \(C E_i\)。同格压力总变差至多 \(C M E_i\)。在实体内，\(|f-s|\) 由 \(C M E'_i\) 控制，其中 \(E'\) 包括 \(E\) 及其与快速衰减非负序列的卷积，来自 (5)。关于 \(Y*|q|\) 的全局比较没有改变，所以 \(\sup_{\bar I}|s|\le C M\)，无需外部场的统一上确界假设。

(4) 的每个局部测试上确界现只付 \(C M(E'_i)^2\)。近对用邻格质量，远对分别将另一个变量的质量以指数尾卷积，最后一项付 \(C M e_i E'_i\)。故 (6) 改为
\[
  \|\widehat\sigma\|_{L^2(B_2)}
        \le C M\|E'\|_4^2\le C\delta^2 M/\sqrt L .
\]
对 \(|x|=R>4L\) 的 Green 测试，源球各格的上确界及梯度至多 \(C/R\)，以 \(O(L^3)\) 个格的平方和估计给 \(|G*\sigma(x)|\le C\delta^2 M L/R\)。

**只反演低质量部分。** 对 \(T_0v=P*(v\mu_0)\)，第 4 节的限制算子范数至多 \(C\sqrt{\delta/L}\)，故 \(T_0\) 在 \(L^2(\mu_0)\) 上的范数至多 \(C\delta\)。保留同一 \(s_0,\nu_0\)，则
\[
  (1+T_0)(s-s_0)=-P*(\sigma+s\mu_1)-(T_0-T_g)s_0 .
\]
去掉 \(-\widehat P\) 后的右侧频率因子为
\(\widehat\sigma+\widehat{s\mu_1}+h*\nu_0-\widehat{s_0\mu_1}\)，由 (12) 在二球的 \(L^2\) 范数至多 \(C\delta(1+M)/\sqrt L\)。所以
\[
 \|s-s_0\|_{L^2(\mu_0)}\le C\delta^{3/2}(1+M),\qquad
 \|s-s_0\|_\infty\le C\delta(1+M).
\]
远处 \(G*(s_0\mu)\) 的证明保留整个 \(\mu\)，其余对 \(\mu_0\) 用原来的行估计，对 \(\mu_1\) 用
\[
 |G*((s-s_0)\mu_1)(x)|\le
           C\|s-s_0\|_\infty\|\beta\|_2 L^{3/2}/R .
\]
两区合并后 \(|U-p|\le C\delta(1+M)+|Y*q|\)。局部 \(L^2\) 代价是 \(C\delta M/\sqrt L\)，故仍能吸收，得到 (9)。余下的体积分数排除只需局部质量小，现有的 \(C\delta/\sqrt L\) 已足够。

**单积分可严格强于 (2) 的书面例子。** 未另送审。第 6.1 节改取
\[
 f_0(x)=\frac{\alpha}{L}\gamma(x/L)+\alpha L\,\psi(\sqrt L\,x).
\]
第二项总质量为 \(c_\psi\alpha/\sqrt L\)，其屏蔽势上界为 \(C\alpha\)，由缩放 Newton 核即得。选 \(\alpha\) 足够小，仍满足第 6.1 节。第二项 Fourier 变换在 \(B_6\) 上的 \(L^2\) 范数至多 \(C\alpha/\sqrt L\)。选弱逼近使 Fourier 误差至多 \(\alpha/L^2\)，并保留单位球内至少一半第二项质量。由 (11) 的分解证明得唯一性，也可用 \(\min(|g+h|,|g+h|^2)\le 2|g|+2|h|^2\) 直接检验。此时 \(L\eta\ge c_\psi\alpha\sqrt L/2\) 发散，不再满足 (2)。这项改进沿用真实体的静态测度，未把指定的光滑密度直接认作真实实体的平衡测度。

## 8　仍未解决的步骤

(4) 把壁源近场误差压到局部质量的二次量级。主体传播的反演仍需低频小量，不能仅由低阶角矩或总容量推出。本文没有证明任意相位编码阵列的低频影响都能吸收，也没有排除含大核心的一般真实稳定线。本文为纸笔证明和 Danus 文字审查，没有新增 Lean 内核验证。
