# 第 1533 轮　任意凸比较环中的带权传播和对手的公开部分

[变权法导](weighted-1533.md) · [矩阵](matrix-1533.md) · [固定异对间隙](gap-641.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　跟随等位面的权

取任意正曲率光滑凸对 \(A\Subset B\)。本节 h 用内零外一，在环中调和，\(w=|\nabla h|,\ n=\nabla h/w,\ \Sigma_t=\{h=t\}\)。由[1528](curvature-1528.md)按 \(1-h\) 使用，所有层正曲率，在整个闭环有统一正下界。记
\(\Psi_t:\partial A\to\Sigma_t\) 为速度 \(n/w\) 的光滑流。它推送 \(w\,dS\) 到各层 \(w\,dS\)，因为 \(\operatorname{div}(wn)=0\)。等价地沿速度方向 w 的对数导数与面积元的对数导数互为相反数。记 \(M=\int_{\partial A}w\)，\(d\mu=w\,dS/M\) 于 A 壁。

取任意实 \(f\in C^1(\partial A)\)，\(f_t=f\circ\Psi_t^{-1}\)。由[变权法导 (6)](weighted-1533.md)，对任何 A 外光滑至壁的出射 Helmholtz 场 V，令 \(g=|V|^2\)，
\[
 \frac d{dt}\int_{\Sigma_t} e^{f_t} w g
       =\int_{\Sigma_t} e^{f_t}\partial_n g
       \le-\int_{\Sigma_t} e^{f_t}
                     \sigma(\kappa_1,\kappa_2,\nabla_{\Sigma_t} f_t)\,g.
\]
这里要求每个点梯度对应的矩阵首零点都大于一。因而
\[
      e^{D(f)}\int_{\partial A} e^f(g\circ\Psi_1)\,d\mu
                \le \int_{\partial A}e^f g\,d\mu,\qquad
   D(f)=\int_0^1\min_{\Sigma_t}
      \frac{\sigma(\kappa_1,\kappa_2,\nabla_{\Sigma_t} f_t)}{w}\,dt . \tag{7}
\]
若 f 随 t 变化，则在指数被积式中减去沿流导数即可。

对固定 A,B 有常数 \(C,\eta>0\)，每个 \(\|\nabla_{\partial A}f\|_\infty\le\eta\) 的 f 都允许，且
\[
                  D(f)\ge D(0)-C\|\nabla_{\partial A} f\|_\infty^2 . \tag{8}
\]
一项直接验算如下。在[矩阵稿](matrix-1533.md)记号下取 \(y\) 为 b 零的极小列。奇槽全零，故 \(\Re\sum\bar b y_{m+1}\bar y_m=0\)。\(y_0=1,\ Q_0(y)\le H\)，于是 \(\|y\|_X\) 一致有界。把任一同零槽列写成 \(y+v,\ v_0=0\)。\(Q_0(v)\ge2\min(\kappa_1,\kappa_2)\|v\|_X^2\)，含 b 项中交叉项至多 \(4|b|\|y\|_X\|v\|_X\)，二次项至多 \(2|b|\|v\|_X^2\)。小 b 时后者可吸收一半，交叉项至多再损失 \(C|b|^2\)。同样估计对 b 乘 \([0,1]\) 的因子保持尾部正定，故首零点大于一。流的导数和逆导数有界，w 下界正，得 (8)。

## 二　实际公开片的有向改进

设真件为 A，对手 O 任意合法。只要求 P 是 \(\partial B\) 上从两件无界公共外域可接近的对手壁可测部分。这里 B 可以只是测试面，允许 O 的其余部分横交 A 或产生隐藏口袋。设
\(E=\Psi_1^{-1}P,\ p=\mu(E)\)。若同测，取 \(V=u_A^s\)，内壁及 P 两处模一，由 (7)–(8)
\[
  e^{D(0)-C\|\nabla f\|_\infty^2}
                    \frac{\int_E e^f\,d\mu}{\int e^f\,d\mu}\le1.    \tag{9}
\]
若 \(0<p<1\)，存在光滑 F 使 \(\int_E F\,d\mu-p\int F\,d\mu>0\)，例如在 \(L^1(d\mu)\) 中以光滑函数逼近 \({\bf1}_E\)，极限协差为 \(p(1-p)\)。取 \(f=\epsilon F\)。比值相对于 p 的增长是一阶严格正量，指数损失至多二阶。因此对任何非平凡公开部分，同测都要求
\[
                        p<e^{-D(0)} .
\]
且由固定 F 和固定小正 \(\epsilon\) 得到严格超出这个标量检验的一段范围。具体地，选一个测度 \(e^{-D(0)}\) 的部分 E，用这样的 f 时 (9) 左侧严格大于一。任意从 E 删去充分小正测度的部分，仍违反 (9)，却已通过 \(e^{D(0)}p\le1\)。可在 B 壁上取带光滑边的面积片按光滑正权连续扫过所需值，例如由正曲率 Gauss 映射拉回球帽。这是对**给定 A,B 与公开部分的判据**的比较，不声称不存在另选测试壁的旧证法。若 B 为解析壁并能在 A 外沿整壁延拓，则仅用正面积公开片有时已可得到整壁，应用前应先检查该情形。

## 三　允许真件本身非凸

若真件 I 非凸，取 \(I\subset A\)，记 \(G=\partial A\setminus\bar I\)。V 改为 \(u_I^s\)，若有 \(\|u_I\|_{L^2(\partial A)}\le X\)，例如[641](gap-641.md)使用真实辅助压力和正的间隙常数，则 (7) 给
\[
 e^{D(f)}\int_E e^f d\mu
   \le\int_{\partial A} e^f d\mu
       +\frac{\|w e^f\|_{L^\infty(G)}}{M}(2\sqrt{|G|}X+X^2).
\]
这里不需 \(u_I\) 在 A 的整个壁上为零。也可直接用实际 \(g|_{\partial A}\) 作右端。两件都允许非凸，必须核查 P 的可达性和真件到辅助面间的误差，不从点源自由度推断任意单束资料。
