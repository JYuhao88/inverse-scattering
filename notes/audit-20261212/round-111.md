# 第 111 轮　单个波长球中严格越过有向阈值

[第 110 轮出射与归一化场](round-110-uniform.md) · [第 109 轮投影](round-109-half.md) · [低于一的旧局部界](round-109.md)

## 1　局部结论

设原题两体 \(I\Subset O\) 在一次固定实验下同测，\(P=e^{ikd\cdot x},\ U=P+s\) 为内体物理总场，\(\Omega=O\setminus\bar I\)。若 \(I\) 落在半径 \(L/k\) 的球内，\(L\ge1\)，则有绝对常数 \(c>0\)，使某个半径 \(1/k\) 的球满足
\[
  k^3\left|B_{1/k}(x_0)\cap\Omega\cap
          \{\Re(\bar P s)<-1-c L^{-85/6}\}\right|
                              \ \ge\ c L^{-8}.                       \tag{1}
\]
同一球内的这些点也满足 \(|s|>1+cL^{-85/6}\)。方向、两壁间距、外体大小、壁源峰值和谱重数均无限制。常数没有优化，两个幂次都可取更弱的整数幂。第 109 轮的固定球估计只到 \(|s|>\sigma,\ \sigma<1\)，第 110 轮的有向体积结论只在整个室上且无阈值余量。这里两项同时加强，仍然只是必要条件。

仍可取[第 110 轮 §1](round-110-uniform.md) 中任意有界零迹室，只要接触的参考壁绝对源份额 \(\eta>0\)。写 \(D=L+\log(1/\eta)\)，把式 (1) 右边换成 \(cD^{-8}\)，左边阈值换成 \(-1-c\eta D^{-85/6}\)。这包含横交的一侧并室。还可将 \(\Re(\bar P s)<-1-\tau\) 换成任意相对相位的 \(\Re(e^{-i\beta}\bar P U)<-\tau\)，球心可以随 \(\beta\) 改变。

## 2　只用室内方程的尺度

取 \(x'=k(x-x_c)\)，球心为 \(x_c\)，乘单位因子 \(e^{-ikd\cdot x_c}\)。以下 \(k=1\)。先不假设任何出射。取任意有界开室和非零复 Dirichlet 本征函数 \(U\)，\((\Delta+1)U=0,\ U\in H^1_0(\Omega)\)。本稿用到的补零凸截断可直接对原题的连续零边界场作。记
\[
 H=\|U\|_2,\quad u=U/H,\quad F=\|u\|_1,\quad V=|\Omega|,\qquad
 a+ib=e^{-i\beta-id\cdot x}u .
\]
下标 \(d\) 表示方向导数。基本式见[半圈投影 §2](round-109-half.md)，
\[
 \Delta a=2 b_d,\qquad \Delta b=-2 a_d,\qquad
   1=\int|\nabla a|^2=\int|\nabla b|^2=-2\int a b_d .
\]
特别地 \(\|a\|_2\ge1/2\)。以下将证明对某个绝对常数 \(c>0\)
\[
  \sup_{x_0}\left|B_1(x_0)\cap
      \left\{a<-\frac{c}{VF^5}\right\}\right|\ \ge\ c F^{-4}.           \tag{2}
\]
即使 \(\eta=0\) 也能按本式用已知场的量检验。证明不使用第 110 轮的临界权。

铺满空间的单位格立方体记为 \(J\)，同心五倍立方体记为 \(5J\)。令 \(f_J=\int_{5J}|u|\)。有
\[
 \|u\|_{\infty,J}+\|\nabla u\|_{2,J}
        +\|\nabla a\|_{2,J}+\|\nabla b\|_{2,J}\le C f_J,\qquad
 \sum f_J\le C F,\quad \sum f_J^2\le C.                              \tag{3}
\]
事实上补零后 \((\Delta+1)|u|\ge0\)，从而 \(e^t|u(x)|\) 在四维中次调和。取局部球均值得 \(2J\) 上本质上确界的估计。在室中以 \(u\) 乘格子截断的平方作测试，Caccioppoli 即给梯度估计，包括任意不规则边缘。另两项由有限重叠和 Cauchy。对一般 \(H^1_0\) 情形，补零的 Kato 式可先以 \(\psi u/(|u|^2+\epsilon^2)^{1/2}\) 测试取实部，\(\psi\ge0\) 任意紧支光滑，再令 \(\epsilon\downarrow0\)。由 (3) 有 \(1\le\|u\|_\infty F\le C F^2\)，故 \(F\ge c_0>0,\ V\ge F^2\)。


## 3　两个转角取最大值

取小的绝对数 \(\alpha>0\)，令
\[
  t=\alpha F^{-2},\qquad h=\alpha/(VF^3),\qquad
  \tau=t h,\qquad E_\tau=\{a<-\tau,\ a\le-t|b|\},\qquad
  \epsilon=\sup_{x_0}|B_1(x_0)\cap E_\tau| .
\]
可令 \(t<1\)。每个格立方体含于单位球，(3) 给出
\[
 \int_{E_\tau}|u|^2\le C\epsilon,\qquad
 \int_{E_\tau}|b_d|\le C\sqrt{\epsilon}\,F,\qquad
 \int_\Omega |a_d|\le C F .                                         \tag{4}
\]
以截到 \([-h,h]\) 的 \(b\) 测第二个方程，有
\[
 \int_{|b|\le h}|\nabla b|^2\le 2h\int|a_d|\le ChF,\qquad
 \int_{\Omega\cap\{|b|\le h\}}|b_d|\le C\sqrt{hFV}.                    \tag{5}
\]

用凸函数
\[
       w=\max(0,a+tb,a-tb)=(a+t|b|)_+,\qquad S=\{a+t|b|\le0\}\cap\Omega .
\]
这里保留了零迹。直接平移 \(a\) 的正部会在壁上引入非零迹。补零后全空间分布意义下
\[
     -\Delta w\le -2\,1_{\Omega\setminus S}
                               (b_d-t\,\operatorname{sign}(b)a_d).
\]
对本征函数不恒零的连通分支，\(b,a\pm tb\) 均为非平凡解析函数，非平凡性由两梯度恒等式在相应常相位下成立。因此室中并列最大值可忽略。严格地，可先将最大值函数与半径 \(\varepsilon\) 的光滑核卷积，并在代入前将第一变量向负方向移 \(3\varepsilon\)，使函数及其梯度在原点邻域均为零。对复合函数的偏导数乘非负测试使用两个弱方程，Hessian 半正定的项可丢弃。梯度有一致上界，故可传至极限。这也给出无边界正则性时的补零论证。

写 \(x=y+zd,\ y\perp d\)。沿 \(z\) 投影 \(A_t(y)=\int w(y+zd)\,dz\)。由于 \(\int_\mathbb R b_d(y+zd)\,dz=0\)，有
\[
       -\Delta_y A_t
           \le 2\int_\mathbb R(1_S|b_d|+t|a_d|)\,dz .
\]
右侧在 \(L^1\)，左侧是总质量为零的紧支有符号测度。关键包含关系是
\(S\subset E_\tau\cup\{|b|\le h\}\)，等号端点已计入后者。故由 (4)、(5)
\[
      \|\Delta_y A_t\|_{\rm TV}
          \le C\big(\sqrt{\epsilon}F+\sqrt{hFV}+tF\big)
          \le C\big(\sqrt{\epsilon}F+\sqrt\alpha/F\big).              \tag{6}
\]
此处不需要估算几乎纯虚的那部分区域有多少个连通分支。

## 4　投影不能同时很小

若 \(\epsilon\) 超过某个小绝对常数，因 \(F\ge c_0\) 已得 (2)。否则
\[
 \|a_-\|_2^2\le C\epsilon+\tau F+t^2\|b\|_2^2\le C\epsilon+C\alpha^2 ,
\]
这里在 \(E_\tau\) 外有 \(a_-\le\tau\) 或 \(a_-\le t|b|\)。故 \(\|a_+\|_2^2\ge1/8\)。由[第 109 轮 §4](round-109-half.md)纵向低频式取截止 8，且 \(\|\partial_d a_+\|_2^2\le1\)，得
\[
             \|A_t\|_2^2\ge\left\|\int a_+\,dz\right\|_2^2\ge c_1>0 .
\]
另一方面，\(\|A_t\|_1\le2F\)。由同稿 §3 的二维 Fourier 界，
\[
    c_1\le\frac1{2\pi}\|A_t\|_1\|\Delta_y A_t\|_{\rm TV}
                    \le C\big(\sqrt\epsilon F^2+\sqrt\alpha\big).
\]
先固定足够小的 \(\alpha\) 吸收末项即可。把常数再减半，可从上确界取出一颗实际的球。这样证明了 (2)。

## 5　从室内阈值到物理单位

取 [第 110 轮有向体积稿](round-110-uniform.md) 的 \(Q=(4\pi)^{-1}\int_{\partial I}|q_I|\)（原坐标为 \(k\int_{\partial I}|q_I|\,dS/(4\pi)\)），\(N=L+\log(2+Q)\)。该稿 (6)、§6 分别给
\[
       H\ge c\eta Q L^{-3/2},\qquad F\le C D^2,\qquad V\le C N^4 .
\]
另有 \(V\le C Q^3\)。确实，取 \(J(x)=(4\pi)^{-1}\int_{\partial I}|q_I(y)|/|x-y|\,dS_y\)，由单层表示和整个室边界上 \(|s|=1\) 得 \(J\ge1\) 于边界，进而由最小值原理在室中也成立。积分并对每个 \(y\) 用等体积球上 \(1/|x-y|\) 积分作上界，即 \(V\le C Q V^{2/3}\)。此步也适用于非嵌套的单个室。

于是
\[
   V/Q\le C\min(Q^2,N^4/Q)\le C L^{8/3}.
\]
最后一步用 \(N^4\le C(L^4+\log^4(2+Q))\)，在 \(Q\le L^{4/3}\) 时取第一项，其余时取第二项。因此 (2) 中的阈值恢复物理幅度后满足
\[
             \frac{cH}{VF^5}
              \ge c'\eta L^{-25/6}D^{-10}
              \ge c'\eta D^{-85/6}.
\]
缩回长度即得 (1) 与其一般式。

**限制。** (1) 并未排除出现这种球，尤其未说明强共振内体的有向过冲不可能。纯夹层谱反模型只有室内式 (2)，归一化一次积分与物理振幅两步均不能自动通过。若要从此处直接推出唯一性，必须给出相矛盾的出射上界或不能满足的相位结构。


## 6　同一批点的相位余量和全室体积

证明 (2) 实际用的是较小集合 \(E_\tau\)。在这批点上对每个 \(|\theta|\le t/4\)，
\[
       \Re(e^{-i\theta}(a+ib))\le -|a|(\cos\theta-|\sin\theta|/t)
                                 <-\tau/2 .
\]
所以可在同一球、同一批点上同时检验以 \(\beta\) 为中心，半宽至少 \(c D^{-4}\) 的一整段常相位。每个 \(\beta\) 可另取球，物理入射仍然固定。旋转后散射场的阈值为 \(-\cos(\beta+\theta)-H\tau/2\)。特别地，取 \(\beta=0\) 再限 \(\theta^2\le H\tau/2\)，则 \(\Re(e^{-i\theta}\bar P s)<-1-H\tau/4\)。在严格嵌套时，围绕零的后一种半宽可取 \(cL^{-85/12}\)。

同样有较大的**全室**体积
\[
               m=|E_\tau|\ \ge c F^{-12/7}\ge c'D^{-24/7},           \tag{7}
\]
最后一步才使用物理输入和 \(\eta>0\)。这意味着第 110 轮全室体积的幂次在加上本轮幅度和角度余量后仍可保留。以下补充这一步的独立论证。(1) 不依赖本节的临界权。

若 \(m\) 超过小绝对常数则无须证明。否则在 (4) 中保留
\(\int_{E_\tau}|b_d|\le\sqrt{m B}\)，其中 \(E=\{a<0\}\)，
\(B=\int_E|\nabla b|^2\le1\)。因 \(\epsilon\le m\)，第 4 节的纵向下界适用，代入 (6) 及之后的估计得
\[
                       1\le C F^2 m B .                             \tag{8}
\]
令 \(e=m^{1/3}\)。特别地 \(F^{-2}\le C e^3\)，故
\(t+\tau F\le Ce^3,\ \tau^2 V\le C e^6\)，这里用 \(V\ge F^2,\ F\ge c_0\)。

记 \(R=|u|,\ \phi=\arg(a+ib),\ p=\Im(\nabla u/u),\ T=\int R^2|p|^2,\ W=\int_E R^2,\ W_*=\int_{E_\tau}R^2\)，
\(A=\int_E|\nabla a|^2\)。由负部测试，取
\(j=(a_--t|b|-\tau)_+\)，其正集含于 \(E_\tau\)，
\[
 A=2\int a_- b_d
   \le 2\|j\|_2\sqrt B+C(t+\tau F)
   \le C e(\sqrt A+t)\sqrt B+C e^3 ,
 \qquad A\le C(e^2 B+e^3).                                         \tag{9}
\]
这里用 (3) 的一次积分界、\(\|b\|_2\le1\) 和三维 Sobolev。接下来只用[三叶稿 §3](round-110-model.md) 中式 (4) 和紧随的二次权 \(v\) 梯度估计。这两个估计在代入负半圈体积之前成立，故可在负半圈总量未知时使用。对任意充分小的 \(\delta>0\) 令
\[
        Y=\delta+(T+W)/\delta^2,\qquad
        B\le C Y,\qquad W_*\le C e^2Y .                             \tag{10}
\]
最后一步用 \(v=R\) 于 \(E\)，但在 Hölder 中只计 \(E_\tau\) 的体积。

对任意小弧 \(J\) 有
\[
                        \int_{\phi\in J}R^2\le C |J|+T .             \tag{11}
\]
确实，取均值为零的导数 \(g'=1_J-|J|/(2\pi)\)，周期原函数可令 \(\|g\|_\infty\le2|J|\)。由[第 110 轮正切测试前的恒等式](round-110-uniform.md) 得
\(\int g'R^2(1-|p|^2)=2\int g R\,\partial_d R\)，即得 (11)。在 \(E\setminus E_\tau\) 上，或相位距半圈端点至多 \(2t\)，或 \(R\le C\tau/t\)。为避免 \(\tau/t\) 的粗界，还可直接注意
\((\tau/t)^2 V=h^2 V=\alpha^2/(VF^6)\le C F^{-8}\le C e^{12}\)。
所以 \(W\le W_*+C(t+T+e^{12})\)。

最后取**离开端点**的弧 \(J=(\pi/2+e,\pi/2+2e)\)，此时 \(|\cos\phi|\ge e/2>t\)（\(m\) 充分小）。落在该弧但不在 \(E_\tau\) 的点有 \(R\le2\tau/e\)，故
\[
 \int_{\phi\in J}R^2\le W_*+4\tau^2V/e^2\le C(e^2Y+e^4),\quad
 \int_{\phi\in J}R^2|p-d|^2\le C(e^2 B+A)\le C(e^2Y+e^3).
\]
用相对角流量式 \(eT/(2\pi)=\int_{\phi\in J}R^2p\cdot(p-d)\) 和 Cauchy，
\(T\le C(eY+e^2)\)，继而 \(W\le C(eY+e^2)\)。取 \(\delta=K\sqrt e\)，先固定 \(K\) 足够大再限 \(m\) 小，(10) 吸收给 \(Y\le C\sqrt e\)。于是 \(B\le C m^{1/6}\)，代回 (8) 即证 (7)。


## 7　无需未知绝对常数的单体检验

对于严格嵌套，给一个可以直接代入参考场数据的版本。保持 \(k=1\)。令
\[
    V_0=4\pi Q^3/3-|I|,\qquad H_0=4\pi Q/\sqrt{V_0}.
\]
由[容量稿 §2](round-110-capacity.md) 有 \(V\le V_0\)。若 \(V_0\le0\) 已矛盾。又取全室常数权对 \(|U|1_\Omega\) 的壁源不等式积分，有 \(4\pi Q\le\int_\Omega |U|\le H\sqrt{V_0}\)，故 \(H\ge H_0\)。有更好的室体积上界时也可代入。

本节用未归一化的 \(\mathfrak a+i\mathfrak b=\bar P U\)。对任意 \(0<t<1,\ \lambda>0\) 定义参考体外域中的有界集
\[
 \mathcal C=\{\mathfrak a<-\lambda,\ \mathfrak a\le -t|\mathfrak b|\},\quad
 X=\int_{\mathcal C} \mathfrak a^2,\qquad
 Y=\int_{\mathcal C}(\partial_d\mathfrak b)_+ .
\]
同测要求对每个 \(s_0>2\) 都有
\[
\begin{split}
 \frac14-\frac1{s_0^2}
 \ \le\ & \frac{X+\lambda^2 V_0}{H_0^2}+t^2 \\
 &+\frac{4s_0\sqrt{1+t^2}\sqrt{V_0}}{3\pi^2}
 \left(\frac{Y}{H_0}+
       \sqrt{\frac{2\lambda}{t H_0}} V_0^{3/4}
                   + t\sqrt{V_0}\right).
\end{split}                                                         \tag{12}
\]
因此只要一组参数严格逆转 (12)，即可排除所有严格外包同测体。这里的参数无需按第 3 节选取。

确实，用归一化场重做第 3 节，取 \(\tau=\lambda/H,\ h=\tau/t\)。在 \(S\) 的投影上界中，只需 \(b_d\) 的正部。由 (5) 未放松的第一步及 \(\int|a_d|\le\sqrt V\)，有
\(\int_{|b|\le h}|b_d|\le\sqrt{2h}\,V^{3/4}\)。故 (12) 最后一个圆括号内的三项之和乘四上界 \(\|\Delta_y A_t\|_{\rm TV}\)，且 \(\|A_t\|_1\le\sqrt{1+t^2}\sqrt{V_0}\)。负部质量至多 \((X+\lambda^2V_0)/H_0^2+t^2\)。代入纵向和横向两条原始 Fourier 式即得 (12)。此检验尚未在无其他排除定理的具体实体族上验证出严格余量。


例如 \(V_0\ge1\)（更小时由首值下界已排除），取
\(s_0=4,\ t=1/(12V_0),\ \lambda=H_0/(3456V_0^{7/2})\)。
若 \(\mathcal C\cap\Omega\) 零测，证明中可把 \(X,Y\) 都取零。此时 (12) 右侧至多
\[
      3456^{-2}+1/144+16\sqrt2/(18\pi^2)<3/16 ,
\]
矛盾。故在正体积的夹层子集上同时有
\[
     \Re(\bar P s)<-1-\frac{\pi Q}{864 V_0^4},\qquad
     -1-\Re(\bar P s)\ \ge\ \frac{|\Im(\bar P s)|}{12V_0}.
\]
这一显式余量使用实际内壁绝对源，和式 (1) 的几何一致性互补。


[局部梯度补稿](round-111-local.md)把 (1) 的球内体积提高到 \(cD^{-48/7}(\log(2D))^{-12/7}\)，特别可取 \(c'D^{-7}\)。[抛物面电流补稿](round-111-parabolic.md)控制远区的横向分布。第 1–6 节的最大值补零、临界权和负半圈余量经过独立 AI 复算。本轮没有新的 Lean 形式化或外部评审。
