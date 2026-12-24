# 第 1478 轮　半球外的面积、两阶谱损失与压力行列式

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [内部零点](nodal-1477.md) · [两相压力](wronskian-1478.md)

**纸笔候选，待独立复核。** 球层控制两个低阶模时，外扩角宽可换成超出某个半球的面积比例，损失线性。也可用球内超出某个过心半空间的体积比例作对数积分。必须保留位置，单看总面积或总体积超过一半多少，即使恰好等半也不成立。

## 一　角域不必规则，允许外侧碎片

固定 \(m\ge 2\)。在单位 \(\mathbb S^{m-1}\) 上取开集 E，角向 Dirichlet 特征值按重数递增记为 \(\lambda_j(E)\)。设
\[
 e(E)=\inf_H |E\setminus H|/|\mathbb S^{m-1}|,
\]
H 遍历开半球。按测度连续性可取到下确界。有
\[
            \lambda_1(E)\ge m-1-C_m e(E),\qquad
            \lambda_2(E)\ge 2m-C_m e(E).                             \tag{1}
\]
因而非负齐次次数 \(\alpha_j(\alpha_j+m-2)=\lambda_j\) 满足
\(\alpha_1+\alpha_2\ge3-C_m'e(E)\)。也可在比 \(H^1_0(E)\) 更大的空间中使用 (1)，只要求全球一阶函数几乎处处在 E 外为零。

取达到最小值的 H，放宽支撑为 \(E\cup H\)。写 H 的北极为 \(e_m\)，令 P 为 H 内前两层 Dirichlet 模在整球上的零延拓所张空间，具体是
\[
                       X_m,\quad X_m X_i\quad(i<m)
\]
限制到 H 后补零。特征值如 (1) 的两常数，下一层至少 \(3(m+1)\)，由过赤道奇反射和全球谐多项式分次即得。

对在 \(E\cup H\) 外几乎处处零的一阶函数 f 作二范数正交分解 \(f=p+w\)，\(p\in P\)。当 \(e(E)\) 小于只依赖 m 的常数时，有
\[
     \int |\nabla w|^2-2m\int |w|^2\ge c_m\|w\|_{H^1}^2.              \tag{2}
\]
反之可固定 H，取趋零的超出面积和一阶范数为一的反向列，使左端上极限非正。紧嵌入给二范数强极限，极限在南半球为零，故限制到 H 属 \(H^1_0(H)\)，仍正交于 P。弱下半连续性与下一层谱隙迫此极限为零，再用左端上极限非正即与归一化冲突。

关键交叉项只有赤道迹。取南半球上光滑向量场 V，沿赤道为其外法向。由散度公式
\[
 \int_{\partial H}|w|
     =\int_{\mathbb S^{m-1}\setminus H}\operatorname{div}(|w|V)
     \le C_m e(E)^{1/2}\|w\|_{H^1}.                                  \tag{3}
\]
因为 w 在南半球只可能落在那片超出集上，一阶弱梯度在其零值集上几乎处处为零。赤道两侧一阶迹相同。故
\[
 \left|\int\nabla p\cdot\nabla\bar w\right|
   =\left|\int_{\partial H}\partial_{\nu_H}p\,\bar w\right|
   \le C_m \|p\|_2 e(E)^{1/2}\|w\|_{H^1},
\]
其中法导从 H 内侧取，使用 P 有限维及二范数正交。在 (2) 中吸收即得
\[
        \int|\nabla f|^2
         \ge \int|\nabla p|^2+2m\|w\|_2^2-C_m e(E)\|p\|_2^2.
\]
先对全空间用，再对正交于第一模的余维一子空间用，得 (1)。超出比例不小时增大常数即可。此法无须先估计任一角域特征函数的点值、边界正则性或能量密度。

## 二　各尺度方向可变，超出体积也够用

取 \(\mathbb R^m\) 中任意开集 Q，以目标点为原点。定义
\[
   e(r)=e(\{\xi\in\mathbb S^{m-1}: r\xi\in Q\}),\qquad
   \eta(s)=\inf_L\frac{|(B_s\cap Q)\setminus L|}{|B_s|},
\]
L 遍历过原点的开半空间。最优方向可随半径变化，不要求有连续选择。两个函数可测，因为下确界均可限于可数稠密方向集。逐层极小再积分给
\[
                 \eta(s)\ge \frac m{s^m}\int_0^s e(r)r^{m-1}\,dr .
\]
故对 \(0<\delta<R\)，
\[
 \int_\delta^R e(r)\frac{dr}r
    \le \int_\delta^R\eta(s)\frac{ds}s
               +\int_\delta^R e(r)(r/R)^m\frac{dr}r
    \le \int_\delta^R\eta(s)\frac{ds}s+1/m .                          \tag{4}
\]
这允许在球层估计的指数损失中直接代换，最外层只花固定因子。对任意非降凹函数 \(\beta:[0,1]\to[0,1]\)，Jensen 给
\[
        \beta(\eta(s))\ge m s^{-m}\int_0^s\beta(e(r))r^{m-1}dr .
\]
故 (4) 两边可同时对超出比例作 \(\beta\) 变换，右端余项仍为 \(1/m\)。尤其 [切片稿](cap-1478.md) 的 \(\min(1,C e)\) 可原样换成 \(\min(1,C\eta)\)，保留最坏对数损失的系数一。也允许改用相对半球的对称差比例，因其控制单侧超出比例。若使用朝内缺失的体积，须另有总占比上界，例如当每个球内 Q 至多占半时，超出不大于朝内缺失。

若从三维先取 \(Q\times\mathbb R\) 作四维调和提升，则每个四维球内的最优超出比例至多 \(C\eta(s)\)，右边用原三维体积。确实取原半空间乘整条新轴，每条纤维长至多 \(2s\)。再对四维球用 (4) 即可。仅知原三维每层 e(r) 时，一层四维球会混合不同半径的最优方向，不能据此倒用 (4)。

## 三　两号之和也只损失线性量

以下取 \(m=3\)，写 \(\alpha(\lambda)=\sqrt{1/4+\lambda}-1/2\)。若两个互不相交的非空开角域 \(E_+,E_-\subset E\)，则
\[
                     \alpha(\lambda_1(E_+))+
                     \alpha(\lambda_1(E_-))\ \ge\ 4-C e(E).          \tag{5}
\]
这里没有假设两号首根相近。(1) 本身不能直接给这个结论。

先取 E 是半球 H。对 \(h\in H^1_0(H)\) 的两号均非零时，记 \(\mathscr R(h^\pm)\) 为相应能量商。把 H 写成 \((p,t)\), \(t>0\)，用
\(F(p,Z)=h(p,|Z|)/|Z|\)，\(Z\in\mathbb R^3\)，提升到 \(\mathbb S^4\)。则
\[
          \|F^\pm\|_2^2=4\pi\|h^\pm\|_2^2,\qquad
          \mathscr R(F^\pm)=\mathscr R(h^\pm)-2 .
\]
确实升维面元多出 \(4\pi t^2\)，且
\(\int_H t^2|\nabla(h/t)|^2=\int_H|\nabla h|^2-2\int_H h^2\)，由 \(-\Delta_H t=2t\) 分部。先对内支光滑函数后稠密通过。故五维对应的两个非负齐次次数恰是三维的各减一。它们的和至少二，由 Friedland–Hayman 球面两分不等式。亦可直接由 [ACF 单调性](wronskian-1478.md) 得到，先对光滑内支 h，取五维两号角域的首模，按对应齐次次数延拓到锥内，锥外补零。单调量为正常数乘 \(r^{2(\alpha_++\alpha_--2)}\)，故指数非负。可先从两号开集的内部光滑子域逼近首根，最后以一阶稠密性及正负部的一阶连续性处理一般 h。因而
\[
                    \alpha(\mathscr R(h^+))+
                    \alpha(\mathscr R(h^-))\ge4 .                    \tag{6}
\]

一般 E 只需处理原两次数和小于四、\(e=e(E)\) 充分小的情形。记 \(\lambda_\pm=\lambda_1(E_\pm)\)，取相应非负归一首模 \(f_\pm\)，向整球补零。则 \(\lambda_\pm\le20\)，且 \(\|f_\pm\|_\infty\le C\) 独立于角域。后者可把首模作齐次调和延拓，在 \(1/2<r<2\) 中向锥外补零，非负次调和内估计及归一化即给。零延拓的次调和性可由对正高度的凸截断测试取得。

令 \(a_\pm=\alpha'(\lambda_\pm)\)，二者有统一正下界及上界，设
\[
          h=\sqrt{a_+}f_+-\sqrt{a_-}f_- ,\qquad
          D=\int_{\mathbb S^2\setminus H}|\nabla h|^2 .
\]
在 H 内取 h 的赤道迹的调和延拓 g，记 \(h_0=h-g\in H^1_0(H)\)。由能量正交、(3) 的散度证明及 \(h\) 的统一有界性，
\[
       \int_H|\nabla h_0|^2\le a_+\lambda_++a_-\lambda_- -D,\qquad
       \|g\|_\infty\le C,\quad
       \int_H|g|\le C\int_{\partial H}|h|
                       \le C(e+\sqrt{eD}).
\]
中间的积分控制可由取绝对边值的非负调和延拓得，绕极轴平均后是常数。于是
\[
                   \left|\int_H (h_0^\pm)^2-a_\pm\right|
                       \le C(e+\sqrt{eD}).
\]
因 D 一致有界，e 足够小时两号质量均远离零。对 (6) 用 \(\alpha\) 在两个原特征值处的凹函数切线上界。由上列估计，
\[
 \begin{split}
 4&\le\sum_\pm\{\alpha(\lambda_\pm)+
                       a_\pm(\mathscr R(h_0^\pm)-\lambda_\pm)\}\\
  &\le \sum_\pm\alpha(\lambda_\pm)-D+C(e+\sqrt{eD}).
 \end{split}
\]
吸收 D 得 (5)。必须在减去赤道迹前把两号以各自的切线斜率配重，否则调和延拓只控制总能量，不能分配到各个商。

## 四　压力权与三维原方程

设 z 是差室 Q 的一处光滑公开壁点，在其附近 Q 占壁的一侧。取该点为原点。令 u、v 为 Q 内的两实 Helmholtz 解，波数 \(k\ge0\)。要求在 \(B_R\) 内沿 Q 的所有边界取零迹，可乘紧支截断作零迹测试，零延拓局部 Lipschitz。仅在 z 邻域要求两解光滑至壁。在 [真实差室](nodal-1477.md) 中这些条件由真场内点光滑性、真壁光滑性及零值截断成立。没有假设 z 的光滑邻域与 R 可比。取 \(kR\le c_0\)，其中 \(c_0>0\) 是固定小常数。记
\[
  U=\left(\fint_{B_R}u^2\right)^{1/2},\qquad
  V=\left(\fint_{B_R}v^2\right)^{1/2},\qquad
  \mathcal D=\int_0^R e(r)\frac{dr}{r}.
\]
这里解均已补零。记壁压 \(x=\partial_\nu u,\ y=\partial_\nu v\)，法向取入 Q，写 \(\mathcal W=x\nabla_\Gamma y-y\nabla_\Gamma x\)。则
\[
 \boxed{\displaystyle
      |\mathcal W(z)|\le C R^{-2}\big(|x(z)|V+|y(z)|U\big)
                                   \exp(C\mathcal D).}                \tag{7}
\]
由 (4) 可把指数里的 e 换成 \(\eta\)。尺度 R 只须由 k 及可用的场范数选定。这里不在球层间固定最优半球方向。

证明。在 z 冻结系数，令 \(w=x(z)v-y(z)u\)。若 \(\mathcal W(z)\ne0\)，则在 Q 内
\[
          w(z+X)=(X\cdot\nu)(X\cdot\mathcal W(z))+O(|X|^3),
\]
由 [压力抵消稿式 (5)](wronskian-1478.md) 的二阶计算。对 \(f=w^\pm\)，写
\[
         I_f(r)=\int_{B_r}\frac{|\nabla f|^2}{|X|}\,dX,\qquad
         \dot f=r\partial_r f .
\]
以下圆括号和无下标二范数为 \(f(r\xi)\) 在单位球面上的积分。对数导数以点记。两号均有
\[
 \begin{split}
 \dot I_f(r)&=\|\dot f\|_2^2+\|\nabla_{\mathbb S^2} f\|_2^2,\\
 I_f(r)&\le (f,\dot f)+\tfrac12\|f\|_2^2+
                  k^2\int_{B_r}\frac{f^2}{|X|}\,dX.                 \tag{8}
 \end{split}
\]
对几乎处处 r，第二行由 \(\Delta(f^2)\ge2|\nabla f|^2-2k^2 f^2\) 和截球基本解分部，中心零值。由径向 Cauchy 估计
\[
   |f(t\xi)|^2\le2|f(r\xi)|^2+
              2\log(r/t)\int_0^r|\partial_s f(s\xi)|^2s\,ds
\]
可见最后积分至多 \(Cr^2(\|f\|_2^2+I_f)\)。写 \(\delta=Ck^2r^2\le1/2\)。因每号 \(I_f(r)>0\)，(8) 还保证每号在几乎处处 r 上角迹非零。

取 \(\lambda_f\) 为 f 正值角域首根，令
\(\beta_f(\beta_f+1+2\delta)=\lambda_f\)，\(\beta_f\ge0\)。把第一行中的径向项与 \(\beta_f f\) 配方得
\[
    \dot I_f\ge2\beta_f[(f,\dot f)+(1/2+\delta)\|f\|_2^2]
                  \ge2\beta_f(1-\delta) I_f .
\]
这里 f 的角迹可用正高度截断逼近，故用正值角域的 Dirichlet 根合法。由 \(\beta_f\ge\alpha(\lambda_f)/(1+2\delta)\) 和 (5) 得
\[
        \frac{d}{d\log r}\log(I_{w^+}I_{w^-})
                          \ge8-C(e(r)+k^2r^2).                       \tag{9}
\]
当 r 趋零，\(r^{-4}I_{w^\pm}(r)\to c_\pm|\mathcal W(z)|^2\)，其中 \(c_\pm\) 为正常数，因首项在半球两号非空且缩放后一阶导几乎处处收敛。另一方面 \(I_{w^\pm}(R/2)\le CR^{-3}\int_{B_R}w^2\)。例如对 (8) 所用分布不等式测以乘截断的基本解，势项 \(k^2\int f^2/|X|\) 近中心可由 \(\sup_{B_{R/2}}|w|^2\le CR^{-3}\int_{B_R} w^2\) 控制，该内估计只用指数提升和两号补零次调和性。将 (9) 从小半径积到 \(R/2\) 即得 (7)。

对固定包围球内的原题差室，若所有公开点的 \(\mathcal D\le D_*\)，由两号荷变差 \(\int |x|\le C a_i,\ \int |y|\le C b_i\) 与 [1477 第一条通量等式](nodal-1477.md) 即给
\[
               k^3 T_e\le C e^{C D_*}\sum_i a_i b_i.                 \tag{10}
\]
此处 \(a_i,b_i\) 分别为差室内暗、亮两实相二范数，R 取只依赖 k 的固定小量。若不取上确界，也可在 (7) 中保留点依赖权重后作压力积分。没有得到跨任意几何的一致 \(D_*\) 或加权总荷界。

## 五　另一个独立估计，两个球迹的 Gram 行列式

沿用第四节条件。不使用两号分裂，只以 (1) 控制两个模，则有
\[
                 |\mathcal W(z)|\le C R^{-3} UV e^{C\mathcal D}.     \tag{11}
\]
这条证明只用谱的线性亏损，不自动给 (7) 的真实压力权，故不独自推 (10)。

设 \(F=(u,v)^T\)，积分无下标仍在单位球面以 r 为参数，取矩阵
\[
 H=\int FF^T,\qquad
 A=r^{-1}\int_{B_r}\left(\sum_j\partial_jF\,\partial_jF^T-k^2 FF^T\right)dX .
\]
按各分量交叉测试，\(A=\int F\dot F^T=\int\dot F F^T\)，\(\dot H=2A\)。确实 Q 上的内部壁只需零迹，乘径向截断后取极限即可。矩阵在正半径上局部绝对连续。仍只需 \(\mathcal W(z)\ne0\) 的情形。写 \(P=(x(z)^2+y(z)^2)^{1/2}\)，对 F 的分量作行向量为 \((x,y)/P,\ (-y,x)/P\) 的正交变换，两个首项在半球上分别为
\(P(X\cdot\nu)\) 与 \((X\cdot\nu)(X\cdot\mathcal W(z))/P\)。它们在单位半球正交。故
\[
            \lim_{r\downarrow0}r^{-3}\sqrt{\det H(r)}
                       =c|\mathcal W(z)|,\qquad c>0.                \tag{12}
\]
由球内带迹 Poincaré 不等式
\(\int_{B_r}g^2\le C(r^2\int_{B_r}|\nabla g|^2+r\int_{\partial B_r}g^2)\)
应用于 F 的任一组合可得 \(A\ge-C k^2r^2H\)，在所选 R 内可取 \(-H/4\) 作下界。故 H 从小半径正定一直维持正定。

记 \(N=H^{-1/2}AH^{-1/2}\)，最小特征值为 \(\mu\)，迹为 T。则几乎处处
\[
 \begin{split}
      \dot\mu&\ge-\mu-\mu^2+2-C e(r)-k^2r^2,\\
      \dot T&\ge-T-\mathrm{tr}(N^2)+8-C e(r)-2k^2r^2.                \tag{13}
 \end{split}
\]
事实上
\[
 \dot A=-A+\int\dot F\dot F^T+
       \sum_{\ell}\int(\nabla_{\mathbb S^2}F)_\ell
                          (\nabla_{\mathbb S^2}F)_\ell^T-k^2r^2 H.
\]
径向项投影至 F 两分量的空间得下界 \(AH^{-1}A\)。对固定向量 c 考察商 \(c^TAc/(c^THc)\) 的对数半径导数，在当前半径取最小广义特征向量，分母微分贡献 \(-2\mu^2\)。在最小值可微点，该固定商与最小值相切，重根亦然。对 T 用 \(\mathrm{tr}(H^{-1}A)\) 微分。两种计算中，归一化角向项分别由 (1) 的第一根、前两根和控制，因为 \(H^{-1/2}F\) 的两个角迹正交归一。由此得 (13)。

设 \(d=(1-\mu)_+,\ h=(3-T)_+\)。当 \(d>0\)，\(2-\mu-\mu^2=(1-\mu)(2+\mu)\)，且 \(\mu\ge-1/4\)。当 \(h>0\)，两个特征值都至少 \(1-d\)，和至多三，所以
\(\mathrm{tr}(N^2)\le (1-d)^2+(2+d)^2\le 5+C d\)。
因而
\[
             \dot d+d\le C(e(r)+k^2r^2),\qquad
             \dot h+h\le C(d+e(r)+k^2r^2).
\]
两亏损均有固定上界，故在任意小半径至 R 的对数区间上 \(\int h\,dr/r\le C(1+\mathcal D)\)。又
\[
               \frac{d}{d\log r}\log\sqrt{\det H}=T\ge3-h .
\]
从 (12) 积到 \([R/2,R]\) 内同时满足两份球迹范数至多 \(CU,CV\) 的一个半径（由体积分平均取得），即证 (11)。

## 六　线性量级与总面积反例

在 \(\mathbb S^2\) 用余纬角 \(\theta\)、方位角 \(\phi\)，令
\[
           E_t=\{\theta<\pi/2+t A(\phi)\},\qquad t>0 .
\]
取 \(A=1\) 或 \(A=\cos(2\phi)\)。把北半球两个试验
\[
        f_1=\cos\theta,\qquad f_2=\cos\theta\sin\theta\cos\phi
\]
用 \(\theta\mapsto\theta+t\chi(\theta)A(\phi)\) 推到 \(E_t\)，其中 \(\chi\) 在赤道附近为一，在极点附近为零。两个推后函数在 \(\phi\mapsto\phi+\pi\) 下分别为偶、奇，故质量、能量都正交。直接微分试验商有
\[
       \mathscr R_i(t)=\lambda_i(H)
           -t\,\frac{\int_0^{2\pi}A(\phi)|\partial_\theta f_i(\pi/2,\phi)|^2d\phi}
                          {\int_H |f_i|^2}
           +O(t^2).
\]
确实，记变形场为 V，能量减去原特征值乘质量的一阶变化，是
\(\operatorname{div}((|\nabla f_i|^2-\lambda_i f_i^2)V-2(V\cdot\nabla f_i)\nabla f_i)\)
在 H 上的积分。边界上只剩所列负项。这只用上界试验，未对多重根作可微性假设。

取 \(A=1\)，两商都线性下降，且超出比例与 t 同阶，故 (1) 的普遍损失不能是 \(o(e)\)。取 \(A=\cos(2\phi)\)，有
\[
      |E_t|=2\pi+\int_0^{2\pi}\sin(t\cos 2\phi)\,d\phi=2\pi ,
 \qquad
      \lambda_2(E_t)\le 6-\frac{15}{4}t+O(t^2).
\]
因为第二试验边界积分为 \(\pi/2\)，质量 \(2\pi/15\)。第一试验商 \(2+O(t^2)\)，所以两齐次次数之和也严格低于三。第二试验的两号区域受半周转动互换，两个商相同，均线性下降，故 (5) 也不能换成总面积超额。取该角域的直锥，球内总体积同样恒为一半。互补角域是旋转后的同型区域，故只靠两侧各自的无方向面积或体积分数也不够。这不提供两解穿过同一零面的 Cauchy 匹配反模型。
