# 第 322 轮　凸外壁的完整入射相位与纵向测度

[第 319 轮凸顶图](convex-319.md) · [轴向偏角](gaps-319.md) · [全壁复相位](phase-314.md)

## 1　带内结论

波数一。沿任意序列 \(L\to\infty\)，设紧凸体 \(H\) 的直径端点为 \(0,Le\)，\(e\) 为单位向量。取实单位入射方向 \(d\)，选轴的正向使 \(\beta=d\cdot e\ge0\)。记
\[
 \theta=\sqrt{1-\beta^2},\qquad
 R=\max_{x\in H}|x-(e\cdot x)e|\ge\pi/2,\qquad
 T_*=\min(L,\theta^{-2}),\qquad \ell=\log(T_*/R^2).
\]
若 \(\theta=0\)，约定 \(\theta^{-2}=R/\theta=+\infty\)。设 \(q\) 是支于 \(H\) 的有限复测度，满足
\[
 \Phi*q(x)=p(x)\quad(x\in\partial H),\qquad
 \Phi(x)=\frac{e^{i|x|}}{4\pi |x|},\quad p(x)=e^{id\cdot x},\qquad
 S=\frac{\|q\|_{\rm TV}}{4\pi}\le C\,\frac L{\log L}.                    \tag{1}
\]
等式按单层积分理解，只需在下文各顶图上按投影面积几乎处处成立。允许 \(q,H,d\) 随序列变化。若来自原题的参考件 \(D\)，则 \(q=\partial_\nu U_D\,dS\)，法向指向外域，单层表示为 \(U_D=p-\Phi*q\)。同测时公共无界外域的填充体边界给出 (1) 的零迹输入。

有只依赖 \(C\) 的 \(c>0\)，充分大时 \(\ell\ge c\log L\)。对任意固定 \(\chi\in C_c^\infty((0,1);\mathbb C)\) 有
\[
 \boxed{\quad 4\pi L\int_0^1\chi(t)\,dt
    =\ell\int_H\chi(y_z/L)e^{-id\cdot y}\,dq(y)+o(L),
        \qquad y_z=e\cdot y .\quad}                                     \tag{2}
\]
§5 给出 \(O_\chi(S)\) 余项。测度保留复相位，未要求源点距顶图有统一下界。这里只测轴向开区间内部，(2) 本身没有去掉端点截断。

## 2　投影面积平均与靠近源的窄带

将 \(\chi\) 向全实线补零。按[第 319 轮 §2](convex-319.md)，取正交标架 \(e,w,n\)，其中 \(z_*e+Rw\) 为达到最大横距的点。所有 \(y\in H\) 都有 \(0\le y_z\le L\)，否则到某个直径端点的距离大于 \(L\)。取 \(0<\epsilon<1/8\) 使 \(\operatorname{supp}\chi\subset(\epsilon,1-\epsilon)\)，写
\[
 I=[\epsilon L,(1-\epsilon)L],\qquad J=[\epsilon R/4,\epsilon R/2],
 \qquad b=|J|=\epsilon R/4.
\]
投影到 \(e,w\) 平面后，三角形顶点为 \((0,0),(L,0),(z_*,R)\)。由凸性，投影包含这三点张成的整个三角形。故对 \(u\in J\)，投影的纵区间至少包含 \([\epsilon L/2,(1-\epsilon/2)L]\)。定义 \(+n\) 侧顶图
\[
 X(z,u)=ze+uw+f(z,u)n\in\partial H ,
\]
即在固定 \(z,u\) 处取 \(n\) 坐标的最大值。固定 \(u\) 时 \(f\) 凹，\(|f|\le R\)，于 \(I\) 上 Lipschitz，右导数 \(p_0=f_z\) 的单调代表满足
\[
              \|p_0\|_\infty+\operatorname{Var}_I p_0
                         \le C_\epsilon R/L .                            \tag{3}
\]
这直接来自两端留出的长度及凹性，不需要外壁曲率界。

固定 \(y\in H\)，记 \(s=z-y_z,\ h=X-y-se,\ r=(s^2+|h|^2)^{1/2}\)，\(d_\perp=d-\beta e\)。写
\[
 \phi=r-\beta s-d_\perp\cdot h,\qquad
 K_u(y)=\int_I \chi(z/L)\frac{e^{i\phi}}r\,dz,\qquad
 K_\chi(y)=\frac1b\int_J K_u(y)\,du .
\]
这里 \(|h|\le2R\)，\(r\ge\sqrt{s^2+(u-y_u)^2}\)，\(y_u=w\cdot y\)。对任意投影面积 \(A\) 的可测区域，后一个平面距离倒数的积分至多 \(2\sqrt{\pi A}\)，由等面积圆盘比较即得。因此与有限测度 \(q\) 交换积分绝对合法。将 (1) 乘 \(4\pi e^{-id\cdot X}\chi(z/L)\)，按 \(dz\,du/b\) 积分，恰得
\[
        4\pi L\int_0^1\chi=\int_H e^{-id\cdot y}K_\chi(y)\,dq(y).           \tag{4}
\]

在 \(|s|\le R\) 用面积界，在 \(|s|>R\) 用 \(r\ge|s|\)，得
\[
            |K_\chi(y)|\le C_{\epsilon,\chi}(1+\log(L/R)).
\]
固定一份非负、积分一的截断，(1)、(4) 先迫 \(\log(L/R)\gtrsim_C\log L\)，尤其 \(R/L=o(1)\)。

对 \(0<\delta<1\) 切出 \(J_{\rm bad}=\{u\in J:|u-y_u|<\delta R\}\)。近段投影面积至多 \(4\delta R^2\)，远段的宽度至多 \(2\delta R\)，所以
\[
 \frac1b\int_{J_{\rm bad}}|K_u(y)|\,du
       \le C_{\epsilon,\chi}\big(\sqrt\delta+\delta\log(L/R)\big).           \tag{5}
\]
以下先固定 \(\delta\)，在其余横坐标上有 \(\delta R\le |h|\le2R\)。

## 3　前向振荡的两个尺度

固定上述好横坐标。近段 \(|s|\le R\) 花 \(O_\delta(\|\chi\|_\infty)\)。对其余区间，
\[
 \phi'=\frac sr-\beta+\left(\frac{h\cdot n}r-d\cdot n\right)p_0
 \quad\text{几乎处处}.                                                   \tag{6}
\]
在 \(T\le |s|\le2T\) 的单侧子区间，\(R\le T\le L\)，幅度 \(\chi(z/L)/r\) 的上界和总变差均为 \(O_{\epsilon,\chi}(1/T)\)。若 \(|\phi'|\ge m>0\) 且其有界变差代表的总变差至多 \(V_1\)，则该区间积分的模至多
\[
            \frac{C_{\epsilon,\chi}}{T}
               \left(\frac1m+\frac{V_1}{m^2}\right).                      \tag{7}
\]
确实，对 \(e^{i\phi}\) 的导数配上幅度除以 \(i\phi'\)，作有界变差分部积分即可。该界允许用子区间与 \(I\) 的交。反向 \(s\le-R\) 有 \(s/r\le-1/\sqrt5\)，由 (3)、(6) 及 \(R/L=o(1)\)，可取固定正 \(m\) 且 \(V_1=O_\epsilon(1)\)。分二进区间求和总共 \(O_{\epsilon,\chi}(1)\)。

在正段 \(T\le s\le2T\) 写
\[
 \phi'=1-\beta-D+E,\qquad
 D=1-\frac sr=\frac{|h|^2}{r(r+s)},\qquad
 E=\left(\frac{h\cdot n}r-d\cdot n\right)p_0 .
\]
用 \(\|g\|_*=\|g\|_\infty+\operatorname{Var}g\) 表示本段上的界。有绝对 \(c_0>0\) 使
\[
 \begin{aligned}
 D&\ge c_0\delta^2 R^2/T^2,\qquad \|D\|_*\le C_\epsilon R^2/T^2,\\
 \|E\|_*&\le C_\epsilon(R/T+\theta)R/L,\qquad
 \theta^2/2\le1-\beta\le\theta^2 .
 \end{aligned}                                                          \tag{8}
\]
第一行用 \(\|h/s\|_*\le C_\epsilon R/T\)，且函数 \(a\mapsto1-(1+|a|^2)^{-1/2}\) 的梯度模不超过 \(|a|\)。第二行用 (3) 和 \(\|h/r\|_*\le C_\epsilon R/T\)。负段的变差界也由同样的 \(h/|s|\) 估计得出。

设
\[
 A=\min(L,R^2,R/\theta),\qquad B=\max(\theta^{-2},R/\theta).
\]
分别取足够小的 \(c_\epsilon>0\) 和足够大的 \(C_\epsilon'>1\)。把正段除去下列两部分。

* \(R\le s\le c_\epsilon\delta^4 A\)。在截到此范围的每个二进段上，\(\theta T/R\) 和 \(T/L\) 均至多 \(c_\epsilon\delta^4\)。将 \(1-\beta\) 和 \(\|E\|_*\) 除以 \(R^2/T^2\)，所得上界分别为 \((\theta T/R)^2\) 和 \(C_\epsilon(1+\theta T/R)T/L\)。由 (8) 可取 \(m=c_0\delta^2 R^2/(2T^2)\)，\(V_1\le C_\epsilon R^2/T^2\)。式 (7) 给每段至多 \(C_{\epsilon,\chi}\delta^{-4}T/R^2\)，求和为 \(O_{\epsilon,\chi}(1)\)，因为 \(A\le R^2\)。
* \(C_\epsilon' B\le s\le L\)。只在 \(\theta>0\) 时有可能非空。由 \(R/T\le\theta/C_\epsilon'\) 和 \(R/L\le R/T\)，(8) 给 \(m=\theta^2/4,\ V_1\le C_\epsilon\theta^2\)。每段至多 \(C_{\epsilon,\chi}/(T\theta^2)\)，从 \(C_\epsilon' B\) 起二进求和仍为 \(O_{\epsilon,\chi}(1)\)。

剩下区间按 \(ds/s\) 的长度至多
\[
  \log\frac{\min(L,B)}{A}+O_\epsilon(1+|\log\delta|)
                  =\ell_++O_\epsilon(1+|\log\delta|).                   \tag{9}
\]
这里 \(A\le\min(L,B)\)，\(\ell_+=\max(\ell,0)\)。当 \(\theta R\le1\)，\(A=\min(L,R^2)\)，\(\min(L,B)=T_*\)。当 \(\theta R>1\)，\(A=\min(L,B)\)，\(\ell<0\)。因此连同 (5)，
\[
 \sup_{y\in H}|K_\chi(y)|
     \le \|\chi\|_\infty\ell_+
          +C_{\epsilon,\chi}\delta\log L+O_{\epsilon,\chi,\delta}(1).
\]
对前述固定积分一的非负截断，由 (1)、(4) 左端至少为 \((\log L)/C\)。先固定足够小的 \(\delta\)，再取 \(L\) 足够大，即得
\[
            \ell\gtrsim_C\log L,\qquad
            R^2/L\le e^{-\ell},\qquad \theta R\le e^{-\ell/2}.             \tag{10}
\]

## 4　保留主项的复相位

此时 \(R^2<T_*\)，在剩下的正段中保留 \(R^2\le s\le T_*\)，以外按 (9) 只多出 \(O_\epsilon(1+|\log\delta|)\) 的对数长度。积分仍只在 \(z\in I\) 的部分使用顶图。在保留段上
\[
 0\le r-s\le 2R^2/s,\qquad
 |r^{-1}-s^{-1}|\le2R^2/s^3,\qquad
 |\phi|\le 2R^2/s+\theta^2 s+2\theta R .
\]
故将 \(e^{i\phi}/r\) 换成 \(1/s\) 的积分误差至多
\(C_\chi(1+\theta^2 T_*+\theta R\,\ell)=O_\chi(1)\)，用到了 (10)。最后由补零截断的 Lipschitz 界，
\[
  \int_{R^2}^{T_*}\chi((y_z+s)/L)\,\frac{ds}{s}
          =\chi(y_z/L)\ell+O_\chi(T_*/L).
\]
左边可以写满整段，因 \(z\notin I\) 时截断为零。此估计对 \(y_z\) 到轴段两端没有净距要求。

因此在好横坐标上 \(K_u(y)=\chi(y_z/L)\ell+O_{\epsilon,\chi,\delta}(1)\)。在坏带还需计入被替换的常项，其平均代价至多 \(C_{\epsilon,\chi}\delta\log L\)。合用 (5)，先令 \(L\to\infty\)，再令 \(\delta\downarrow0\)，得到
\[
       \sup_{y\in H}|K_\chi(y)-\chi(y_z/L)\ell|=o(\log L).
\]
由 (1)、(4) 即得 (2)，没有先对法导相位取绝对值。

## 5　积分误差的加强

也可在 (10) 得到后，对每个 \(u\ne y_u\) 取 \(\delta_u=\min(1,|u-y_u|/R)\) 代替固定 \(\delta\)。上述好带估计同样允许 \(\delta_u=1\)。在 \(|s|\le R\) 上以 \(2\operatorname{arsinh}(1/\delta_u)\) 控制距离倒数的积分。在正段，§3 小端截在 \(c_\epsilon\delta_u^4 A\)，故两端振荡估计均与 \(\delta_u\) 无关，(9) 和 §4 给
\[
       |K_u(y)-\chi(y_z/L)\ell|\le C_{\epsilon,\chi}(1+|\log\delta_u|).
\]
即使小端截点低于 \(R\)，(9) 仍是上界。右侧对 \(u\in J\) 的平均一致有界，因为 \(\int_0^1|\log t|\,dt=1\) 且 \(b=\epsilon R/4\)。因此 (2) 的余项可取 \(O_\chi(S)\)，其中 \(\epsilon\) 随固定截断选定。没有对趋向常数一的截断列声称一致误差。

本稿为纸笔推导。它给出长轴内部的复测度约束，未处理剩余端点的有号质量，也未证明一般同测排除。
