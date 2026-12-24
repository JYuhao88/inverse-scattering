# 第 1198 轮　不要求第二件留出净空的逐法线零点代价

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1196 通量残差](residual-1196.md) · [1197 容量代价](cost-1197.md)

## 一　结论

沿用 [1197 §一](cost-1197.md) 对参考解析壁 \(\Gamma\)、第一件 I 及其真实场 \(V=U_I\) 的假设，尤其参考压力 q 处处非零，I 有固定自由领。令
\[
    X(y,t)=y+t\nu(y),\quad y\in\Gamma,\qquad
    T_b=\{X(y,t): |t|<b\}.
\]
取固定 \(a>0\) 充分小，法坐标在 \(\overline T_{4a}\) 的邻域内有效，I 不碰该闭领，投影 \(\pi(X(y,t))=y\) 在该闭领上一致 Lipschitz。第二件 J 仍是原题真件，**不要求它与 \(\Gamma\) 或近图有统一正距**。将 \(U_J\) 在 \(\bar J\) 补零。写
\[
   D=\|V-U_J\|_{L^2(T_{2a})},\qquad
   \kappa=\operatorname{cap}(\bar J\cap\overline T_{2a}),\qquad
   m_J(y)=\min_{|t|\le a}|U_J(X(y,t))| .
\]
容量归一采用 \(\Phi_0(x)=1/(4\pi |x|)\)，空集容量为零。本文的局部估计只用 D、\(\kappa\) 及第一件的固定领控制。记 \(F_I=\mathcal F(V)\) 为 [1196 (1)](residual-1196.md) 的真实通量残差。

* 除去面积至多 \(C\kappa^2\) 的一组 y 后，余下的每条法线上，对所有 \(|t|\le a\) 同时有
\[
          |F_I(y)|+|t-t_I(y)|
                  \le C\big(|U_J(X(y,t))|+D+\kappa\big),                           \tag{1}
\]
  其中 \(t_I\) 是 V 的实零图高度。
* 若在 \(\Gamma\) 上除一组面积至多 H 的点外均有 \(m_J(y)\le\epsilon\)，则
\[
       \boxed{\displaystyle
          \|F_I\|_\infty
              \le C\left(D+\kappa+\epsilon+\exp(-c_0/\sqrt H)\right) .}              \tag{2}
\]
  \(H=0\) 时最后一项定义为零。允许原壁每点有不同的检测区间，只要包含在 \([-a,a]\) 中。沿每条法线只用一次小值，不要求这些点连续成图，也不要求小值点属于流体。甚至完全可以是实体内部的补零值。
* 特别若每条短法线上都有一个补零点，且 [1197 §二](cost-1197.md) 的物理解逆界统一，则
\[
           \|F_I\|_\infty\le C\operatorname{cap}(\overline{I\triangle J}) .          \tag{3}
\]
  这包含 \(U_J\) 在一张位于该领内的完整近图有零迹。也允许先按 1197 §三用小双 Lipschitz 代价变动 I，再用容量比较，见第五节。

各常数可依赖固定参考、净空和第一件在自由领的统一界。这里是纸笔推导，待独立核验。以下先给与外域解算器无关的局部比较。

## 二　局部容量势及逐点比较

令 \(K=\bar J\cap\overline T_{2a}\)。对任意 \(\delta>0\) 取有界光滑开集 \(W\) 使
\[
       K\subset W\Subset T_{3a},\qquad c=\operatorname{cap}(\bar W)\le\kappa+\delta .
\]
可按容量定义取在 K 邻域至少为一、能量任意接近下确界的光滑紧支函数。在其大于一个略小于一的值的开集与 \(T_{3a}\) 的交内取光滑中间域，用该函数除以所取的值估计容量。空 K 可直接取零势。用非负平衡测度 \(\mu\) 与势
\[
        p=\Phi_0*\mu,\qquad \mu(\mathbb R^3)=c,\qquad 0\le p\le1,\quad p|_W=1 .
\]

为说明所用性质，在 \(\dot H^1(\mathbb R^3)\) 中最小化 \(\int|\nabla p|^2\)，条件为 W 上至少一。由 Sobolev 不等式和闭凸性有唯一极小元，截断到 \([0,1]\) 后 W 上恰一。非负变分给 \(-\Delta p=\mu\ge0\)，避开 \(\partial W\) 的齐次方程说明此正测度支在 \(\partial W\)。外侧常数边值的局部正则性给光滑法导，分部知 \(\mu\) 为有界光滑面密度。取紧支光滑函数 \(\chi\) 在 \(\bar W\) 邻域为一，以 \(\chi-p\) 作双向变分得到 \(\int|\nabla p|^2=\int\chi\,d\mu=\mu(\mathbb R^3)\)。能量至多为上段的光滑试验值。反过来可先在远处截断 p，再光滑化，利用 p 在紧集上连续及 \(\bar W\) 上恰一，乘任意接近一的略大因子即得容量的光滑试验，故能量等于 c。远截断的能量误差由 \(p\in L^6\) 的尾部及梯度平方可积趋零。牛顿表示由两者差为全空间调和且大球平均趋零得到。p 的光滑面密度和领内的单层核局部可积也直接给 p 连续。下文不使用任何依赖 W 曲率的常数。

对每个固定 \(x\in\overline T_a\) 再取
\[
      P_x(Y)=\int |x-z|\Phi_0(Y-z)\,d\mu(z).
\]
这是连续非负超调和函数，因加权面密度仍有界。由三角不等式，
\[
         P_x(Y)\ge |x-Y|p(Y)-c/(4\pi),\qquad P_x(x)\le c/(4\pi).                   \tag{4}
\]
欲证整个小领中
\[
             |V(x)-U_J(x)|\le |V(x)|p(x)+C(D+c).                                   \tag{5}
\]
右边 p 的系数恰为 \(|V(x)|\)。若 \(x\in\bar J\)，则 \(p(x)=1\)，(5) 直接成立。

以下 \(x\notin\bar J\)，记 \(w=V-U_J\)。由连续性 w 在整个领上有定义。在 \(a/4<r<a/2\) 用球壳积分选 \(r=r_x\)，使
\[
        \fint_{\partial B(x,r)} |w|\le C_a D .
\]
这是 Cauchy 不等式及球面面积有统一正下界的结果。球闭包包含于 \(T_{2a}\)，可用到 \(\Gamma\) 的距离函数一阶 Lipschitz 性。令 H 为整球中以 \(|w|\) 为球面连续值的调和函数。H 非负，且 \(H(x)\le C_aD\)。再取
\[
           B_0=\Phi_0*(k^2|w|1_{B(x,r)}) .
\]
它连续非负，\(\|B_0\|_{L^\infty(B(x,r))}\le C_a D\)，由牛顿核局部平方可积及其局部二范数平移连续性。取 \(L_0\) 为 V 在这些球中的统一 Lipschitz 常数。

在开集 \(\mathcal O=B(x,r)\setminus\bar J\) 中有
\(-\Delta|w|\le k^2|w|\)，可对 \(\sqrt{|w|^2+\rho^2}\) 求导后令 \(\rho\downarrow0\)。由 (4)，函数
\[
             H+B_0+|V(x)|p+L_0 P_x+L_0 c/(4\pi)
\]
在 \(\mathcal O\) 的边界控制 \(|w|\)。球面上靠 H，落在 \(\bar J\) 上的边界点 Y 有 \(p(Y)=1\)，于是由 (4)
\[
         |w(Y)|=|V(Y)|\le |V(x)|+L_0|x-Y|
                     \le |V(x)|p(Y)+L_0 P_x(Y)+L_0 c/(4\pi).
\]
该控制函数减去 \(B_0\) 是超调和函数，即使 W 的边界横穿 \(\mathcal O\) 也成立。故 \(|w|\) 减整个控制函数在 \(\mathcal O\) 次调和且在闭包上连续，边界不正，最大原理给内部不正。这里可以只取含 x 的连通分支。无需球与 J 横截、无需该分支的边界正则，也无需全局公共外域连通，因为第一件在整个球中不存在。最后在 x 用 (4) 即得 (5)。

## 三　坏法线的投影面积

对 \(y\in\Gamma\) 令
\[
                 p^\sharp(y)=\sup_{|t|\le a}p(X(y,t)).
\]
由于 \(\operatorname{supp}\mu\Subset T_{3a}\) 及 \(\pi\) 在固定闭领上 Lipschitz，
\[
               p^\sharp(y)\le C\int |y-\pi z|^{-1}\,d\mu(z) .
\]
右侧允许取无穷。对任意可测 \(E\subset\Gamma\)，有
\[
      \int_E p^\sharp\,dS\le C c |E|^{1/2}.                                          \tag{6}
\]
确实 \(\Gamma\) 的半径 r 小球截面积至多 \(C r^2\)，故 \(\int_E|y-y_0|^{-1}dS_y\le C\sqrt{|E|}\) 对所有 \(y_0\in\Gamma\) 成立。可在距离 \(\sqrt{|E|}\) 处分开，近端按二进环分解，远端直接估计。先积 y 就给 (6)。于是
\[
                   |\{p^\sharp>1/2\}|\le C c^2 .                                    \tag{7}
\]
在其余法线上，(5) 给
\[
                   |V(X(y,t))|\le 2|U_J(X(y,t))|+C(D+c)
                          \qquad(|t|\le a).                                         \tag{8}
\]

第一件自由领内
\(\partial_t\Re(\bar q(y)V(X(y,t)))\) 一致离零且为正，唯一实根 \(t_I(y)\) 满足 \(|t_I(y)|<a/2\)。故
\[
 |t-t_I(y)|\le C |V(X(y,t))|,\qquad
 |F_I(y)|\le C |V(X(y,t_I(y)))|\le C'|V(X(y,t))|.                                   \tag{9}
\]
第二式用通量定义中面积倍率、法导和 \(1/|q|\) 的统一界，再用自由领 Lipschitz 界。因此 (8) 蕴含以 c 代 \(\kappa\) 的 (1)。为使极限没有集合选择问题，可定义
\[
       B(y)=\max_{|t|\le a}
         \big[\,|F_I(y)|+|t-t_I(y)|-C|U_J(X(y,t))|\,\big].
\]
函数 B 连续，常数取上面的统一常数。对每个 \(\delta>0\)，有
\(|\{B>C(D+\kappa+\delta)\}|\le C(\kappa+\delta)^2\)。令 \(\delta\downarrow0\) 得 (1)。

## 四　允许缺口，宽度可随位置改变

设 \(M=\|F_I\|_\infty\)。由 (1)，除去面积至多 \(H+C\kappa^2\) 的集合，
\[
                         |F_I|\le C(D+\kappa+\epsilon).                               \tag{10}
\]
这一行对任何满足小值假设的检测区间都有效。为从面积控制整张壁，用到的是 **I 的残差** 在统一复邻域有界。这个界由 [1197 §三](cost-1197.md) 的单场估计得到，由固定自由领内球的 Green 公式及解析隐图亦可直接得到。没有对 J 附加解析性。

下面给出所需的一维复变量估计。在固定有限张解析图内取较小实片覆盖 \(\Gamma\)，由共同解析余量，每个实点沿坐标轴方向可取固定半径 \(\rho>0\) 的复盘，延拓函数模不超过同一常数 \(B_*>0\)，在实直径上不超过 M。可增大 \(B_*\) 使其严格大于 M。若 \(M>0\)，有
\[
            \|\nabla_\Gamma F_I\|_\infty
                \le C M(1+\log(B_*/M)).                                              \tag{11}
\]
确实上半盘内把 \(\log(|F_I|/M)\) 与调和函数
\[
       \log(B_*/M)\,\frac2\pi\arg\frac{\rho+z}{\rho-z}
\]
比较。后者在实直径内为零，在半圆弧上为 \(\log(B_*/M)\)，两个端点的比较由前者上极限不正、后者非负得到。半径 \(\rho/2\) 内角度因子至多 \(C |z|/\rho\)，下半盘同理。故在半径 \(\rho/[2(1+\log(B_*/M))]\) 的小盘模至多 \(C M\)，Cauchy 导数估计及固定图的等价范数给 (11)。

若 \(M\le 2C(D+\kappa+\epsilon)\)，(2) 已成立。否则 (11) 使某张以模最大点为中心、半径
\[
                      c_1/(1+\log(B_*/M))
\]
的曲面盘内 \(|F_I|>M/2\)，其中 \(c_1\) 为充分小的固定常数。该盘因 (10) 面积至多 \(H+C\kappa^2\)。由曲面盘面积下界，
\[
           M\le C_1\exp\big(-c_2/(\sqrt H+\kappa)\big).
\]
分 \(\sqrt H\ge\kappa\) 和 \(\sqrt H<\kappa\) 两种情形，后一种指数项有界于 \(C\kappa\)。这证明 (2)，包括 \(M=0\) 或 \(H+\kappa^2=0\) 的直接情形。

也可不把缺口总面积计入损失。若每张半径 \(\rho_0\) 的曲面盘内，有小值的法线底点面积都严格超过 (1) 的坏集界 \(C\kappa^2\)，则
\[
              M\le C(D+\kappa+\epsilon)+C\exp(-c_3/\rho_0) .                          \tag{12}
\]
因为当 M 大于第一项的适当常数倍，上段最大点盘不能容下半径 \(\rho_0\) 的整盘。这个条件能处理许多狭长、宽度各异的投影缺口。反之，只有稠密网格的有限个检测点并不自动给此面积条件。若只取 \(C^1\) 统一界而不用复管，沿最大点盘的比较仍给 \(M\le C(D+\kappa+\epsilon+\sqrt H)\)。

## 五　与变动代价的接合

取 \(c_*=\operatorname{cap}(\overline{I\triangle J})\)。固定自由领使
\(\bar J\cap\overline T_{2a}\subset\overline{I\triangle J}\)，故 \(\kappa\le c_*\)。若 \(c_*\) 足够小，[1197 §二](cost-1197.md) 在其所列的固定大球、内紧集和物理解逆界下给 \(D\le Cc_*\)。大容量时以 \(F_I\) 的统一界放宽常数。由 (2) 得
\[
                   M\le C\big(c_*+\epsilon+\exp(-c_0/\sqrt H)\big).                   \tag{13}
\]
特别全覆盖时得 (3)。

若先以微分同胚 \(\Phi\) 改动 I，仍保持第一件离 \(T_{2a}\) 有正距，且 \(\Phi\) 在固定领及大球壁附近恒等，则 (13) 中的 \(c_*\) 可换成
\[
              \inf_\Phi\big(\|\Phi-\mathrm{id}\|_{W^{1,\infty}}
                   +\operatorname{cap}(\overline{\Phi(I)\triangle J})\big).
\]
对每个小总代价的 \(\Phi\)，用 1197 §三的形变步骤在中途保持逆界，继用该文 §二的容量估计控制 D，局部容量仍只需第二项。这里没有在 J 上使用公共净空的频率估计。

**适用边界。** 当 J 靠近甚至进入参考壁的检测领时，(3) 给无穷范数的必要代价。它没有给出 [1197 (2)](cost-1197.md) 的频率指数放大，也没有给无穷范数小量的绝对下界。相交、伸入和补零点在这个局部估计中均可出现。式 (13) 是对已命中法线的 J 的限制，不声称任一未知同测对手必在这张壁附近命中法线。
