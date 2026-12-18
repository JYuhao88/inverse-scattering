# 第 365 轮　任意固定障碍物对的纵向宽度与横向间距

[第 168 轮半平面指数界](support-168.md) · [第 234 轮开口](aperture-234.md) · [第 235 轮隐藏层](hidden-235.md)

## 1　结果

原题任意不同对，同一给定 \(k,d\) 下真同测。记 \(\pi\) 为到 \(d^\perp\) 的投影。沿用第 168 轮 \(H,T,T_i,q_i\)，令 \(d\nu\) 为两隐藏片上 \(|q_i|\,dS\) 之和，重叠处计两遍。选择 \(e\perp d\) 单位，设
\[
 u_y=h_H(e)-e\cdot y,\quad g=\min_{y\in T}u_y>0,\qquad
 D_\perp=\operatorname{diam}\pi T,\quad
 L=\max_{y,a\in T}\frac{|d\cdot(y-a)|^2}{u_y+u_a}.
\]
已有接触约化和隐藏层表示，故上述严格间距对每个这样的 \(e\) 成立。则存在**同一个** \(a\in T\) 使
\[
 \boxed{\quad
  2\sqrt2\pi\ \le\
      \int_T\frac{\exp(-k\gamma_a(y))}{u_y}\,d\nu(y),\qquad
 \gamma_a(y)^{-1}=3\left(
 \frac1{u_y}+\frac{|\pi(y-a)|}{u_y^2}+\frac1{u_a}
       +\frac{2|d\cdot(y-a)|^2}{u_y^2 u_a}\right).\quad}             \tag{1}
\]
特别
\[
       \boxed{\quad
       \nu(T)\ge 2\sqrt2\pi g\,
          \exp\left(\frac{k g^2}{3(2g+D_\perp+4L)}\right).\quad}      \tag{2}
\]
逐点用 \(u_y,u_a\ge g\) 即得。最粗地 \(L\le(\operatorname{diam}T)^2/(2g)\)，对于总量这也严格改进第 168 轮 \(g^3/[8\sqrt2(g+\operatorname{diam}T)^2]\) 的指数系数。若支撑点附近沿光向有二次分离，指数在小间距时提高一阶，见 §4。允许口袋、任意重数和捕获。

更一般地，在 \(d^\perp\) 取任意与 \(\pi\operatorname{int}H\) 相交的无界连通开集 \(\Omega\)，并取
\[
                   u_y=\operatorname{dist}(\pi y,\Omega),\quad
                   g=\min_T u_y>0.
\]
(1)–(2) 同样成立。这允许路径弯曲并穿过非凸投影的缺口。半平面版本取
\(\Omega=\{X:e\cdot X>h_H(e)-\epsilon\}\)，再令 \(\epsilon\downarrow0\)，用 \(a\) 的紧性即可。一般版只用一个固定开集，不能对各源分别优化成不同的开集。

## 2　共同零根必须到达相对截断

记实层 \(d\mu=\sum_i q_i dS|_{T_i}\)，\(X\in\Omega,\ z=s+i\tau\)，
\[
 b_y=s-d\cdot y,\qquad \rho_y=|X-\pi y|,\qquad
 Q_y=\rho_y^2+(b_y+i\tau)^2,\qquad r_y^2=Q_y .
\]
复化 \(X\) 时用双线性平方。取同一连续根行，考察
\[
  e^{ikz}=(4\pi)^{-1}\int e^{ikr_y}r_y^{-1}\,d\mu,\qquad
  e^{-ikz}=(4\pi)^{-1}\int e^{-ikr_y}r_y^{-1}\,d\bar\mu .             \tag{3}
\]
在 \(\Omega\cap\pi\operatorname{int}H\) 每条纵线上取 \(H\) 的末端，公开零迹给实解，因该线在投影上避开 \(T\)。只在无界公共外域取极限。第二式来自完整复零迹。

为避免任意紧集的根符号族不紧，先用有限多个闭球覆盖 \(T\)，其并 \(K\) 包含于 \(T\) 的小于 \(g/2\) 的加厚内。要求根连续于整个 \(K\)，允许各连通分量不同号，且
\[
               \min_{y\in K}|Q_y|/\rho_y^2\ \ge\ 1/2.               \tag{4}
\]
这次用各源点自己的横距截断。所有实起根仍适用。因 \(|\Im r_y|\le|\tau|\)，用 (3) 中左侧模较大的一式得
\[
             1\le(4\pi)^{-1}\int |r_y|^{-1}\,d\nu
                 \le \frac{\sqrt2\,\nu(T)}{4\pi\operatorname{dist}(X,\pi T)} .
\]
故 \(X\) 一致有界，\(z\) 也一致有界，否则分母 \(|r_y|\) 一致趋于无穷。

至少有一个解使 (4) 取等。否则按第 168 轮 §3 的开投影证明，全体解在投影紧子集上方紧。具体地，极限时 \(|Q_y|\) 一致离零，用相邻参数的近一比值根搬运，有限个分量只给有限种符号。每份根在参数邻域给全纯图。固定 \(X\) 时，若两式同时在某个 \(z\) 小盘恒等，则沿任一射线延伸，在有限端点由上述紧性和截断严格性可再续，矛盾于 \(z\) 有界。因此纤维有限。局部对非恒零的一式作 Weierstrass 预备，另一式取余，再取结式。截断严格性使这些小邻域内无需再加实不等式，投影局部为有限个实解析零集的并。由恒等定理其内部相对闭，起始开集将迫使覆盖无界 \(\Omega\)，矛盾。

令覆盖厚度趋零。取等点 \(a_j\in K_j\) 随所选 \(X_j,z_j\) 一同取收敛子列，极限给 \(a\in T,\ X\in\bar\Omega,\ z=s+i\tau\)。有
\[
 |Q_a|=\rho_a^2/2,\quad |Q_y|\ge\rho_y^2/2,\quad
 4\pi\le\int_T |r_y|^{-1}e^{-k(|\tau|-|\Im r_y|)}\,d\nu(y).           \tag{5}
\]
只取不含根号正负的模估计极限，均匀离零。不宣称这些可能来自不同分支的极限符号能在 \(T\) 上连续拼接。

## 3　保留同一接触源点

写 \(t=|\tau|\)。把 \(|Q_a|^2\) 展开为
\[
        (\rho_a^2-t^2)^2+2(\rho_a^2+t^2)b_a^2+b_a^4=\rho_a^4/4 .
\]
故 \(\rho_a/\sqrt2\le t\le\sqrt{3/2}\rho_a,\ |b_a|\le\rho_a/\sqrt{12}\)。令 \(r_y=A+iB\)，有
\[
 (t^2-B^2)(t^2+A^2)=t^2\rho_y^2,\qquad A^2\le\rho_y^2+b_y^2 .
\]
因此用 \(b_y^2\le2|d\cdot(y-a)|^2+\rho_a^2/6\)，
\[
 \begin{aligned}
 (t-|B|)^{-1}
 &\le\frac{2}{\rho_y^2}\left(t+\frac{\rho_y^2+b_y^2}{t}\right)\\
 &\le\frac{3}{\rho_y^2}
     \left(\rho_a+\frac{\rho_y^2+2|d\cdot(y-a)|^2}{\rho_a}\right)
 \le\gamma_a(y)^{-1}.
 \end{aligned}
\]
第二步用 \(2(\sqrt{3/2}+\sqrt2/6)<3\)。末步先用 \(\rho_a\le\rho_y+|\pi(y-a)|\)，再用各自下界 \(\rho_y\ge u_y,\rho_a\ge u_a\)。以此和 \(|r_y|\ge u_y/\sqrt2\) 代入 (5) 得 (1)。

## 4　实几何上的后果

若某 \(b\in\mathbb R,\ R>0\) 满足
\[
          |d\cdot y-b|^2\le R(h_T(e)-e\cdot y)\quad (y\in T),
\]
则 \(L\le2R\)。例如隐藏集在半径 \(R_0\) 的球内且触其 \(e\) 向支撑点，取 \(b\) 为球心纵坐标，\(R=2R_0\) 即可。更一般地若唯一支撑点处壁有正定第二基本形式（外凸约定），局部二次估计及其余紧集上的正间隙也给这样的 \(R\)。此时 (2) 直接给出
\[
       k g^2\le 3(2g+D_\perp+8R)
           \log\!\left(\frac{\nu(T)}{2\sqrt2\pi g}\right).             \tag{6}
\]
在 \(D_\perp,R,g\) 有统一上界且 \(\nu(T)\le C(1+k)^p\) 的任意同测候选族，上式要求
\(g=O(\sqrt{\log k/k})\)。事实上 \(g<1/k\) 时已足够，否则对数至多 \(O(\log k)\)。这是对所有满足预算的单独候选的约束，不假设已有真匹配可扰动。若 \(g\) 固定而 \(\nu\) 可能指数大，仍无矛盾。对一般几何还可在 (1) 保留同一个未知 \(a\) 再取最大，不必立即退到总量。尚未推出任意给定频率的无条件唯一性。
