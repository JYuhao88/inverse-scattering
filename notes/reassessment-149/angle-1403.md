# 第 1403 轮　半空间正测度的角核及唯一的双点支撑退化

记 \(Y=(x,-z)\in\mathbb R^2\times(-\infty,0]\)，\(\sigma\ge0\) 非零，局部有限且 \(\sigma(B_R)\le CR\) 对 \(R\ge1\) 成立。对每个 \(\lambda>0\) 定义
\[
 K_\lambda(\theta)=\int(\lambda+z-i\theta\cdot x)^{-3/2}\,d\sigma,\qquad \theta\in S^1,
\]
取主支及弧长测度，在源积分之前作角配对。以下所有 \(\lambda\) 均使用同一 \(\sigma\)。

**结论。** 每个 \(K_\lambda\) 都有严格正的总积分。若某一 \(\lambda\) 有 \(\beta K_\lambda=0\)，\(\beta\) 解析且零集恰为两个对径点 \(\pm n\)，则每个大尺度都要在与 n 垂直的固定宽水平直管内有线性质量。特别若 \(\liminf_{R\to\infty}\sigma(B_R)/R=0\) 或 \(\int_{|Y|>1}|Y|^{-1}d\sigma<\infty\)，此退化不可能。若对全部 \(\lambda>0\) 都成立，则有精确刻画，\(\sigma\) 向边平面的 Poisson 投影必须且只需沿 \(n^\perp\) 平移不变。该退化确能发生。

## 一　角配对与正均值

写 \(a=\lambda+z,\ r=|x|\)，转角使 \(\theta\cdot x=r\cos t\)。对一个长至多 \(C\epsilon\) 的角窗，令其截断函数 \(\psi\) 满足 \(|\psi|\le C,\ |\psi'|\le C/\epsilon,\ 0<\epsilon\le1\)。有
\[
 \left|\int\psi(t)(a-i r\cos t)^{-3/2}dt\right|
 \le C\min\left(\epsilon\lambda^{-3/2},
                      \epsilon^{-1/2}|Y|^{-3/2}\right).             \tag{1}
\]
当 \(z\ge r\) 或 \(|\cos t|\ge1/4\) 用绝对值。其余部分以固定光滑截断限制在 \(|\sin t|\ge1/2\)，将核写成 \(\partial_t(a-ir\cos t)^{-1/2}\) 乘 \(2i/(r\sin t)\)，分部一次。原函数在角窗的绝对积分至多 \(C\sqrt{\epsilon/r}\)，由 \(|\cos t|^{-1/2}\) 在任意此类角窗的积分界即得。取 \(\epsilon=1\) 并分片，源积分的 R 外尾为 \(O(R^{-1/2})\)，故给出分布。

均值另有逐源正下界。设 \(q=(a^2+r^2)^{1/2},\ \phi=\arctan(r/a)\)。用 \(v=\tan(t/2)\)，再在正半轴旋转 \(v=e^{-i\phi}u\)，得
\[
 \frac1{2\pi}\int_0^{2\pi}(a-ir\cos t)^{-3/2}\,dt
 =\frac{2}{\pi q^{3/2}}\int_0^\infty
   \frac{\sqrt{e^{i\phi}+e^{-i\phi}u^2}}{(1+u^2)^{3/2}}\,du.       \tag{2}
\]
旋转前的积分核为 \((1+v^2)^{1/2}(a-ir+(a+ir)v^2)^{-3/2}\)。扇区 \(-\phi\le\arg v\le0\) 无零点，两项所用的主支均连续，大圆弧积分趋零。左边为实数，右边被积函数实部处处正，在 \(0\le u\le1/2\) 有一致正下界。故均值可比 \(q^{-3/2}\)。积分后总均值有限且严格正。

## 二　单个参数已强迫线性长管

(1) 在 \(|Y|\lesssim\epsilon^{-1}\) 和其补集分别求和，给 \(|\langle K_\lambda,\psi\rangle|\le C_\lambda\)。故若分布支撑在有限点，只能是原子之和。确实点支撑的有限阶分布为有限个 Dirac 导数的线性组合，任一非零最高导数可用缩放角窗测出无界增长。这里也可直接用 \(\beta\) 的简单零点消掉导数。由对径共轭及正均值，
\[
 K_\lambda=c_\lambda\delta_n+\overline{c_\lambda}\delta_{-n},
                   \qquad \Re c_\lambda>0 .                         \tag{3}
\]
取中心 n、宽 \(1/R\)、中心值一的角窗。由 (1) 及质量界，\(|Y|<\delta R\) 和 \(|Y|>A R\) 两段贡献分别至多 \(C_\lambda\delta\) 及 \(C A^{-1/2}\)，先固定小 \(\delta\) 和大 A 使二者之和小于 \(|c_\lambda|/3\)。中段若 \(z+|n\cdot x|>M\)，则窗内 \(|(\theta-n)\cdot x|\le C A\)，取 \(M>2CA\) 后这一部分的角积分绝对值至多 \(C M^{-3/2}/R\)，总贡献至多 \(CA M^{-3/2}\)。增大 M 后只余
\[
 \sigma\{\delta R\le |Y|\le AR,\quad z+|n\cdot x|\le M\}\ge cR      \tag{4}
\]
对所有充分大 R 成立，因为每个源的绝对角贡献至多 \(C_\lambda/R\)。这证明第一项排除。仅有原点处线性增长上界尚不足以排除 (4)。

## 三　全部正参数的精确解

设 e 为垂直 n 的水平单位向量，\(x=se+un\)。定义平面上的正测度
\[
 \rho(dy)=\int P_z(dy-x)\,d\sigma(x,-z),\qquad
 P_z(y)=\frac{z}{2\pi(z^2+|y|^2)^{3/2}}\quad(z>0),\qquad P_0=\delta_0 .
\]
则 \(\rho(B_R)\le C'R,\ R\ge1\)。近部取 Poisson 核质量一，\(|Y|>2R\) 部分每点向 \(B_R\) 分配至多 \(C R^2/|Y|^2\)，按壳求和。全部 \(\lambda>0\) 有
\[
 K_\lambda^\sigma=K_\lambda^{\rho\otimes\delta_{z=0}} .
\]
先截有限源，用 \(\int e^{i\xi\cdot y}P_z(y)\,dy=e^{-z|\xi|}\) 及
\[
 (\lambda+z-i\theta\cdot x)^{-3/2}
 =\Gamma(3/2)^{-1}\int_0^\infty t^{1/2}e^{-(\lambda+z)t}e^{it\theta\cdot x}\,dt
\]
即得，后在两端用 (1) 及单调增大的投影测度传极限。

**刻画。** 对全部 \(\lambda>0\) 有 (3) 当且仅当
\[
                  \rho(ds,du)=ds\,\nu(du),\qquad 0<\nu(\mathbb R)<\infty .       \tag{5}
\]
必要性只需对具有正实聚点的一组参数成立且同用 \(\pm n\)。

为证必要性，任取避开 \(\pm n\) 的光滑角测试 f。配对 \(\langle K_\zeta^\rho,f\rangle\) 在 \(\Re\zeta>0\) 全纯，对 \(\zeta=\lambda+i b\) 至多 \(C_{\lambda,f}(1+|b|)\) 增长，同界适用于任意有限截断 \(\rho_N=\rho|_{B_N}\)。确实 \(r\le 2(1+|b|)\) 用绝对值，外部在 \(|\cos t-b/r|\) 小处仍有 \(|\sin t|\) 一致正下界，按 (1) 分部得 \(C_f r^{-3/2}\)。这同时给紧集上一致尾界。恒等定理使该配对恒零。

取任意 \(\psi\in C_c^\infty(0,\infty)\)，以 b 的 Schwartz 权重积分，使 \(e^{-ibt}\) 的加权积分为 \(\psi(t)\)。先对有限截断作此运算，再取极限，上述增长界及 \(\rho_N\to\rho\) 的缓增分布收敛给
\[
  0=\left\langle \widehat\rho(\xi),
          |\xi|^{-1/2}e^{-\lambda|\xi|}\psi(|\xi|) f(\xi/|\xi|)\right\rangle ,
 \qquad \widehat\rho(\xi)=\int e^{i\xi\cdot y}d\rho(y)
\]
（后一式取分布义）。由极坐标乘积测试的稠密性，\(\operatorname{supp}\widehat\rho\subset\mathbb R n\)。对任何非负 \(h\in C_c^\infty(\mathbb R)\)，测度 \(m(ds)=\int h(u)\rho(ds,du)\) 的一维 Fourier 支撑因此在 0。可在横频率给 \(\widehat h\) 加紧截断后按 Schwartz 收敛去掉。故 m 是多项式密度，而 \(m([-R,R])=O_h(R)\) 与正性强迫常密度。取 \(\nu(B)=\rho([0,1]\times B)\) 并用乘积测试即得 (5)，其总质量有限由 \(\rho([-R,R]^2)\le C' \sqrt 2 R\) 得到。

反向，(5) 使 Fourier 变换为 \(2\pi\delta_{\xi\cdot e=0}\widehat\nu(\xi\cdot n)\)。前面的 b 积分公式先对任意 \(t>0\) 紧支测试给出 (3) 的系数
\[
 c_\lambda=\frac{2\pi}{\Gamma(3/2)}\int_0^\infty
        t^{-1/2}e^{-\lambda t}\widehat\nu(t)\,dt
       =4\pi\int(\lambda-iu)^{-1/2}d\nu(u).                         \tag{6}
\]
为排除零频遗漏，可直接将 (5) 中的 \(ds\) 换为 \(e^{-\epsilon^2 s^2/2}ds\)。其 Fourier 因子 \(\sqrt{2\pi}\epsilon^{-1}e^{-(t\theta\cdot e)^2/(2\epsilon^2)}\) 作角积分后有 \(C/t\) 一致界，对固定 \(t>0\) 弱趋 \(2\pi(\delta_n+\delta_{-n})/t\)。乘 \(t^{1/2}e^{-\lambda t}\) 后可控，故支配收敛证明 (6)。左边由 (1) 去掉高斯。特别 \(\Re c_\lambda>|\Im c_\lambda|\)。

再者 (5) 强迫
\[
      R^{-1}(Y\mapsto Y/R)_\#\sigma
          \ \rightharpoonup\ \nu(\mathbb R)\,\mathcal H^1|_{\mathbb R e}
                          \quad(R\to\infty)                         \tag{7}
\]
为局部弱收敛。任一子列的聚点的 Poisson 投影是 \(\nu(\mathbb R)ds\,\delta_0(du)\)，因投影与缩放交换，固定紧支连续测试的 Poisson 延拓连续至边平面，且各缩放测度的远尾有一致 \(O(1/A)\) 界。聚点在 \(z>0\) 有任何质量都将投影到整平面，矛盾，故只能是 (7) 的极限。

**反查。** 任意一条平行 e 的水平直线上的均匀正线荷都实现 (3)，其高度可以为零或任意固定负数。因此单凭局部有限、正性与线性增长不能排除双零方向。单一 \(\lambda\) 甚至不能推出 (5)。在边平面取 \(ds\,du/(1+u^2)\)，再加充分小的非零紧支光滑有符号径向密度，使对应角核恒零即可。具体取两个支撑不交的非负径向密度，它们的角核均为严格正常数，取相应比例之差。加后仍正且不再平移不变，但在该 \(\lambda\) 的角核完全相同。任意有限组参数也可用多一个径向密度解有限齐次方程。

上述排除要求缩放后的同一正测度确实保留相应荷界或跨参数恒等式。若此前对真实场的 Newton 一致界在归一缩放时发散，不可直接传给 \(\sigma\)。
