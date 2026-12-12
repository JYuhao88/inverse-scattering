# 第二十一轮　两处接触共用一个逆二次型

[角向刚性](round-twenty-one-angular.md) · [Darboux 四次式 7dd3db0e8f0669c1](../../experiments/danus/signed-runs/round21-cyclide/7dd3db0e8f0669c1.md) · [Lorentz 推论 95495911108ad2fe](../../experiments/danus/signed-runs/round21-lorentz/95495911108ad2fe.md) · [核验 84477a72b1334705](../../experiments/danus/signed-runs/round21-lorentz/verification.json)

**要检验的反证。** 同一个高端零面碰到两处物理壁时，两处各自必给出一个常参数和一条有向接触条件。若这两个常数必须不同，或两侧朝向必相反，就排除了双触。下面证明两个常数自动相等，两个朝向也相容。第 5 节给出高端实分支严格包围完整低端障碍物的几何对照。

## 1　从任一触点的四次式出发

沿用[角向刚性](round-twenty-one-angular.md)的普通双触三维开片。两处分别投影到真实壁单位切丛的开集。取开稠密的局部乘积图，使两处低壁都非脐，各自满足
\[
 \begin{aligned}
 & L=n+i t,\quad Z=y+cL,\quad c=1/h,\quad b=n\times t,\quad S=Dn,\\
 & h=A+i\big(u\cdot t+C\sqrt{\alpha}\big),\quad
 M=A\,\mathrm{Id}+S,\quad u=M^{-1}\nabla A,\quad
 \alpha=M(b,b)>0,\quad C\ne0,\quad \det M\ne0 .
 \end{aligned}
\]
这里 \(n\) 是低壁实外法向，\(\nabla A\) 是内蕴梯度。\(A,C,u\) 可随触点变化，两个开片也可不同。假设已有一个非零实多项式
\[
 D(Z)=a(Z\cdot Z)^2+(\ell\cdot Z)(Z\cdot Z)+D_2(Z),\qquad
 \deg D_2\le2
\]
在三维图上恒为零。由本轮的四次式定理，只需从任意一处触点得到一个这样的式子。

取 Lorentz 空间 \(\mathbb R^{4,1}\)，规定
\[
 \langle(s,x,r),(s',x',r')\rangle=x\cdot x'-sr'-rs',\qquad
 Y(z)=(1,z,z^2/2).
\]
保留复双线性约定。记 \(\widehat y=Y(y),\ \mathcal Z=Y(Z)\)，实三维向量 \(X\) 在 \(y\) 处的提升为 \(\widetilde X=(0,X,X\cdot y)\)。直接有
\[
 \langle Y(z),Y(w)\rangle=-(z-w)^2/2,\quad
 \langle\widetilde X,\widetilde X'\rangle=X\cdot X',\quad
 dY_y(X)=\widetilde X.
\]
将 \(D\) 写成 \(D(z)=\langle\mathcal A Y(z),Y(z)\rangle\)，其中 \(\mathcal A\) 为 Lorentz 度量的实自伴算子。该表示只用 \(1,z_i,z^2/2\) 的两两乘积。

## 2　同一个 \(D\) 在两片低壁上都不为零

固定任一触点 \(y\)，让 \(t\) 在其角弧上变化。因 \(L^2=0\)，有 \(\mathcal Z=\widehat y+c\widetilde L\)，所以
\[
 D(y)h^2+2\langle\mathcal A\widehat y,\widetilde L\rangle h+
 \langle\mathcal A\widetilde L,\widetilde L\rangle=0 .
\]
令 \(r=A n+u\)。如[角向刚性第 5 节](round-twenty-one-angular.md)，\(\alpha\) 在 \(e^{i\theta}\) 的有理函数域中没有平方根。故 \(h\) 的首一最小多项式为 \((h-r\cdot L)^2+C^2\alpha\)。比较系数，包括原多项式在当前 \(y\) 恒零的可能性，得
\[
 \begin{aligned}
 \langle\mathcal A\widehat y,\widetilde L\rangle&=-D(y)r\cdot L,\\
 \langle\mathcal A\widetilde L,\widetilde L\rangle
    &=D(y)\big((r\cdot L)^2+C^2\alpha\big).
 \end{aligned} \tag{1}
\]
角弧上的 \(L\) 复张成三维，故环境梯度 \(\nabla D(y)=-2D(y)r\)。沿路径解此线性方程，可知在低壁连通片上 \(D\) 恒零或处处非零。

若恒零，则 \(\mathcal A\widehat y\) 与 \(\widehat y\) 和所有 \(\widetilde X\) 正交，故是 \(\widehat y\) 的倍数。倍数在有限个特征值中连续变化，必为常数。非脐实壁开片的 \(\widehat y\) 张成整个 Lorentz 空间，否则实壁上有形如 \(a y^2+b\cdot y+c=0\) 的非平凡恒等式，迫使其为球面片或平面片。因此 \(\mathcal A\) 为标量，\(D\) 是零多项式，矛盾。

这也证明该类高端方程在常数倍意义下唯一。两个非零方程在同一低壁上按梯度等式之比为常数，消掉后得到一个沿该壁恒为零的方程，故差多项式恒零。

## 3　两处的常数相同

对切向 \(X\) 定义 \(T_X=\widetilde X+(u\cdot X)\widehat y\)，另置
\[
 N=\widetilde n+A\widehat y,\qquad
 \lambda=\langle\mathcal A N,N\rangle.
\]
\(N\) 和正交切标架给出的两个 \(T_X\) 实正交归一，都与 \(\widehat y\) 和 \(\mathcal A\widehat y\) 正交。把式 (1) 第二行用于 \(\widetilde L+(r\cdot L)\widehat y=N+iT_t\)，比较实虚部，按角延拓得
\[
 \langle\mathcal A N,T_X\rangle=0,\quad
 \langle\mathcal A T_X,T_Y\rangle
   =\lambda X\cdot Y-D C^2\operatorname{adj}(M)(X,Y).
\]
这里 \(\operatorname{adj}(M)(t,t)=M(b,b)\)。故 \((\mathcal A-\lambda)N=\rho\widehat y\)。由 \(dA(X)=u\cdot MX,\ n\cdot X=0\)，有 \(dN(X)=T_{MX}\)，所以
\[
 d\lambda=0,\qquad
 \rho=-D(y) C^2\det M\ne0 .
\]
第二个等式通过对向量等式求导后与 \(T_Y\) 配对得到。

令 \(\tau=|\Im Z|\)，\(W=\operatorname{span}_{\mathbb R}(\Re\mathcal Z,\Im\mathcal Z)\)。因为
\[
 \langle\mathcal Z,\mathcal Z\rangle=0,\qquad
 \langle\mathcal Z,\overline{\mathcal Z}\rangle=2\tau^2,\qquad
 \langle\mathcal A\mathcal Z,\mathcal Z\rangle=0,
\]
\(W\) 是正定二平面，且 \(\mathcal A\) 的压缩在该平面是纯量。两处各有 **\(N_j=\Re(\mathcal Z/c_j)\in W\)**，都是单位向量。因此两处算出的 \(\lambda_j\) 是同一常数。设 \(B=\mathcal A-\lambda\,\mathrm{Id}\)，则 \(\langle BW,W\rangle=0\)。

## 4　同一逆方程，同侧接触

在标架 \(\widehat y,T_1,T_2,N,e_\infty\)，\(e_\infty=(0,0,1)\) 下，实对称双线性型 \(\langle B\cdot,\cdot\rangle\) 的前三行列块为
\(\operatorname{diag}(D,-D C^2\operatorname{adj}M)\)。\(N\) 行除与 \(e_\infty\) 配对为 \(-\rho\) 外全零。故行列式为
\[
 -\rho^2 D^3 C^4\det M .
\]
它非零且符号就是 \(\rho\) 的符号。换实标架不改变这个符号，故 \(\rho_1,\rho_2\) 同号。这里要取**双线性型的行列式**，不能漏掉 Lorentz 度量的符号。

由 \(BN=\rho\widehat y\) 得
\[
 E(z)=\langle B^{-1}Y(z),Y(z)\rangle,\quad
 E(y)=0,\quad \nabla E(y)=2n/\rho,\quad
 \langle B^{-2}\widehat y,\widehat y\rangle=\rho^{-2}>0 .
\]
两个低端都是这个固定实 Darboux 方程的正则面片，因而均实解析。这不要求整张物理壁均由 \(E=0\) 定义。

又因 \(\langle Y(y_1),Y(y_2)\rangle=-|y_1-y_2|^2/2<0\)，两者张成 \(B(W)\) 这个 Lorentz 二平面。逆型在 \(W^\perp\) 的根空间恰为 \(B(W)\)，因为逆像与整个 \(W^\perp\) 正交恰等价于逆像在 \(W\) 内。故逆型在这个三维空间秩一。实际圆周上的 \(z\) 恰好满足 \(Y(z)\in W^\perp\)，所以 \(E\) 沿圆周不变号，且只在两触点为零。理由是秩一实型的零集就是其根空间，而该根空间中仅有两条 Lorentz 零线。

取高端 \(D=0\) 的任一复切速度 \(\dot Z\)，有 \(\langle B\mathcal Z,\dot{\mathcal Z}\rangle=0\)。用 \(BN=\rho\widehat y\) 和 \(N=\Re(\mathcal Z/c)\) 得
\[
 L\cdot\dot Z=-\frac{\langle B\overline{\mathcal Z},\dot{\mathcal Z}\rangle}{2\rho\tau^2}.
\]
两处的净距微分是正比例的。可见这一取向要求已由同一个高端二次型强制满足。它不能在这里单独给出反证。

## 5　严格包围和可达性都成立的几何对照

[Danus 事实 bc971750a5d4fec5](../../experiments/danus/signed-runs/round21-model/bc971750a5d4fec5.md) · [核验 4bc6a7a0352017c7](../../experiments/danus/signed-runs/round21-model/verification.json)

以下还要求真实 \(O\) 的闭合分支严格包围 \(I\)，并且从该分支出发，确有沿 \(D=0\) 的安全路径到达一整片普通双触边。模型做到这些要求。它没有给出任何满足入射、Helmholtz 方程和辐射条件的共同零面。

### 5.1　两个真实障碍物

改用对角度量 \(\operatorname{diag}(1,1,1,1,-1)\) 的 Lorentz 坐标，取
\[
 Y(z)=\big(z_1,z_2,z_3,(z^2-1)/2,(z^2+1)/2\big),\qquad
 B=\operatorname{diag}(1,-1,2,4,3).
\]
仍有 \(\langle Y(z),Y(w)\rangle=-(z-w)^2/2\)。定义
\[
 \begin{aligned}
 D(z)&=\langle B Y(z),Y(z)\rangle
      =\tfrac14\big((z^2)^2-10z_1^2-18z_2^2-6z_3^2+1\big),\\
 E(z)&=\langle B^{-1}Y(z),Y(z)\rangle
      =-\tfrac1{48}\big((z^2)^2-34z_1^2+62z_2^2-10z_3^2+1\big).
 \end{aligned}
\]
沿实射线 \(r\omega\) 的 \(D=0\) 方程为
\(r^2+r^{-2}=10\omega_1^2+18\omega_2^2+6\omega_3^2\ge6\)。
较大根给出实解析闭合径向图，作为 \(\partial O\)。因此 \(B_{1+\sqrt2}\subset O\)。

将 \(E<0\) 远端截去，保留半径 1 附近的两张低壁片。令
\[
 \beta(\omega)=34\omega_1^2-62\omega_2^2+10\omega_3^2,\quad
 f(r)=(1-\chi(r))(r^2+r^{-2})-100r\chi(r)
\]
其中 \(\chi\) 光滑非降，在 \(r\le5/4\) 为零，在 \(r\ge3/2\) 为一。取
\[
 I=\{0\}\cup\{r\omega:r>0,\ \beta(\omega)<f(r)\}.
\]
则 \(\bar I\subset B_{3/2}\subset O\)，且 \(E\le0\) 在 \(\bar I\) 上成立。为核对光滑性，\(\beta\) 的临界值只有 \(-62,10,34\)。初段 \(f\) 唯一驻值是 2。过渡段 \(f<3\)，其中若 \(f\le-62\)，则 \(\chi\ge62/150\)，故 \(f'<0\)。末段 \(f\) 严格下降。因此两侧不会同时临界。

每个内点可沿等半径球面使 \(\beta\) 单调下降至 \(\pm e_2\)，再径向连回原点。具体可向同号单位坐标向量作线性插值后归一化，使该坐标平方增加、其余两坐标平方的比例保持。最后径向路径成立，因为 \(f\) 降到 \(-62\) 后不会再回升到此值。每个外点可类似地先沿球面增大 \(\beta\) 到 \(\pm e_1\)，再连至无穷远。这里用 \(f\) 降到 34 以下后保持小于 34。两障碍物及各自外域均连通。

### 5.2　从真实高壁走到双触点

设 \(e_5\) 为负号坐标方向。取 \(-1<s\le0,\ t\ge0\) 和
\[
 \begin{aligned}
 a&=(3+t^2-s)/2,\qquad c=(1+3t^2-s)/2,\\
 p&=\sqrt a\,e_1+t e_4+\sqrt c\,e_5,\\
 q&=\sqrt{(2-s)/3}\,e_2+\sqrt{(1+s)/3}\,e_3,\\
 Y(Z)&=(p+i q)/(\sqrt c-t).
 \end{aligned}
\]
\(p,q\) 是正定平面内的正交归一向量，\(B\) 型在该平面的压缩为 \(s\,\mathrm{Id}\)。右端是 Lorentz 零向量且第五坐标减第四坐标为一，因而确实给出唯一的 \(Z\)，且 \(D(Z)=0\)。

固定 \(-1<s<0\)，从 \(t=\infty\) 的极限点 \(Z=(\sqrt3+\sqrt2,0,0)\in\partial O\) 出发，下降到 \(t=0\)，再令 \(s\uparrow0\)，就到
\[
 Z_*=(\sqrt3,2i/\sqrt3,i\sqrt{2/3}).
\]
沿途高面正则，因为非实路径上 \((Z^2-5)Z_1,(Z^2-9)Z_2\) 不会同时为零，实起点也正则。

核对整条路径的安全性。实圆周点 \(z\) 的 \(Y(z)\) 与 \(p,q\) 正交。除以正的第五坐标写作 \((x,1)\)，其中 \(x\in S^3\)。于是
\[
 \sqrt a x_1+t x_4=\sqrt c,\qquad
 \sqrt{2-s}x_2+\sqrt{1+s}x_3=0 .
\]
由 Cauchy 不等式
\[
 \frac{E(z)}{Y_5(z)^2}
  = x_1^2+x_4^2/4-1/3-s(x_2^2+x_3^2)/2
  \ge \frac{c}{a+4t^2}-\frac13
  =\frac{-2s}{3(3+9t^2-s)} .
\]
因此 \(s<0\) 时整圆与 \(\bar I\) 分离。可从实外域正根出发，在紧体上用相邻比值的近一平方根沿路径续根。终点可用 \(0\in I\) 为锚，因为 \(Z_*^2=1\)。这样保证了到达的是指定物理提升分支的边界。

### 5.3　整张双触边与高端检验

在 \(Z_*\) 的实圆周上有 \(x_1=1/\sqrt3,\ \sqrt2 x_2+x_3=0\)，上式左端为 \(x_4^2/4\)。仅有两点为零，
\[
 x_4=0,\qquad x_1=1/\sqrt3,\qquad
 x_2=\pm\sqrt2/3,\qquad x_3=\mp 2/3 .
\]
它们对应半径 1 的两处 \(z\)，都在实际物理壁上。沿 \(S^3\) 中这个圆，\(x_4\) 在两点都是局部参数，立体投影也是局部微分同胚。因此 \(E\) 在两点的单位弧长二阶导严格正，作为正则定义函数，它给有符号距离同样的正性。

在 \(D=0\) 上置
\[
 \mathcal Z=Y(Z),\quad W=\operatorname{span}_{\mathbb R}(\Re\mathcal Z,\Im\mathcal Z),
 \quad
 \sigma=\frac{\langle B\mathcal Z,\overline{\mathcal Z}\rangle}
               {\langle \mathcal Z,\overline{\mathcal Z}\rangle}.
\]
\(\sigma\) 是 \(B\) 型在 \(W\) 上的压缩标量。因 \(t=0\) 路径上 \(\sigma=s\)，故 \(\sigma=0\) 在高端正则，给出实三维开片。在此片上 \(B(W)\subset W^\perp\) 为 Lorentz 二平面，因为中心点的 \(Bp,Bq\) 正交且平方为 \(-3,2\)。如第 4 节，逆型在 \(W^\perp\) 为秩一型，保留正号。其根空间的两条 Lorentz 零线连续变化，给出仅有的两个触点，两点仍在 \(E=0\) 的未截断部分，正二阶导也持续成立。

在 \(t=0,\ s<0\) 的趋近路径上，圆周的 \(E\) 至少是正的常数乘 \(|s|\)。触点附近有符号距离是 \(E\) 乘光滑正因子，故两处临界净距在高端的 \(\sigma\) 导数都严格负。缩小开片，两处都在 \(\sigma=0\) 取零，并且都指向 \(\sigma<0\) 的安全侧。该侧局部连通，能沿刚才的安全路径选定同一个锚分支。

在中心点记 \(g=\nabla D,\ J=\operatorname{Hess}D\)，有
\[
 g=\operatorname{diag}(-4,-8,-2)Z_*,\quad
 g^2=-40,\quad g\cdot Z_*=0,\qquad
 J=\operatorname{diag}(-4,-8,-2)+2 Z_*Z_*^{\mathsf T}.
\]
切向算子迹为 \(\operatorname{tr}J-g\cdot Jg/g^2=-12+496/40=2/5\)。因 \(JZ_*=g+2Z_*\)，一个切向特征值是 2，另一个是 \(-8/5\)。所有不消失检验均在开片上保留。

### 5.4　补充的方向开块检验，未单独送审

中心 \(x_*=\Re Z_*=\sqrt3\,e_1\)，圆轴 \(v_*=(0,\sqrt{2/3},1/\sqrt3)\) 垂直 \(e_1\)。取 \(n(v)\) 为 \(e_1\) 在 \(v^\perp\) 上的归一化投影，\(m=v\times n\)。于是邻近都有
\[
 n(v)\cdot\Re Z>3/2+\epsilon>H_I(n(v))+\epsilon
\]
其中 \(\epsilon>0\) 足够小。对任一给定实方向 \(d\)，可先整体刚性旋转这个几何模型，让 \(v_*\) 落在 \(d\) 的任意小开帽内。

还可确认有开块的实际标签 \((v,m\cdot\Re Z)\)。写 \(x=\Re Z=\xi n+\eta m+\zeta v\)，\(a=(|x|^2-\tau^2-1)/2\)，\(J_0=\operatorname{diag}(1,-1,2)\)。高端双触边的三条实方程正是
\[
 v\cdot J_0 v+\zeta^2=0,\quad
 x\cdot J_0 v+(a-3)\zeta=0,\quad
 x\cdot J_0 x+a^2-6a-3=0 .
\]
中心参数 \((\xi,\eta,\zeta,a)=(\sqrt3,0,0,0)\) 处 \(m\cdot J_0v=\sqrt2\)。取小的非零 \(\zeta\)，在 \(v_1=0\) 的单位圆上用第一式解邻近 \(v\)，令 \(a=0\)。第二式可解 \(\eta\to0\)，第三式可解 \(\xi\to\sqrt3\)。在这些点三式对 \((\zeta,a,\xi)\) 的 Jacobian 行列式绝对值为 \(4\zeta^2\xi>0\)，因为此时 \(n=e_1\)。所以邻近的 \((v,\eta)\) 确实给出标签开块。中心点本身并未用作满秩点。

这项对照保留了支撑高度差、实闭合外壁、真实内壁两处普通接触及安全路径。高端方程 \(D\) 是几何定义函数。没有证明真实总场在它的实分支或复分支上为零，也没有构造任何同远场障碍物对。本文的书面证明未做 Lean 内核验证。
