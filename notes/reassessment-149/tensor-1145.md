# 第 1145 轮　两个真实壁压与全部等值闭线共用的平方上界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [115 有向面积](../audit-20261212/round-115.md) · [901 直线](lines-901.md) · [1032 室的定向](moment-1032.md) · [1141 全部压力](transfer-1141.md)

## 一　固定 N、X 同时适用

设有一对不同的合法连通同测体。用 1141 的 \(Q_i,u_i,A_i,E_i,g_i\)，室作不交并，相同空间位置可在两份场各计一次。记分片函数 u。任取 \(\omega\in S^2\)，下式只是对夹层中的解作代数调制，不改变实验的入射 d。记
\[
 f=e^{-ik\omega\cdot x}u,\qquad
 \Lambda(z)=\sum_{\gamma\subset\{f=z\}}\operatorname{length}(\gamma)
\]
（几乎每个非零值处的全部闭曲线分支）。令 p 为室侧指向室内的法导数，即在 \(A_i\) 为 \(g_i\)，在 \(E_i\) 为 \(-g_{3-i}\)。设 \(\mu\) 是将 \(|p|\,dS\) 按方向 \(e^{-ik\omega\cdot x}p/|p|\) 推到单位圆的测度，零压略去。两件的全部真实压力各出现一次。对两个单位向量记 \(\vartheta(v,w)=\arccos(v\cdot w)\in[0,\pi]\)，定义
\[
 \mathcal A(\mu)=\frac1{4\pi}\iint
       (\pi-\vartheta)\sin\vartheta\,d\mu(v)d\mu(w).
\]
有如下纸笔命题
\[
 \boxed{\displaystyle
 \mathcal A(\mu)+\int_{\mathbb C}\Lambda(z)^2\,dz
 \ \le\ \frac{k^2}{\pi}
 \left(\sum_i\int_{Q_i}|\partial_\omega u_i-ik u_i|\,dx\right)^2 .}     \tag{1}
\]
当 \(\omega\ne\pm d\) 为严格不等式，且除至多一个 \(\omega\) 外第一项为正。下文还给出更精细的方向上界。没有对闭线条数、射影是否自交或压力相位分布作额外假设。取一个场的一个有界全零迹室，可取任何已确认光滑壁侧的压力子集，同样有 (1)。

与 [115](../audit-20261212/round-115.md) 相比，(1) 控制总长的二次矩，含不同闭线之间的乘积，还有全部壁面在同一值零点相互作用的独立项。

## 二　推前张量与散度

把复数视作实二维列，\(J(a,b)=(-b,a)\)。定义平面上的正半定矩阵测度 S 和向量测度 m
\[
      S=f_*(Df\,Df^{\mathsf T}\,dx),\qquad m=f_*(\partial_\omega f\,dx).
\]
它们均紧支。用 \(\Delta f=-2kJ\partial_\omega f\) 测 \(V(f)-V(0)\)，任意光滑紧支平面向量场 V。此差在每个室为 \(H^1_0\)，且零延拓后 \(\int\partial_\omega f=0\)，所以
\[
         \int DV:dS=2k\int V\cdot J\,dm,\qquad
         \operatorname{Div}S=-2kJm.                                  \tag{2}
\]
若 W 为 115 的有向投影面积之和（不缩放物理坐标），该稿 (6) 给 \(\nabla W=Jm\)，故 \(S+2k W I\) 无散。不能将此修正张量默认成正半定。

用 [D. Serre, *Compensated integrability*, Theorem 2.2](https://arxiv.org/pdf/1803.02641#page=6)。实际调用的只是二维光滑紧支正半定张量 T 的
\[
        \int\det T\le\frac1{4\pi}\|\operatorname{Div}T\|_{\mathcal M}^2.
\]
取包含支集的较大球，边界项为零，常数来自 \(1/(2|S^1|)\)。令 \(\eta\ge0\) 为平面光滑径向紧支单位积分核，\(S_\epsilon=\eta_\epsilon*S\)，则
\[
    \int\det S_\epsilon\le k^2\|m\|_{\mathcal M}^2/\pi
      \le k^2\left(\int|\partial_\omega f|\right)^2/\pi .             \tag{3}
\]
以下分开取体密度和集中质量，不能先把卷积删掉。原论文的补偿可积性给上界，本问题的壁压公式、曲线解释和严格性另证。

## 三　真实压力给出的集中质量下界

任取有限个远离接缝的互不重叠紧壁片，在每片上只留法导模有正下界的部分。内法坐标 \((y,h)\) 下 \(f(y,h)=h|p(y)|v(y)+O(h^2)\)，\(Df Df^{\mathsf T}\) 在壁上为 \(|p|^2 vv^{\mathsf T}\)。取 \(h=\epsilon t/|p|\)，先取 \(0<t<M\)，限制这一侧管中的 S。对每个平面点 x，缩放卷积 \(\epsilon S_\epsilon(\epsilon x)\) 的这部分趋于
\[
         \int vv^{\mathsf T}\int_0^M\eta(x-tv)\,dt\,d\mu_{\rm part}(v).
\]
这是有界区间上的普通换元和控制收敛。其余部分是正半定的，行列式按此序单调。固定小半径 \(\lambda>0\)，先用 Fatou 在 \(|x|<\lambda/\epsilon\) 积分，再令 M 增大，穷尽壁片（对零压无要求）。得到
\[
 \liminf_{\epsilon\downarrow0}\int_{|z|<\lambda}\det S_\epsilon(z)\,dz
 \ \ge\int_{\mathbb R^2}
   \det\left[\int vv^{\mathsf T}\int_0^\infty\eta(x-tv)\,dt\,d\mu(v)\right]dx .
\]
右边展开两列，角对贡献
\[
 \frac{\sin^2\vartheta}{2}
       \int_{s,t>0}(\eta*\eta)(tv-sw)\,ds\,dt .
\]
平行或反平行时先取有限 M，贡献恒零。否则线性变换的像是张角 \(\pi-\vartheta\) 的扇区，Jacobian 为 \(\sin\vartheta\)。径向核归一化后恰为 \((\pi-\vartheta)\sin\vartheta/(4\pi)\)。这就给出 \(\mathcal A(\mu)\)。没有断言所有零值质量都来自这些壁。内部复零面也可分侧加入。

若两种不同调制方向都使此项为零，则各自的压力方向几乎处处支撑在一条实直线上。在任一非零压开片上相除，由连续性知两方向之差与位置的点积恒定于每个连通片。非零压点稠密（边界 Cauchy 唯一性），所以每张真实壁的切平面处处垂直于同一固定非零矢量。这与紧闭光滑曲面矛盾。此步用到了全壁覆盖。

## 四　体密度和真实场的秩

对任一非零正则值附近，纤维紧、光滑、局部可平滑延拓。由余面积公式
\[
   S(z)=\int_{f=z} M(x)\,d\ell,\qquad
   M=\frac{Df Df^{\mathsf T}}{\sqrt{\det(Df Df^{\mathsf T})}} .
\]
\(M\) 正定且行列式为 1。故 \(\sqrt{\det S(z)}\ge\Lambda(z)\)。直接用 \(\operatorname{tr}(S(z)^{-1}M)\ge 2/\sqrt{\det S(z)}\) 积分即可，空纤维另计。取等须 M 在同一纤维上恒定。由 Sard、Fatou 在 \(|z|>\lambda\) 上取下极限，合并第三节再令 \(\lambda\downarrow0\) 即得 (1)。

还须确认存在非空正则值盘。对每个真实外场和每个 \(\omega\)，调制场在其外域几乎处处实秩为二。只须在远处找到一点满秩，因所有二阶子式是实解析函数。令 \(v=x/r,\ t=v-d,\ b=d-\omega\)，用 \(a(v)\) 表示该件非零解析远幅，局部写 \(a=Ae^{i\alpha}\)。远处
\[
  f=e^{ik b\cdot x}\left[1+A(v)e^{i\Phi}/r+O(r^{-2})\right],
       \qquad \Phi=kr(1-v\cdot d)+\alpha(v).
\]
这里 f 暂延至全物理外域。余项在方括号中可把 \(e^{i\Phi}\) 提出，余系数关于 \(1/r,v\) 光滑有界，来自球外表示核的展开。若 \(b\ne0\)，选择 \(A>0,\ t\times b\ne0\) 及沿固定射线 \(\sin\Phi=1\) 的远点。则 \(R=|f|,\ \theta=\arg f\) 满足
\[
     \nabla R=-k A\sin\Phi\,t/r+O(r^{-2}),\qquad
     \nabla\theta=k b+O(r^{-1}),
\]
故满秩。若 \(b=0\)，改用 \(s=r(1-v\cdot d)\) 和 v 作坐标。在离开 d 的紧角片
\[
     f=1+e^{iks}(1-v\cdot d)a(v)/s+O(s^{-2}).
\]
实函数 \((1-v\cdot d)|a(v)|\) 在某个正值点有非零角导数，因其在 d 为零，且不恒零。沿该角方向与 s 求两列，实 Jacobian 的 \(s^{-2}\) 首项模为 k 乘该实函数与其角导数绝对值，非零。于是两种情形都成立。特别，S 和 m 在值平面绝对连续，由满秩点处的局部坐标换元。集中质量发生在卷积后的行列式中，与 S 本身的绝对连续相容。

## 五　几乎每条非平行探针的纤维均有严格损失

固定 \(\omega\ne\pm d\)。对满秩非零点令
\[
      C=\frac{\nabla R\cdot\nabla\theta}{|\nabla R|\,|\nabla\theta|}.
\]
若 M 沿纤维恒定，则 C 也恒定，因把值平面坐标换成 \((R,\theta)\) 的微分沿纤维固定。事实上 C 的纤维导数在几乎每个空间点都非零。导数为零的条件可写成实解析等式。取 \(X=\Re(\bar f\nabla f),Y=\Im(\bar f\nabla f),\ L=(X\times Y)\cdot\nabla\)，即
\[
 2 |X|^2|Y|^2 L(X\cdot Y)-(X\cdot Y)L(|X|^2|Y|^2)=0 .
\]
只须在物理外域找出不满足此式的一点。

在上节远区取 \(\sin\Phi>1/2\)，令 \(h_0=t\times b/|t\times b|\)，取同向单位纤维切向 \(h=h_0+O(r^{-1})\)。则
\[
 C=-\frac{t\cdot b}{|t||b|}+O(r^{-1}),\qquad
 r\,h\cdot\nabla C=
      \frac{(h_0\cdot v)((v+d)\cdot b)}{2|t||b|}+O(r^{-1}).
\]
确实余项写作 \(r^{-1}\) 乘 \(1/r,v,\Phi\) 的光滑有界函数，沿 h 求导时 \(h\cdot\nabla\Phi=O(1/r)\)，故导数为 \(O(r^{-2})\)。主项只需对 \(v\) 沿 \(h_0-v(v\cdot h_0)\) 求导，用 \(t\cdot v=|t|^2/2\)。由于 b 与 d 不平行，可同时选 \(A>0\) 及分子两个因子非零的 v，沿射线取任意远的上述相位。因此解析等式非恒真，其零集体积为零。余面积公式说明几乎每条非空正则纤维上，C 的切导数在弧长几乎处处非零。由第四节，几乎每个有非空原像的值都满足
\[
                    \det S(z)>\Lambda(z)^2.
\]
满秩开集的像含盘，故积分也严格。轴向情形不能照抄此步，轴对称物体沿轴照射时，正则旋转圆周上的 M 确能恒定。

## 六　保留方向的加强及独立的二维证明

记 \(\nu\) 为向量测度 \(F=2kJm\) 的全变差按其极方向推到单位圆所得的正测度。它有零一阶矩，因为 \(F(\mathbb R^2)=0\)。可以把 (1) 改为
\[
   \boxed{\displaystyle \mathcal A(\mu)+\int\det S(z)\,dz
                 \le \mathcal A(\nu)
                 \le \|F\|_{\mathcal M}^2/(4\pi).}                    \tag{4}
\]
给出自足的二维论证。思路与 Serre 文中的正张量和 Minkowski 问题有关，此处直接把各源的射线延伸到无穷。

写 \(w(y)=dF/d|F|(y)\)，在值平面加上局部有限的正半定测度
\[
 T=S+\int ww^{\mathsf T}\,\mathcal H^1|_{\{y+tw:t>0\}}\,d|F|(y).
\]
沿每条射线积分，端点散度为 \(w\delta_y\)，由 (2) 正好抵消。\(T_\epsilon=\eta_\epsilon*T\) 光滑、正半定、无散。于是
\(J^{\mathsf T}T_\epsilon J=D^2 H\) 对某个全平面光滑凸函数 H 成立。两行无旋，先各积分一次，再用对称性积分一次。取 \(H(0)=0\)。

说明梯度像的面积上界。每个 \(B_R\) 上 \(\int\operatorname{tr}T_\epsilon\le C_\epsilon+2R\|F\|\)，因为一条射线在球中长度至多 \(2R\)，平移卷积后仍然如此。令 \(H_R(x)=H(Rx)/R\)。从 H 扣除原点切平面后非负，其半径 r 圆周平均的导数为 \((2\pi r)^{-1}\int_{B_r}\Delta H\)，故平均 \(O(1+r)\)。次调和平均不等式给 H 至多线性增长。由凸性，\(H_R\) 在紧集局部一致趋于有限凸齐次函数 \(H_\infty\)（逐射线单调，紧集上一致 Lipschitz）。按分布缩放 Hessian，每条原来起自有界处的射线变为原点射线，紧支 S 的贡献趋零。具体在紧支测试 \(\phi\) 上是 \(\frac1R\int\phi(z/R)J^{\mathsf T}T_\epsilon(z)J\,dz\)，射线参数换为 \(t/R\) 后由控制收敛得到
\[
 D^2H_\infty=
     \int (J^{\mathsf T}w)(J^{\mathsf T}w)^{\mathsf T}
           \mathcal H^1|_{\mathbb R_+ w}\,d\nu(w).
\]
所以 \(h=H_\infty|_{S^1}\) 满足 \(h''+h=\nu\)（极坐标取迹）。设
\(K=\{p:p\cdot w\le h(w)\text{ 对所有 }w\}\)。这是紧凸集，h 为其支撑函数，由有限凸齐次函数在非零点的支撑平面即知。由凸性在有限点的切平面不超过 H，沿任意射线趋于无穷可知 \(\nabla H\) 的像包含在 K 中。

该凸集面积是 \(\frac12\int h\,d\nu\)。光滑严格凸时参数化边界 \(h w+h'Jw\) 直接积分，通常情形用角卷积加小正常数再取极限。支撑函数一致收敛给凸体 Hausdorff 收敛和面积收敛，包括降维情形（夹在外平行集及内缩集之间）。圆上偶核
\(G(\theta)=(\pi-|\theta|)\sin|\theta|/(2\pi)\)，\(-\pi\le\theta\le\pi\)，满足 \(G''+G=\delta_0-\cos\theta/\pi\)。故 h 与 \(G*\nu\) 只差一次谐波，积分面积恰为 \(\mathcal A(\nu)\)。上界 \(\nu(S^1)^2/(4\pi)\) 由 \(\tfrac12\int(h^2-h'^2)\) 对去均值部分用 Wirtinger 不等式即得，或先作上述光滑化。

在 \(\det D^2H>0\) 处梯度一对一，因为两点梯度相同会使其连线段上 H 仿射。故面积公式及行列式单调性给
\[
 \int \det S_\epsilon\le \int \det T_\epsilon
          =\int\det D^2H\le |K|=\mathcal A(\nu).
\]
沿第三、四节取下极限得 (4)。这里没有将弱收敛下的行列式直接替换成极限张量的行列式。

## 七　可平移的方向包含与相位余量

对本篇完整的 \(\mu\)，有 \(\int v\,d\mu=0\)，由 1141 的带符号室源测试 \(e^{-ik\omega\cdot x}\) 直接得出。因此 \(\mu,\nu\) 都有上节的平面凸体解释。精确地，对任一零重心正圆测度 \(\xi\)，\(h_\xi=G*\xi\) 满足 \(h_\xi''+h_\xi=\xi\)，其一次齐次延拓凸（角平滑后切向 Hessian 非负，过原点的直线用平行线趋近），故是凸集 \(K_\xi\) 的支撑函数。换一次谐波正是平移。

在 \(f\ne0\) 上写 \(R=|f|,\ \theta=\arg f\)，设
\(\tau=\theta_*(R|\nabla\theta|^2dx)\)。则 \(\tau\) 有有界密度，而且有同一个平移向量 c 使
\[
 h_\mu(w)+c\cdot w+\frac{d\tau}{d\theta}(w)\le h_\nu(w)
                  \quad\text{几乎处处}.                              \tag{5}
\]
因支撑函数连续，特别有 \(c+K_\mu\subset K_\nu\)。这一项没有把 \(\partial_\omega f\) 在同一值的不同原像上先取绝对值。

证明如下。取任意光滑支撑函数 h，\(H(z)=|z|h(z/|z|)\)，\(\lambda=h''+h\ge0\)。以 \(V=\nabla(H*\eta_\epsilon)\) 代入 (2)，在大球外截断。所有梯度都在支撑凸集内，故右边至多 \(\int h\,d\nu\)。左边处处非负，在 \(f\ne0\) 上的极限积分为 \(\int\lambda\,d\tau\)。在第三节的壁管中另取厚度 \(\epsilon M/|p|\)，缩放后贡献为
\[
 \int\!\int_0^M v^{\mathsf T}D^2(H*\eta)(tv)v\,dt\,d\mu(v).
\]
先在 \(|f|\) 有正下界的区域取上述体项，再令下界趋零，勿重复计数。令 M 增大，射线导数趋于 \(h(v)\)，原点梯度配平衡测度后消失。故
\[
             \int h\,d\mu+\int\lambda\,d\tau\le\int h\,d\nu .
\]
取常数测试得 \(\tau\) 有限。任意光滑非负且一阶矩为零的 \(\lambda\) 均可取 \(h=G*\lambda\)，移项即
\[
     \int\lambda\,d[(h_\nu-h_\mu)d\theta-\tau]\ge0.
\]
将任意非负测试与其对径平移相加，先得 \(\tau\) 有界密度。最后令 \(D=h_\nu-h_\mu-d\tau/d\theta\)。对单位盘内的向量 x，取所有光滑概率密度 \(\lambda\) 满足重心 x 时 \(\int D\lambda\,d\theta\) 的下确界。该函数有限凸（角向 Poisson 核给可行密度），在零点非负。取零点次梯度 c 得 \(\int (D-c\cdot w)\lambda(w)\,d\theta\ge0\) 对所有光滑概率密度成立，证得 (5)。

## 八　条件的物理边界

在主入射 \(\omega=d\)，(1) 右侧的方向导数完全消去入射束，变成室中真实散射场的 \((\partial_d-ik)u^s\)。同时将 \(\mu\) 按 A、E 分开，两部分向量积分由 [1141](transfer-1141.md) 恰为 \(-4\pi a(d),+4\pi a(d)\)，均非零。因此两组方向不能分别任意转动。\(K_\mu\) 的投影宽度在方向 w 为 \(\frac12\int |Jw\cdot v|\,d\mu(v)\)（对 \(h_\mu''+h_\mu\) 在半圆分部积分），至少为 \(4\pi|Jw\cdot a(d)|\)。这把方向包含接到了真实共同远幅。一般 \(\omega\) 同理，但右端不再消去入射。

第 1006 轮的共同分离件不在这些室的两侧，故不能把该件的压力加到 \(\mu\)，也不能自动将以上分部向量替换成完整远幅。这正是与该反模型的区别。另一方面，补偿上界仍由室内真实导数决定，强俘获时没有从外部数据得到冲突所需的反向上界。不能用室有界偷换为整个障碍物族统一有界，也不能从支撑函数包含单独推出唯一性。

独立复算覆盖了散度符号、Serre 常数、射线核和第五节远区切导数。第六节的无穷射线补偿和第七节的平移结论已分别作只读交叉复算，第八节的法向和宽度系数也已复核。这是项目内的纸笔审计，尚无外部审定。没有把数值图、形式化有限代数或文献类比作为这些命题的证明。
