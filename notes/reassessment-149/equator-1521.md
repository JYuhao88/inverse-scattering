# 第 1521 轮　长双倍柱精确混束需要至少指数多个真实纬度，允许赤道与任意聚簇

[真压力与特征线](attain-1520.md) · [长柱有限表](checkattain-1520.md) · [双倍柱几何](locked-1456.md) · [方位核](audit-meridian-1068.md)

**独立纸笔候选，待交叉检查。** 本文去掉上轮支数下界中的赤道缺口。实参数特征方块能读出离开赤道的方向。赤道附近另读一个径向虚移，只提取其中一支。为从这一个支的限制得到矛盾，对实际入射先证明一段长度与 \(e^\ell\) 成正比的纵向矩一致有界，再识别非零圆盘极限的完整方向分布。

## 一　结论与几何

波数一，记 \(G\) 为 [1520 主稿](attain-1520.md) 中的开双倍柱，\(0<t<2\ell,\ t+i\theta\) 取模 \(2\pi i\)，正则单叶、值在右半平面。内外真壁分别在 \(t=0,\ell\)，旋成光滑合法实心环，轴室 Dirichlet 谱位一或二处的根为一。允许重根，不要求谱隙或移位符号非退化。

设两件在一个非零实际轴对称整入射下精确同测，
\[
 g(\rho,z)=\sum_{\nu=1}^m c_\nu e^{i\tau_\nu z}
       J_0(\rho\sqrt{1-\tau_\nu^2}),\qquad -1\le\tau_\nu\le1 .
\]
合并重复节点，删掉零系数。存在固定 \(c>0,\ell_0\)，使
\[
                  m\ge c e^\ell\qquad(\ell\ge\ell_0).                \tag{1}
\]
不要求北极质量一，无系数预算和节点间隔。一般球测度若只支于有限个纬度，且轴平均非零，平均后亦可用。对主稿约定的北极加辅助表，北极本身计一项。

证明反设有 \(\ell\to\infty\) 且 \(m=o(e^\ell)\) 的列。只须沿该列推出矛盾，便有 (1) 的统一量词。略去列标，令 \(R\) 为中圈平均轴距，以公共轴向平移使中圈平均 z 为零，\(x=\rho-R\)，子午坐标 \(x+iz\)。用 1520 主稿 §四 (6) 取 \(W=\ell-C_0\)，旋转参数角后
\[
 \begin{split}
   Z(s)&=G(\ell+s)-R=\beta e^s(1+b_0(s)),\\
   Z'(s)&=\beta e^s(1+b_1(s)),\qquad
        c_0\le\beta\le C,\qquad
        \sum_n |b_{j,n}|e^{W|n|}\le1/20 .
 \end{split}                                                         \tag{2}
\]
可取 \(b_{j,0}=0\) 或将其并入主系数；只需中圈各固定阶趋近标准圆。具体地，用 \(Z'\) 的一次 Fourier 系数作 \(\beta\)，则 \(b_{1,0}=0\)，而 \(Z\) 的均值为零给同样的 \(b_{0,0}=0\)。改变固定常数 \(C_0\) 可保 (2)。有 \(R\ge c_0 e^\ell\)，内件在中心半径 \(C e^{-\ell}\) 盘内。固定充分小的 \(\varepsilon>0\)，记
\[
                        N=\varepsilon e^\ell ,
                    \qquad N/R\le 1/100 .
\]
以下 \(\varepsilon\) 还可预先缩小以容纳所有固定几何余量。特别 \(m=o(N)\)。

## 二　归一化与非零圆盘极限

取内件受 g 的真实场 U 在室内的限制，外壁上其法导也是真外件的外压。室场不恒零，否则由延拓外场为零，整入射本身出射而恒零。记
\[
 Y(x,z)=\sqrt{(R+x)/R}\,U(R+x,z),\qquad
 V(t,\theta)=Y(Z(t+i\theta))\quad(-\ell<t<0),
 \quad Q(\theta)=\partial_t V(0,\theta).
\]
在定义 V 时将复子午点读成两个实坐标。将 g 和场共同乘正常数使 Y 的子午室内 \(L^2(dx\,dz)\) 范数为一。其零延拓在固定盘内 \(H^1\) 有界，由
\[
             -\Delta Y=(1+1/(4(R+x)^2))Y
\]
及两壁零迹即得。还有 \(\|Y\|_\infty\le C\)。例如试验零迹方程，取模并零延拓，有分布不等式 \(-\Delta |Y|\le2|Y|\)。可在室内用 \(\sqrt{|Y|^2+\delta^2}-\delta\) 后趋零，或用零迹模在壁上的内向导数非负处理补零。将 \(|Y|\) 乘第三变量的 \(e^{\sqrt2 t}\) 后用次调和均值即可。\(Q\) 在实圈各固定光滑阶有界，由外圈统一正则性和零迹边界估计得到。

取子列 \(\beta\to\beta_*>0\)。强二范数极限 \(Y_*\) 支于闭圆盘，范数一，在去心圆盘中解 \(-\Delta Y_*=Y_*\)。点的一阶容量为零，用对数截断去点。零延拓的 \(H^1\) 性使 \(Y_*\) 是整个圆盘的零迹本征函数。外壁局部光滑收敛，\(Q\to\beta_*\partial_\nu Y_*\)。

关键是**整入射** \(g(R+x,z)\) 在一个固定中心实小盘内也各阶趋于 \(Y_*(x,z)\)。确实，外件内有
\[
                       g=S^3_O\partial_\nu U .
\]
右端法导在实外圈由 \(Q\) 除以 \(|G'|\sqrt{\rho'/R}\) 给出。按 1520 主稿 §二 (5) 的方位积分，固定远离该圈的内部点取极限得到二维出射单层
\[
                 \frac i4\int_{\partial B_{\beta_*}}
                       H_0^{(1)}(|X-X'|)\partial_\nu Y_*(X')\,ds' .
\]
它在盘内正等于 \(Y_*\)，由 Green 公式和外圈零迹，不要求对应的内部 Dirichlet 问题可逆。核在该小盘一致有界，内估计给各固定阶收敛。特别归一后入射的局部极限不会消失。圆盘本征函数有表示
\[
            Y_*(x,z)=\int_0^{2\pi}
                      e^{i(x\cos\phi+z\sin\phi)}D(\phi)\,d\phi,      \tag{3}
\]
其中 D 是非零复三角多项式。将 Y 按角 Fourier 展开，每个非零角阶 p 由能量给 \(|p|\le\beta_*\)，正则径向解为 \(J_{|p|}\)，取平面波的相应角矩即得 (3)。

## 三　复特征边的方向性估计

置 \(u=x+iz,\ w=x-iz\) 独立复化，
\[
 F(u,w)=\sqrt{1+(u+w)/(2R)}\,
                   g\left(R+\frac{u+w}{2},\frac{u-w}{2i}\right).
\]
对 \(2\le s\le N,\ |a|\le s\)，以下两项分别具有同一估计
\[
 \boxed{\quad |F(a,0)|+|F(0,a)|
 \le C\left(e^{C\sqrt s+(-\Im a)_+/4+C s^2/R}
              +R^{-1/2}e^{(-\Im a)_+/2+C s^2/R}\right).\quad}      \tag{4a}
\]
实际需要的、避免 \(s^2/R\) 损失的两个版本如下
\[
 \begin{array}{ll}
  |F(a,0)|+|F(0,a)|\le C e^{C\sqrt s},
               &\Im a\ge0,\\[2mm]
  |F(a,0)|+|F(0,a)|\le C\big(e^{s/4+C\sqrt s}
                                  +R^{-1/2}e^{s/2}\big),
               &\text{全盘}.
 \end{array}                                                        \tag{4}
\]

详列对 [1520 主稿 §§四五](attain-1520.md) 的变动。由第二节 \(\|V\|_\infty\le C\)，主稿角带估计 (7) 以 M 换为一成立，证明只用这份上界和固定几何。实圈 Q 一致有界，故在 \(0\le|\Im\theta|\le W-1\) 的闭带上有
\[
                    |Q(\theta)|\le C e^{C|\Im\theta|}.
\]
这是分别在两侧以三线定理插值，\(\ell/(W-1)\) 有界。对尺度 s，将主稿 (9) 取 \(T=L\sqrt s\)，L 固定大，仅将对数项的角路移至 \(|\Im\theta|=\log(C_1s)\le W-1\)，其中 \(C_1\) 固定大，使相应的 \(|\xi|>4s\) 或 \(|\eta|>4s\)。即 \(F(a,0)\) 移向下，\(F(0,a)\) 移向上，后一式的 D 核交换 \(\xi,\eta\)。选取 \(\varepsilon\) 使全带成立。此带上的 Q 仅付 \((C_1s)^C\)，吸入 \(e^{C\sqrt s}\)。近段的正弦、正则项、移路对数项由主稿余弦递推均给 \(C e^{C\sqrt s}\)。半密度因子统一有界。

远段仍用实角，沿主稿记号 \(A=2\sqrt{R\rho'}=2R+O(1)\)，\(\lambda=1+a/(2R)\)，\(D=(a-\xi)(-\eta)\) 或交换两源坐标。此处 \(|D|\le Cs\)，且
\[
        \sqrt{D+\lambda t^2}=t\sqrt\lambda+O(s/t),\quad T\le t\le A .
\]
分为 \([T,A/2]\) 与 \([A/2,A]\)。前段分部后振幅总变差及端值有界，后段分部到末单位区间后直接估计，得到因子 \(C/\sqrt R\)。分部用精确相位导数，余振幅为 \(1/(i\lambda t\sqrt{1-t^2/A^2})\)。当 \(\Im a\ge0\)，\(\Im\sqrt\lambda\ge0\)，指数无增长，只付 \(e^{Cs/T}\)。任意符号时使用精确不等式
\[
              \max_{|a|\le s}|\Im\sqrt{1+a/(2R)}|\le s/(4R).
\]
确实令 \(r=s/(2R)<1\)，则 \(\sqrt{1+2r\cos\theta+r^2}\le1+r\cos\theta+r^2/2\)，平方后的差为 \(r^2(\cos\theta+r/2)^2\)。代入平方根虚部公式即得。于是前段至多付 \(e^{s/4+C\sqrt s}\)，后段至多 \(e^{s/2+Cs/R}\)，证明 (4)。若改用一阶 Taylor 余项则给较粗的 (4a)。取高阶导数时必须用 (4)。


## 四　真实纵向矩在一段长区间上一致有界

写 \(b_\nu(x)=c_\nu J_0((R+x)\sqrt{1-\tau_\nu^2})\)，\(d_\nu=b_\nu(0),\ d_\nu'=b_\nu'(0)\)。有绝对 \(C\) 使
\[
       \left|\sum_\nu \tau_\nu^j d_\nu\right|
       +\left|\sum_\nu \tau_\nu^j d_\nu'\right|\le C ,
                    \qquad 0\le j\le N/4-1 .                      \tag{5}
\]
结论为复矩上界，不是绝对矩上界。

令 \(T_{p,q}=2^{p+q}\partial_u^p\partial_w^q F(0,0)\)。在纯项 \(T_{p,0}\) 用 \(s=2p\) 的 (4) 全盘界和 Cauchy 估计，当 \(1\le p\le N/2\) 时
\[
   |T_{p,0}|
    \le C\, p! p^{-p}\big(e^{p/2+C\sqrt p}+R^{-1/2}e^p\big)
    \le C'\sqrt p(e^{-p/2+C\sqrt p}+R^{-1/2})\le C'' .
\]
另一纯项相同，常数项由第二节有界。混合方程给
\[
 T_{p+1,q+1}
     =-T_{p,q}
       -2^{p+q}\partial_u^p\partial_w^q
                    [(2R+u+w)^{-2} F]_{0,0}.
\]
记 \(M_n=\max_{p+q\le n}|T_{p,q}|\)。按 Leibniz 公式，用 \(\sum_{r+s=j}\binom pr\binom qs=\binom{p+q}j\)，末项对 \(p+q=n\le N/2\) 由
\[
     \frac{M_n}{4R^2}\sum_{j=0}^n
                 \binom nj\frac{(j+1)!}{R^j}
                          \le C M_n/R^2
\]
控制。故 \(M_n\le C e^{Cn/R^2}\) 至 \(N/2\)。原坐标下 \(\partial_z=i(\partial_u-\partial_w)\)、\(\partial_x=\partial_u+\partial_w\)，二项展开的系数和正好抵掉 \(2^{-p-q}\)。由 \(\partial_x\sqrt{1+x/R}|_{x=0}=1/(2R)\)，对 F 的这一结论同时给 g 及 \(g_x\) 在 x 为零处的纵向导数界，证得 (5)。

## 五　两批实参数与一批虚径向样本

沿用 [1520 复核 §§四五](checkattain-1520.md)，只写所需的确定量。F 满足
\[
        F_{uw}+\tfrac14 F=-F/(4(2R+u+w)^2).
\]
在实方块 \(0\le u,w\le N\)，(4) 第一式给两条边 \(Ce^{C\sqrt N}\) 的界。以 \(J_0(\sqrt{uw})\) 为定常部分的特征核，对边导数分部一次，体项至多 \(N^2/(16R^2)\sup|F|\)，吸收得
\[
              \sup_{0\le u,w\le N}|F|\le C e^{C\sqrt N}.            \tag{6}
\]
这里用了两条**正实**边，不能将无增长核直接用于复方块。

取固定小 \(h>0\)，\(X=N/2,\ Y=N/8\)，\(a_\nu=e^{\tau_\nu}\)。对全部 \(0\le l<m\) 及 \(j=0,1\)，由 (6)
\[
       \left|\sum_\nu a_\nu^l\, e^{\pm Y\tau_\nu}
                                   b_\nu(X+jh)\right|
                         \le C e^{C\sqrt N}.                        \tag{7}
\]
式中 \(x=X+jh,\ z=-i(\pm Y+l)\)。因 \(m=o(N)\)，相应 u,w 都在实方块内。

另一批取 \(x=i(Y+jh),\ z=Y-il\)，相应
\[
                   u=l+i(2Y+jh),\qquad w=-l+ijh .
\]
两变量分别从零沿直段至终点，均留在闭上半盘内且模不超过 N。由 (4) 第一式、分母 \(|2R+u'+w'|\ge R\)，沿乘积矩形的混合方程原式作 Volterra 迭代，得
\[
    |F(u,w)|\le C e^{C\sqrt N}\sum_{p\ge0}
                        \frac{(C|u||w|)^p}{(p!)^2}
               \le C e^{C\sqrt N+C\sqrt{N(m+1)}} .
\]
所以
\[
       \left|\sum_\nu a_\nu^l\,e^{iY\tau_\nu}
                                   b_\nu(i(Y+jh))\right|
                         \le e^{o(N)} .                             \tag{8}
\]
取 w 较小使复迭代损失为 \(e^{o(N)}\)。在 \(u=w=iY\) 上将出现 \(e^{C N}\)，该点不足以作下文的提取。

## 六　聚簇节点的统一取矩

下面的插值约定也用于将支撑切成三块。给定固定阈值 \(0<a_0<a_1<1\)，取
\(\chi_0+\chi_++\chi_-=1\) 于 \([-1,1]\)，其中 \(\chi_0\) 支于 \(|\tau|\le a_1\)，\(\chi_\pm\) 支于 \(\pm\tau\ge a_0\)。允许依 m，作为 \(a=e^\tau\) 的函数可使
\[
                 \|\partial_a^r\chi\|_\infty\le(Cm)^r,
                       \qquad 0\le r\le m-1.                        \tag{9}
\]
例如在 a 变量以固定间隙的中点作两条阶跃，分别卷积 \(m+1\) 个等宽概率方窗，窗宽为固定小常数除 \(m+1\)，逐次微分各取一窗的两端原子。余下中块为一减两侧所得函数。

设 H 在某块支撑的固定复邻域全纯，模至多 M。将 \(\chi(\tau)H(\tau)\) 在全部实点 \(a_\nu=e^{\tau_\nu}\) 插成次数小于 m 的多项式，系数绝对和至多
\[
                               M e^{Cm}.                            \tag{10}
\]
因 \(H(\log a)\) 亦有固定复邻域，乘积第 \(r\le m-1\) 阶导除 \(r!\) 后由 \(M C^{r+1}\sum_{j=0}^r(Cm)^j/j!\) 控制，区间外的零延拓保持这一估计。实节点 Newton 差商用单纯形积分表示，绝对值至多相应阶导数上界除该阶阶乘，Newton 基多项式的系数和不超过 \((1+e)^m\)。故 (10) 对全部聚簇方式统一。特别当 \(M=e^{-cN}\) 时，由于 \(m=o(N)\)，用此多项式作用于 (7) 或 (8)，所得读数仍趋零且指数衰减。每次都在**全部节点**上插值，没把某侧的表项独立当作已知。


## 七　单一径向分支与不丢矩的多项式逼近

令 \(\kappa=\sqrt{1-\tau^2}\)，在 \(|\tau|<1\) 取正支。考虑径向方程
\[
           b''+(R+x)^{-1}b'+(1-\tau^2)b=0.                          \tag{11}
\]
我们在 \(x=i y,\ y\ge0\) 上构造衰减解 \(b_+(x,\tau)\)，归一 \(b_+(0,\tau)=1\)。置 \(\Lambda_R(\tau)=b_+'(0,\tau)\)。当 \(|\tau|\le1-1/R\) 且 R 大，有
\[
          \Lambda_R(\tau)=i\sqrt{1-\tau^2}
                                  -1/(2R)+O(R^{-3/2}).             \tag{12}
\]
在赤道块 \(|\tau|\le a_1\) 的某固定复邻域，还有
\[
           |b_+(iY,\tau)|+|b_+'(iY,\tau)|\le C e^{-\gamma Y}
                                                                  \tag{13}
\]
对某 \(\gamma>0\) 成立。

为核查，在虚半线上令 \(b_+=\sqrt{R/(R+x)}e^{i\kappa x}A(x)/A(0)\)，用
\[
 A(x)=1-\int_x^{x+i\infty}
        \frac{e^{2i\kappa(t-x)}-1}{2i\kappa}
                 \frac{A(t)}{4(R+t)^2}\,dt .                        \tag{14}
\]
\(\Re\kappa\ge |\kappa|/\sqrt2\) 且 \(|\kappa|\ge c/\sqrt R\) 于上述闭盘。该积分对有界函数的线性部分范数至多 \(C/(R|\kappa|)<1/2\)，因为 \(\int_0^\infty|R+is|^{-2}ds=\pi/(2R)\)。故 A 关于 \(\tau\) 全纯，\(A=1+O((R|\kappa|)^{-1})\)。沿线微分一次得 \(|A'|\le C/(R^2\Re\kappa)\)，再一次验证 \(A''+2i\kappa A'=-A/(4(R+x)^2)\)。这证明 (11)–(13)，不需要在零点密集的实 Bessel 因子上作除法。

取 \(M=\lfloor\eta N\rfloor,\ 0<\eta<1/8\) 固定，\(P_M\) 为 \(\Lambda_R\) 在零点的 M 阶 Taylor 截断。则
\[
 \begin{split}
      &\|P_M\|_{\ell^1({\rm 系数})}\le C,\qquad
       \|P_M-i\sqrt{1-\tau^2}\|_{\ell^1({\rm 系数})}=o(1),\\
      &\sup_{\tau\in U_0}|\Lambda_R-P_M|\le C e^{-cM}.             \tag{15}
 \end{split}
\]
第一行第二项按零补足取幂级数系数绝对和。确实 (12) 的余项用半径 \(1-1/R\) 的 Cauchy 界，每阶 \(j\le M\) 损失至多固定常数，总误差 \(O((M+1)R^{-3/2})\to0\)。\(\sqrt{1-\tau^2}\) 的幂级数在单位圆上系数绝对可和，可由除常数外均为负和实径向趋零直接求和。第二行取赤道块的足够小固定复邻域 \(U_0\Subset\{|\tau|<1\}\)，用几何尾界便得。后面还会收窄 \(U_0\)。对两端块在一个足够小的固定复邻域上，可使 \(|P_M|\le C_{\epsilon_2}e^{\epsilon_2 N}\)，其中 \(\epsilon_2>0\) 可任意预定，由系数绝对和界和收窄邻域即得。

## 八　从三批样本读出强制的径向关系

对每个固定非负整数 n，证明
\[
                \sum_\nu \tau_\nu^n
                     \big(d_\nu'-P_M(\tau_\nu)d_\nu\big)=o(1).       \tag{16}
\]

**离赤道两块。** 对 \(\chi_\pm\)，用 (7) 对应的正负号。按 [1520 复核 §五](checkattain-1520.md)，从 \(b(X),b(X+h)\) 回到 \(b(0),b'(0)\) 的两点传递矩阵 \(T_j(\tau)\) 在 \([-1,1]\) 的足够小固定复邻域上全纯且有 \(C_{\epsilon_2} e^{\epsilon_2N}\) 界。简言之，去掉 \((R+x)^{-1}\) 一阶项后，长段用 \(\cos(\kappa s)\) 和 \(\sin(\kappa s)/\kappa\)，皆在 \(\kappa=0\) 正则，有 \((1+N)e^{|\Im\kappa|N}\) 界。扣指数后余势 \(O(R^{-2})\) 的积分迭代代价有界，短段初值 \(0,1\) 的末值 \(h+O(h^2)\) 可逆。取 \(\epsilon_2\) 充分小，使两端块的系数
\[
       \tau^n e^{\mp Y\tau}\big(T_j^{(1)}-P_M T_j^{(0)}\big)
\]
在对应固定复邻域模至多 \(C_n e^{-cN}\)，其中上标 0、1 分别取值或取导。因 \(\pm\Re\tau\ge a_0/2\) 且 \(Y=N/8\)，可如此选择。乘各自的 \(\chi_\pm\)，用 (10) 作用到 (7)，就得到这两块对 (16) 的贡献均为 \(o(1)\)。

**赤道块的 Taylor 余项。** 先从 \(\chi_0(P_M-\Lambda_R)\) 读矩。这里 (15) 的指数衰减须保留。用 (7) 的同一径向传递，但改用 \(z=-il,\ 0\le l<m\) 的样本，即去掉 \(e^{\pm Y\tau_\nu}\) 因子。它们也在 (6) 的方块中。收窄复邻域令传递损失 \(C_{\epsilon_2}e^{\epsilon_2N}\) 满足 \(\epsilon_2<c\eta/2\)，再由 (10)、(15)，得
\[
               \sum_\nu \chi_0(\tau_\nu)\tau_\nu^n
                     (P_M-\Lambda_R)(\tau_\nu)d_\nu=o(1).
\]
在 \(\chi_0=0\) 处整项取零，并不要求 \(\Lambda_R\) 正则到 \(\tau=\pm1\)。

**赤道块的真实分支。** 对任一解 b，(11) 的 Wronskian 恒等式给
\[
 b'(0)-\Lambda_R b(0)
   =\frac{R+iY}{R}\big(b_+(iY)b'(iY)-b_+'(iY)b(iY)\big).           \tag{17}
\]
在右端将 \(b'(iY)\) 以 \(b(iY),b(i(Y+h))\) 全纯有界线性表示，方法同短段，此处初值 \(0,1\) 的末值为 \(ih+O(h^2)\)。因此两项乘子只有 \(C e^{-\gamma Y}\) 大小。取更窄的赤道复邻域使 \(|\Im\tau|\le\gamma/2\)，再乘 \(\tau^n e^{-iY\tau}\) 仍有 \(C_n e^{-\gamma Y/2}\) 界。用 (10) 乘 \(\chi_0\) 作用到 (8)，给出 (17) 左侧在该块上的第 n 阶矩趋零。这证明 (16)。并未分别估 \(b_\nu\) 或 \(c_\nu\)，在 R 很大、谱点相撞使实 Bessel 波相消时同样适用。

## 九　极限不能是单一行进方向

由第二节和 (3)，对每个固定 n 有
\[
 \begin{split}
       \sum_\nu\tau_\nu^n d_\nu
             &\longrightarrow\int_0^{2\pi}(\sin\phi)^n D(\phi)\,d\phi ,\\
       \sum_\nu\tau_\nu^n d_\nu'
             &\longrightarrow\int_0^{2\pi}(\sin\phi)^n
                                         i\cos\phi\,D(\phi)\,d\phi .
 \end{split}
\]
为在 (16) 内取极限，先取 Taylor 固定低阶到 p；对余项用 (5) 的矩界，因 \(M+n\le N/4-1\) 最终成立，可由 (15) 将损失界为 \(o(1)+C\sum_{j>p}|[\tau^j]\sqrt{1-\tau^2}|\)。再令 p 趋无穷，得到对所有非负整数 n
\[
        \int_0^{2\pi}(\sin\phi)^n
                   \big(\cos\phi-|\cos\phi|\big)D(\phi)\,d\phi=0 .    \tag{18}
\]
右半圈的因子为零。左半圈 \(\cos\phi<0\) 上换元 \(\tau=\sin\phi\)，权 \(2\cos\phi\) 恰消 Jacobian。多项式稠密性给 D 在整个左半圈为零。它是三角多项式，故恒零，矛盾于第二节的非零室极限。证得 (1)。

**边界。** (1) 只对真实完整同测的有限实纬度表提出支数下界。整圈实际辅助的 TV、任意数量表或连续测度仍可失控。长模数时纯束已由 1451 的细环压力底排除，此次新增约束是对有聚簇和赤道的混束真根。未声称一般固定异对无反例，也没有从近似同测推出精确同测。


## 十　合流节点

允许每个实节点带有限阶纬度导数时，可将 (1) 中 m 换为总阶数
\[
       m=\sum_\nu (1+\operatorname{ord}_\nu).
\]
这里实际整入射按单变量分布 \(\mathfrak m\) 配给 \(e^{i\tau z}J_0(\rho\sqrt{1-\tau^2})\)，后者关于 \(\tau\) 整，导数可取在两个极点。证明中把 \(\sum c_\nu\) 逐处改为作用 \(\langle\mathfrak m,\cdot\rangle\)。样本 (7)(8) 是这些作用下的幂矩。径向传递及 (17) 先作为 \(\tau\) 的函数恒等式建立，再同乘截断取分布值。第六节对 \(a_\nu=e^{\tau_\nu}\) 重复 \(1+\operatorname{ord}_\nu\) 次作 Hermite 插值，差商积分与 (10) 保持，因 \(a'(\tau)\ne0\) 也保持规定的全部 \(\tau\) 阶导数。分布所见的阶数最高 \(m-1\)，(9) 足够。故 (16) 及其极限证明不变。

