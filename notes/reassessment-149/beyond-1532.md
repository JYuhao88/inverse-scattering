# 第 1532 轮　在调和覆盖不可能的严格嵌套对上排除双壁同测

[一般积分不等式](potential-1532.md) · [相位抽取](orbit-1531.md) · [调和覆盖的限制](threshold-1531.md) · [几何定义](shell-1530.md)

保持原实际环和原调和函数 h。取
\[
  \beta=\tfrac14,\quad N=64,\quad \lambda=\frac1{100N^2},\quad
  c_*=\frac{\beta}{1-e^{-\beta}},\qquad c_*\le c\le c_*(1+\lambda/8).
\]
对各固定 c 和一切充分大 n，任意 I 外光滑至壁的非平凡出射 Helmholtz 场均不能在两壁等模一，排除原题的任意实波数、任意方向同测。其中 \(c>c_*\) 时 h 本身无凸体覆盖表示。临界值的 h 能否覆盖无须判定。只需构造另一覆盖势 q，再用[一般稿 (3)](potential-1532.md)。

## 一　以高次谐波修正同一环内的势

设
\[
 \begin{gathered}
  Y=\Re(\theta_1+i\theta_2)^n,\qquad Z=\Re\!\left(\left[-(\theta_1+i\theta_2)^n\right]^N\right),\\
  a(t)=6\lambda t(1-t),\qquad b(t)=\lambda\beta^2 t(1-t)/20,\quad
  D(\theta,t)=a(t)Z/N^2+b(t),\\
  q(X)=h(X)+D(\theta,h(X))/(\beta n),\qquad \theta=X/|X|.
 \end{gathered}
\]
Z 表示先作复数的 N 次幂再取实部。两端修正为零。q 对固定方向的 h 严格递增，且两壁梯度为 h 梯度乘正数。\(Z\in[-1,1]\)，并有
\[
                        1-Z\le N^2(1+Y).                           \tag{5}
\]
确实对复数 \(|u|\le1\)，\(1-\Re u^N\le N^2(1-\Re u)\)。在圆周上由 \(|1-u^N|\le N|1-u|\) 得到，内部由两个调和函数比较，取 \(u=-(\theta_1+i\theta_2)^n\)。

对整个闭环
\[
 \frac{\beta}{n}\Delta q
       =\left(\frac{a''(h)}{\beta^2 N^2}-a(h)\right)Z
                         + b''(h)/\beta^2+O(n^{-1}).               \tag{6}
\]
这里 N 和 \(\lambda\) 均固定。直接算 \(\Delta h=0\)，
\(|\nabla h|^2=(n/\beta)^2(1+O(n^{-1}))\)，
\(\Delta Z=-nN(nN+1)Z/|X|^2\)，角向延拓的 Z 满足 \(\nabla Z\cdot\nabla h=O(n)\)，因为 h 的切向梯度一致有界。球谐公式由齐次调和多项式的极坐标拉普拉斯得出。由 \(0\le a\le3\lambda/2\)，
\[
             \frac{\beta}{n}\Delta q
              \ge -\left(\frac{12}{\beta^2 N^2}+\frac32+\frac1{10}\right)
                        \lambda+O(n^{-1})\ge-1.7\lambda            \tag{7}
\]
对充分大 n 成立。此外沿 h 径向积分，体积元为
\((\beta/n)(1+O(n^{-1}))dh\,dS_\theta\)，Z 的球面均值为零。于是
\[
                 \int_W\Delta q=-4\pi\lambda/10+O(n^{-1})<0.        \tag{8}
\]
这里用 h 积分正好使 \(a(h)\) 与球面平均分开。

## 二　构造 q 的随机图

记 \(P^\sharp(\theta,t)\) 为 q 高度 t 对应的径向倒数，\(v\) 为同点 h 高度。则
\[
 \begin{split}
           v+D(\theta,v)/(\beta n)&=t,\\
 P^\sharp+\frac{c}{n^2}(P^\sharp)^{-n}Y+n^{-2}D(\theta,v)
                          &=1+\beta t/n .
 \end{split}                                                       \tag{9}
\]
于是 \(P^\sharp=1+\beta t/n+O(n^{-2})\)，
\(-\partial_t(1/P^\sharp)=(\beta/n)(1+O(n^{-1}))\)。

取 \(f(t)=c e^{-\beta t}\)。选择 \(\tau<1\) 足够近一，要求 \([0,\tau]\) 上平均值满足
\[
          \bar f\le1+\lambda/5,\qquad
          \bar a\ge0.99\lambda,\qquad f(\tau)<0.91.
\]
可行，因为 \(\int_0^1 f=c/c_*\le1+\lambda/8,\ \int_0^1 a=\lambda\)，
\(f(1)\le(\beta/(e^\beta-1))(1+\lambda/8)<0.91\)。
取
\[
 A_0(0)=0,\quad
        \beta A_0'(t)= f(t)-\bar f-a(t)+\bar a .
\]
则 \(A_0(\tau)=0,\ -A_0''= f+a'/\beta\in[0.7,1.4]\)，由 \(1<c<1.3\)、\(|a'|\le6\lambda\) 即得。取 [1531 相平面稿](orbit-1531.md)的光滑插值
\(A_\xi=(1-\xi)A_0+\xi t(\tau-t)/2\)，按其 (4) 抽取 T。再按质量 \(\tau,1-\tau\) 混合这个 T 和 \([\tau,1)\) 的普通均匀高度。每个方向所得整体高度精确均匀于 \([0,1]\)，故覆盖 q。

## 三　随机层曲率的逐点下界

以下同时允许 T 为常数。对 [1530 计算](shell-1530.md)复核增加的二阶项。由 (9) 复合后 \(v=T+O(n^{-1})\)，
\(\nabla v=O(\sqrt n),\ \nabla^2v=O(n)\)。的确 Z 的一、二阶角导至多 \(Cn,Cn^2\)，隐式标量分母 \(1+D_v/(\beta n)\) 有下界。于是复合后的
\[
       \nabla^2D(\theta,v)=a(T)\nabla^2 Z/N^2+O(n^{3/2}).
\]
对 (9) 第二式求导如同 1530，得到 \(|\nabla P^\sharp(\cdot,T)|=O(n^{-1/2})\)，并且
\[
 \mathcal A[P^\sharp(\cdot,T)]
   =\gamma+(\beta/n)\nabla^2T
              -n^{-2}\{f(T)\nabla^2Y+a(T)\nabla^2Z/N^2\}
                                          +O(n^{-1/2}).             \tag{10}
\]
在 \(|z|\le z_0\)，随机部分的右边为
\[
 \gamma+\{ -\bar f+\bar a+f(T)(1+Y)-a(T)(1-Z)\}\,d\varphi^2
                                               +O(n^{-1/2}) .
\]
由 (5)，\(f-aN^2\ge e^{-1/4}-3/200>0\)，故括号至少 \(-1+0.79\lambda\)。这一步用高次谐波在原曲率最差位置保留相同相位。对普通部分 \(t\ge\tau\)，括号换成 \(fY+aZ\)，至少 \(-0.91-1.5\lambda\)。先固定 \(0<z_0<1/8\) 使 \(z_0^2<0.02\lambda\)。过渡带的 Y 和 Z 含导数均指数小，另一个损失至多
\((4/3)\beta (1.4)^2/(2\cdot0.7)<1/2\)，见[相平面稿 (5)](orbit-1531.md)，更高纬度同理。

因此对充分大 n，所有样本层的两主曲率，一项至少 \(0.7\lambda\)，另一项至少 \(0.9\)。这里 (10) 的主项在坐标带内为单位矩阵加秩一项，球冠上为单位矩阵。第一基本型和第二基本型的归一化因子由 \(P^\sharp(\cdot,T)=1+O(1/n)\) 及一阶界一致趋于球面的因子。由此
\[
       \frac{4\kappa_1\kappa_2}{\kappa_1+\kappa_2}
          \ge\frac{4(0.7\lambda)(0.9)}{0.7\lambda+0.9}
          \ge 2.6\lambda .                                        \tag{11}
\]
曲率也一致有上界。随机参数分段光滑，取整只在样本参数中发生，所用面积积分可测且有限。每个抽取体严格包住 I，位于 O 中。

## 四　物理比较

由[一般稿 (4)](potential-1532.md)，\(\Lambda\ge 2.5\lambda (n/\beta)dX\)，结合 (7)、(8) 满足 (3)，还有正体积余量。两实际壁的总权 \(B_I,B_O\) 都为 \(4\pi(n/\beta)(1+O(n^{-1}))\)。所以
\[
 \frac{\int_{\partial O}|V|^2\,d\beta_O}{B_O}
    \le \frac{B_I}{B_O}
           \frac{\int_{\partial I}|V|^2\,d\beta_I}{B_I},\qquad
       \frac{B_I}{B_O}=1-\frac{\beta\lambda}{10n}+O(n^{-2}).
\]
这是对同一个实际几何的全频率限制，入射纯束只在最后需要两壁模一时使用。所取小余量仅为显式证明存在的区间，不表示允许振幅的最优上限。
