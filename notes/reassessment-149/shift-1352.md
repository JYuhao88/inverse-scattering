# 第 1352 轮　解析平移和逆幂修正的 Laplace 变换

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔技术引理。** 本文固定变换核为 \(e^{-\xi X}\)，从正实轴的一个足够远的有限起点积分。改变起点只改变整函数项。以下先给精确式，再说明可容许的指数小误差和延拓范围。

## 一　假设和结论

R 在一个复盘内。设 \(f(X,R)\) 在该盘和正实方向的远端开角域中联合全纯，在稍小角域与参数盘上有指数型粗界。设对所用的稍小参数盘、任一固定的有限带宽 b，充分大的 \(\Re X\) 上有
\[
           |f(X,R)|\le C_b e^{\beta\Re X}
                      \quad (|\Im X|\le b),\qquad \beta\in\mathbb R.       \tag{1}
\]
允许缩小参数盘。下文只需取一个能容纳平移路径和固定 Cauchy 小圆的带宽。远端角域的粗界不用于降低 (1) 中的 \(\beta\)。

设 d 关于 R 全纯，p 在 \(u=0\) 和参数盘上联合全纯，\(p(0,R)=0\)。取
\[
  g(X,R)=f\big(X+d(R)+p(1/X,R),R\big),\qquad
  B_v(\xi,R)=\int_A^\infty e^{-\xi x}v(x,R)\,dx
                   \quad(v=f,g).
\]
固定稍小参数盘后，A 取充分大实数。两变换在 \(\Re\xi>\beta\) 联合全纯。给定实 \(\xi_0>\beta\)，有
\[
 \boxed{\displaystyle
 B_g(\xi,R)=e^{\xi d(R)}B_f(\xi,R)
       +\int_{\xi_0}^{\xi} K(\xi,\eta,R)B_f(\eta,R)\,d\eta
       +E(\xi,R).}                                                    \tag{2}
\]
K 对 \((\xi,\eta)\in\mathbb C^2\) 整，E 对 \(\xi\in\mathbb C\) 整，都与 R 联合全纯。初始积分路在右半平面。写
\[
        p(u,R)^n=\sum_{m\ge n} c_{n,m}(R)u^m\qquad(n\ge1).
\]
对应于 (2) 的积分方向，核为
\[
 K(\xi,\eta,R)=-e^{\eta d(R)}
       \sum_{m\ge1}\frac{(\eta-\xi)^{m-1}}{(m-1)!}
             \sum_{n=1}^m c_{n,m}(R)\frac{\eta^n}{n!}.                \tag{3}
\]
例如 \(p(u,R)=c(R)u\) 时 \(K(\xi,\xi,R)=-e^{\xi d(R)}c(R)\xi\)。把逆一次幂移到变换侧会给出从 \(\xi\) 向正无穷的积分，故这里有负号。

## 二　平移、求导及逆幂

以下在稍小参数盘的闭包上一致估计，略去 R。取 \(0<r<1\) 使 p 在 \(|u|\le r\) 有界，令 \(P\ge1\) 为其模的上界。则
\[
                    |c_{n,m}|\le P^n r^{-m}.                         \tag{4}
\]
设 \(F(X)=f(X+d)\)，固定 \(\rho>0\)。由 (1)，增大 A 有
\[
              |F^{(n)}(x)|\le C n!\rho^{-n}e^{\beta x}
                                 \quad(x\ge A,\ n\ge0),              \tag{5}
\]
导数关于 X。这里可取 \(b>\sup|d|+2\rho\)，带宽一致固定。平移轮廓，得到
\[
 \begin{split}
 B_F(\xi)&=e^{\xi d}B_f(\xi)+E_0(\xi),\\
 E_0(\xi)&=-e^{\xi d}\int_A^{A+d}e^{-\xi Z} f(Z)\,dZ.
 \end{split}                                                         \tag{6}
\]
有限段取直线。确实闭合有限平行四边形后，右端连接段对 \(\Re\xi>\beta\) 在无穷远消失，由 (1) 即得。\(E_0\) 整，直线段以实参数表示也给出对 R 的全纯性。分部 n 次给
\[
 \begin{split}
 B_{F^{(n)}}(\eta)&=\eta^n e^{\eta d}B_f(\eta)+E_n(\eta),\\
 E_n(\eta)&=\eta^n E_0(\eta)-e^{-A\eta}
                \sum_{j=0}^{n-1}\eta^{n-1-j}F^{(j)}(A).
 \end{split}                                                         \tag{7}
\]
在任意固定紧集 L 上有
\(\sup_{\eta\in L}|E_n(\eta)|\le C_L^{n+1}n!\)，这是 (5) 在端点的直接推论。

对 \(x\ge A\)，把 F 的 Taylor 级数和 (4) 一起用，得
\[
     g(x)=F(x)+\sum_{m\ge1}\sum_{n=1}^m
                         \frac{c_{n,m}}{n!}x^{-m}F^{(n)}(x).         \tag{8}
\]
取 \(L_1\) 充分大使 \(r^{-m}\sum_{n=1}^m(P/\rho)^n\le L_1^m\)，再令 \(A>2 L_1\) 且 \(|p(1/x)|<\rho\)。每个 m 的绝对和受
\(C e^{\beta x}(L_1/x)^m\) 控制。故可以逐项取 Laplace 变换。

由 \(\int_0^\infty v^{m-1}e^{-vx}\,dv=(m-1)!x^{-m}\)，有
\[
 B_{x^{-m}F^{(n)}}(\xi)=
       \int_{\xi}^{\xi+\infty}\frac{(\eta-\xi)^{m-1}}{(m-1)!}
                                             B_{F^{(n)}}(\eta)\,d\eta. \tag{9}
\]
这里先沿水平射线积分，(5) 给绝对可积性。对每个固定的 \(m,n\)，将路径换成从 \(\xi\) 到 \(\xi_0\) 的线段再接正实射线。确实
\[
     |B_{F^{(n)}}(\eta)|
            \le C n!\rho^{-n}
             \frac{e^{-A(\Re\eta-\beta)}}{\Re\eta-\beta}
                              \qquad(\Re\eta>\beta),                 \tag{10}
\]
故远处竖直段趋于零。

## 三　两项整函数余量

只在 (9) 的有限段中代入 (7)。反向后含 \(B_f\) 的部分正是 (2) 的积分。整函数候选为
\[
\begin{split}
 E(\xi)=E_0(\xi)
  +\sum_{m\ge1}\sum_{n=1}^m\frac{c_{n,m}}{n!}
    \Bigg\{&
    \int_{\xi}^{\xi_0}\frac{(\eta-\xi)^{m-1}}{(m-1)!}E_n(\eta)\,d\eta\\
      &+\int_{\xi_0}^\infty
          \frac{(\eta-\xi)^{m-1}}{(m-1)!}B_{F^{(n)}}(\eta)\,d\eta
    \Bigg\}.                                                         \tag{11}
\end{split}
\]
第一项积分取直段。由 (4)、(7) 后的界，在 \(\xi\) 的任何固定紧集上，这份有限段第 m 组绝对和至多 \(C_L^{m+1}/(m-1)!\)，故给出整函数。同样估算 (3) 在 \((\xi,\eta)\) 的紧集上正常收敛。

对第二项积分，仍保留 \(B_{F^{(n)}}\) 整体。由 (4)、(10)，所有组被积函数的绝对和至多
\[
     C L_1 \exp(L_1|\eta-\xi|)
                     \frac{e^{-A(\eta-\beta)}}{\eta-\beta}
                    \qquad(\eta\in[\xi_0,\infty)).
\]
因 \(A>2L_1\)，在 \(\xi\) 的任何紧集上有一致可积上界。此项亦整，且所有正常收敛均在较小参数盘上一致。由此 (2) 得证。若已有较早起点的积分，只须补回相应有限区间，只要该区间上原函数连续且关于 R 局部一致全纯，即仅改变 E。改变 \(\xi_0\) 到同一初始半平面内另一基点亦然。

## 四　沿路径继续和反向恢复

先固定 R。若 \(B_f\) 从 \(\xi_0\) 的芽沿一条有限路径解析延拓，(2) 给出 \(B_g\) 沿同一路径的延拓。积分沿已走过的路，在终点小盘中再接至动点 \(\xi\)。已走过的部分也保留核中第一变量 \(\xi\) 的变化。用小盘内的 Cauchy 积分定理可见这些局部定义相容。这里可在连续路径的解析芽链内用分段光滑路径代替原路，不假定绕行后单值。

反向也成立。将 (2) 乘 \(e^{-\xi d}\)，移项，得到
\[
 B_f=G+\mathcal V B_f,\quad G=e^{-\xi d}(B_g-E),\qquad
 (\mathcal V b)(\xi)=
       -\int_{\xi_0}^{\xi} e^{-\xi d}K(\xi,\eta)b(\eta)\,d\eta .
\]
给定 \(B_g\) 的延拓路径，在任一分段光滑的有限前段及小终盘中新接的直段上，设总长至多 S，核和 G 的模至多 M，\(M\ge1\)。n 重迭代沿路径有序取点，故
\[
                      |\mathcal V^nG|\le M^{n+1} S^n/n!.
\]
于是 \(\sum_{n\ge0}\mathcal V^nG\) 给出相容的全纯延拓，在起始芽等于 \(B_f\)，由同一估计也知解唯一。在包含基点的单连通平面域上，一方的单值全纯延拓等价于另一方的单值全纯延拓。

在 R 的公共小盘和 \(\xi\) 的共同延拓路径或共同域上，上述两向的估计在紧集上一致，故延拓关于 R 仍全纯。局部参数芽可沿有限的 \(\xi\) 路径缩小到同一参数小盘。这里所用的积分在同一 R 纤维内，不自动断言沿任意同时改变 R 和 \(\xi\) 的路径都有这样的公式。

## 五　输入中的指数小余项

若实际输入改成
\[
        \widetilde g(x,R)=f\big(x+d(R)+p(1/x,R)+q(x,R),R\big),
                  \qquad |q(x,R)|\le C e^{-\varepsilon x},
                     \quad\varepsilon>0,
\]
其中 q 在实尾段连续、关于 R 全纯，界在所用参数小盘上一致，则 (1) 和稍大带内的 Cauchy 估计给
\[
              |\widetilde g(x,R)-g(x,R)|
                                  \le C' e^{(\beta-\varepsilon)x}.
\]
因而 \(B_{\widetilde g}-B_g\) 在 \(\Re\xi>\beta-\varepsilon\) 联合全纯。若余项直接加在函数值上，只要也有这一差值界，结论相同。对 \(\widetilde g\)，(2) 仍用原核 K，E 须加上这份半平面全纯函数。第四节的两向结论对留在该半平面中的路径成立。此处没有把一般的指数小输入误差当成整函数余量。
