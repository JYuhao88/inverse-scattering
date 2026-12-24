# 第 1523 轮　固定三维真壁的横向压力失配与 Gevrey 正则性

[一般非自由接触](exchange-977.md) · [水平共形情形](complex-1510.md) · [叶参数](leaves-1502.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**新路线，纸笔候选。** 固定一个三维物理场，不改变射向、频率或几何，不需要同测对可变形。在单触点把真壁上的平均值方程和两个相反复端的方程一起使用。消去运动的复端法向后，最高阶化为一对一维 Cauchy 投影。这里证明某个有限阶 Gevrey 界，未证解析。相比 1510，不要求存在一个解析的水平共形下沉。这里的叶另要求在一族平行切片中给出解析图。不是一切光滑壁都有这种性质。

## 一　输入和准确结论

取合法真件，固定真实总场 U，沿实点的 \((\Re U,\Im U)^t\) 同步复化为列 F。局部直角坐标记为 \((x,s,t)\)，在原点有真实壁及真实流体
\[
 Y(s,t)=(f(s,t),s,t),\qquad x>f(s,t),
\]
其中 f 光滑，\(f(0)=0,\,df(0)=0\)，对 t 在统一小复盘上全纯且有界，s 实。为写微分可要求在稍小的固定盘上对 s 光滑，各阶有界。后者由原实光滑和 t 一致解析也可在缩小盘后取得，见末节说明。用
\[
 g=f_s,\quad h=f_t,\quad G=(1+h^2)^{1/2},\quad W=(1+g^2+h^2)^{1/2},
 \quad \nu=(1,-g,-h)/W,\quad q=\partial_\nu F(Y),\quad M=Wq .
\]
q 为实二列，M 是参数面积下的真实荷。定义
\[
  N_\epsilon=(1,i\epsilon G,-h),\quad
  a_\epsilon=N_\epsilon\cdot Y_s=g+i\epsilon G,\qquad \epsilon=\pm1.
\]
两条零长方向 \(N_\epsilon\) 垂直于叶切向 \(Y_t\)，且
\[
 N_\epsilon\cdot\nu=-i\epsilon G\,a_\epsilon/W,\qquad
 N_\epsilon/(N_\epsilon\cdot\nu)=\nu+i e_\epsilon,
                 \quad e_\epsilon\in S(T_Y\partial D).
\]
固定 \(\epsilon=+\) 的接触 \(w_0=\lambda_0 N_+(0,0)\)，\(\lambda_0\ne0\)。要求以下条件。

1. 真实特征圆 \((w_0-y)^2=0,\ y\in\mathbb R^3\) 只在原点碰闭材料，沿圆对真壁的有号外距离为非退化极小。两行使用同一实际无碰侧的距离根，连续选在局部。附近以 \(w=Y+\lambda N_+\) 取值。源点附近外移目标沿 \(\nu\) 的正侧。
2. 每个邻近实 \((s,t)\) 有近于 \(\lambda_0\) 的 \(\lambda\) 给上述接触处的两行共同零。基点处 \(dF(w_0)\) 复秩一，且
\[
          \det(q(0),\,\partial_{N_+}F(w_0))\ne0 .                  \tag{1}
\]
这正是 [977 的失配](offset-977.md) 在此方向的情形。反向接触用共轭的距离根，\(w_-=Y+\lambda_-N_-\)，实底 \(\lambda_-=\overline{\lambda_+}\)。不要求从同一点出发的两条不同路径恰好选出指定的共轭支。

结论是存在小矩形及有限 \(P,C\)，使
\[
 \sup\left(|\partial_s^n f|+|\partial_s^n M|
                   +|\partial_s^n\lambda_\pm|\right)
                \le C^{n+1}(n!)^P ,\qquad n\ge0,                  \tag{2}
\]
其中 t 可在固定小复盘中变化。于是实壁与真实压力局部属于某一有限阶 Gevrey 类，包括混合导数。指数无需先输入。特别是即使粗糙度只在一维方向发生，若它在指定位置不属于任何有限阶 Gevrey 类，也不可能出现上述横向单触失配。

若 \(e\cdot Y_t\ne0\)，[1510 第二节](complex-1510.md) 的源轮廓变形只用叶的解析性，在单触时已得复端可穿，不给真壁解析。不能把这个斜向结论与 (2) 合并成真壁普遍正则性。也没有把同向双触按两次单触使用。

## 二　沿叶积分的统一表示

先核查 q 在缩小的 t 盘内全纯、s 光滑。可按 [1502 第二节](leaves-1502.md) 用小帽上的局部平移法。取一张支在真壁附近小帽内部坐标、在基点为一的光滑截断 \(\eta\)。在物理边界上把 t 改为 \(t+b\eta\)，x 加上 \(f(s,t+b\eta)-f(s,t)\)。把同一变换用到帽内并使非底壁不动。对实 b 它保持局部零壁和帽，解的其它边值也不变。帽足够小使零迹 Dirichlet 问题可逆。对小复 b，拉回的系数在有界 \(C^1\) 图下解析且保持强椭圆，由弱逆给出解析的 \(H^1\) 解。对任一固定内缩底片，局部高阶估计随后按阶应用于同一个小参数盘，因约束椭圆性只用低阶系数，较高阶常数可依阶数变化。用弱解析性及高阶局部有界性得每个固定阶的局部解析参数依赖。逆雅可比在此小盘内一致可逆，读回真实压力即得所述统一盘。

实两行的场均可写为整项减去余弦核 \( \cos(k\sqrt Q)/(4\pi\sqrt Q)\) 对真实荷的积分，正弦层并入整项。每张端盒中把小源片以外的贡献并入对目标全纯的余项。这里近实端取边界平均，复端取对应根支。先对源参数 \(\tau\) 在固定实段积分，\(\sigma\) 表源的第一参数。令
\[
  Q(X,\sigma,\tau)=(X-Y(\sigma,\tau))^2,\quad
  Q_\tau(X,\sigma,\tau_*)=0,\quad D=Q(X,\sigma,\tau_*),\quad
  d_*=Q_{\tau\tau}(X,\sigma,\tau_*)/2 .
\]
在目标 \(X=Y(s,t)\) 或 \(w_\epsilon(s,t)\) 且 \(\sigma=s\) 时，\(\tau_*=t\)。这时 \(d_*\) 分别为 \(G^2\) 与 \(G^2-\lambda_\epsilon f_{tt}\)。后者非零，由接触的角极小条件
\(\Re((G^2-\lambda_\epsilon f_{tt})/\zeta)>0,\ \zeta=\lambda_\epsilon N_\epsilon\cdot\nu\)
得到。此条件来自比较以 \(Y_t\) 为切速度的圆和叶的法向加速度。可用解析 Morse 坐标
\(Q=d_* p^2+D,\ p_\tau(\tau_*)=1\)。

在小盒内，已取负号的场积分为
\[
                 A(X,\sigma)\log D(X,\sigma)+B(X,\sigma),
            \qquad A|_{D=0}=
           \frac{\kappa\, M(\sigma,\tau_*)}{4\pi\sqrt{d_*}} .       \tag{3}
\]
A,B 均对 X 一致全纯，随 \(\sigma\) 光滑。实端 \(\kappa=1\) 用正根，复端为固定符号，取定 \(\sqrt{d_*}\) 后两行同号。对数常数的选择可并入 B。核对符号时 \(\int_{-l}^l (p^2+D/d_*)^{-1/2}dp\) 的对数系数为 \(-1\)，场表达另有负号。根支的局部轮廓可用 [1510 第四节](complex-1510.md) 的短实 p 段。实端在真壁取目标实值。复端由 \(X=w+\delta\nu\) 入径，
\[
       D/d_*=(2\zeta/d_*)\left(\delta-
                          i\epsilon W(\sigma-s)/G\right)
                        +O((\delta+|\sigma-s|)^2).
\]
主因子实部为正，余下半平面在旋转后仍与负实割线有角距。把 p 的实际积分路径移到短实段，中心偏移 \(O(\delta+|\sigma-s|)\)，平方误差为 \(O((|p|+\delta+|\sigma-s|)(|p|^2+\delta+|\sigma-s|))\)，可避免穿根。两端短接贡献全纯。奇次项无对数，偶次项 \(p^{2m}\) 的对数系数为
\(-(-1)^m\binom{2m}{m}4^{-m}(D/d_*)^m\)，由一次分部递推。故 A 只用临界点旁的解析振幅，B 则还用全段。对数的边值依次可取
\[
 \begin{array}{ll}
       2\log|r|+\log(D/r^2), & X=Y(s,t),\\
       \log(r+i\epsilon0)+\log(D/r), & X=w_\epsilon(s,t),
 \end{array}\qquad r=\sigma-s .                                    \tag{4}
\]
第二行的常数按入径选连续支。在各式中商在 \(r=0\) 处非零，分别趋 \(W^2/G^2\) 与 \(-2\lambda_\epsilon a_\epsilon\)。这些符号可直接由 \(D_X=2(X-Y(\sigma,\tau_*))\) 复算。

对实 s、复 t，式 (4) 沿叶全纯延拓，因商的连续非消失对固定小复盘一致，取 s 导数可将近段改用 r 积分。复端也允许 \(\lambda\) 在固定小盘中独立变化，此时 \(N_\epsilon\) 固定，\(D|_{r=0}=0\) 仍成立。由 (1) 取第一行的非零 \(\partial_\lambda\) 导数（必要时换基），隐函数定理给唯一的 \(\lambda_\epsilon(s,t)\)，在缩小固定 t 盘内全纯且 s 光滑。实底给定的同时零由此延拓。包括各固定阶的空间导数边值，亦可由入径的单个对数和柯西分布求得，或对固定光滑参数用弧长分部。以下只用一次环境导数。记 \(R_\epsilon=dF(w_\epsilon)\)，取全纯于 t 的行 \(\Pi_\epsilon\) 使
\[
     \Pi_\epsilon R_\epsilon=0,\qquad
                         \Pi_\epsilon q\ne0 .                       \tag{5}
\]
沿实底，第一行的全梯度不零，第二行等于某个倍数乘第一行。确实复端始终双零，且接触片的实切向在起点附近张成至少两个复独立方向。这里若只给参数 s,t 的截取族，须检查这最后一步。投影到 \(N_\epsilon^\perp/\mathbb C N_\epsilon\) 看 \(w_t\)，有
\[
  N_\epsilon\cdot w_s=a_\epsilon\ne0,\qquad
  N_\epsilon\cdot w_t=0,\qquad
  Y_t\cdot w_t=G^2-\lambda_\epsilon f_{tt}\ne0 .
\]
因此两切向确实复独立。两行的秩一和不等式 (5) 传至小复盘。秩一在基点也可由这些等式直接得到。

## 三　最高阶线性项

使用归一 Hilbert 积分
\[
        H z(s)=\frac1\pi\operatorname{pv}\int_{\mathbb R}
                   \frac{z(\sigma)}{\sigma-s}\,d\sigma .
\]
将来只对紧支光滑截断后的函数以及它们的 H 像使用，\(H^2=-1\)。令
\[
   X_n=\partial_s^n f,\quad Z_n=\partial_s^{n-1}M,\quad
   T_n= Z_n-\frac{g}{W^2}M X_n,\quad b=\frac G W .
\]
为说明主项，以下先省略局部化和统一的 \(1/n!\)。等号 \(\simeq\) 表二者差由[估计稿](leafbounds-1523.md)控制，只用至 \(n-1\) 阶 f、至 \(n-2\) 阶 M、至 \(n-1\) 阶 \(\lambda\) 和固定阶已知光滑系数。位于 H 内的量都要在同一截断下读。

**实壁。** 在沿 s 求 n 阶导时，近段固定 \(r=\sigma-s\)，相当于同步平移目标和源。把 n 阶线性变化从所有乘积中分出。实目标位移 \(X_ne_x\) 给 \((q/2W)X_n\)。这是目标梯度的两侧平均，因为真实外侧一阶导是 \(q\nu^t\)，内侧场为零（在完整本体中用同一实物理层势）。分开平移时，近端近奇性按对称主值，源在实 t 的 \(\tau\) 积分后使用 \(1/r\) 主值；没有在主值后再取单侧跳项。

源的两类变化是 \(X_n(\sigma,\tau)\) 和 \(\partial_\sigma^n M\)。对前者，(3) 中微分 \(\log D\) 的极项为
\[
       \frac{2g}{W^2}\,\frac{X_n(\sigma,t)}{r}.
\]
事实上在 \(X=Y(s,t)\) 有
\(\tau_*=t-ghr/G^2+O(r^2)\)，
\(f(\sigma,\tau_*)-f(s,t)=gr/G^2+O(r^2)\)，再用 (4)。对后者分部一次给 \(-2Z_n(\sigma,t)/r\)。所有对数核与系数变化的其余项见估计稿。故真零壁方程给
\[
     0\simeq \frac{q}{2W}X_n+
                   \frac1{4G}H\big(2g M X_n/W^2-2 Z_n\big),
       \qquad              H T_n\simeq bq X_n .                   \tag{6}
\]

**复端。** 任意移动的目标 n 阶线性项经 (5) 被消去。这包括由 h 引入的 \(\partial_t X_n\) 和 \(\partial_s^n\lambda_\epsilon\)。在源上 (3) 的对数导数给
\[
     \frac{X_n(\sigma,t)}{a_\epsilon(r+i\epsilon0)},\qquad
                -\frac{Z_n(\sigma,t)}{r+i\epsilon0}
\]
两项，第二项如实端先分部。公因子为 \(\kappa/(4\pi\sqrt{d_*})\)，第一项另乘 M。故
\[
    0\simeq
       \Pi_\epsilon (H-i\epsilon)\big(
                        T_n+i\epsilon b q X_n\big),\qquad
                         \epsilon=+1,-1.                            \tag{7}
\]
其中 \(1/a_\epsilon=(g-i\epsilon G)/W^2\)。实底的两行是从实、虚部分别复化的，须对两整张复端采用共轭根支，不能在同一复点令两场互为共轭。

**关于线性化。** 以上把同时移动的两个奇异项分开有如下具体含义。对给定 n，取试探实函数 \(\dot f,\dot M,\dot\lambda\)，使 f 变为 \(f+\theta\dot f\)，源与目标同步，复端 \(N_\epsilon\) 一并变化。对每个固定 n 在小源窗内作此变换，只需原点的一阶导数，不断言存在另一份物理解。真端的 \(D/r^2\) 和复端的 \(D/r\) 仍光滑。故微分 (3)(4) 直接存在。拆开后实端的 \(1/r\) 奇性按两项共同主值，因总分子的零阶抵消；复端在 r 为零时同样抵消，因为
\[
  N_\epsilon\cdot(\dot w_\epsilon-\dot Y)=0
\]
由 \(N_\epsilon^2=0\) 得。可给两项同时用 \(1/(r+i\epsilon0)\) 分布，其和没有额外 Dirac 项。目标那一项因此确是从实际无碰侧来的梯度。实端平均梯度的核也可独立核查。以 \(X=Y(s,t)\pm\delta\nu\) 逼近，\(D=\delta^2+r^2 W^2/G^2+O((|r|+\delta)^3)\)，平均后奇核的奇部趋主值、法向跳项相消，所有有界余项可支配收敛。上述拆分在实底成立，向固定小 t 盘用恒等定理。凡取线性变化时 \(\dot f\) 的 t 变量应沿真叶变化，不可将其视为与 t 无关。

## 四　为何没有留下一份自由相

对 (6) 再用 H，得 \(T_n\simeq-H(bq X_n)\)。与光滑乘子交换 H 的误差有核
\((a(\sigma)-a(s))/(\sigma-s)\)，对高导数积分一次可降阶。于是 (7) 给
\[
       0\simeq 2b\,(\Pi_\epsilon q)
                          (X_n+i\epsilon H X_n).
\]
两个系数均非零。相加消去 H 项即得 \(X_n\simeq0\)，再用 (6) 得 \(T_n\simeq0\)。局部化的写法在估计稿中，先用截断再对整条直线用 H，不能只在一条有限区间上把 Hilbert 变换的平方当成负恒等。保留一个未投影的复端第一行，还可恢复 \(\partial_s^n\lambda_\epsilon\)，此时对 \(\partial_t X_n\) 另缩小一次 t 盘。

## 五　估计与叶正则性的输入

[局部估计稿](leafbounds-1523.md)给出四个步骤中的全部截断及导数余项，从而得到 (2)。若最初只给 f 在 t 的统一小复盘内全纯有界以及在实矩形上联合光滑，下面说明缩小 t 盘可取同一盘上的各阶 s 导。用紧支光滑函数在 s 作内部截断，再在较大实区间作周期延拓。每个 s Fourier 系数关于 t 全纯有界，实 t 的一小闭径上按任意次 s 分部为 \(O_m((1+|n|)^{-m})\)。上下半盘的两常数定理或对次调和对数的调和测度估计，在缩小闭盘内仍给 \(O_m((1+|n|)^{-c m})\)，因为实径调和测度有统一正下界。故对每个固定 s 阶可在同一个小盘上逐项微分。由一元唯一性，得到的就是所给函数。

**尚未闭合。** 证明只对在平行切片中解析的真壁图及横向单触成立。所得有限 Gevrey 阶未必是一。取消 t 的解析性会使实源积分的临界点不能用普通全纯 Morse 坐标消成单个对数。对于任意固定对，[977](exchange-977.md) 保证的开片未必遇这样的壁、方向或单触。这里没有推断该开片一定包含场的真正奇性。
