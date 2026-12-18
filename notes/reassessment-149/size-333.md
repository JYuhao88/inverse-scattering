# 第 333 轮　单实相整延拓的远幅能量下界

[第六轮单点与复高度](../audit-20261212/round-six-standing.md) · [赤道两圆](../standing-correction-norm.md) · [轴向重零](caustic-231.md) · [内谱商空间](index-330.md)

设 \(D\) 为原题的一件光滑障碍物，入射为 \(e^{ikd\cdot x}\)，散射场在无穷远的首项为 \(e^{ikr}A(\omega)/r\)。若有一列真实总场的单位实相可整延拓，即第 330 轮的 \(b_*=1\)，则
\[
 \boxed{\qquad \sigma:=\frac{k^2}{4\pi}\int_{S^2}|A|^2\,dS>3 .\qquad}       \tag{1}
\]
还存在绝对常数 \(c_0>0\)，使 \(L=k\,\operatorname{diam}D\) 满足
\[
                      \sigma\ge c_0\,\frac{L}{\log(2+L)} .                   \tag{2}
\]
同一束有多件同测时，只要一件有上述实相，便可对每件用这两式。这里 (1) 对应总散射截面严格大于 \(12\pi/k^2\)。结论不要求对称性、凸性或低重数。

## 1　归一化和支撑点的二阶信息

以下用 \(kx\) 作坐标，以 \(\mathbb E\) 表示概率面积 \(dS/(4\pi)\) 上的积分。根据[第六轮 §1](../audit-20261212/round-six-standing.md)，有同一整实解
\[
 w(x)=\cos(d\cdot x+\alpha)+H(x),\qquad
 H(x)=\mathbb E\big[h(\omega)e^{i\omega\cdot x}\big],\qquad
 \mathbb E|h|^2=\sigma,\quad h(-\omega)=\overline{h(\omega)}
\]
在每张所选壁上为零。事实上把总场乘 \(e^{i\alpha}\) 后，整相的实法导是内部 Dirichlet 模的法导，其出射层在外部为零。余下实密度乘 \(i\) 的层给出 \(h=ik e^{i\alpha} A\)，同远幅即同一反足关系，故在所有候选上都适用。沿实轴向直线 \(H\) 在两端趋零，故 \(w\) 非零。下文仅用上述整解、范数和零迹。

取垂直于 \(d\) 的任一支撑法向，记壁接触点为 \(x\)，取单位 \(f\) 与支撑法向和 \(d\) 均垂直。写
\[
 t=d\cdot x+\alpha,\quad c=\cos t,\quad s=\sin t,\quad
 g=h(\omega)e^{i\omega\cdot x},\qquad \omega_v=\omega\cdot v .
\]
有 \(\mathbb E\Re g=-c,\ \mathbb E\omega_d\Im g=-s\)。此外
\[
 w_{dd}=-c-\mathbb E\omega_d^2\Re g,\qquad
 w_{ff}=-\mathbb E\omega_f^2\Re g,\qquad w_{dd}w_{ff}\ge0 .                  \tag{3}
\]
确实，在支撑平面上把壁写成法向图，图高有局部极值。对图上零迹求两次导数，切平面内的 Hessian 是图高 Hessian 乘负法导，故半定。即使法导为零、曲率退化或支撑点不唯一，结论仍成立。

以下反设 \(\sigma\le3\)。若 \(c\ne0\) 且 \(cw_{dd}\ge0\)，则
\[
 \left|\mathbb E(\omega_d^2-1/3)\Re g\right|\ge 2|c|/3 .
\]
以实 Hilbert 空间内正交的 \(1,i\omega_d,\omega_d^2-1/3\) 测试，范数平方依次为 \(1,1/3,4/45\)，故
\[
                 \sigma\ge c^2+3s^2+5c^2=3+3c^2>3 .
\]
因此 \(c\ne0\) 时 \(cw_{dd}<0\)，由 (3) 得 \(cw_{ff}\le0\)。于是使用两个实线性读数
\[
 P=\frac{3-5\omega_f^2}{2},\qquad Z=\sqrt3\,\omega_d,\qquad
 \left|\tfrac23\mathbb E P\Re g\right|\ge |c|,\quad
 \left|\tfrac1{\sqrt3}\mathbb E Z\Im g\right|=|s| .                           \tag{4}
\]
\(c=0\) 时第一式自动成立。\(P,iZ\) 正交且各有范数一。直接使用 \(1,i\omega_d\) 只能给出第六轮已有的 \(1+2s^2\)。

## 2　相对支撑点与全部交叉项

取 \(\overline D\) 在 \(d^\perp\) 上投影的直径 \(\rho\)，选实现直径的两端及其任意升点 \(x_1,x_2\)。沿投影连线方向两点均为支撑点，故可取相同的 \(f\)，并有 \(f\perp x_1-x_2\)。对任一横向正交标架，\(D\) 在两方向的宽度均至多 \(\rho\)。将 \(w|_D\) 补零，沿两方向分别用区间 Dirichlet 不等式，得
\[
       \|w\|_{L^2(D)}^2=\|\nabla w\|_{L^2(D)}^2
           \ge (2\pi^2/\rho^2)\|w\|_{L^2(D)}^2,\qquad \rho^2\ge2\pi^2>19 .
\]

在两点各用 (4)。先对未乘 \(2/3,1/\sqrt3\) 的读数估计两点间的 Gram 块。令
\[
 R=x_1-x_2,\quad r=|R|,\quad \mu=d\cdot R/r,\quad
 u=r^{-2},\quad v=\mu^2,\qquad S(r)=\sin r/r .
\]
有 \(0<u<1/19,\ 0\le v=1-\rho^2u\le1-19u\)。块内条目的绝对值分别为
\[
 \begin{aligned}
 |K_{PP}|&=\left|\left(\tfrac94-\tfrac{75}4 u\right)S
                   +\left(\tfrac{15}2-\tfrac{225}4 u\right)S'/r\right|<0.34,\\
 |K_{PZ}|=|K_{ZP}|&=\sqrt3|\mu|\left|\left(\tfrac32-\tfrac{15}2u\right)S'
                                     -\tfrac52 S/r\right|<0.30,\\
 |K_{ZZ}|&=3\left|vS+(3v-1)S'/r\right|<0.27 .                                \tag{5}
 \end{aligned}
\]
这些都是实配对，等于平移后角函数复内积的实部。由奇偶性，相应复内积本身为实。为核对公式，从 \(\mathbb E e^{i\omega\cdot R}=S(r)\) 出发。因 \(f\perp R\)，插入 \(\omega_f^2,\omega_f^4\) 分别给
\(-S'/r,\ 3(S''/r^2-S'/r^3)\)。先算 \(\mathbb E P e^{i\omega\cdot R}=\tfrac32 S+\tfrac52 S'/r\) 再沿 \(d\) 求导时，\(f\perp R\) 仍保持。最后用 \(S''=-S-2S'/r\)。

下面逐项给出 (5) 的有理余量。对正弦与余弦的组合按系数平方和估计，
\[
 \begin{aligned}
 16|K_{PP}|^2
 &\le u[(9-105u+225u^2)^2+u(30-225u)^2]\\
 &=u(81-990u+1575u^2+3375u^3+50625u^4)\\
 &\le81u-890u^2\le81^2/(4\cdot890)<16(0.34)^2,\\
 |K_{PZ}|^2&\le3uv\left(\tfrac94-\tfrac{13}2u-\tfrac{15}4u^2
                                      +\tfrac{225}4u^3\right)
              \le\tfrac{27}{16\cdot19}<(0.30)^2 .
 \end{aligned}
\]
首式用了 \(1575/19+3375/19^2+50625/19^3<100\)。末式用了 \(uv\le1/(4\cdot19)\)。对 \(T=vS+(3v-1)S'/r\)，若 \(v\le1/3\)，按 \(v\) 的仿射性在两端取界，得
\[
             |T|\le\max\{u\sqrt{1+u},\sqrt u/3\}<0.09 .
\]
若 \(v\ge1/3\)，则
\[
 |T|^2\le u[v^2+(3v-1)(v-1)u+(3v-1)^2u^2]
          \le uv^2(1+4u^2)\le \frac{4(1+4/19^2)}{27\cdot19}<(0.09)^2 .
\]

## 3　矛盾与固定位置的用法

四个归一读数的平方和由 (4) 至少为二。其算子范数平方等于 Gram 矩阵的最大本征值。把测试系数按两点的 \(P\) 列与两点的 \(Z\) 列分组，各取欧氏长度，利用 (5) 和同点正交，其二次型受以下矩阵控制
\[
 B=\begin{pmatrix}
  \tfrac49(1+0.34)&\tfrac{2}{3\sqrt3}\,0.30\\
  \tfrac{2}{3\sqrt3}\,0.30&\tfrac13(1+0.27)
 \end{pmatrix}.
\]
这里混合块只有异点的两条反对角项，故不多出因子二。\(2I/3-B\) 正定，因为两对角元正且
\((0.50-0.34)(1-0.27)>(0.30)^2\)。于是
\[
                         2\le\lambda_{\max}(B)\sigma<2 ,
\]
证得 (1)。支撑几何确定时可以保留 (3) 的有号约束和实际 Gram 数据。若已测得 \(\sigma>3\)，则不能直接把 (4) 当成无条件约束。

## 4　全直径的增长

仍在缩放坐标，选单位向量 \(e\) 满足 \(|e\cdot d|=1/\sqrt2\)，且 \(D\) 在 \(e\) 方向的宽度至少为 \(L/\sqrt2\)。确实在直径方向与 \(d\) 的张成平面中取夹角 \(45^\circ\) 的适当一侧即可，平行情形任取含 \(d\) 的平面。取 \(v\) 为 \(d\) 在 \(e^\perp\) 的归一投影，\(v\cdot d=1/\sqrt2\)。

在 \(e\) 坐标投影开区间内取 \(n\asymp1+L\) 个相距一的连续截距。每个截面中在闭截集上最大化 \((e\times v)\cdot x\)，得壁点 \(y_j\)。若此处壁法向平行 \(e\)，则 \(v\) 切壁。否则截线正则，极值性给出壁法向属于 \(\operatorname{span}(e,e\times v)\)，同样 \(v\) 切壁。因此
\[
             H(y_j)^2+\left(\partial_vH(y_j)/(v\cdot d)\right)^2=1 .
\]
这些值及导数的 Gram 条目来自 \(S(|y_j-y_h|)\) 及至多二阶方向导数，在对角有界，异点按模至多 \(C/(1+|j-h|)\)。行和控制算子范数，故 \(n\le C\log(2+n)\sigma\)，即 (2)。

第六轮主文给出复高度界，§5 补充稿已用双点一阶检验取得 \(\sigma>3/2\)，早期两圆探针依赖共同旋转和反射，第 231–232 轮计算穿壁平面的重根及额外碰撞。本稿的二阶约束来自真壁在支撑平面的一侧，允许整实解的零集在接触处奇异。它对单件和多件都必要，未证明多件必有额外的统一增量，也没有对任意真实件取得相冲突的远幅上界。以上为项目内纸笔推导，未作 Lean 核验或外部同行评审。

## 5　与单件及双件检验合并

独立复算了 (5) 中的四次矩、三个有理余量及正定余量。由[有向计数](directed-331.md)，若任意一件测得 \(\sigma\le3\)，则该实验两实列独立。在严格嵌套且 \(r_o-r_i-r_s-m_i\le1\) 的任意几何上，这直接排除同测，无须比较件上另作同一能量检验。若只知另一种散射归一化的能量，须先换算至 \(e^{ikr}A/r\) 的约定。
