# 第 647 轮　全差室上的抛物坐标与出射能量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [646 三组截面](volume-646.md) · [458 径向乘子](scalar-458.md) · [159 整室投影](dominant-159.md) · [381 单端竖段](endflux-381.md)

## 一　固定一件，从真实压力读出另一件能占多少体积

记 \(p=e^{ikd\cdot x},\ u=p+V\) 为任一给定合法件 \(I\) 的真实总场。对任一不同同测件 \(O\)，令 \(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\)，
\(\Omega=\operatorname{int}H\setminus\bar I\)。允许非凸、相交及隐藏口袋。任取中心 \(c\)，平移至原点，除去入射常相位。设
\[
 r=|x|,\quad \omega=x/r,\quad z=d\cdot x,\quad
 s=r+z,\quad t=r-z,\quad B=e^{-ikr}V,\qquad
 g=\frac{st}{s+4t+16/(k^2t)},\quad W_k=\frac{4g}{s+t}.
\]
在轴上取权为零。对任意可测 \(L\subset(0,\infty)\)，有
\[
 \boxed{\displaystyle
 k^2\int_{\Omega\cap\{s\in L\}}W_k\,dx
       \le\int_{\Omega\cap\{s\in L\}}|\nabla B|^2\,dx.}             \tag{1}
\]
可对任意差室单独用。特别是 \(L=(0,\infty)\) 不必排除内壁任何邻域，而且右侧可扩大至整个 \(I\) 外域，值有限并由自身压力给出。\(W_k\) 在轴外严格正，对远离两极的方向在 \(kr\ge1\) 时有正下界。

## 二　两个方向的估计使用同一束

在 \(u\) 为零的室壁截断，将 \(u|_\Omega\) 补零为 \(w\in H^1(\mathbb R^3)\)，如 [646 §2](volume-646.md)。令 \(f=\bar p w\)。轴外引入绕 \(d\) 的方位角 \(\varphi\)，体积元和能量为
\[
 dx=\frac{s+t}4\,ds\,dt\,d\varphi,\qquad
 |\nabla B|^2dx=\left(s|B_s|^2+t|B_t|^2+
                \frac{s+t}{4st}|B_\varphi|^2\right)ds\,dt\,d\varphi.
\]
这是由 \(z=(s-t)/2,\ |x-zd|=\sqrt{st}\) 或 \(\nabla s=\omega+d,\ \nabla t=\omega-d\) 直接算得。下文截面 \(\Omega_s\) 均以 \(dt\,d\varphi\) 积分。在室内
\[
               f=1+e^{ikt}B,\quad f_s=e^{ikt}B_s,\quad
               e^{ikt}B_t=f_t-ikf+ik .                              \tag{2}
\]
用实光滑 \(\chi(s)\) 乘 \(w\) 作 Dirichlet 弱式测试，取虚部。因补零后紧支，对几乎每个 \(s>0\)
\[
        s\int_{\Omega_s}(\Im\bar f f_s+k|f|^2/2)=0,\qquad
        \int_{\Omega_s}|f|^2\le \frac4{k^2}\int_{\Omega_s}|B_s|^2 .    \tag{3}
\]
第一式是该通量对 \(s\) 的分布导数为零，再用远处零值。此处 \(s\) 仅 Lipschitz 即足够。

在同一截面，以实权 \(g\) 对 (2) 末式分部，因 \(f\) 在室外为零，
\[
        ik\int_{\Omega_s}g=
        \int_{\Omega_s} g e^{ikt}B_t+\int_{\Omega_s}(g_t+ikg)f .
\]
严格地说，先在 \(t>0\) 用紧支截断，补零函数的切片弱导数给分部公式。在 \(t=0\) 一端 \(g=O_s(t^2)\)，截断导数的贡献趋零。其余积分由 (3)、能量有限及 \(g^2/t\) 可积保证。由 Cauchy 和 (3) 得
\[
 k^2\left(\int_{\Omega_s}g\right)^2
 \le \int_{\Omega_s}(s|B_s|^2+t|B_t|^2)
       \int_{\Omega_s}\left(\frac{g^2}t+
                  \frac4s(g^2+k^{-2}g_t^2)\right).
\]
因 \(0\le t g_t/g=(s+32/(k^2t))/(s+4t+16/(k^2t))\le2\)，末积分至多为 \(\int g\)。约去后在 \(L\) 积分，得 (1)。只用了真零迹、纯束和守恒，没有要求候选可随方向移动。

## 三　压力常数与原题

写 \(n\) 为实体外法向，\(q=\partial_n u|_{\partial I}\)。由 [458 的乘子](scalar-458.md) 恢复尺度，
\[
 \int_{X_I}|\nabla B|^2
 =2\Re\int_{\partial I}(1+ikt)\bar p q
       -\int_{\partial I}(x\cdot n)|q|^2
       -k^2\int_I|\omega-d|^2 .                                    \tag{4}
\]
事实上用向量场
\(2\Re((x\cdot\nabla\bar V+\bar V+ikr\bar V)\nabla V)
+x(k^2|V|^2-|\nabla V|^2)\)，散度为 \(|\nabla B|^2\)。远球通量趋零，中心若在流体内或壁上，挖掉小球后其误差趋零。代入 \(V=-p,\ \nabla V=nq-ikdp\)，不含 \(q\) 的部分在壁上与 \(p\) 的乘子通量相同，再在 \(I\) 中积分即为末项。符号与外域在实体壁处的反向法向一致。

若同测且 \(I\) 侧有非空差室，则 (1) 的左侧对任一中心都严格小于 (4)，因为剩余公共外域的出射能量若为零，沿大射线模长恒定且趋零，必违反唯一延拓及真实壁值。空侧可交换两件。与 [458](scalar-458.md) 仅要求正能量相比，这里将候选差室的一部分或全部按确定几何权扣除。对真实比较还可从 (4) 再扣除一切已知在差室外的能量。该式能检验任意固定对，尚未证明对全部固定对必违反。
