# 第 1352 轮　参数芽的 Laplace 延拓与远端复管上的指数界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [两强口的复角图](axes-1351.md)

## 一　引理

设有限组 \(f_j(X,R)\) 联合全纯于
\[
    |X|>L,\quad |\arg X|<\theta,\quad |R-R_0|<r_0 ,
    \qquad |f_j(X,R)|\le C e^{c|X|} .
\]
可缩小初始扇区和参数盘以取得此界，取 \(c>0\)。在正实轴取 \(X_0>L\)，定义
\[
       B_j(\xi,R)=\int_{X_0}^{\infty}e^{-\xi X} f_j(X,R)\,dX
                         \qquad(\Re\xi>c).
\]
假定它们在 \(R_0\) 的**参数芽**单值全纯延拓到 \(\Re\xi>\alpha\)。精确含义是该半平面内每点 \(\xi_*\) 附近都有某个积邻域
\[
    |\xi-\xi_*|<d_*,\qquad |R-R_0|<r_* ,
\]
其上有联合全纯代表，交叠处在 \(R_0\) 给出相同芽，且在原右半平面的交集中给出原芽。各 \(r_*\) 可不同。只延拓 \(B_j(\xi,R_0)\) 的数值切片不足，例如 \(f=(R-R_0)e^{cX}\) 的该切片恒零。

**结论。** 对任一 \(\beta>\alpha\)，存在 \(r_1>0,\ \delta>0,\ L_1,\ C_1\)，所有 j 同时满足
\[
    |f_j(X,R)|\le C_1 e^{\beta\Re X},\quad
        \Re X\ge L_1,\quad |\Im X|\le\delta\Re X,\quad |R-R_0|<r_1 .
                                                                    \tag{1}
\]
故可在任意固定宽度的远端复管内用同一指数。缩盘、缩锥及增大起点后，任意给定有限阶的 X、R 混合导数也有 (1) 的界。于是可继续作有限次同类改进。若延拓到整个 \(\xi\) 平面，对所需的任一有限 \(\beta\) 先选有限 \(\alpha<\beta\) 即可。

## 二　两端的转角积分与有限部分的接合

略去 j。设 \(g(z,R)=f(X_0+z,R)\)，并令
\[
       C(\xi,R)=e^{X_0\xi}B(\xi,R)
                  =\int_0^\infty e^{-\xi x}g(x,R)\,dx .
\]
这里 C 表变换，下文以带下标常数记上界。取 \(0<\phi<\min(\theta,\pi/2)\)。函数 g 在 \(|\arg z|\le\phi\) 及零点附近全纯，且模至多 \(C_2 e^{c|z|}\)。若改动 \(X_0\)，原变换只差有限段上的整函数。

对 \(\sigma=\pm1\)，令 \(q_\sigma=e^{-i\sigma\phi}\)。在半平面 \(H_\sigma=\{\Re(q_\sigma\xi)>c\}\) 上，
\[
       C_\sigma(\xi,R)
        =q_\sigma\int_0^\infty e^{-\xi q_\sigma x}g(q_\sigma x,R)\,dx
                                                                    \tag{2}
\]
在原参数盘内联合全纯，并在 \(H_\sigma\cap\{\Re\xi>c\}\) 等于 C。确实中间各单位方向都是两端方向的非负线性组合，系数和至少一，故转角时大圆弧的指数衰减有正余量。

在整个 \(H_\sigma\cap\{\Re\xi>\alpha\}\)，(2) 与题设延拓的参数芽相同。逐个取 \(R=R_0\) 的各阶 R 导，两组系数都是交集上的单值全纯函数，在正实部足够大的开片相同。交集凸，故相同。再由收敛幂级数得参数芽相同。特别在任一积邻域与 (2) 的交叠处，只要两侧的 R 盘都以 \(R_0\) 为心，在其公共半径上恒等，无需为每个高虚频点另选盘。

固定
\[
       \alpha<\gamma<\beta,\qquad b>\max(c,\beta),\qquad
                            0<\lambda<\tan\phi .
\]
以下写 \(\xi=u+i v\)。取 T 足够大，使当 \(|v|\ge T-1\) 且
\[
      \gamma-\lambda\max(0,|v|-T)\le u\le b
\]
时，对 \(\sigma=\operatorname{sgn}v\) 有
\[
   \Re(q_\sigma\xi)=u\cos\phi+|v|\sin\phi
                      \ge c_1|v|>c,\qquad |\xi|\asymp |v| .          \tag{3}
\]
这是 \(\sin\phi-\lambda\cos\phi>0\) 的直接结果。对矩形
\(\gamma\le u\le b,\ |v|\le T\) 取有限个题设积邻域，公共半径略缩后，C 在矩形邻域及该参数盘内有单值全纯代表和一致界。不同代表在公共盘内由参数芽相同而相合。上下两端可直接与 (2) 接合，由 (3) 得到直到斜边 \(u=\gamma-\lambda(|v|-T)\) 的延拓。两条斜边的远端可越过 \(\Re\xi=\alpha\)，此处只用 (2)。有限组函数可选同一 T 和缩小盘。

## 三　反演的绝对收敛

为去掉起点跳跃，选实 \(a>0\) 使 \(-a<\gamma\)，置
\[
         D(\xi,R)=C(\xi,R)-\frac{g(0,R)}{\xi+a}.
\]
有理项的极点不在上述移线区域。对 (3) 的全部高虚频区域有
\[
                         D(\xi,R)=O(|v|^{-2}) .                      \tag{4}
\]
事实上，由零点附近的全纯性及扇区指数界，
\[
       |g(q_\sigma x,R)-g(0,R)|\le C_3 x e^{c x}\qquad (x\ge0)
\]
在缩小的公共盘内一致。常数项在 (2) 的变换为 \(g(0,R)/\xi\)，差项积分模至多 \(C_3(\Re(q_\sigma\xi)-c)^{-2}\)，即得 (4)。

在直线 \(\xi=b+i v\) 上，D 是下列实变量函数的 Fourier 变换，约定核为 \(e^{-ivx}\)，
\[
         \mathbf1_{x\ge0} e^{-b x}
                   \big(g(x,R)-g(0,R)e^{-a x}\big).
\]
函数连续且可积，变换由 (4) 可积。Fourier 反演在每个实 \(x>0\) 给
\[
     g(x,R)-g(0,R)e^{-a x}
           =\frac1{2\pi i}\int_{b-i\infty}^{b+i\infty}
                                    e^{\xi x}D(\xi,R)\,d\xi .
\]
将垂线移到折线 \(\Gamma\)，方向自下而上，
\[
                 \xi=\gamma-\lambda (|v|-T)_+ +i v,\quad v\in\mathbb R .
\]
在高度 \(\pm V\) 的水平连接段上，长度为 \(O(V)\)，被积函数模至多 \(C_4 e^{b x}V^{-2}\)，故连接段积分趋零。由第二节的接合及 Cauchy 定理，所得折线积分与上式相同。

## 四　复管及下一次迭代

对 \(z=x+i y,\ x>0,\ |y|<\lambda x\)，在 \(\Gamma\) 上
\[
       \Re(\xi z)\le
       \gamma x+T|y|-(\lambda x-|y|)(|v|-T)_+ .
\]
折线积分在此锥内联合全纯，由实正轴的反演及恒等原理等于 \(g(z,R)-g(0,R)e^{-a z}\)。此锥含于原转角扇区。由 (4) 及中段的一致有界性，
\[
                 |g(x+i y,R)|\le C_5 e^{\gamma x+T|y|},
\]
其中已用 \(-a<\gamma\)。取 \(0<\delta'<\lambda\) 且 \(T\delta'<\beta-\gamma\)，即在 \(|y|\le\delta' x\) 有 \(C_5e^{\beta x}\) 界。换回 \(X=X_0+z\)，可取 \(\delta=\delta'/2\) 并增大实起点，吸收固定因子即得 (1)。导数结论由稍小锥内固定半径复圆和稍小 R 盘上的 Cauchy 估计给出。

进一步，(1) 使原正射线积分在 \(\Re\xi>\beta\) 与同一缩小参数盘的乘积上联合全纯，和题设延拓在此处相合，因参数 Taylor 系数在连通半平面上由初始右侧唯一确定。若下一步换用更窄的转角或更远的起点，仍可从同一正射线芽作比较。因此有限次迭代只需每次取一个正的公共参数半径，不要求原来的逐点延拓在整条无界竖线上先有统一半径。此论证也没有给无穷次缩盘后的正半径保证。
