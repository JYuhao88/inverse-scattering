# 第 1363 轮　沿抛物面的壁压差与旋量耗散是同一个二次型

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [647 逐面零流量](parabola-647.md) · [1301 调制场](pressure-1301.md) · [1362 收窄截断](cut-1362.md)

## 一　壳内的精确恒等式

取任意光滑 \(I\Subset O\)，原点在 I 中，\(\Omega=O\setminus\bar I\)。先只假定 \(U\in H^1_0(\Omega;\mathbb C)\) 满足 \((\Delta+k^2)U=0\)，令 \(q=\partial_\nu U\)，两壁均取实体外法向。记
\[
 r=|x|,\quad n=x/r,\quad t=d\cdot x,\quad \mu=n\cdot d,\quad
 s=r+t,\quad \tau=r-t,\quad \gamma=n\cdot\nu,\quad z=d\cdot\nu .
\]
记 \([b]=\int_{\partial O} b|q|^2-\int_{\partial I} b|q|^2\)。取 \(f=e^{-ikt}U,\ p=\nabla f\)，设
\[
 S=2\Re(\overline{d\cdot p}\,p)-d|p|^2,\quad
 E=\tfrac12(|p|^2+n\cdot S),\quad
 T=|\nabla U-n\partial_r U|^2,\quad
 W=|\nabla U-d\partial_t U|^2.
\]
E 非负，且壁上 \(S\cdot\nu=z|q|^2\)。取实 \(C^2\) 函数 H、实 \(C^1\) 函数 c，均仅依赖 s，写 \(v=-H',w=-c'\)。则
\[
 \boxed{\quad
 [H\gamma+c z]=
 \int_\Omega\left\{2(H/r+v)T+2wW-2(v+w)E
                        -\Delta(H/r)|U|^2\right\}dx .\quad}          \tag{1}
\]
其中
\[
            \Delta(H/r)=2(-s v'+\mu v)/r^2.                         \tag{2}
\]
尤其 c 可取 H，也可独立取常数或零。

证明。由 \(\Delta f=-2ik\partial_t f\) 有 \(\operatorname{div}S=0\)，又
\[
                (n+d)\cdot S=2E-2W .
\]
用[1362 截断稿式 (3)](cut-1362.md)的 Rellich 恒等式，取
\(V=H(n-d)\)。因 \((n+d)\perp(n-d)\)，其半散度恰为 \(H/r\)，不含 H 的导数。\(DV\) 的对称部分为
\[
       (H/r)(1-nn^\top)-v(nn^\top-dd^\top).
\]
这给出 \([H(\gamma-z)]\)，体项为 \(2(H/r+v)T-2vW-\Delta(H/r)|U|^2\)。再加 \([(H+c)z]=-\int_\Omega(v+w)(n+d)\cdot S\)，即得 (1)。式 (2) 用 \(\Delta(1/r)=0,\ |\nabla s|^2=2s/r,\ \Delta s=2/r\)。

## 二　E 的两个读法

第一，取 [1340](spin-1340.md) 的 Pauli 矩阵和单位列 a，\(\Sigma(d)a=a\)。另取它们的逐项复共轭矩阵和列。两套都作用在**同一个** U 上，不对 U 取共轭。令
\[
        \psi_\pm=(\Sigma_\pm(\nabla)-ik)U a_\pm,\qquad
        \alpha_\pm=\tfrac12(1+\Sigma_\pm(n))\psi_\pm .
\]
则
\[
                       E=\tfrac12(|\alpha_+|^2+|\alpha_-|^2).        \tag{3}
\]
确实 \(\psi_\pm=e^{ikt}\Sigma_\pm(p)a_\pm\)。两套 Pauli 乘法的叉积项反号，且 \(a_\pm^*\Sigma_\pm(b)a_\pm=d\cdot b\)。所以 \(|\psi_\pm|^2\) 的平均为 \(|p|^2\)，\(\psi_\pm^*\Sigma_\pm(n)\psi_\pm\) 的平均为 \(S\cdot n\)，即 (3)。反号的一套等价于把空间、方向、场及源同时作镜面坐标反射，在反射坐标中使用原式。若 U 是单束真场，两个列都消掉入射，且同为出射。

第二，固定 s 的面积参数取 \(d\tau\,d\varphi\)，\(\varphi\) 为方位角，\(dx=(r/2)ds\,d\tau\,d\varphi\)。在几乎每张抛物面上
\[
 k^2\int_{\Omega_s}|U|^2\,d\tau\,d\varphi
        \le\frac2s\int_{\Omega_s}r E\,d\tau\,d\varphi.              \tag{4}
\]
事实上 \(2E\ge |(n+d)\cdot p|^2/(1+\mu)\)，余项是 \(1-\mu\) 乘 p 在垂直于 n 和 d 方向的分量模平方。这由在 d 方向和 n 的横投影方向配方得到。另一方面 \(\partial_s f=r(n+d)\cdot p/(2s)\)。将 U 补零后用实权 \(\chi(s)\bar U\) 对方程取虚部，因 s 梯度的平方为 \(2s/r\)，
\[
 s\int_{\Omega_s}\big(\Im\bar f f_s+k|f|^2/2\big)\,d\tau\,d\varphi=0.
\]
该式左边分布导数为零，又在充分远处为零。由 Cauchy 不等式即有 (4)。这个读法只需齐次 Dirichlet 模，不需外部源条件。

## 三　消去零阶误差

设 H 非负，\(v,w\ge0\)，且 H 在零附近为常数。定义
\[
       L(s)=v+w+\frac4{k^2s^2}\big\{s(-v')_+ +v\big\}.
\]
其中最后项在零附近取零。则
\[
 [H\gamma+c z]+2\int_\Omega L(s)E\ \ge\
       2\int_\Omega\big((H/r+v)T+wW\big).                           \tag{5}
\]
由 (2)，对每个 s，\(\Delta(H/r)\) 的正部至多 \(2\{s(-v')_+ +v\}/r^2\)。乘体积元，再用 \(r\ge s/2\) 和 (4) 即得 (5)。若 H 在对应一块开壳的区间严格为正，U 又是连通内件外域的一束物理场，则右侧严格为正。否则全部角导数在开集为零，解析延拓至无穷远与单束矛盾。

**关键限制。** (5) 的损失全部落在 E 上。把它用于物理对时，必须在同一壳内取得至少这么大的出射耗散。[本轮应用](front-1363.md)给出一种实现。没有用两壁压力的任意有限样本代替零迹。
