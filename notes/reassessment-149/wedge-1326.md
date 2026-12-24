# 第 1326 轮　单只椭圆第二页上的旋转楔与图导数

[1325 右侧延拓](right-1325.md) · [1325 平行长轴 §一](parallel-1325.md) · [1323 环核与初行](confocal-1323.md)

## 一　命题与支的约定

取一只非圆、长轴不竖直、整个闭截面在 \(\rho>0\) 的实心椭圆环。入射为轴向单平面波，按前稿取 \(e^{ikz}\)，反向时共轭整个解。沿用 [1325 平行长轴](parallel-1325.md) 的坐标。右焦点为 \(E\)，\(\cos\phi>0\)，
\[
 \begin{gathered}
 u=\rho+iz=E+e^{i\phi}x,\qquad w=\rho-iz=\bar E+e^{-i\phi}y,\\
 \alpha=k/2,\quad \kappa=\alpha^2,\quad p=\alpha e^{i\phi},\quad
 L=A/B>1,\quad b=2\sqrt{AB},\quad q=pL-\bar p,\quad \nu=\alpha\sqrt L .
 \end{gathered}
\]
\(Y=\sqrt\rho\,U\) 为总场乘根号，写作 \(P+S\)，其中
\[
 P=\sqrt{(u+w)/2}\,e^{p x-\bar p y+\alpha(E-\bar E)},\qquad
 S_{xy}=-\left(\kappa+\frac1{4(u+w)^2}\right)S.                    \tag{1}
\]
实壁的参数为 \(x=A\tau+B/\tau-b,\ y=A/\tau+B\tau-b,\ |\tau|=1\)。从长轴正端沿实 \(\tau\) 由 1 走过 \(\sqrt L\)，在 \(y=0\) 用平方根坐标换页。[1325 平行长轴 §一](parallel-1325.md) 的单件论证给出正实 \(x,y\) 的第二页及零图 \(Y(a(y),y)=0\)，
\[
 a(y)=\frac{L+L^{-1}}2(y+b)+\frac{L-L^{-1}}2\sqrt{y(y+2b)}-b
      =Ly+(L-1)b+O(1/y).                                          \tag{2}
\]
这里根在正实轴取正，故 a 在无穷远邻域单值，\(a'=L+O(y^{-2})\)。

**结论。** 有充分大的 \(R\)，使图导数
\[
                     D(y)=Y_x(a(y),y)
\]
从正实第二页全纯延到 \(|y|>R\) 的对数覆盖。在任一有界角区间 \(I\)，置
\[
 \omega=e^{i\theta},\qquad
 M_\theta=\max\{\Re(q\omega),\,2\nu|\sin\theta|\}.
\]
一致于 \(\theta\in I,\ T\ge R+1\)，有
\[
 \left(\int_T^{T+1}|D(\omega t)|^2\,dt\right)^{1/2}
      \le C_I e^{T M_\theta+C_I\sqrt T}
      \le C_{I,\epsilon}e^{T(M_\theta+\epsilon)}\qquad(\epsilon>0).   \tag{3}
\]
同一估计适用于 \(|D^{(m)}(\omega T)|\)，常数还可依赖固定非负整数 m。角度始终从 0 连续跟踪，不断言绕一周回到同一页。导数 \(Y_x\) 在取图值前固定 y。

## 二　旋转初行必须取自同一延拓

引入独立复变量 \(\zeta,y\)，写
\[
 G(\zeta,y)=S(a(\zeta),y),\qquad
 G_{\zeta y}=-C(\zeta,y)G,\qquad
 C=a'(\zeta)\left(\kappa+
 \frac1{4(2\Re E+e^{i\phi}a(\zeta)+e^{-i\phi}y)^2}\right).
\]
选常数 \(1/L<\sigma<1\)。在 \(|\zeta|>\sigma R,\ |y|\le|\zeta|/\sigma\) 上，
\[
 |u+w|\ge c|\zeta|,\qquad C=\nu^2+O(|\zeta|^{-2}),                  \tag{4}
\]
只需 R 足够大。两变量均在各自的角度覆盖中取值，初始根号由正实坐标确定。以下所有续路都从正实角度 0 出发。

先证第二页 \(y=R\) 的一整行在 \(|\zeta|>\sigma R\) 的对数覆盖上存在，并在任一固定有界角区间满足
\[
                    |G(\zeta,R)|\le C_I e^{C_I\sqrt{|\zeta|}} .      \tag{5}
\]
先固定物理页的充分大正实 \(y_i\)，再取 \(R\gg y_i\)。物理行上源环 \((r,z')\) 角积分中根号下为
\[
 (u-r-iz')(w-r+iz')+2r(u+w)v
      =x y+O(|x|+|y|+1),\qquad 0\le v\le1.
\]
误差对紧源一致。先令 \(x=a(\zeta)\) 为充分大的正实数，从 \(y=x\) 的实切片沿正实 y 降到 \(y_i\)，全程主项占优。再在 \(y=y_i\) 固定时让 \(\zeta\) 在上述外域中旋转，主项仍占优，根号连续跟踪。故实角积分无需改轮廓。其指数核至多 \(e^{C\sqrt{|\zeta|}}\)，分母模至少为 \(c\sqrt{|\zeta|}\)，乘 \(\sqrt\rho\) 后由有限的真实压力测度即得物理初行的 (5) 型界。

现在取固定列 \(\zeta=R\)，沿 \(y_i\to0\to R\) 经过焦点，前半在物理页，后半在第二页。该列由 [1325 平行长轴 §一](parallel-1325.md) 已有，沿路有界。以其及物理初行解固定下限积分式
\[
 G(\zeta,y)=G(\zeta,y_i)+G(R,y)-G(R,y_i)
       -\int_{y_i}^y\int_R^\zeta C(v,\eta)G(v,\eta)\,dv\,d\eta .      \tag{6}
\]
过 0 时 \(y=\xi^2\)，纵向积分带 \(2\xi\)，不出现除法。由 (4)，整个水平外域均可用。水平路径先绕半径 R 的圆再沿射线，有限角、有限半径上长度有界。迭代中的纵向有序积分给阶乘分母，得全纯存在和唯一性。正实部分由同一初值与列值接到原第二页。

还须把该行转至 \(y=\omega R\)。为此令 y 在略宽于半径 R 的圆周的开环带中移动，取角度覆盖。水平域可略缩为 \(|\zeta|>\sigma_1 R\)，其中 \(\sigma<\sigma_1<1\)，环带取到足够窄以保证 (4) 及 y 落在水平域内。以 \(y_0=R\) 为初行，按
\[
 \begin{split}
 G(\zeta,y)={}&G(\zeta,y_0)-G(y,y_0)-P(a(y),y)\\
              &-\int_{y_0}^y\int_y^\zeta C(v,\eta)G(v,\eta)\,dv\,d\eta
 \end{split}                                                       \tag{7}
\]
延拓。横向下限是终点 y 的同角度提升。式 (7) 来自 \(G(y,y)=-P(a(y),y)\) 及对 \(\zeta\) 微分后的方程。它在起始小片与原芽一致，因为零图在那里成立。水平积分是在单连通覆盖中作的，(4) 保证 \(u+w\ne0\)，故根号沿乘积域从初值接续。对有界角度与有限半径，迭代和 (6) 一样收敛。具体可用对数坐标中含初点、所取终点及所有移动下限的紧矩形，把内层积分路径选在同一水平矩形中，纵向取一条固定路上的有序积分。紧穷竭及唯一性给出同一全纯解。

以下给出 (6)、(7) 所用的无穷远界。限制到含 0 与 I 的稍大有界角区间，先截去大于 N 的水平半径。沿上述两段紧纵路，在各自的水平域用权 \(e^{-\lambda|\zeta|}\) 取上确界，\(0<\lambda\le1\)。可把内半径取在开域内且低于全部下限的模，(7) 所需内半径比 (6) 略大即可。由下限经有界圆弧和径向段到 \(\zeta\)，加权横积分的算子范数不超过 \(C_I/\lambda\)，因为大半径部分只需估计
\(\int_R^{|\zeta|}e^{-\lambda(|\zeta|-r)}dr\)。初行的加权范数至多 \(C_I e^{C_I/\lambda}\)，固定列或移动边值均在紧段有界。Gronwall 估计给两段后的同型界，与 N 无关。为使 (5) 的常数在所写的整个开外域一致，最初可在 \(1/L<\sigma'<\sigma\) 上用同一论证建立 (4)、(6)，再将内截断取在 \(\sigma' R\) 与 \(\sigma R\) 之间。令 N 趋于无穷，取 \(\lambda=|\zeta|^{-1/2}\)，得到 (5) 及
\[
       |G(\omega s,\omega R)|+|G_\zeta(\omega s,\omega R)|
                   \le C_I e^{C_I\sqrt s}\qquad(s\ge R).              \tag{8}
\]
导数用稍大角区间的定半径小盘及 Cauchy 估计。

## 三　由环带接出整个楔

取 \(1<d<1/\sigma_1\)，令 \(R_j=d^j R\)。在每一段 \(R_j\le |y|\le R_{j+1}\) 的略宽开环带上，水平域取 \(|\zeta|>\sigma_1 R_{j+1}\)。这仍含整段的移动下限，且 (4) 成立。在覆盖上从正实 \(y_0=R_j\) 的已有行解 (7)，各段重叠时由唯一性一致。每步水平域均比上步小，前一步所给初行足够。这样得到对所有有界角度都相容的延拓，在
\[
                  \zeta=\omega s,\qquad y=\omega t,\qquad s\ge t\ge R
\]
的每一点附近全纯，特别是 \(D(y)\) 在所称覆盖上全纯。旋转行的初值正是 (8)。在这里未用大角度处的物理辐射条件。

## 四　带权能量与边界项

写 \(F(s,t)=G(\omega s,\omega t)\)，\(B(t)=P(a(\omega t),\omega t)\)，\(\gamma=\Re(q\omega)\)。由 (1)、(2)、(4)，
\[
 F_{st}=-(\nu^2\omega^2+\delta)F,\qquad |\delta|\le C s^{-2},\qquad
 F(t,t)=-B(t),\qquad |B(t)|+|P_x(a(\omega t),\omega t)|
                   \le C\sqrt t\,e^{\gamma t}.                      \tag{9}
\]
固定 \(X>T+1\)，在 \(R\le t\le T+1\) 取
\[
  \mathcal E(t)=\int_t^X e^{-2\mu s}|F_s|^2ds,\qquad
  J(t)=\int_t^X e^{-2\mu s}|F|^2ds,\qquad \mu>0 .
\]
将 \(\omega^2\) 写为 \(1+(\omega^2-1)\)，实主项分部积分，其余用 \(|\omega^2-1|=2|\sin\theta|\)，得到
\[
\begin{split}
 \mathcal E'+e^{-2\mu t}|F_s(t,t)|^2+\nu^2 e^{-2\mu X}|F(X,t)|^2
 \ \le{}&\nu^2 e^{-2\mu t}|B(t)|^2-2\mu\nu^2 J\\
         &+(4\nu^2|\sin\theta|+Ct^{-2})\sqrt{J\mathcal E}.
\end{split}
\]
这里 \(F_s(t,t)\) 是第一变量偏导。对 \(\sqrt J\) 配方，去掉左端的非负远端项，得
\[
 \mathcal E'+e^{-2\mu t}|F_s(t,t)|^2
   \le Ct e^{2(\gamma-\mu)t}
    +\left(\frac{2\nu^2\sin^2\theta}{\mu}
                    +\frac{C}{\mu t^2}\right)\mathcal E .           \tag{10}
\]
由 (8)，在 \(0<\mu\le1+\nu\) 有
\(\mathcal E(R)\le C_I e^{C_I/\mu}\)，与 X 无关。乘 (10) 的递减积分因子并积分至 \(T+1\)。令 \(m=\max\{\nu^2\sin^2\theta/\mu,\gamma-\mu\}\ge0\)，得到
\[
 \int_T^{T+1} e^{-2\mu t}|F_s(t,t)|^2dt
            \le C_I (1+T)^2 e^{C_I/\mu+2m(T+1)} .
\]
事实上，从任一时刻 r 至 \(T+1\) 的增长因子至多
\(\exp(2\nu^2\sin^2\theta\,(T+1-r)/\mu+C/\mu)\)，乘源项后即得上式。取
\[
 \mu=\max\{\nu|\sin\theta|,T^{-1/2}\},\qquad
 \mu+m=\max\{\mu+\nu^2\sin^2\theta/\mu,\gamma\}
                      \le M_\theta+T^{-1/2}.
\]
因此去权并开平方后得 (3) 对 \(F_s(t,t)\) 的界。由
\[
 D(\omega t)=P_x(a(\omega t),\omega t)
                         +\frac{F_s(t,t)}{\omega a'(\omega t)}
\]
及 (9)、\(|a'|\ge L/2\)，结论 (3) 成立。

最后 \(y\mapsto\max\{\Re(qy),2\nu|\Im y|\}\) 是 Lipschitz 函数。在 \(\omega T\) 的定小半径圆盘内，角区间宽 \(O(1/T)\)，半径变化不超过 1。将 (3) 在稍宽角区间中按极坐标积分，面积元的半径因子与角宽相消，得到同指数率的局部面积二范数界。全纯函数的圆盘均值估计与 Cauchy 估计给出所述逐点导数界，必要时增大 R。证毕。

本稿控制单件换页解。若要把不同长轴方向的两条图放在一起，还须另证两种坐标下的延拓同支，并把图导数估计传给所比较的解值。
