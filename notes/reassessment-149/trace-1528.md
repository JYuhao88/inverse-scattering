# 第 1528 轮　两张实际壁的调和测度和一致收缩

[混合表示](mix-1528.md) · [实际曲率](curvature-1528.md) · [辅助外包体权](slope-650.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

这里用实际内外两壁的同一份调和函数 h。取 \(w=|\nabla h|\)，\(d\beta_i=w\,dS|_{\partial i}\) 对 \(i=I,O\)；由散度定理它们总质量相同，记为 M。这里所称调和测度为以整个另一壁作电极的通量测度，亦即凝聚器平衡电荷的绝对值，不按一个指定内点取 Poisson 核。

对任意实 \(k>0\)，任意 I 外域光滑至壁的出射 Helmholtz 解 V，令 \(g=|V|^2\)，有
\[
       \int_{\partial I}g\,d\beta_I-\int_{\partial O}g\,d\beta_O
        =-\mathbb E\int_{\partial C}\partial_n g\,dS
        \ \ge\ \mathbb E\int_{\partial C}
                   \frac{4\kappa_1\kappa_2}{\kappa_1+\kappa_2}\,g\,dS .
                                                                    \tag{15}
\]
直接沿用[平均稿 (13)](mix-1528.md)前三个等号，再将一阶导从 g 移到 h 即得。先对一个截断体应用凸体核公式再平均，不使用非凸壁法向导的普适符号。

还有只用实际场两端值的估计。记 \(\Sigma_t\) 为实际调和层，\(J(t)=\int_{\Sigma_t}w g\)。若 \(\min(h,\tau)\) 也有总质量 \(\tau\) 的凸体指示函数正组合，且各抽取体严格包住 I，则 \(J(0)\le J(\tau)\)。事实上对截断高度用同一散度计算得
\[
 -\int_O \min(h,\tau)\Delta g
   =\int_{0<h<\tau}\nabla h\cdot\nabla g
   =J(\tau)-J(0).
\]
在[平均稿](mix-1528.md)取 \(\tau=1/2\)，只用第一批随机体即可。对 \(0<\tau\le t_1<t_2<1\)，在 \(\tau\) 至一之间每个普通层凸时，
\[
 J'(t)=-\int_{\Sigma_t}\partial_n g\,dS
       \ge \left(\min_{\Sigma_t}
             \frac{4\kappa_1\kappa_2}{w(\kappa_1+\kappa_2)}\right)J(t)
             \qquad(\tau<t<1).
\]
可用同一截断高度身份取两个邻近参数的差再除以间隔，或将 \(\int_{\{h\ge t\}}\Delta g\) 作散度积分。正号与 t 朝内增加一致。因此
\[
 \boxed{\displaystyle
   J(0)\le e^{-D}J(1),\qquad
   D=\int_{t_1}^{t_2}\min_{\Sigma_t}
              \frac{4\kappa_1\kappa_2}
                         {w(\kappa_1+\kappa_2)}\,dt>0 .}             \tag{16}
\]
\(t_1=1/2,t_2=3/4\) 时有邻域内的统一正下界，来自原环的曲率及闭段上连续性。不依赖 k，也不依赖 g 的相位。内壁任意 Dirichlet 资料映到外壁的出射值迹在这两份权中算子范数至多 \(e^{-D/2}\)。不把这个常数说成最优。

**一般异对的公开部分。** 真件为 I，任意另一合法体 B。另取满足本判据的辅助体 O。若 \(\partial O\) 与 B 的公开面重合处 P 可从 I 与 B 的无界公共外域接近，则同测要求
\[
                       \beta_O(P)\le e^{-D}M .                     \tag{17}
\]
因为 I 的散射场在 \(\partial I\) 和 P 上模一。也可把 P 换成任何可这样验证的单位模集。其余边界和隐藏分支无需指定取值。与 [650](slope-650.md) 相比，实际调和通量及积分收缩 D 不经过辅助凸外包面。不能由两种权的定义就断言任何一式更强。

**近命中。** 对任何只保证内壁模一的 V，由反三角不等式还有
\[
 \left(\int_{\partial O} (|V|-1)^2\,d\beta_O\right)^{1/2}
                         \ge(1-e^{-D/2})\sqrt M .
\]
纯束的完整总场值迹范数也有此下界，不能直接把它当成远场误差下界。
