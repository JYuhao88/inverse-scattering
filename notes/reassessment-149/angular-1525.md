# 第 1525 轮　无解析叶的复端角平均与真实半阶符号

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [接触族](offset-977.md) · [一般异对](exchange-977.md) · [上一轮](decision-1524.md)

**目标。** 现在只假定真壁光滑，直接用单位切圆丛上的接触开片。以 \(\theta\) 表一个实角参数，用同一片中不同方向的实际零值平均。先建立任意小角窗的局部符号。符号的可逆方向必须由接触开片给出，不能从某一角窗开就当作给定全部方向。以下分析不要求真壁有局部解析叶。

## 一　真件及真接触

局部取 \(Y(a)=(f(a),a_1,a_2)\)，流体在 x 正侧，\(a\in\mathbb R^2\)。设
\[
 \begin{split}
  g&=\nabla f,\quad W=(1+|g|^2)^{1/2},\qquad
  G=I+gg^t,\quad \nu=(1,-g)/W,\quad p=G^{-1}g,\\
  q&=\partial_\nu F,\qquad M=Wq,\qquad
                  |\xi|_G=(\xi^tG^{-1}\xi)^{1/2}.
 \end{split}
\]
F 为实总场实部、虚部的复化二列，材料根取同支。如在实壁使用，内侧由单层物理公式为零，外侧为真场。取
\[
   \omega=(\cos\theta,\sin\theta),\quad
   c=\omega/|\omega|_G,\quad e=Y' G^{-1}c,\quad h=\nu+i e .
\]
这是所有单位切向的光滑参数，\(h\cdot Y'=i c^t,\ h^2=0,\ h_x=1/W+i p\cdot c\)。

在 \(a,\theta\) 的小乘积上有 \(\zeta\ne0\) 光滑及
\[
       w=Y(a)+\zeta h,\qquad F(w)=0,\qquad
                         \det(q,Rh)\ne0,\quad R=dF(w).
\]
使用真实无碰侧同一材料根，环境射流为形式全纯。假设接触圆在 a 处非退化极小，与其余闭材料不相碰。后文如涉及第二触点会另写。给定 \(R\) 秩一，取一行 \(\Pi\) 使 \(\Pi R=0,\Pi q\ne0\)。这些是[977](offset-977.md)所给局部数据中单触的情况，两行从 \((U,U^*)\) 作可逆常数变换。可缩小原开集，取非消失导数的一行。假设双零片在环境的切向张成复二维空间，实际三实维光滑浸入已足够。反向可取共轭实参、共轭根，故可用相反角窗。并非同一支上必须同时沿两种路径到达两个共轭点。

对来自本片的源 \(Y(a+r)\) 写
\[
  D=Y(a+r)-Y(a),\quad Q=(\zeta h-D)^2,\quad
  L=\frac{Q}{2\zeta}=-i c\cdot r+O(|r|^2),\quad
  K(X,Y)=\frac{\cos(k\sqrt{(X-Y)^2})}{4\pi\sqrt{(X-Y)^2}} .
\]
场中这一片贡献为 \(-\int K M\)，正弦核是整项。在 \(c\cdot r=0\) 上，令 \(D_1=Y'r\)，二阶实部为
\[
     \frac12\left(|D_1|^2\Re(1/\zeta)-\nu\cdot Y''[r,r]\right)>0
                  \quad (r\ne0).                                  \tag{1}
\]
确实以 \(D_1\) 为圆切速度，对圆的复方程求二阶导得 \(h\cdot C''=|D_1|^2/\zeta\)，(1) 正是有号距离二阶导的一半。取流体入径 \(w+\epsilon\nu\)，保持 \(2\zeta\) 不动，有
\[
  L_\epsilon=\epsilon-i c\cdot r+O((|r|+\epsilon)^2),\qquad
  |L_\epsilon|\asymp\epsilon+|c\cdot r|+|r|^2 .                       \tag{2}
\]
若线性部模大于一个充分大的常数乘二次误差，由三角不等式；否则 \(\epsilon+|c\cdot r|\le C|r|^2\)，用 (1) 的正下界。相同分组保证离开负实轴的固定扇区。以下小源片和较小角窗上
\[
             K=\beta \cos(k\sqrt Q)\, L^{-1/2},\qquad
             \beta=\frac{\kappa}{4\pi\sqrt{2\zeta}},\quad \kappa=\pm1,
                                                                    \tag{3}
\]
L 用右侧主支，\(\sqrt{2\zeta}\) 连续选定，\(\kappa\) 由材料根决定。两行符号相同。

## 二　角平均的去奇性

令 \(b(a,\theta)\) 为任意支于角窗内部的光滑行或标量，可含 \(\Pi\)。考虑 \(\partial_Q^l K\) 乘 \(b\) 和其它光滑因子，在本节仅需有限个固定 l。把 \(r=\rho\Omega,\ |\Omega|=1,\rho>0\)，则对每个固定 l，角平均为
\[
       \rho^{-1/2-l}\,B_l(a,\rho,\Omega),                            \tag{4}
\]
其中 B 光滑至 \(\rho=0\)。当 \(l=0\) 或 1 时可直接按通常可积函数作为二维 r 的核。更一般地，若乘子含至少 l 个光滑一阶零因子，或至少 \(l-1\) 个这样的因子，亦可按通常积分。有较高 l 而无足够零因子时，下文不会用 (4) 直接宣称普通可积。

证明如下。写 \(L/\rho=-i c\cdot\Omega+\rho V(a,\theta,\rho,\Omega)\)。当 \(c\cdot\Omega=0\) 时 \(\partial_\theta(c\cdot\Omega)\ne0\)，且 \(\Re V>0\)。用有限光滑分割，离开这些位置直接全纯求值；在小邻域上分母沿 \(\theta\) 的一阶导非零，实部为正。任取固定次导数作用后，负半整数幂可按
\[
   Z^{-\lambda}=\frac{\partial_\theta Z^{1-\lambda}}
                                  {(1-\lambda)\partial_\theta Z},
                      \quad Z=L/\rho
\]
沿角变量分部，直到只余正半整数幂。其极限可由连续取支和一致有界得，适用于任意阶的预先指定导数，因此 (4) 光滑至端。余弦核是 Q 的整函数乘 \(Q^{-1/2}\)，微分后奇首项以外均多一个 \(\rho\)。在 \(\epsilon>0\) 入径，也可先按 \(\rho\ge\epsilon\) 与 \(\rho<\epsilon\) 分组，前者归一后在过零处用同样的分部，后者用 (2) 直接估。带 (4) 所述零因子时有 \(\rho^{-3/2}\) 的二维可积支配，因而分布极限没有另加对角质量。实源 r 在上述各步始终为实，未用任何源的复解析性。


## 三　固定角窗的具体符号

取 Fourier 逆波 \(e^{ia\cdot\xi}\)。核作用于 \(u(a+r)\)，故在 r 中乘 \(e^{+ir\cdot\xi}\)。写
\[
      t=|\xi|_G>0,\qquad -\xi=t c(\theta),\qquad
      J_c=|\det(c,\partial_\theta c)|,\qquad C_*=(2\pi)^2/\sqrt\pi .
\]
若此角不在支中，以下角平均的齐次符号为零。固定 a，在 (4) 取首项，用
\[
 (\epsilon-i c\cdot r)^{-1/2}
      =\pi^{-1/2}\int_0^\infty
                       u^{-1/2}e^{-\epsilon u+iu c\cdot r}\,du .
\]
同理，\(-\frac12(\epsilon-i c\cdot r)^{-3/2}\) 多乘 \(-u\)。在实平面以 Schwartz 函数检验，先 \(\epsilon>0\) 后取极限，\(\xi=-u c(\theta)\) 的面积元为 \(u J_c\,du\,d\theta\)。据 (3)，角积分 \(\int b K\,d\theta\) 与 \(\int b K_x\,d\theta\) 的首符号依次为
\[
          C_* b\beta\,t^{-3/2}/J_c,\qquad
             -C_* b\beta\,t^{-3/2}t h_x/J_c .                     \tag{5}
\]
因 \(L_x=(w_x-f(a+r))/\zeta=h_x+O(|r|)\)，没有其它零阶因子。这里的 \(\epsilon-i c\cdot r\) 核作用也可由 (4) 的 \(\rho=0\) 极限验证，角变量分部取同一侧边值。由于两者分别为齐次 \(-1/2,-3/2\) 的局部可积核，原点处无可选的点支撑补项。

令 \(\chi(\theta)\) 光滑支于所给角窗，取测试行
\[
            b(a,\theta)=\frac{\chi(\theta) J_c\,\Pi}
                                      {C_*\beta\,(\Pi q)} .         \tag{6}
\]
设长度为 \(n-1\) 的偏导指标为 \(\gamma\)，取 \(i=1,2\)，写
\[
    u=\partial^\gamma f,\qquad X_i=\partial_i u,\qquad
    Z=\partial^\gamma M,\qquad T= Z-M(p\cdot X).
\]
X 是二个实标量的列，T、Z 与 q 一样是场行的二列。此处所列为**实际偏导，不除阶乘**。下一稿说明为什么任意方向的主积分恰为
\[
      \int b(a,\theta)\!\int
       \big(-K(w,Y(a+r))\,\partial_i Z(a+r)+
                 K_x(w,Y(a+r)) M(a+r) X_i(a+r)\big)\,dr\,d\theta .   \tag{7}
\]
在齐次主项中 \(p\cdot X=(i p\cdot\xi)u,\ X_i=i\xi_i u\)。代入 (5)，以 \(h_x=1/W-i p\cdot\xi/t\) 得 (7) 的符号作用为
\[
  -\chi(\theta)t^{-3/2}\left(
             \frac{i\xi_i\Pi Z}{\Pi q}+(t-i W p\cdot\xi) X_i\right)
       =-\chi(\theta)t^{-3/2}
                     \left(\frac{i\xi_i\Pi T}{\Pi q}+t X_i\right).
                                                                    \tag{8}
\]
未乘 \(\Pi\) 前不能把 \(q\) 或 M 当成标量。

## 四　真实壁的对应式

真实零值的单个最高层目标项为 \(q X_i/(2W)\)，由梯度的内外平均得到。实源贡献同 (7) 内层，但目标为 \(Y(a)\)，\(K_x\) 按二维主值。主要的实核为
\[
 K_0=\frac1{4\pi\sqrt{r^tG r}},\qquad
 K_{0,x}=\frac{g\cdot r}{4\pi(r^t G r)^{3/2}}
                        =-p\cdot\nabla_r K_0 .
\]
首乘子分别是 \(1/(2Wt),\,i(p\cdot\xi)/(2Wt)\)。第一式可由二维高斯积分对 \(s^{-1/2}e^{-s r^t G r}\) 求出，\(\det G=W^2\)。第二式以分布导数理解，原点球的奇通量为零。真壁的主方程因而为
\[
            q X_i-\frac{i\xi_i}{t} T=0 .                           \tag{9}
\]
其与 (8) 结合给
\[
                 -2\chi(\theta)t^{-1/2}X_i .                       \tag{10}
\]
这里有一个正负号检验。平壁上 \(Z=t q u\)，被检测负角 \(-\xi/|\xi|\) 的两个远端源贡献均为 \(-\chi t^{-1/2}X_i\)，两者同号。反向角窗检测相反频率。[1523](leafcontact-1523.md)是先沿一个解析变量积分，那个一维问题用两个 Hilbert 投影；本式则在真实二维频率中出现半阶平滑。

**主项之外。** 上述公式仅是首符号，尚不能从 (10) 推出所有壁都正则。要得到对真实固定对的限制，必须分别证明 (7) 中的原始高阶导数可以抽出，移动零面的所有其它项确有降阶，余项和定位在实壁、角平均各自的阶数上可估计。尤其角窗外的方向不能用 (10) 反演。

