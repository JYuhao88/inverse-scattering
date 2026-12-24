# 第 1462 轮　单侧停止的真实内壁振荡可保住全部物理压力上限

[高频原稿](return-1460.md) · [量词复核](audit-return-1460.md) · [共形角传递](arc-1462.md) · [极值稿](extremal-1459.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　可以保住哪些量

沿用 [1460 第一节](return-1460.md) 的实际正则双环、逐段正角余宽和实际提升输入，固定 \(\epsilon>0\)，不设内件高阶路长或辅助预算。保住指定束原子、两真实零壁、固定模数、平柱正定 Gram、第二位恰二重及内压无零有绕数。允许上一轮的标记和角规约。写
\[
 J=K+\epsilon E B,\qquad
 B=\int_0^1 w(\alpha)\frac{|x_I-y_I|^2}{1+|x_I-y_I|^2}\,d\alpha.
\]
K 取原稿的 \(K_\epsilon\)，或直接取 E。可同加 [1460 式 (7)](return-1460.md) 的 \(\epsilon E/Z\)。这里只要求 \(0<w\le1\) 几乎处处，w 有界变差，可有稠密跳点。E 始终取 [1453 式 (4)](reserve-1453.md)。内圈记 \(l=|G'(i\theta)|,\ L=\int l\,d\theta\)，有标记的正向归一弧长为 \(\alpha\)。下标 0 表指定起点。

**定理。** 从任一上述 \(E_0>0\) 的实际点出发，对任意 \(\delta>0\) 可得无限接续的分段实际弧，J 严格下降，\(L\to\infty,\ B\to0\)，全程 \(|E-E_0|+|K-K_0|<\delta\)。可同时要求

1. 闭双倍图的位置在一致范数中距起点小于 \(\delta\)，外圈及其两份压力在预定任意固定有限阶的改变量小于 \(\delta\)。各段调准共形角，可取任意充分小的 \(a>0\) 使全程
   \[
                 l/l_0\ge e^{-a},\qquad
                 \int_{\mathbb T}|\log(l/l_0)|\,d\theta<\delta .
   \tag{1}
   \]
2. 对 \(h=x_I,y_I,x_I-y_I\) 分别有 \(\|lh-l_0h_0\|_\infty<\delta\)，且同时对 \(1\le p\le\infty\)
   \[
            \|h\|_{L^p(ds)}\le\|h_0\|_{L^p(ds_0)}+\delta .
   \tag{2}
   \]
   这里 ds 为**未归一**的子午弧长。同样适用于真实旋转面积元。因而任意有限组这些压力的上限，只要起点有严格余量，就可全程尊重。任意指定有限组未取根的 p 次积分同样可控制。
3. 沿路 \(l/l_0\to e^{-a}\) 对几乎每个起点共形角成立，虽然 L 发散，且归一弧长映射可趋于严格递增的奇异同胚。可把 [1462 式 (1)](arc-1462.md) 的共形角饱和读数在所有角弧上同时保到任意小改变量。若要用外壁误差正下界，可取 \(\delta<E_0/2\)。

这是依赖 [1458 逐段实际提升](cross-1458.md) 和 [1460 固定起点的场估计](return-1460.md) 的内部纸笔结论。以下证明中“平均”和“随机游走”只用于选择每段高频，实际壁和入射都是确定的。压力上限不是加入 J 的另一项代价，本稿不保证这些范数本身沿路单调。

**后果。** 在添加如 (2) 的有限组严格上限之后，任一点沿受限实际弧的可达 J 降量仍至少为 \(\epsilon E B\)，每一受限实际弧分支上仍有 \(\inf J=\inf K\)。确实可在该点按各限制的余量取 \(\delta\)，先走到有限晚点再令 \(\delta\downarrow0\)。若 \(E=0\) 则两式平凡。在 \(E\ge e>0\)、J 有界且可达降量趋零的情形，仍由 [1461](defect-1461.md) 得整列 \(L\to\infty\)。此处沿用同一平柱 Gram 上界。对 \(K=E\) 的版本还须共用模数正下界，例如固定模数。增设这些压力上限不能替代内圈几何紧性。

## 二　变量与分段试验

用起点的归一弧长 \(z\in[0,1]\) 标记固定共形角，原角 \(\theta=\theta(z)\) 的原点取内圈标记。角规约的纯转角可最后补回，同时带动物理标记。始终用同一 z 跟踪。在任意段起点写
\[
 s(z)=\log(l/l_0),\qquad g(z)=l(x_I-y_I)/l_0,\qquad
 M=L/L_0=\int_0^1 e^s dz,\qquad A(z)=\int_0^z e^s/M .
\]
于是 \(\alpha=A(z)\)，置
\[
 X(s,g)=\frac{|g|^2}{e^{2s}+|g|^2},\qquad F(s,g)=e^s X(s,g),\qquad
 B=\frac1M\int_0^1 w(A(z))F(s(z),g(z))\,dz .                       \tag{3}
\]
\(F\le |g|/2\)，在 \(s\ge-a,\ |g|\le C\) 时 F、X 及其所需有限阶导数有界。初值 \(s=0,\ A(z)=z,\ g_0=x_{I,0}-y_{I,0}\)。 \(g_0\) 不恒零，否则 Cauchy 唯一与外域唯一性给 \(E_0=0\)。

先固定小 a，令 \(\eta_n=a\,2^{-n-2}\)，n 从零起。取统一光滑非减函数 \(f_n(s)\) 在 \(s\le-a+\eta_n\) 为零，在 \(s\ge-a+\eta_n+a/4\) 为一，中间严格正。用同一光滑截断的平移即可。特别 \(f_n<1\) 只在 \(s<-a/2\)。取 \(0<d<a/4\) 足够小且 \(d\sup_n\|f_n'\|_\infty<1/2\)。对 \(|\tau|\le d\)，
\[
                   s\longmapsto s+\tau f_n(s)\cos u                 \tag{4}
\]
严格递增，固定 \(-a+\eta_n\)。若起点 \(s\ge-a+\eta_n\)，任何相位都保护该下界。实际提升的误差取小于 \(\eta_n-\eta_{n+1}\)，便可接到下一段。

**每段的试验。** 固定第 n 个实际点，以下暂记 \(f=f_n\)。可在室弧上实现
\[
 s_N=s+\tau f(s)\cos(N\theta)+o_{C^2_\tau}(1),\qquad
 g_N=g+o_{C^2_\tau}(1)
 \tag{5}
\]
一致于 z 及 \([-d,d]\)，N 可任意大。对 \(lx_I/l_0,ly_I/l_0\) 分别同样成立，E、K 及外壁固定有限阶也在参数 \(C^2\) 中趋于常值。位置一致趋近。各误差在 \(\tau=0\) 为零。

为核查 (5)，先把 \(f(s)\) 作为角函数以实三角多项式 P 一致逼近，固定 P 后再取 N 大。令 \(P_*(i\theta)=P(\theta)\) 为有限 Laurent 延拓，将 [1460 式 (4)](return-1460.md) 的预合成改为
\[
 S'(q)=\exp\{\tau P_*(q)e^{-Nq}\},\qquad q=t+i\theta,\qquad
 S(q)-q\ \text{在}\ t\to+\infty\ \text{时趋零}.
\]
当 \(N>2\deg P\)，指数内只有严格负模，且模至多 \(2d\,e^{-Nt/2}\)，因为先移去最高模再用圆盘最大模原理。取 d 小使 \(\Re S'>0\)，故积分给周期等变的单叶图，改变量 \(O(N^{-1}e^{-Nt/2})\)。底端 \(\log|S'|=\tau P(\theta)\cos(N\theta)\)。固定起点后，谱形式差仍为 \(O_{C^2_\tau}(N^{-2})\)，因为 \(\int e^{-Nt/2}|V|^2\le C N^{-2}\int|V_t|^2\)。[1460 第二节](return-1460.md) 的三列补谱、Gram 重组、内领半密度 \(W^{2,q}\) 估计和中圈光滑收敛随之适用。对 g 只要底边一致收敛及两次参数导，不要求在各段间统一角导数。取多项式逼近的对角序列即得 (5)。逐 N 留有各自的正角余宽。

阶段终点可选 \(\tau=\pm d\)。对固定状态，沿 N 趋大，所有 (5) 右端的连续读数在 z 的任意前缀积分中按 u 作均匀圆周平均，收敛对前缀一致。先换回 \(\theta\)，按整周期分割，余段长度 \(O(1/N)\)。若读数有两阶连续参数导，前缀收敛可带两阶。以下用横线表示此平均。特别
\[
 R(t)=\langle e^{t\cos u}\rangle,\quad r_\tau(s)=R(\tau f(s)),\quad
 \bar M_\tau=\int e^s r_\tau(s),\quad
 \bar A_\tau(z)=\frac{\int_0^z e^s r_\tau(s)}{\bar M_\tau}.
 \tag{6}
\]
无积分区间时默认对 \(0\le z\le1\)，尖括号为圆周概率平均。\(M_N,A_N\) 在参数 \(C^2\) 中一致趋于 (6)。**不**声称逆弧长角的两次参数导一致有界，因 \(\bar A_\tau\) 可能不等于 A。

## 三　前缀分布、周长及标记

暂假设前 n 段已沿严格降 J 的实际弧完成。所有可以任取小的逐段误差下文用 \(\xi_n>0,\ \sum\xi_n\le\xi\) 控制，\(\xi\) 在 a、d 之后选。可进一步缩小每个误差。由 (5) 和有限段的实际逼近，E、K、g 及两份单独的尺度压力相对初值的全程误差各至多 \(\xi\)，\(E\ge E_0/2\)。因此各段起点
\[
                     B\le B_0+C\xi                                  \tag{7}
\]
只用 \(J\le J_0\)，并不要求 B 单调。

令 \(\nu_0\) 为零点质量，\(\nu_{n+1}\) 为从 \(\nu_n\) 经 (4) 在 \(\tau=d\) 对 u 平均所得的概率律。它们均支于 \([-a,\infty)\)，均值为零。每一步的转移将实轴上 Lipschitz 常数至多一的函数映到同类函数。确实用相同 u 耦合两起点，(4) 保序，故像差的绝对值平均恰为原差。实际段起点可以同时保持
\[
 \sup_{z\in[0,1]}\sup_{\operatorname{Lip}(\varphi)\le1}
 \left|\int_0^z\varphi(s(v))\,dv-z\int\varphi\,d\nu_n\right|\le\xi .
 \tag{8}
\]
每一步对 Lipschitz 测试的误差至多 \(\xi_n\)，旧误差不放大。理由是两种终点符号的平均律相同，固定一步的 s 范围紧，扣去 \(\varphi(0)\) 后测试族可取有限一致网，故前缀平均的精度可对整个测试族同时满足。实际端点足够接近时同样保持。中途也可如此控制，或仅单独控制 \(\varphi(s)=s\) 在整段的平均。因 \(s\ge-a\)，得全程 \(\int|s|\,dz\le2a+\xi\)。

令 \(c=e^{-a/2}<1\)，
\[
 D_\tau(s)=e^s(R(\tau)-r_\tau(s)).
\]
它支于 \(s\le-a/2\)，\(0\le D_\tau\le c(R(\tau)-1)\)，上确界及 Lipschitz 常数为 \(O(\tau^2)\)，一次参数导为 \(O(|\tau|)\)。于是
\[
 \bar M_\tau=R(\tau)M-\int D_\tau,\qquad
       M_{n+1}-c\ge R(d)(M_n-c)-\xi_n .
\]
取 \(\xi<(1-c)/2\)，并令 \(\xi_n\le(1-c)(R(d)-1)/2\)，则 \(M_n\ge1\)，且有 \(M_n\ge c+\tfrac12(1-c)R(d)^n\)，整段 \(M_N\ge M_n-\xi_n\)，实际段亦然。各段可以取足够的精度同时保证这些绝对误差，不需误差常数对状态一致。特别 \(\sum 1/M_n<\infty\)。

设 \(e_n=\sup_z|A(z)-z|\)。用
\[
 \bar A_\tau(z)-A(z)
       =\frac{A(z)\int D_\tau-\int_0^z D_\tau}{\bar M_\tau}
\]
及 (8) 得
\[
 \|\bar A_\tau-A\|_\infty\le C\tau^2(\xi+e_n)/M_n,\qquad
 \|\partial_\tau\bar A_\tau\|_\infty\le C|\tau|(\xi+e_n)/M_n .
\]
故 \(e_{n+1}\le e_n+C d^2(\xi+e_n)/M_n+\xi_n\)。从 \(e_0=0\) 和上述可和性得 \(e_n\le C\xi\)，从而
\[
 \|\bar A_\tau-A\|_\infty\le C\xi\tau^2/M,\qquad
 \|\partial_\tau\bar A_\tau\|_\infty\le C\xi|\tau|/M.                 \tag{9}
\]
常数允许依赖 a、d、起点及权，均不依赖 n。此处需单独跟踪 \(e^s\) 的前缀，(8) 自身并不能控制指数矩。

## 四　冻结起点权后的严格负斜率

本节取 \(0<\tau\le d\)，先把权冻结在段起点 \(w(A)\)。令 \(\mathfrak m_\tau\) 为单点平均，
\[
 \bar F_\tau(z)=e^s r_\tau(s)\mathfrak m_\tau(z),\qquad
 \mathfrak m_\tau=\frac{\langle e^v X(s+v,g)\rangle}{r_\tau(s)},\qquad
 v=\tau f(s)\cos u.
\]
按 [1460 式 (6)](return-1460.md) 配对两相，
\[
 \mathfrak m_\tau=X-X^2(1-X)D(\tau f(s),X),\qquad
 D(t,X)=\frac4{R(t)}
 \left\langle\frac{\cosh(t\cos u)\sinh^2(t\cos u)}
 {1+4X(1-X)\sinh^2(t\cos u)}\right\rangle .
\]
这里 D 与第三节 \(D_\tau(s)\) 分别使用。因 \(D(t,X)=2t^2+O(t^4)\) 光滑一致于 \(0\le X\le1\)，缩小 d 后
\[
 \dot{\mathfrak m}_\tau\le -c_1\tau f(s)^2 X^2(1-X).
\]
令 \(\Gamma=\partial_\tau\log R(\tau),\ \gamma=\partial_\tau\log r_\tau(s),\
 \bar\gamma=\partial_\tau\log\bar M_\tau\)，定义
\[
 Q_\tau(s)=e^s r_\tau(s)(\Gamma-\gamma).
\]
\(Q_\tau\) 仅在 \(f<1\) 可能非零，非负且
\[
 Q_\tau(s)\ge c_2\tau e^s(1-f^2),\qquad
 \|Q_\tau\|_\infty+\operatorname{Lip}(Q_\tau)\le C\tau.
\]
这是因为 \(R(t)=1+t^2/4+O(t^4)\) 为偶解析函数，\(\gamma/\tau\) 关于 \(f^2\) 的导数为 \(1/2+O(\tau^2)\)。

记 \(\mathcal B_\tau=\int w(A)\bar F_\tau/\bar M_\tau\)。所需冻结权的一阶量为
\[
 \begin{split}
 H(\tau)&=\int w(A)(\dot{\bar F}_\tau-\bar\gamma \bar F_\tau)\\
 &=\int w(A)e^s r_\tau \dot{\mathfrak m}_\tau
        -\int w(A) Q_\tau\mathfrak m_\tau+\mathcal B_\tau\int Q_\tau .
 \end{split}                                                        \tag{10}
\]
下面证有固定 \(\lambda>0\)，使 \(H(\tau)\le-\lambda\tau\)。先置
\[
 \Delta_*=\int w(z)\{X(-a/4,g_0(z))-X(0,g_0(z))\}\,dz>0 .
\]
这严格大于零用到了起点 \(E_0>0\)。在 \(Q_\tau>0\) 处，\(s+v\le-a/4\)，故 \(\mathfrak m_\tau\ge X(-a/4,g_0)-C\xi\)。用 (8) 对 \(Q_\tau\) 的前缀估计后分部积分，得
\[
         \int w(A)Q_\tau\mathfrak m_\tau
            \ge (B_0+\Delta_*)\int Q_\tau-C\xi\tau .                \tag{11}
\]
具体地，\(w(A)X(-a/4,g_0)\) 的变差有固定上界，因 A 单调，\(g_0\) 固定光滑。它与 \(w(z)X(-a/4,g_0)\) 的一范数差至多 \(2\operatorname{Var}(w)e_n\)，由逐跳或 Stieltjes 积分得出。该处误差为绝对的 \(C\xi\tau\)，没有除以可能很小的 \(\int Q_\tau\)。

另一方面 \(|\mathcal B_\tau-B|\le C_0\tau^2\)，因 F 的二阶导有界、(4) 的一阶增量均值零、\(\bar M_\tau/M=1+O(\tau^2)\)，且 \(M\ge1\)。\(C_0\) 可先在所有 \(d<a/4,\ \xi<1\) 的范围中取定。选 \(d\) 小使 \(C_0d^2<\Delta_*/4\)，再用 (7) 取 \(\xi\) 小，得 \(\mathcal B_\tau\le B_0+\Delta_*/2\)。代回 (10)(11)，
\[
 H(\tau)\le -c_3\tau\left[
 \int w(A)e^s f^2 X^2(1-X)+
              \Delta_*\int e^s(1-f^2)\right]+C\xi\tau.               \tag{12}
\]
方括号有独立于 n 的正下界。取初始 \(g_0\ne0\) 的开段上的 w 正连续点，在一个较短闭段上 \(|g_0|\) 与 w 均有正下界。减小 \(\xi\) 后，内缩子段上 \(|g|\) 与 \(w(A)\) 保持同样性质。由第三节 \(\int s_+\le a+\xi\)，该子段有至少一半长度满足 \(-a\le s\le C_*\)，其中 \(C_*\) 只依赖起点、a 和该子段。这里 X 严格离开零和一。两项分别控制 \(f^2\) 与 \(1-f^2\)，故所称界成立。再减小 \(\xi\) 便得固定 \(\lambda>0\)。所有下界可先按 \(\xi\) 充分小取定。对负 \(\tau\)，H 为奇函数。

## 五　跳权随动与接近零时的导数

本节对每个固定段先取室试验。由于 \(\bar A_\tau\) 可依赖 \(\tau\)，不能直接把固定角的二阶平均移到逆弧长角上。以下只比较一阶量相对起点的增量。记
\[
 X_N=X(s_N,g_N),\quad F_N=F(s_N,g_N),\quad
 \Theta_N=A_N^{-1},\quad \gamma_N=\dot M_N/M_N .
\]
将 (3) 换元到固定标记 y，微分后作 Stieltjes 分部，得到
\[
 M_N \dot B_N=
  \int w(A_N)(\dot F_N-\gamma_N F_N)\,dz+
  M_N\int X_N(\Theta_N(y))\dot A_N(\Theta_N(y))\,dw(y).              \tag{13}
\]
端点不动，不产生边界项。逐 N 的函数光滑至所需阶，w 可由有界变差近似或直接按分布导数使用。

设 \(o_n(1)\) 表固定当前段后令 N 大可任意小的量，容许乘当前段的任意固定常数。由 (5)(6)(9) 及 \(A_N(0)=A\) 有
\[
 \begin{split}
 M\|A_N(\tau)-A\|_\infty&\le C\xi\tau^2+o_n(1)|\tau|,\\
 M\|\dot A_N(\tau)-\dot A_N(0)\|_\infty&\le (C\xi+o_n(1))|\tau|,\\
 M\|\dot A_N(0)\|_\infty&=o_n(1).
 \end{split}                                                        \tag{14}
\]
第二行用到 \(\partial_\tau^2 A_N\) 的**前缀**一致收敛。将 (13) 第一项的权换为 \(w(A)\)，误差至多 \(C\xi\tau^2+o_n(1)|\tau|\)。确实 \(\dot F_N-\gamma_N F_N\) 有一致界，\(\inf A'(z)\ge e^{-a}/M\)，故两权一范数差至多 \(2\operatorname{Var}(w)Me^a\|A_N-A\|_\infty\)。冻结后的积分及其一次参数导均由前缀平均收敛至 H 和 \(\dot H\)，对固定权 \(w(A)\) 用分部积分即可。因此冻结后的**增量**为 \(H(\tau)+o_n(1)|\tau|\)。

(13) 第二项也只比较增量。先把 \(\dot A_N(\tau,\Theta_N(y))\) 换成 \(\dot A_N(0,\Theta_N(y))\)，用 (14) 第二行。再把这里的 \(\Theta_N(y)\) 换成 \(\Theta_0(y)=A^{-1}(y)\)。注意
\[
  |\partial_z\dot A_N(0,z)|\le C A'(z),\qquad
  |A(\Theta_N(y))-A(\Theta_0(y))|\le\|A_N-A\|_\infty .
\]
第一式来自 \(\partial_z A_N=e^{s_N}/M_N\) 和 \(\dot s_N\) 有界。故两次替换在 (13) 的总误差至多 \((C\xi+o_n(1))|\tau|\)，没有用 \(\sup A'\) 的统一界。最后 \(M_N(\tau)/M=1+O(|\tau|)\)，而
\[
 \|X_N(\tau,\Theta_N)-X_{\rm start}(\Theta_0)\|_\infty
                         \le C_n|\tau|
\]
其中 \(X_{\rm start}(\Theta_0)\) 表本段起点的 \(X(s(\Theta_0),g(\Theta_0))\)。先固定角用参数一阶界，再用本段起点 X 的有限 Lipschitz 常数及 (14) 第一行控制换点。此处允许 \(C_n\) 依赖本段，因为还乘有第三行的 \(o_n(1)\)。由此
\[
 M_N(\tau)\dot B_N(\tau)-M\dot B_N(0)
       =H(\tau)+O(\xi|\tau|)+o_n(1)|\tau| .                          \tag{15}
\]
此处高频与跳点之间无需任何相位独立性。

由 \(E_N,K_N\) 在参数 \(C^2\) 中趋近段起点常值，\(\dot B_N\) 有界，\(\dot M_N/M_N\) 有界，(15) 亦给
\[
 M_N(\tau)\dot J_N(\tau)-M\dot J_N(0)
       =\epsilon E\,H(\tau)+O(\xi|\tau|)+o_n(1)|\tau|.
 \tag{16}
\]
固定 \(\xi\) 足够小，再对本段取 N 足够大。因 \(E\ge E_0/2\)，选择 \(\tau=\pm t,\ 0\le t\le d\) 中初始 J 导数非正的一向，就有 \(M_N\,dJ_N/dt\le -c t\) 对 \(t>0\) 成立。若初导恰为零，(16) 仍给严格负二阶起始导。逐 N 的 J 在固定弧长坐标中光滑，按 [1460 复核第四项](audit-return-1460.md) 的外壁跳点切向，加任意小的 \(C^2\) 起点保持扰动，使初导严格负。在初端保留二阶负性，离开初端的闭段靠一阶严格余量。整个闭段遂有严格负的一阶上界，该上界可依段而变。

## 六　回到实际根及单侧极限

固定每段频率、参数化及上述余量后，使用 [1458 穿越稿第二至四节](cross-1458.md) 的避恒等移位退化与正余宽分段提升，保起点、谱、模数及 Gram，取得实际弧。两壁零值与指定原子在实际弧上精确保持，每段只在许可的开子带增加有限表。保 J 严降只需逐段一阶逼近。初端修正及实际误差在每次有限多项要求中可任取小，(5) 中的 \(C^2\) 收敛仅对修正前的室试验使用。取误差满足第三节的 \(\xi_n\)、第二节的单侧余量和所有指定位置及压力预算。这样由归纳可无限接续。

由第三节 \(M\to\infty\) 且 \(|g|\) 一致有界，(3) 给 \(B\to0\)。选 a 充分小，\(z\) 与原共形角之间的固定光滑换元和第三节 \(\int |s|\le 2a+\xi\) 给出 (1)。对任一所列 h，\(h=e^{-s}(h_0+O(\xi))\)，\(ds=e^s ds_0\)，故
\[
 \|h\|_{L^p(ds)}
 \le e^{a(1-1/p)}
       \big(\|h_0\|_{L^p(ds_0)}+C\xi\max(1,L_0)\big).
\]
上确界版本直接取极限。对旋转面积还多出 \(\rho/\rho_0\) 的 \(1/p\) 次方上界，可由图位置接近取到任意近于一。于是按先 a 后 \(\xi\) 的顺序得到 (2) 及所述积分控制，角向读数也由尺度压力一致接近直接得到。

最后证明单侧极限。对每段终点另以 \(\xi_n\) 误差控制 \(e^{-s}\) 的整圈平均。由 (4) 及 \(R(d f)\ge1+c_d f^2\) 得
\[
 \int e^{-s_{n+1}}\ge\int e^{-s_n}
              +c_d\int e^{-s_n} f_n(s_n)^2-\xi_n.
\]
左侧各项不超过 \(e^a\)，故最后一个非负积分趋零。任取固定 \(T>-a\) 及 \(\delta'>0\)，在 \([-a+\delta',T]\) 上该被积函数晚项有严格正下界。由 \(\int(s_n)_+\le a+\xi\) 控制高端尾，先取 n 极限再令 T 增大，得到 \(s_n\to-a\) 于测度。沿段内变化至多 \(d f_n(s_n)+o(1)\)，也趋零于测度。至此得到第三项的测度收敛，几乎处处极限及奇异同胚见第七节。这与 \(\int e^{s_n}\to\infty\) 相容，巨大正倍率集中在角测度越来越小的部分。

本稿没有证明 E 的下确界为零，也没有证明每条实际趋优列都呈现这种单侧极限。它排除的是单靠内壁压力上限、正的内端共形倍率下界和小的对数尺度一范数来恢复内壁紧性的推断。

## 七　角上几乎处处的极限和弧长的奇异分布

上一节的非负积分之和有限，所以对几乎每个 z，
\(e^{-s_n(z)} f_n(s_n(z))^2\to0\)。任何紧区间 \([-a+\delta',T]\) 都只能经过有限次。步长有固定上界，故逐点只能趋于 \(-a\) 或趋于正无穷。后一情形由 \(\int(s_n)_+\le a+\xi\) 和 Fatou 排除至零测集。因段内增量至多 \(d f_n(s_n)+o(1)\)，全程几乎处处收敛到 \(-a\)。

可以再要求 \(\xi_n\le4^{-n}\xi\)，并在每一步同时逼近以下有限多份积分。写 \(\mu_n(dz)=e^{s_n}dz/M_n\)，\(R=R(d)>1\)，令 \(U_n=\{z:s_n(z)>\tfrac12 n\log R\}\)。第 n 段末端对 \(A=U_k^c,\ 0\le k\le n\) 都要求
\[
 \left|\int_A e^{s_{n+1}}-R\int_A e^{s_n}+\int_A D_d(s_n)\right|
                      \le\xi_n .                                   \tag{17}
\]
这些集合在选频之前已定，故能用前缀平均或有界测试的 \(L^1\) 逼近实现。对任意区间 A，同一估计自动有误差 \(2\xi_n\)。这里把第三节前缀平均的绝对误差也取成 \(\xi_n\)，并不要求对任意 Borel 集同时平均。

由 (9) 和 \(\sum 1/M_n<\infty\)，归一弧长映射趋于连续非减函数 \(A_\infty\)，含各段内部。它给出无原子概率测度 \(\mu_\infty\)。对任一正长度区间 I，沿路端点 \(\int_I s_n\) 每步变化至多 \(2\xi_n\)，因为 (4) 的相位增量均值为零。下界 \(s_n\ge-a+\eta_n\) 和 \(\sum_{k\ge n}\xi_k=o(\eta_n)\) 给
\[
                  \liminf_{m\to\infty}\int_I s_m>-a|I|.
\]
若在一个子列上 \(\int_I e^{s_m}\) 有界，则 \((s_m)_+\) 在该子列上一致可积，与几乎处处极限矛盾。故 \(\int_I e^{s_m}\to\infty\)。由 (17) 的区间版本
\[
 \int_I e^{s_{n+1}}-c|I|\ge
          R\left(\int_I e^{s_n}-c|I|\right)-2\xi_n .
\]
从足够晚的一项开始迭代，得 \(\liminf R^{-n}\int_I e^{s_n}>0\)。又 \(M_n\le C R^n\)，所以 \(\mu_\infty(I)>0\)，\(A_\infty\) 为严格递增的同胚。

另一方面 \(|U_n|=O(1/n)\)，\(\int_{U_n^c} e^{s_n}\le R^{n/2}\)。从第 n 步起对固定 \(U_n^c\) 用 (17) 的上界，除以 \(M_m\ge c' R^m\)，令 \(m\to\infty\)，得到 \(\mu_\infty(U_n^c)\le C R^{-n/2}\)。此处 \(s_n\) 逐项实解析，水平集非全圆时有限，若是全圆则集合为全或空，故无原子性足以通过这一步。取 \(n=2^k\) 的子列，\(\limsup_k U_{2^k}\) 的 Lebesgue 测度为零，\(\mu_\infty\) 测度为一。故这个同胚的分布导数纯奇异。

再由 g 的一致可和增量得连续极限 \(g_\infty\)，取 \(\xi\) 足够小时它在某个开段非零。因 \(A_\infty\) 严格递增，w 的可数个不连续点的原像是零测集。若 w 只几乎处处为正，也可在 \(g_0\ne0\) 的一小段用第四节所取的正连续点及 \(A_\infty\) 与恒等映射接近来保证积分严格正。于是支配收敛给全程
\[
                 \frac L{L_0}B\longrightarrow
               \int w(A_\infty(z))F(-a,g_\infty(z))\,dz>0 .
\]
可见归一读数的消失恰随周长倒数，而全部未归一压力上界可以保持。
