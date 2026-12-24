# 第 1025 轮　薄层两端的法向压力比较与 \(k\delta^{3/2}\) 指数

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1021 固定波长数的压力比较](cap-1021.md) · [1007 公共壁与差室](common-1007.md)

**纸笔结论。** 两个同测体的壁若在同一光滑参考壁上作法向单图，斜率有界且落在半宽 \(\delta\) 足够小的薄层内，则两份真实法向导数的 \(L^2\) 范数互相控制，代价至多 \(C\exp(C k\delta^{3/2})\)。允许无限多次交叉、任意高阶接触和重合集，不要求 \(k\delta\) 有界。在统一二阶图界下可直接用两壁的 Hausdorff 距离作 \(\delta\)。因此在这一类中若距离至多 \(C_0 k^{-2/3}\)，则充分高频时比较常数与频率无关。以下从带边界项的 Carleman 恒等式推导，不假定非俘获或星形。

## 一　精确假设与估计

设 \(S=\partial D\) 是固定光滑参考壁，取向外为正的有向距离 \(t\)。在管 \(|t|<r_*\) 内，法坐标 \((p,t)\mapsto p+t\nu(p)\) 单值可逆，且
\[
                \|D^2t\|_{\rm op}\le L,\qquad L\ge1 .
\]
\(D,D_1,D_2\) 均为原题有界、实体及外域连通的光滑体。记 \(\Gamma_i=\partial D_i\)，外法向 \(\nu_i\) 指向流体。要求
\[
 \Gamma_i=\{p+f_i(p)\nu(p):p\in S\},\qquad
 |f_i|\le\delta,\quad \nu_i\cdot\nabla t\ge\eta>0,\qquad
 0<\delta<r_*/2,\quad \delta\le(512L)^{-1}.                               \tag{1}
\]
这里 \(f_i\) 是光滑单图函数。高阶导数不进入估计，\(\delta\) 可取任一满足 (1) 的上界。设两件在同一 \(k>0\)、同一方向 \(d\) 的单平面波下全角复远幅相同。用 \(U_i\) 记真实总场，在实体内补零，记
\[
       g_i=\partial_{\nu_i}U_i|_{\rm 外侧},\quad
       G_i=\|g_i\|_{L^2(\Gamma_i)},\qquad w=U_1-U_2 .
\]
则对任意次序 \(\{i,j\}=\{1,2\}\) 有
\[
 \boxed{\displaystyle
        G_j^2+\|w\|_{H^1(\mathbb R^3)}^2
         \le \frac3\eta
             \exp\!\big(128L(\delta+k\delta^{3/2})\big)\,G_i^2 .}           \tag{2}
\]
此式只用参考管和角度的显式常数，允许参考壁随一列实验变化。固定参考体的充分小 \(C^1\) 法图邻域可取 \(\eta=1/2\)。

## 二　两图之间的真实场与边界积分

取 \(\delta<r<r_*\)。对任意一张图 \(|f|\le\delta\)，沿每一条参考法线在 \([-r,0]\)、\([0,r]\) 上分别线性地把三个端点 \(-r,0,r\) 送到 \(-r,f(p),r\)，在管外保持不动。这给出全空间同胚。故实体在图的下侧，管外与参考体一致。同样应用于 \(f_\vee=\max(f_1,f_2)\)，其围成的实体 \(D_\vee=D_1\cup D_2\) 有连通外域。上方的每一点在无界公共外域中。由 Rellich 和唯一延拓，\(U_1=U_2\) 在此域成立。无论两图之间的开集如何退化，此构型没有与无界分支隔绝的公共流体口袋。

对 \(a=1,2\)，取 \(b=3-a\)，记
\[
 E_a=D_\vee\setminus\overline D_a
       =\{(p,t): f_a(p)<t<f_b(p)\}.
\]
在 \(E_a\) 中 \(u=U_a\) 满足 \((\Delta+k^2)u=0\)。它在低壁 \(\Gamma_a\) 零迹。在高壁 \(\Gamma_b\) 上也零迹，因为上方两场相同，且 \(U_b\) 的外侧迹为零。高壁点在 \(D_a\) 外，\(U_a\) 的梯度由上方极限给出。按 \(E_a\) 的外法向 \(N\) 计算，两端分别有
\[
 \begin{array}{c|c|c}
  &N&|\partial_N u|\\ \hline
  \text{低壁}&-\nu_a&|g_a|\\
  \text{高壁}& \nu_b&|g_b| .
 \end{array}                                                               \tag{3}
\]
表中只取 \(f_a<f_b\) 上的壁片。两图重合点可沿同一参考法线从上方趋近，两场的单侧梯度相等。由零迹，梯度沿各自法向，故重合点处逐点有 \(|g_1|=|g_2|\)。其上两份面积测度也相同。这里无需断言共同壁荷为零。

以下分部都可在全部 \(E_a\) 上一次完成。对所用的 \(C^1\) 向量场 \(Z\)，有
\[
      \int_{E_a}\operatorname{div}Z
       =\int_{\Gamma_b\mid f_a<f_b}Z\cdot\nu_b
               -\int_{\Gamma_a\mid f_a<f_b}Z\cdot\nu_a .                  \tag{4}
\]
确实，\(U_a\) 光滑到自身外壁，可在管内作光滑函数延拓并乘截断，在 \(|t|\le\delta\) 邻域不改外侧原值。延拓不要求继续满足方程。因此在含有 \(\overline E_a\) 的邻域内定义的各分部向量场均可作为全空间紧支 \(C^1\) 场处理。用 \(D_\vee\) 的散度公式减去 \(D_a\) 的即可。前者是 Lipschitz 域，在接触点附近以同一固定竖轴表示时边界为两张光滑图的较高者，亦可按竖线积分验证散度公式。两图值相同且斜率不同的点局部属于光滑曲线，面积为零，其余相同点法向一致，上下边界积分相消。故没有交线或尖端附加项，也无需对各个分量的边界分别假设 Lipschitz 性。

\(w\) 只支在两图间，在两个 \(E_a\) 上分别等于 \(U_1,-U_2\)。零迹补零给 \(w\in H^1\)，以 \(\bar u\) 乘方程并用 (4) 得
\[
            \|w\|_{H^1(\mathbb R^3)}^2
            =(1+k^2)\sum_{a=1}^2\int_{E_a}|U_a|^2 .                       \tag{5}
\]

## 三　选择权函数并核查交叉项

先固定已知压力的一侧 \(i\)，另一侧记作 \(j\)。在每个非空 \(E_a\) 上单独取符号。若 \(i\) 是高壁取正，是低壁取负。令
\[
 \phi=\pm t+\frac{t^2}{4\delta},\quad \alpha=\frac1{2\delta},\quad
 R=\Delta\phi-\alpha,\quad \tau=32L(1+k\sqrt\delta).
\]
因 \(|\nabla t|=1,\ D^2t\,\nabla t=0\)，在整层有
\[
 \begin{gathered}
  \tfrac12\le|\nabla\phi|\le\tfrac32,\qquad
  |R|=|(\pm1+t/(2\delta))\Delta t|\le3L,\\
  D^2\phi\ge-\tfrac32 L I,\qquad
  D^2\phi(\nabla\phi,\nabla\phi)=\alpha|\nabla\phi|^2\ge 1/(8\delta).
 \end{gathered}                                                            \tag{6}
\]
同时 \(\partial_N\phi\ge\eta/2\) 在已知壁，\(\partial_N\phi\le-\eta/2\) 在另一壁。不同 \(E_a\) 使用不同符号，不对拼接权函数求导。

令 \(v=e^{\tau\phi}u,\ V=k^2+\tau^2|\nabla\phi|^2\)，记
\[
       A v=\Delta v+Vv,\qquad
       B v=-2\tau\nabla\phi\cdot\nabla v-\tau\alpha v .
\]
共轭后的方程给出
\[
        (A+B)v=\tau Rv,\qquad
               \int|\nabla v|^2=\int V|v|^2 .                              \tag{7}
\]
后式由第一式乘 \(\bar v\) 取实部，使用
\(\Re\int \bar v Bv=\tau\int R|v|^2\)。这里以及本节下文的体积分均在当前 \(E_a\) 上。零阶系数取常数 \(\alpha\)，将 \(R\) 留在右边，避免微分 \(\Delta\phi\)。

交叉项满足
\[
 \begin{aligned}
 2\Re\int A v\,\overline{Bv}
 &=4\tau\int D^2\phi(\nabla v,\nabla\bar v)
    -2\tau\int R|\nabla v|^2\\
 &\quad+4\tau^3\int D^2\phi(\nabla\phi,\nabla\phi)|v|^2
          +2\tau\int RV|v|^2\\
 &\quad-2\tau\int_{\partial E_a}\partial_N\phi\,|\partial_N v|^2 .
 \end{aligned}                                                            \tag{8}
\]
这里和下文的 \(\partial E_a\) 积分仅按 (4) 的两端取。逐项核对，\(\Delta v\) 与一阶项给
\[
 \begin{aligned}
 -4\tau\Re\int\Delta v\,\nabla\phi\cdot\nabla\bar v
  ={}&4\tau\int D^2\phi(\nabla v,\nabla\bar v)
        -2\tau\int\Delta\phi\,|\nabla v|^2\\
    &-2\tau\int_{\partial E_a}\partial_N\phi\,|\partial_N v|^2 .
 \end{aligned}
\]
第一次分部的边界系数为 \(-4\tau\)，再对
\(2\tau\nabla\phi\cdot\nabla|\nabla v|^2\) 分部补回 \(2\tau\)，用的是两端 \(v=0\) 与 \(\nabla v=N\partial_N v\)。\(\Delta v\) 与常数项再给 \(2\tau\alpha\int|\nabla v|^2\)。势项的两份贡献合为
\(2\tau\int(\nabla V\cdot\nabla\phi+RV)|v|^2\)，恰得 (8) 第二行。

## 四　吸收体项并比较两壁

由 (7) 有
\(2\Re\int A v\,\overline{Bv}\le\|(A+B)v\|_2^2\le9L^2\tau^2\int|v|^2\)。
由 (6)–(8)，
\[
 \begin{aligned}
  2\tau\int_{\partial E_a}\partial_N\phi\,|\partial_N v|^2
   \ \ge\,
   \left(\frac{\tau^3}{2\delta}
       -18\tau L(k^2+\tfrac94\tau^2)-9L^2\tau^2\right)\int |v|^2 .
 \end{aligned}
\]
这里 \(-18\tau L\) 由三个各不超过 \(6\tau L\) 的代价相加，两份梯度积分都用 (7) 换成势项。括号至少为 \(\tau^3/(4\delta)\)，因为
\[
 \frac{18 L\delta k^2}{\tau^2}+\frac{81}2 L\delta+\frac{9L^2\delta}{\tau}
 \le \frac{18}{1024}+\frac{81}{1024}+\frac{9}{512\cdot32}<\frac14 .
\]
将负号的未知壁移到左边，使用 (3) 及
\(|\partial_N v|=e^{\tau\phi}|\partial_N u|\)。在 \([-\delta,\delta]\) 上两种 \(\phi\) 的振幅差都是 \(2\delta\)。除去权后得到
\[
       \frac{\tau^2}{8\delta}\int_{E_a}|u|^2
        +\frac{\eta}2\int_{\Gamma_j\mid f_a<f_b}|g_j|^2
       \le \frac32 e^{4\tau\delta}\int_{\Gamma_i\mid f_a<f_b}|g_i|^2 .     \tag{9}
\]
两式求和，重合壁上两份相等的积分可按同样系数加回，因为 \(\eta/2\le(3/2)e^{4\tau\delta}\)。再乘 \(2/\eta\)。因
\(\tau^2/(8\delta)\ge128L^2(\delta^{-1}+k^2)\ge1+k^2\)，由 (5) 得 (2)。若两件相等仍成立。交换已知侧只需同时翻转两个开集的符号。

## 五　以两壁 Hausdorff 距离替换参考管半宽

给定固定的局部图半径、盒深和二阶图界。要求每件在每点以切平面作图，整个壁在该盒内只有这张图，\(C^2\) 界一致。对所有充分近的原题真件，可取 \(S=\Gamma_1\)，有统一的 \(r_*,L,\eta=1/2\)，在 (1) 中取
\(\delta=d_{\rm Haus}(\Gamma_1,\Gamma_2)\) 即可。相同壁无需此步。下面核查这项断言。

对 \(p,q\in S\)，近时用切图的二阶界，远时用距离的固定正下界，给出
\[
       |(p-q)\cdot\nu(p)|\le C|p-q|^2 .
\]
因此对 \(|s|<1/(4C)\)，
\[
       |p+s\nu(p)-q|^2-s^2\ge \tfrac12|p-q|^2 .
\]
每条这样的法线上最近壁点唯一。由曲率界再取小的统一管半径，法坐标微分在切向为 \(I+s\,d\nu\)，可逆且逆范数至多二。由 \(\nabla t=\nu(p)\) 得统一 \(D^2t\) 界。所有距离足够近的点都被覆盖，因为最近点处的位移垂直切平面。

第二壁满足 \(|t|\le\delta\)。对 \(x\in\Gamma_2\) 和任意单位切向 \(v_0\)，在第二壁切图上取
\(y=x+\sqrt\delta\,v_0+O(\delta)\)。
从 \(x\) 到 \(y\) 的线段在统一管内，故 Taylor 公式给
\(|\nabla t(x)\cdot v_0|\le C\sqrt\delta\)。最近点投影 \(\Gamma_2\to S\) 于是为局部微分同胚。原题实体及外域均连通，壁由闭曲面分离性连通。由紧性与连通性，投影为满射且为有限覆盖。每一根法线上的有限个高度从低到高严格排序，在相邻小图上次序不可能交换，因此每一序号给出全局一张单图。第二壁连通，故只有一张。外法向朝向上方由第二节的同胚确定，于是 \(\nu_2\cdot\nabla t\ge1/2\)。这证明 (1) 所需的几何条件。

本节统一二阶图界仅用于从 Hausdorff 距离推得法图及参考管条件。若原先已给定固定参考壁和 (1)，可直接使用 (2)，无需限制真壁的二阶导数。这两种读法中 \(\delta\) 的含义不同，不能单凭各自在某个固定参考壁的小 \(C^1\) 邻域，就把参考管半宽换成两件之间的距离。

## 六　传给实际总场及总变差

再固定一个容器球，所有实体在其中，参考管半径有统一正下界，\(L,\eta^{-1}\) 有统一上界。取稍大的固定球 \(B_T\)，记
\[
     P_i=k^{-1}\int_{\Gamma_i}|g_i|\,dS,\qquad
     W_i=\|U_i\|_{L^2(B_T)} .
\]
对 \(k\ge1\) 有
\[
          P_i\le C k^{-1}G_i\le C' W_i,\qquad
                              W_i\le C(1+kP_i).                             \tag{10}
\]
简要核查常数。令 \(r_0=\min(1,r_*)\)，由 (1) 仍有 \(\delta<r_0/2\)。取实向量场 \(Z\) 为 \(\nabla t\) 乘支在 \(|t|<r_0\)、在 \(|t|\le r_0/2\) 为一的截断。\(Z\) 有一致的 \(C^1\) 界且壁上 \(Z\cdot\nu_i\ge\eta\)，由散度公式得面积界。对 \(U_i\) 用 \(2Z\cdot\nabla\bar U_i\) 作乘子，取实部，壁上的通量为 \(-(Z\cdot\nu_i)|g_i|^2\)，体项由 \(C\int_{\operatorname{supp} Z}(|\nabla U_i|^2+k^2|U_i|^2)\) 控制。体能量再用稍大球中的截断乘 \(\bar U_i\) 测试得到 \(Ck^2W_i^2\) 的界，详见 [1021 §一](cap-1021.md)。最后用补零公式
\[
 U_i=e^{ikd\cdot x}-\int_{\Gamma_i}
            \frac{e^{ik|x-y|}}{4\pi|x-y|}g_i(y)\,dS_y
\]
以及核在固定球内对 \(x\) 的一致 \(L^2\) 界。

由 (2)、(5)、(10) 及 \(W_j\le W_i+\|w\|_2\)，任意次序均有
\[
   W_j\le C e^{Ck\delta^{3/2}}W_i,\qquad
   P_j\le C e^{Ck\delta^{3/2}}(1+kP_i).                                    \tag{11}
\]
因此若另有独立论证给 \(\max_i P_i\ge e^{c k}\)，其中 \(c>0\) 已固定，则只要 \(\delta\) 足够小使 (11) 的 \(C\delta^{3/2}<c/2\)，两侧 \(P_i,W_i\) 对充分大 \(k\) 都至少为 \(e^{ck/4}\)。同样的推论可从 \(\max_i W_i\) 的独立指数下界开始。应用时须先有与最后缩小的邻域相容的指数常数。本稿只证明比较关系，未给一般同测对的绝对增长下界，也没有处理两壁围成密封公共口袋的几何。
