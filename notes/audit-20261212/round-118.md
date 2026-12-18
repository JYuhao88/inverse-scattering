# 第 118 轮　横向投影面积与单束有向过冲

[半圈投影](round-109-half.md) · [临界权](round-110-model.md) · [真实出射尾部](round-110-uniform.md) · [带余量的截断](round-111.md) · [包围球](round-112-tilt.md)

## 1　只从参考体得到的必要条件

仍取原题的一次物理实验，缩放到 \(k=1\)，参考体 \(I\subset B_L,\ L\ge1\)，
\(P=e^{id\cdot x},\ U=P+s\) 为其总场。取外域中任意有界非空开集
\(\Omega\)，总场在其全部边界连续为零。记
\[
 Q=(4\pi)^{-1}\int_{\partial I}|\partial_\nu U|,\quad
 \Gamma=\{x\in\partial I:\ B_\epsilon(x)\setminus\bar I\subset\Omega
                 \text{ 对某 }\epsilon>0\},\quad
 \eta=(4\pi Q)^{-1}\int_\Gamma|\partial_\nu U| .
\]
设 \(\eta>0,\ D=L+\log(1/\eta)\)。存在绝对常数 \(c>0\)，使集合
\[
 E_*=\{x\in\Omega:\ -1-\Re(\bar P s)> c\eta D^{-19/2},\
                 -1-\Re(\bar P s)\ge cD^{-5/2}|\Im(\bar P s)|\}
\]
同时满足
\[
 \boxed{\quad |E_*|\ge cD^{-12/7},\qquad
                 \sup_{x_0}|B_1(x_0)\cap E_*|\ge cD^{-5}.\quad}       \tag{1}
\]
第 7 节另证幅度阈值提高至 \(c\eta D^{-8}\)、角度阈值提高至 \(cD^{-2}\) 时，球内仍有 \(cD^{-4}\) 的体积。先回到 (1) 中的集合，还有
\[
 \int_{E_*}\big[\partial_d\Im(\bar P s)\big]_+
                       \ge c\,\|U\|_{2,\Omega}/D .                   \tag{2}
\]

若 \(I\Subset O\) 同测，取整个夹层，\(\eta=1\)。在外突情形可取无界公共外域所遮蔽的参考外域开集，只用其边界零迹。恢复原坐标时体积乘 \(k^3\)，球半径为 \(1/k\)，(2) 左侧乘 \(k^2\)、右侧的二范数乘 \(k^{3/2}\)。常数未数值化。
对比[第 112 轮 §6](round-112-tilt.md)，依次把幅度、角度、全室体积、单位球体积四项中 \(D\) 的负幂指数从
\(11,3,18/7,6\) 改为 \(19/2,5/2,12/7,5\)，并强制**同一集合上的纵向正变差**。在 (1) 的单位球体积估计中还可以要求 \(\partial_d\Im(\bar P s)>0\)。全室界的临界权还要用到原集合上的相位质量，以下只对原集合给出强指数。

## 2　夹层内的两个投影

先只用有界开室的非零复零迹本征场，补零，另允许任意常相位 \(\beta\)，记
\[
 H=\|U\|_2,\quad u=U/H,\quad a+ib=e^{-i\beta}\bar P u,\qquad
 V=|\Omega|,\quad F=\|u\|_1,\quad x=y+zd,\ y\perp d .
\]
[第 111 轮 §2](round-111.md) 给出
\[
 \Delta a=2 b_z,\quad \Delta b=-2 a_z,\quad
 \|\nabla a\|_2=\|\nabla b\|_2=1,\quad \|a\|_2\ge1/2,\quad
 \|a_z\|_1\le C F,\qquad c_0\le F\le\sqrt V .
\]

选 \(1\le R\le C_0 F\) 使某个横向可测集 \(S_0\) 满足
\[
 |S_0|\le R^2,\qquad
 \int_{y\notin S_0}\int_{\mathbb R}|u(y+zd)|\,dz\,dy\le R .           \tag{3}
\]
\(C_0\ge\max(1,c_0^{-1})\) 是固定的绝对常数。总可以取 \(R=\max(1,F)\) 和空集。若投影面积为 \(P_0\)，可取 \(R=\max(1,\min(F,\sqrt{P_0}))\)。重要的是在远区有微小尾巴时仍可用 (3)。

令 \(\alpha>0\) 为小绝对常数，
\[
 t=\alpha/(RF),\quad h=\alpha/(R^2 F V),\quad \tau=th,\quad
 S=\{a+t|b|<0\},\quad E=\{a<-\tau,\ a\le-t|b|\},\quad
 J=\int_E(b_z)_+ .
\]
考虑 \(w_\pm=(a+t|b|)_\pm,\ A_\pm(y)=\int w_\pm\,dz\)。
两者均有
\[
           \|\Delta_y A_\pm\|_{\rm TV}
                    \le C(J+\sqrt{hFV}+tF).                         \tag{4}
\]
对正部用[第 111 轮 §3](round-111.md)，在每条线上保留
\(-\int_{\Omega\setminus S} b_z=\int_S b_z\) 的符号。非零分支上的并列集为零测集，零场分支直接删去。
由 \(S\subset E\cup\{|b|\le h\}\) 与该稿 (5)，
\(\int_S (b_z)_+\le J+C\sqrt{hFV}\)。上控分布的正部即够，因投影紧支，拉普拉斯总质量零。

负部要处理 \(-t|b|\) 引起的凹性。令 \(\phi_\epsilon(v)=\sqrt{v^2+\epsilon^2}\)，
\(r=-a-t\phi_\epsilon(b)\)。以 \(\phi_\epsilon'(b)\) 测第二个方程得
\[
 \int_\Omega\phi_\epsilon''(b)|\nabla b|^2
               =2\int_\Omega \phi_\epsilon'(b)a_z\le CF .
\]
由于 \(r\) 在零迹处为 \(-t\epsilon\)，补零的 \(r_+\) 可以直接作凸截断。具体地取光滑凸函数 \(\zeta_j\) 在负半轴为零、导数在 \([0,1]\) 内并逐点趋向正半轴示性函数。对非负紧支测试 \(\psi\)，用 \(\psi\zeta_j'(r)\) 及其与 \(\phi_\epsilon'(b)\) 的积作两方程的测试，皆在 \(H^1_0\) 中。舍去 \(-\zeta_j''(r)|\nabla r|^2\) 后取极限得
\[
 -\Delta r_+\le
       2\,1_S(b_z)_++2t|a_z|+t\phi_\epsilon''(b)|\nabla b|^2 .
\]
在紧支范围投影，右端质量满足 (4) 中的界，左端总量为零。用总变差的下半连续性取极限即得所需。这样同时控制正负投影，不要求 \(E\) 体积已经很小。

## 3　投影面积代替体积

由 \(t\le1/8\)，至少一个 \(w_\pm\) 满足 \(\|w_\pm\|_2\ge1/4\)，其纵向导数二范数至多 2。[半圈投影 §4](round-109-half.md) 的纵向低频不等式给相应的 \(A=A_\pm\) 以 \(q=\|A\|_2\ge c_1\)。由 (3) 和 Cauchy，
\[
  \|A\|_1\le R q+2R\le C R q .
\]
于是用[同稿 §3](round-109-half.md) 的二维 Fourier 分割，
\[
 q^2\le (2\pi)^{-1}\|A\|_1\|\Delta_y A\|_{\rm TV}
        \le C R q(J+\sqrt\alpha/R+\alpha/R).
\]

固定足够小的 \(\alpha\)，吸收后得到
\[
 J\ge c/R,\qquad
 \sup_{x_0}|B_1(x_0)\cap E\cap\{b_z>0\}|\ge c/(R F)^2 .                \tag{5}
\]
后式来自[第 111 轮 (3)](round-111.md) 的单位格局部估计。把 \(R\) 放大固定倍数即可使尾项不超过 \(Rq\)。[Lean](../../InverseScattering/ProjectedArea.lean) 的 massBound 和 variationFloor 核验任意测度空间上的内外分割、二次矩估计与 Fourier 不等式输入后的变差下界。未核验正负截断、Fourier 不等式本身或出射估计。

## 4　临界权仍可用

记 \(m=|E|\)，\(B=\int_{a<0}|\nabla b|^2\le1\)，则由 (5)
\[
                 m B\ge cR^{-2}.                                    \tag{6}
\]
若 \(m\) 超过固定小数则已得 \(m\ge cR^{-12/7}\)。其余情形令 \(e=m^{1/3}\)，
\(R\le C_0 F,\ F^2\le V\) 给出
\[
  t+\tau F\le C R^{-2}\le Ce^3,\qquad
  h^2V\le C R^{-8}\le Ce^{12},\qquad
  \tau^2 V=t^2 h^2 V\le Ce^{18}.
\]
这恰够沿用[第 111 轮 §6，式 (9)–(11) 和末段](round-111.md)。为明确指出对阈值的依赖，记
\(A_0=\int_{a<0}|\nabla a|^2,\ W=\int_{a<0}|u|^2,\ W_*=\int_E|u|^2\)，\(T\) 为原场 \(u\) 的相位能量。
以 \((a_--t|b|-\tau)_+\) 控制负部测试的主项给出
\(A_0\le C(e^2B+e^3)\)。[临界权 §3](round-110-model.md) 给
\[
 Y=\delta+(T+W)/\delta^2,\quad B\le CY,\quad W_*\le Ce^2Y.
\]
角端点宽 \(2t\) 的质量与 \(|u|\le 2h\) 的质量共至多
\(C(t+T+h^2 V)\)，故 \(W\le W_*+C(T+e^3)\)。
相对角在 \((\pi/2+e,\pi/2+2e)\) 但不在 \(E\) 时，
\(|u|\le2\tau/e\)，损失质量至多 \(4\tau^2V/e^2\)。由同稿所用的相对角流量恒等式和 Cauchy 得
\(eT\le C(e^2Y+e^3)\)。取 \(\delta=K\sqrt e\) 先选大 \(K\) 再限 \(m\) 小，得 \(Y\le C\sqrt e\)。故 \(B\le C m^{1/6}\)，代入 (6) 得
\[
                     |E|\ge c R^{-12/7}.                             \tag{7}
\]
单独要求 \(b_z>0\) 时，(6) 中 \(m\) 可以换成相应的正变差支撑体积，直接得到 \(cR^{-2}\)。尚不能把 \(W_*\) 的估计也作此替换。

## 5　出射输入与可证伪条件

由[第 112 轮 §1、6](round-112-tilt.md) 和[第 110 轮 §4、6](round-110-uniform.md)，
\[
 N=L+\log(2+Q),\quad\Omega\subset B_{118N},\quad
 V/Q\le C L^2,\quad H\ge c\eta Q L^{-3/2},\quad F\le C D^{3/2}.
\]

若 \(\log(2+Q)\le C_1D\)，横向圆盘半径 \(C_2D\) 盖住投影。否则在 \(|x|>C_2D\) 的归一化场一次积分由第 110 轮 §6 第二支给出
\[
 C L^{3/2}\eta^{-1}
 \big(N^7/Q+(C_2D+1)e^{-c C_2D}\big)\le 1
\]
（先选 \(C_1\) 再选 \(C_2\) 充分大）。所以总可取
\(R=\max(1,\min(F,\sqrt\pi C_2 D))\)，用空集或上述圆盘满足 (3)。
这一步同时处理任意大的未知法导和未设正下界的壁间距。因
\[
          H\tau=\alpha^2 H/(R^3 F^2 V)
                   \ge c\eta L^{-7/2}D^{-6},\qquad
          t\ge cD^{-5/2},
\]
取 \(\beta=0\)，(5)、(7) 蕴含 (1)、(2)，且单位球体积还可只看正变差部分。对任意 \(\beta\)，在 \(E\) 同一批点上相位可再偏转 \(t/4\)，投影实部仍严格小于 \(-\tau/2\)。这些转角在接收后的复场上操作，未引入其他入射。

例如严格外包若存在，整个参考外域满足 (1) 两个不等式及 (2) 的左侧下界 \(cQ L^{-5/2}\)，只需把集合定义中的室改为参考外域。可用原场排除不满足这些条件的参考体。尚未证明每个参考体都会违反其中一项。

## 6　与室中峰值比较

还有一个不同的下界。令 \(M=\|u\|_\infty,\ \Lambda=\log(2+F)\)。在第 2 节条件下对连续零迹场有
\[
              J\ \ge\ c M/\Lambda^2.                                 \tag{8}
\]
该式对质量集中而峰值高的室比 (5) 更强。以下只用室内估计。记 \(A=A_++A_-\)，则 \(A\ge0,\ \|A\|_1\le 2F\)。在分布意义下 \(|\Delta_y A|\) 的总量由 (4)、(5) 控制为 \(CJ\)。不需要逐点上控它的奇异部分。对所有圆盘均有
\[
       \int_{B_s(y_0)} A\,dy\le C s^2 \Lambda J
                         \qquad(s\ge\delta),                          \tag{9}
\]
其中 \(\delta>0\) 是稍后固定的小绝对数，\(C\) 暂可依赖 \(\delta\)。

确实，令 \(P_l\) 为二维热核卷积，时间参数 \(l>0\)。
将 \(A=P_{T} A-\int_0^{T}P_l\Delta_y A\,dl\) 对圆盘积分。第一项至多 \(C s^2 F/T\)，第二项的绝对值至多
\(CJ\int_0^T\min(1,Cs^2/l)\,dl\)。
取 \(T=(2+F)^2\)，用 \(1/F\le C J\)，得到 (9)。热核分解可先从正时间起算，再用 \(L^1\) 连续性取极限。因为
\[
 \int_\mathbb R|a(y+zd)|\,dz\le A(y)+t\int_\mathbb R|b(y+zd)|\,dz,
 \qquad tF\le C J ,
\]
(9) 同样适用于 \(|a|\) 的投影。

令 \(v=2\partial_d((4\pi|\cdot|)^{-1}*a)\)，在全空间用补零的 \(a\)。核局部可积，故 \(v\) 连续。在室内 \(b-v\) 调和，\(b\) 为零迹，由最大值原理
\[
 \|b\|_\infty\le 2\|v\|_\infty
      \le C\sup_x\int \frac{|a(\xi)|}{|x-\xi|^2}\,d\xi
      \le C\delta M+C_\delta\Lambda^2 J .
\]
最后把距离分为小于 \(\delta\)、从 \(\delta\) 到 \(2+F\) 的二倍环带、大于 \(2+F\)。中间每层用 (9) 至多 \(C_\delta\Lambda J\)，最远层至多 \(F/(2+F)^2\)。最后用[第 111 轮 §2](round-111.md) 的局部次均值式
\(M\le C\sup_x\int_{B_1(x)}(|a|+|b|)\)，对 \(|a|\) 用 (9)，取 \(\delta\) 小以吸收 \(C\delta M\)，得 (8)。

**有外切球时的增强。** 若每个室边界点有一个不进入该室、半径 \(\rho\le1\) 的切球，则
\[
 |E\cap\{b_z>0\}|\ \ge\ c\rho/\log^2(2+F).
\]
确实，设 \(r\) 是到球心距离。在 \(\rho<r<2\rho\) 中取
\(v_0=M[4(1-\rho/r)-(r^2-\rho^2)/6]\)，有
\(-\Delta v_0=M\)，内边界为零，外边界至少 \(M\)，中间非负。与 \(u\) 的任意实投影比较，在离边界 \(h<\rho/2\) 处由最近点的外切球得
\(|u|\le CMh/\rho\)。
取半径 \(\min(h,\rho)/4\) 内球用 Poisson 方程的梯度估计
\(\|\nabla u\|_\infty\le CM/\rho\)，从而 \(|b_z|\le CM/\rho\)，结合 (8) 即得。

严格嵌套时这里只需内体内切球、外体外切球，不要求外壁和内壁之间能放进这样的球。两壁都光滑紧致时各自有某个球半径，但在未知比较体中不设统一下界。故此增强不能替代第 1 节无几何假设的结论。特别地，固定 \(I\) 有波长尺度内切球，所有**凸**外包体都可用同一 \(\rho\)。在无几何条件时仍可直接将 (8) 乘 \(H\) 检验室内峰值和出射正变差的比值。

## 7　用局部电流再提高球内体积

同一物理假设下，在 \(E_*\) 的两个阈值中把 \(19/2,5/2\) **同时改成 \(8,2\)** 得到较小的集合 \(E_{\rm loc}\)，仍有
\[
             \boxed{\ \sup_{x_0}|B_1(x_0)\cap E_{\rm loc}|
                                         \ge c D^{-4}.\ }           \tag{10}
\]
这里不另加 \(b_z>0\)。第 1 节另给限定正变差支撑的球内界以及使用临界权的全室体积。要点是若每颗球内负集都很少，原场的相位能量必低。这时仅靠虚部在长轴线上累积质量，无法使 \(F\) 比 \(\|a\|_1\) 大很多。

### 7.1　实部的一次积分

令 \(p=\Im(\nabla u/u)\)，零点按零计，\(T=\int|u|^2|p|^2\)。在第 5 节的物理条件下，
\[
        F\le C(1+\|a\|_1+D^{3/2}\sqrt T).                            \tag{11}
\]
实际只用半径 \(CD\) 的三维球外 \(|u|\) 一次积分至多 1。取与此球相交的单位格 \(K\)，共 \(O(D^3)\) 个。记
\(f_K=\int_{9K}|u|,\ g_K=\int_{2K}|a|,\ T_K=\int_{2K}|u|^2|p|^2\)。
以 \(0\le\chi_K\le1\) 截断，在 \(K\) 上为一，支撑于 \(2K\)，导数一致有界。
等式 \(|u|^2 p_d=|u|^2+a b_z-b a_z\) 中 \(p_d=p\cdot d\)。
将最后一项分部，补零给
\[
 \int_K |u|^2
 \le\int\chi_K |u|^2p_d -2\int\chi_K a b_z-\int(\partial_d\chi_K)ab
 \le C(f_K\sqrt{T_K}+ f_K^{3/2}g_K^{1/2}).
\]
这里 \(\|u\|_{\infty,2K}+\|b_z\|_{2,2K}\le Cf_K\)，
\(\|a\|_{2,2K}\le C\sqrt{f_Kg_K}\)，用的是同一局部次均值式与 Caccioppoli，且 \(g_K\le f_K\)。开平方后对任意小的固定 \(\lambda>0\) 得
\[
 \int_K |u|\le\lambda f_K+C_\lambda(\sqrt{T_K}+g_K).
\]
有限重叠给 \(\sum f_K\le CF\)，
\(\sum\sqrt{T_K}\le C D^{3/2}\sqrt T\)，故求和吸收即得 (11)。

### 7.2　反设所有球都很小

重新取
\[
 t=\alpha D^{-2},\quad h=\alpha D^{-4} F/V,\quad
 \tau=t h,\quad
 E=\{a<-\tau,\ a\le-t|b|\},\quad \epsilon=\sup_x|E\cap B_1(x)|.
\]
此节 \(\alpha\le1/8\) 为另一个小常数。保留 \(J=\int_E(b_z)_+\)。若 \(\epsilon>D^{-4}\) 已得所需。其余情形置 \(e=D^{-4/3}\)，则
\[
 \epsilon\le e^3,\qquad t\le e^{3/2},\qquad
             \tau\sqrt V=\alpha^2 D^{-6} F/\sqrt V\le Ce^3.
\]
直接用[第 111 轮局部梯度稿 §2 式 (6)](round-111-local.md) 在使用临界权之前的结论
\(T\le Ce(B+e^2)\le Ce\)，其中 \(B=\int_{a<0}|\nabla b|^2\le1\)。
若 \(e\) 尚未足够小，直接用 \(T\le1\) 改变常数。因此
\(D^{3/2}\sqrt T\le C D^{5/6}\le CD\)。**本节无需临界权**，只需上述分弧估计。

令
\[
 \mathcal L=J+\sqrt{h F V}+tF.
\]
第 2 节 (4) 与两个投影的二范数至少一个不小于 \(c_1\)，均仍成立。
用第 5 节横向半径 \(C D\) 的圆盘作 Cauchy，盘外一次积分至多 2。于是对两种投影的 \(q=\|A_\pm\|_2\) 都有
\[
        q^2\le C(D q+1)\mathcal L,\qquad
           1\le C D\mathcal L,\qquad q\le C D\mathcal L .
\]
中式用较大的一支，末式在 \(q<1\) 时直接用中式。故
\(\|a\|_1\le\sum_\pm\|A_\pm\|_1+tF\le C D^2\mathcal L\)。
代回 (11) 得 \(F\le C D^2\mathcal L\)。所有常数均不随 \(\alpha\le1/8\) 变化。

于是
\[
 \sqrt{h F V}+tF=
      (\sqrt\alpha+\alpha)D^{-2}F
      \le C'\sqrt\alpha\,\mathcal L.
\]
固定充分小的 \(\alpha\) 后 \(\mathcal L\le2J\)，故
\[
            0<F\le CD^2J\le CD^2\sqrt\epsilon F
\]
（末步为单位格估计）。相消得 \(\epsilon\ge cD^{-4}\)。最后将[第 110 轮有向体积稿式 (5)](round-110-uniform.md) 的补零模正测度在全空间积分，拉普拉斯项总量为零，故 \(HF=\int_\Omega |U|\ge4\pi\eta Q\)。因此用第 5 节的 \(V/Q\le CL^2\) 得
\(H\tau=\alpha^2 D^{-6} H F/V\ge c\eta L^{-2}D^{-6}\)，取 \(\beta=0\) 即得 (10)。
这里的 \(J\ge c/D\) 是在小体积反设下得出，故不能直接把 (2) 中的 \(E_*\) 换成 \(E_{\rm loc}\)。
