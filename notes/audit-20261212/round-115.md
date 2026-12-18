# 第 115 轮　真实总场等值闭曲线的有向面积与半平面能量

[第 29 轮移心涡线](round-twenty-nine-defect.md) · [第 109 轮横向投影](round-109-half.md) · [第 111 轮凸截断](round-111.md) · [第 112 轮物理尺度](round-112-tilt.md)

## 1　结论

固定原题一次实验，参考体 \(I\)，入射 \(P=e^{ikd\cdot x}\)，总场 \(U=P+s\)。在 \(X_I\) 中取非空有界开室 \(\Omega\)，整个边界上 \(U=0\)。可取严格同测 \(I\Subset O\) 的全夹层，也可取[第 100 轮 §1](round-hundred.md)一般同测产生的突出室。仅在无界公共外域作 Rellich 延拓。

令 \(\Psi=\bar P U\)。考察 \(\Psi=z\) 的闭曲线 \(\gamma\)，按 \(\nabla\Re\Psi\times\nabla\Im\Psi\) 定向，定义沿 \(d\) 看去的有向投影面积
\[
     A_d(\gamma)=\frac12\oint_\gamma(d\times x)\cdot dx.
\]
投影允许自交，按绕数计。以下曲线均在室内，也是**完整参考体物理外域**中同一等值集的一整条连通分支。只需从参考场找闭曲线，无须预先给出比较壁。

**不论室的尺度和相位能量，必有一条曲线满足**
\[
                    -k^2 A_d(\gamma)>\pi .                       \tag{1}
\]
更精确地，可使 \(-k A_d(\gamma)>\operatorname{length}(\gamma)/2\)，故长度大于 \(2\pi/k\)。若只要求 \(-k^2 A_d(\gamma)\ge\pi/4\)，则实现它的正则复值 \(z\) 有二维 Lebesgue 测度至少
\[
                     c\frac{\|U\|_{2,\Omega}^4}{\|U\|_{1,\Omega}^2}.
                                                                    \tag{2}
\]
值 \(0,1\) 可全部丢掉。该结论也适用于把 \(\Psi\) 换为 \(U e^{-ik\omega\cdot x}\)，面积方向改为任意实单位 \(\omega\)，仍用同一个物理场。

**指定负半平面内的结论。** 设 \(I\) 放在半径 \(L/k\) 的球内，\(L\ge1\)。记接触到的参考壁绝对源份额为 \(\eta>0\)，如[第 110 轮](round-110-uniform.md)，严格嵌套全夹层取 \(\eta=1\)。写 \(D=L+\log(1/\eta)\)。在每个指定的方向 \(\beta\)，满足下式的正则复值集有面积至少 \(c\eta^2 D^{-22}\)
\[
   \Re(e^{-i\beta}z)<-c\eta D^{-11},\qquad
       \exists\gamma\subset\{\Psi=z\},\quad -k^2 A_d(\gamma)\ge cD^{-12}.
                                                                    \tag{3}
\]
同一批值中还可要求 \(-k A_d(\gamma)\ge cD^{-6}\operatorname{length}(\gamma)\)。取 \(\beta=0\) 时，整条曲线都在 \(\Re(\bar P s)<-1-c\eta D^{-11}\) 内。处处 \(c,C\) 是可变绝对常数。

第 29 轮在一个依赖相位能量的小盘上控制的是由真实电流的向量势修正后的总环流。本轮单独控制一条闭曲线本身的欧氏有向面积，(1)–(2) 无小相位损失，(3) 使用固定实验的源量和包围球。均未声称这些闭曲线本身足以产生同测异体。

## 2　等值曲线与值平面上的面积密度

坐标乘 \(k\)，下文 \(k=1\)。写 \(H=\|U\|_{2,\Omega}\)，\(u=U/H,\ F=\|u\|_1,\ V=|\Omega|\)，
\(f=a+ib=e^{-i\beta-i d\cdot x}u\)，均在室外补零。补零后 \(u,f\) 连续紧支、Lipschitz，属于 \(H_0^1(\Omega)\) 的零延拓，见[第 29 轮 §2](round-twenty-nine-defect.md)。同样可将 \(d\) 全部替换为另一实单位探针方向。以下下标 \(t\) 表示沿 \(d\) 的导数，室内有
\[
       \Delta a=2b_t,\quad\Delta b=-2a_t,\qquad
       \int |\nabla a|^2=\int|\nabla b|^2=1 .                  \tag{4}
\]
两能量由互测与分部相等。又 \(\int\Im(\bar u\nabla u)=0\) 由以 \(x_j u\) 测方程，故能量和为二。

对完整外域的非零正则值 \(z=\alpha+i\sigma\)，室内逆像由有限条光滑闭曲线组成。确实它紧含室内，局部为一维流形，与室外部分由壁上零值隔断。按上述定向，记
\[
   W(z)=\sum_\gamma A_d(\gamma),\qquad
   \Lambda(z)=\sum_\gamma \ell(\gamma),\qquad
   \ell(\gamma)=\operatorname{length}(\gamma).
\]
忽略 Sard 零测例外值。可测性可由室内非零正则值附近的紧纤维光滑延拓得到。具体在逆像邻域提升两坐标向量场并依次取短时流，紧性排除新分支。余面积公式给
\[
 \int_{\mathbb C}\Lambda\,d^2z
    =\int_\Omega |\nabla a\times\nabla b|<1,\quad
 \int_{\mathbb C}\varphi W\,d^2z
    =\int \varphi(f)\,A\cdot(\nabla a\times\nabla b),\quad A=d\times x/2.
                                                                    \tag{5}
\]
第一式由算术几何均值至多为一。取等将给出 \(\nabla f\cdot\nabla f=0\) 在室内恒成立（双线性点积）。于是每个 \(n\ge1\) 都有
\((\Delta+2i\partial_t) f^n=0\)，故 \(e^{id\cdot x} f^n\) 均在同一 Dirichlet 本征空间内。非零分支上的 \(f\) 非常数，否则违背边界零值，所以各幂线性独立。与有界开集上的有限重数矛盾。

令 \(h\) 是值平面上的光滑实测试函数。由 \(\operatorname{curl}A=d\) 和 (5)，
\[
 \int h_\alpha W=\int h(f)b_t,\qquad
 \int h_\sigma W=-\int h(f)a_t.                               \tag{6}
\]
例如第一式对 \(A\cdot(\nabla h(f)\times\nabla b)\) 积分，先从 \(h(f)\) 减去常数 \(h(0)\)，再写成旋度分部。补零已使测试紧支，不产生壁项。由 (6) 和[第 111 轮 §2 局部能量](round-111.md)求和，
\[
      |D W|(\mathbb C)\le\int|f_t|\le CF,\qquad
                      \|W\|_2\le CF .                          \tag{7}
\]
后一式可将紧支 \(W\) 卷积光滑化，分别用两方向线上导数的绝对积分控制模，相乘再用 Fubini 和 Fatou。

## 3　任意目标半平面恰好读出一种能量

在 (6) 中取 \(h(z)=\min(\alpha-c,0)\)，先截在包含像的球上再光滑逼近。常数项的积分为零。用同一个 \(h(f)-h(0)\) 测 (4) 第一式，有
\[
          \boxed{\displaystyle
               -2\int_{\alpha<c} W(z)\,d^2z
                     =\int_{a<c}|\nabla a|^2 .}                \tag{8}
\]
任意实 \(c\) 均可，因值平面直线零测，且 \(a=c\) 上梯度几乎处处为零。旋转相位 \(\beta\) 不变定向，故 (8) 适用于任意半平面。特别地 \(-\int W=1/2\)。这里不断言 \(W\) 逐点非正。

由 (5) 的严格不等式，必有单条曲线满足 \(-A_d>\ell/2\)。弧长参数下从位置向量减去其均值，由周期 Wirtinger 不等式和 Cauchy 得 \(|A_d|\le \ell^2/(4\pi)\)。这证明 (1)。

更一般地，若值平面一块 \(B\) 上 \(-\int_B W\ge m>0\)，则取其中存在单条曲线满足
\[
                     -A_d\ge (m/2)\ell                         \tag{9}
\]
的值集 \(B_*\)。在余集 \(-W\le(m/2)\Lambda\)，所以 \(-\int_{B_*}W\ge m/2\)。由 (7) 和曲线面积界，
\[
         |B_*|\ge c m^2/F^2,\qquad
                  -A_d\ge\pi m^2 \text{ 对 (9) 中的曲线}.       \tag{10}
\]
取整个平面及 \(m=1/2\)，乘回值域面积因子 \(H^2\)，即为 (2)。确切地，物理坐标中的范数给 \(H=k^{3/2}\|U\|_{2,\Omega}\) 与 \(F=k^{3/2}\|U\|_{1,\Omega}/\|U\|_{2,\Omega}\)，二者的比没有额外波数因子。

## 4　沿轴作一次带符号截断

定 \(\tau=\epsilon_0^2/(VF^5)\)，\(\epsilon_0>0\) 为足够小绝对常数。我们先证
\[
              J=\int_{a<-\tau}|a_t|\ \ge\ c F^{-3}.             \tag{11}
\]
这要求同一个实分量在负区沿轴有起伏。由于沿线 \((a+\tau)_-\) 紧支，两个符号各贡献恰好 \(J/2\)。

按[第 111 轮 (3)](round-111.md)，\(F\ge c_0>0\)，且对每个单位格 \(Q'\) 有
\[
     \|u\|_{\infty,Q'}+\|\nabla f\|_{2,Q'}\le C\int_{5Q'}|u|.
\]
特别地 \(\sup_{y\perp d}\int |u(y+td)|\,dt\le CF\)，因一条直线在单位格内长度有界，五倍格重叠有界。若 \(\|a_-\|_2^2\ge1/8\)，则 \(\|(a+\tau)_-\|_2\ge c\)，因 \(\tau\sqrt V\) 可任意小。在每条线上以 \((a+\tau)_-\) 的纵向总变差控制上确界，再用该线的 \(\int |u|\) 界，得 \(c\le CF J\)。

否则由 \(1=-2\int a b_t\) 有 \(\|a_+\|_2^2\ge1/8\)。令
\[
 p=\epsilon_0 F^{-2},\qquad h=\epsilon_0/(V F^3),\qquad
 w=(a+p|b|)_+,\quad S=\{a\le-p|b|\}\cap\Omega,\quad
 A_p(y)=\int w(y+td)\,dt .
\]
因此 \(ph=\tau,\ p<1\)。[第 111 轮 §3–4](round-111.md)凸最大值和低频估计给出
\[
 \|A_p\|_2^2\ge c,\quad\|A_p\|_1\le2F,\qquad
 -\Delta_y A_p\le 2\int 1_S b_t\,dt+2p\int|a_t|\,dt .          \tag{12}
\]
这里保留 \(b_t\) 的符号。沿每条一般直线取
\[
   T=\operatorname{clip}(b,\max(h,a_-/p))-\operatorname{clip}(b,h),
   \qquad\operatorname{clip}(b,r)=\max(-r,\min(r,b)).
\]
它的导数积分为零。第一项减第二项在 \(|b|\le h\) 或 \(a_-\le ph\) 上为零，在 \(h<|b|<a_-/p\) 上的导数为 \(b_t\)，在 \(|b|>a_-/p>h\) 上的导数为 \(-\operatorname{sign}(b)a_t/p\)。室内各分界面可忽略，因 \(a\pm pb\) 等非平凡解析分量不可能在开分支上恒零，见 (4) 及其旋转版本。因此
\[
 \int_{d^\perp}\left|\int 1_S b_t\,dt\right|\,dy
 \le p^{-1}J+\int_{\Omega\cap\{|b|\le h\}} |b_t|
 \le p^{-1}J+C\sqrt{hFV}.
\]
末步以 \(\operatorname{clip}(b,h)\) 测 (4)。因 \(-\Delta_y A_p\) 总质量为零，(12) 估计正部后加倍可控全变差。用[第 109 轮 §3](round-109-half.md)的二维 Fourier 不等式，
\[
 c\le\|A_p\|_2^2\le C F\|\Delta_y A_p\|_{\rm TV}
                \le C F(p^{-1}J+\sqrt{h F V}+pF).
\]
最后两项连同外面的 \(F\) 仅为 \(O(\sqrt{\epsilon_0}+\epsilon_0)\)，吸收后即得 (11)。


## 5　半平面上的局部估计及物理尺度

取 \(B=\{\alpha<-\tau\}\)，\(Z=\int_{a<-\tau}|\nabla a|^2\)。在这个半平面中可以同时加强 (5) 和 (7)：
\[
  \int_B\Lambda\le\sqrt Z,\qquad
  \int_B W^2\le C F J .
\]
第一项用 Cauchy 和 (4)。第二项中，由 (6) 得
\(|D_\sigma W|(B)\le J,\ |D_\alpha W|(\mathbb C)\le CF\)。
从 \(\alpha=-\infty\) 沿水平线积分、从 \(\sigma=-\infty\) 沿竖线积分，两个上界相乘后 Fubini 即可。严格地可先卷积，在向内缩大于卷积支撑半径的半平面中用两个导数的积分界，再用 Fatou。

取存在单条曲线满足 \(-A_d\ge\sqrt Z\,\ell/4\) 的 \(B_*\subset B\)。由 (8) 及上式，\(-\int_{B_*}W\ge Z/4\)。所以
\[
  |B_*|\ge c\frac{Z^2}{FJ}
     \ge c\frac{J^3}{FV^2}
     \ge c F^{-10} V^{-2},\qquad
        -A_d\ge\pi Z/4 .                                       \tag{13}
\]
这里用了 \(J^2\le VZ\)。为在最后一项消去过大的源量，下面还需要 \(Z\ge cD^{-12}\)。

沿用[第 112 轮 §6.2](round-112-tilt.md)的记号，\(Q=(4\pi)^{-1}\int_{\partial I}|\partial_\nu U|,\ N=L+\log(2+Q)\)。已得
\[
 V\le C\min(N^3,Q^3),\quad V/Q\le CL^2,\quad
 H\ge c\eta Q L^{-3/2},\quad F\le C D^{3/2}.
\]
若 \(\log(2+Q)\le A_0 D\)，\(J^2\le VZ\) 直接给出所需下界。余下情形取 \(b_0=B_0 D\)，使用[第 110 轮 §6 第二支](round-110-uniform.md)的远区一次积分和单位格估计，
\[
    \int_{|x|>b_0+10}|\nabla f|
       \le C\int_{|x|>b_0}|u|
       \le C L^{3/2}\eta^{-1}
          \left(N^7/Q+(b_0+1)e^{-c b_0}\right).
\]
坐标原点取包围球心，平移相位并入 \(\beta\)。因 \(\eta^{-1}\le e^D\)，可先定足够大 \(B_0\)，再定足够大 \(A_0\)，使右端小于 (11) 下界的一半。故 \(cF^{-3}\le C D^{3/2}\sqrt Z\)，仍得 \(Z\ge cD^{-12}\)。

最后把值 \(z\) 乘回 \(H e^{i\beta}\)，曲线面积和长度分别除以 \(k^2,k\)。阈值 \(H\tau\ge c\eta L^{-7/2} D^{-15/2}\ge c\eta D^{-11}\)，而 (13) 的值域面积给出
\[
           H^2 |B_*|\ge c\eta^2 L^{-7}D^{-15}\ge c\eta^2 D^{-22}.
\]
这就证明了 (3)。另在 (2) 中用 \(F^2\le C\min(D^3,Q^3)\le C D Q^2\) 可将面积下界写成 \(c\eta^2 D^{-4}\)。

## 6　能检验什么

一个参考体上，若能以全场分析排除 (1) 的单条闭曲线，便不存在任何有界零迹室，所有同测比较体都包含在参考体中。只检验某个实相时，也可直接用 (8) 的半平面形式。只要一侧存在突出，便需在对应物理场中找到这里的定向闭曲线。实场仅在公共外域无界分支直接相等，不需假设两个室内场也相等。

局限在于 (4)–(13) 的室内部分也完全适用于一般 Dirichlet 本征函数，甚至实本征函数乘上逆平面波。单束与出射主要用于把值平面解释为真实散射修正加一，以及 §5 的定量尺度。尚未证明真实参考体外域必然违反面积检验，尤其不能把观测到闭曲线当作第二个实体的存在证明。

## 7　整外域的单束项与严格嵌套的定量排序

不必选择未知室也能得到一个以**全部**外域闭曲线为输入的检验。继续用 \(k=1\)，这次不除以 \(H\)。对任一参考体 \(I\)，令 \(a+ib=e^{-i\beta}\bar P U_I\)。写 \(A_I^\infty\) 为乘 \(e^{ir}/r\) 的远幅，\(W_I^\beta\) 用 §2 的定向和投影面积，计 \(a+ib=z\) 在整个外域的所有闭曲线。对 \(c_0<\cos\beta\)，令
\[
    \mathcal M_I^\beta(c_0)=-2\int_{\Re z<c_0}W_I^\beta(z)\,d^2z .
\]
外域中 \(a\to\cos\beta\)，故所用半平面的原像有界。进而
\[
   \mathcal M_I^\beta(c_0)
    = \int_{X_I\cap\{a<c_0\}}|\nabla a|^2
           + 4\pi(c_0)_+\,\Re(e^{-i\beta}A_I^\infty(d)).          \tag{14}
\]
证明是把 \(a,b\) 向实体内补零，在 §2 的旋度分部中用 \(h=\min(a-c_0,0)\)。该测试在无穷远为零，近实体未必为零，但补零后的 \(b\) 连续，无壁源项进入旋度分部。随后只在真实外域用 (4) 的第一式分部。外域的壁法向是 \(-\nu_I\)，测试在壁上为 \(-(c_0)_+\)，故边界项为
\[
     (c_0)_+\int_{\partial I}\Re(e^{-i\beta}\bar P q_I)
                 = -4\pi(c_0)_+\Re(e^{-i\beta}A_I^\infty(d)).
\]
移项即得 (14)。这里真实单束保证了紧支及显式前向项。该公式没有把在极限目标值 \(e^{-i\beta}\) 附近的全空间积分视作有限。

因此若 \(I\Subset O\) 同测，则整族 \(\mathcal M_I^\beta(c_0)-\mathcal M_O^\beta(c_0)\) 为非负且随阈值不减，差恰等于夹层中同一截断能量。特别地，仍令 \(I\subset B_L,\ L\ge1\)，对所有 \(\cos\beta>0\) 都有
\[
   \mathcal M_I^\beta(0)\ \ge\
      \mathcal M_O^\beta(0)+c L^{-13}\ \ge\ c L^{-13}.             \tag{15}
\]
确实，按 §4–5，夹层中负半平面部分的物理能量至少
\[
              H^2 J^2/V\ \ge\ c\eta^2 Q L^{-5} F^{-6}
                        \ \ge\ c\eta^2 L^{-5} D^{-8} .
\]
最后一步用 \(F^6\le C\min(Q^9,D^9)\le C Q D^8\)，严格夹层取 \(\eta=1\)。对一般突出室，仍得 \(\mathcal M_I^\beta(0)\ge c\eta^2 L^{-5}D^{-8}\)，因为 (14) 的壁项消失，整个外域能量支配室能量。不能据此给互不包含的两体排序。

用回物理长度，只需把 \(\mathcal M\) 中的有向面积乘 \(k^2\)，(14) 的空间能量乘 \(k\)，物理远幅也乘 \(k\)。在给定候选体上，若半平面内的**净**负投影面积过小，正负抵消也可导致检验失败。这个条件与寻找单条曲线的检验保留的信息不同。

## 8　同一模长的正反两个解析探针

仍按 \(k=1\)。取任意实单位 \(e\)，写 \(R=|U|\)，在 \(R>0\) 处写 \(p=\Im(\nabla U/U)\)。取同一个有界室，把 \(Ue^{-ie\cdot x}\) 的面积按方向 \(e\) 计，所得密度记为 \(W_e\)，不作 \(H\) 归一化。对几乎每个 \(r>0\) 有
\[
  -\int_0^{2\pi}W_e(re^{i\theta})\,d\theta
          =\int_{\Omega\cap\{R>r\}}(1-e\cdot p)\,dx .           \tag{16}
\]
事实上对正则模长，令 \(D_r=\Omega\cap\{R>r\}\)，\(n=\nabla R/|\nabla R|\) 指向 \(D_r\) 内。由曲面上的相位余面积公式，左边去掉负号为
\[
       \int_{\partial D_r} A_e\cdot[n\times(p-e)]\,dS,\qquad
                          A_e=e\times x/2 .
\]
相位只取圆值，按局部图积分。因 \(p\) 在 \(D_r\) 闭包局部为梯度，无需全局相位。对 \((p-e)\times A_e\) 用散度公式，注意内法向，即得 (16)。

因此对同一束入射、任意相反的一对探针，两个左边之和等于 \(2|D_r|\)。**在几乎每个 \(0<r<\sup_\Omega R\) 上，至少一侧必有负投影面积的闭曲线**。不要求同时物理入射两束，也不能预先指定获胜一侧。对于每个指定的单侧探针，记 (16) 左边为 \(B_e(r)\)。由 \(\Delta R=R(|p|^2-1)\) 和层积分，还有
\[
  2r B_e(r)+2\int_r^\infty B_e(s)\,ds
       = \int_{D_r}R|p-e|^2+\int_{\partial D_r}|\nabla R|>0
\]
于几乎每个上述模长。因此单侧也在任意接近最大模的值上出现负投影闭曲线。这里不推出 \(B_e(r)\) 逐层均为正。

**验证区别。** 第 1–5 节经独立 AI 反查，复核后改正了 (2) 中的单位还原。第 7–8 节为后续手推。余面积、Dirichlet 本征函数正则性、单层远幅和几何估计均未全链形式化。

[余面积公式的一个出处，定理 5.2.1](https://www.math.wustl.edu/~sk/books/root.pdf#page=143)。此处 \(3\to2\) 的 Jacobian 是两行梯度叉积的长度。[Enciso、Hartley、Peralta-Salas 的结链构造](https://doi.org/10.4171/JEMS/767)处理谐振子的高能复本征函数，关注指定结链类型。本文在相对平面波的值平面上对欧氏投影面积计符号，既没有从结型推出面积，也没有借该构造实现声软散射。尚未完成优先权核查。

[Lean 模块](../../InverseScattering/ProjectedLoopArea.lean)和[全库与公理报告](../../experiments/devcloud/20261215T181305Z-e1f976fa/run.log)核验 (5)、(8) 作为积分输入后选取单条曲线、由曲线等周界推出严格面积缺口和 (9) 的积分选取步骤。模块中面积取反号。不包含解析输入、(11) 的截断、外场检验或等周界本身。
