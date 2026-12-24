# 第 1036 轮　有限平屏的半线因子和全横向亮带

[第 1006 轮屏算子](screen-1006.md) · [第 1035 轮跨越条件](crossing-1035.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　结论

波数一，二维平屏 \(\{(t,L):-M<t<M\}\)，\(M\ge1\)，入射 \(P(X)=e^{iy}\)，\(X=(x,y)\)。记 \(s=L-y\)，\(p_0=e^{iL}\)。用 \(G(r)=\tfrac i4 H_0^{(1)}(r)\)，\(g_X(t)=G(\sqrt{s^2+(t-x)^2})\)。设 \(q_P\) 为满足平屏单层方程 \(V_0 q_P=p_0\) 的物理密度，向区间外补零，故真实总场为
\[
                  U(X)=p_0e^{-is}-\langle g_X,q_P\rangle .
\]
配对双线性，估计范数时用复 Hilbert 空间。定义
\[
 v_s(u)=\operatorname{sgn}(u)\sqrt{\sqrt{s^2+u^2}-s},\qquad
 \mathcal F(A)=\frac{e^{-i\pi/4}}{\sqrt\pi}\int_{-\infty}^A e^{iv^2}\,dv .
\]
在 \(M\ge s\ge1\) 有一致公式
\[
 U(x,L-s)=p_0 e^{-is}
            -p_0e^{is}\,\mathcal F\!\left(v_s(M-|x|)\right)
                 +O(s^{-1/2}+M^{-1/2}),\qquad x\in\mathbb R .               \tag{1}
\]
常数绝对。特别地，若 \(L\in2\pi\mathbb N\)，\(M=L^6\)，则对充分大的 \(L\) 有
\[
           \boxed{\quad
               \inf_{\substack{x\in\mathbb R\\
                            |y-L/2-\pi/2|\le0.05}} |U(x,y)|\ge0.4 .
                             \quad}                                         \tag{2}
\]
公式覆盖正对端点、越过端点和远离屏幕的横向区域。以下只处理平屏，不含屏高扰动、中心件、厚化及三维旋转。

## 二　半线上的精确因子

采用 \(\widehat f(\xi)=\int e^{-it\xi} f(t)\,dt\)。先令 \(\kappa=1+i\varepsilon,\ 0<\varepsilon\le1\)，将核换成
\(G_\kappa(r)=\tfrac i4 H_0^{(1)}(\kappa r)\)。吸收只为证明卷积等式，常数边值 \(p_0\) 保持不变。写 \(H=1_{(0,\infty)}\)，
\[
 g_\kappa(t)=H(t)\frac{e^{-i\pi/4}e^{i\kappa t}}{\sqrt{\pi t}},
 \qquad g_\kappa^\vee(t)=g_\kappa(-t)
\]
其中第一式在 \(t\le0\) 取零。Gamma 积分给
\(\widehat g_\kappa(\xi)=(\kappa-\xi)^{-1/2}\)，取上半平面主支。于是
\[
 \begin{aligned}
 G_\kappa(|\,\cdot\,|)&=\tfrac i2 g_\kappa^\vee*g_\kappa,\qquad
                        \int g_\kappa=\kappa^{-1/2},\\
 g_\kappa*g_\kappa&=-iH(t)e^{i\kappa t},\qquad
           (\kappa+i\partial_t)(g_\kappa*g_\kappa)=\delta_0 .
 \end{aligned}                                                              \tag{3}
\]
第一行也可将二维基本解沿水平方向 Fourier 化，竖向衰减点源解在零处为 \(i/(2\sqrt{\kappa^2-\xi^2})\)。因 \(\kappa^2-\xi^2\) 虚部为正，这与两因子的支相容。第二行用 \(\int_0^t[u(t-u)]^{-1/2}du=\pi\)。

置 \(c=-2ip_0\)，定义支在正半线的密度
\[
 q_{\kappa,+}
    =c\sqrt\kappa\,(\kappa+i\partial_t)(g_\kappa*H)
    =c\sqrt\kappa\left(\kappa\int_0^t g_\kappa(u)\,du+i g_\kappa(t)\right)
                  \quad(t>0).
\]
原函数在零点连续且为零，求导没有点质量。由 (3)，
\(g_\kappa*q_{\kappa,+}=c\sqrt\kappa\,H\)，再卷积 \(\tfrac i2g_\kappa^\vee\) 得
\[
            (G_\kappa*q_{\kappa,+})(t)=p_0\quad(t>0).
\]
这里卷积核取 \(G_\kappa(|t|)\)。各次交换可对 \(g_\kappa*H\) 与 \(g_\kappa\) 两项分别做，前者有界，后者可积。对常数密度 \(c\kappa\) 也有 \(G_\kappa*(c\kappa)=p_0\) 于全线。

将 \(q_{\kappa,+}=c\kappa H+e_\kappa\)。在 \(t>0\) 上
\[
 e_\kappa(t)=c\sqrt\kappa\left(i g_\kappa(t)-\kappa
                                      \int_t^\infty g_\kappa(u)\,du\right),
 \qquad
 |e_\kappa(t)|\le C
 \begin{cases}
 t^{-1/2},&0<t\le1,\\
 e^{-\varepsilon t}t^{-3/2},&t\ge1 .
 \end{cases}                                                               \tag{4}
\]
小参数用全积分减去短积分。大参数对尾积分分部一次，首项恰消去 \(i g_\kappa(t)\)，剩下 \(u^{-3/2}\) 振幅的积分再分部一次。常数与吸收无关，亦得逐点极限 \(e(t)\)，在非正半线置零。

## 三　拼接两端及真实有限屏误差

在全线置
\[
 q_{\kappa,*}(t)=q_{\kappa,+}(t+M)+q_{\kappa,+}(M-t)-c\kappa .
\]
在屏内两个半线方程同时成立，故 \(G_\kappa*q_{\kappa,*}=p_0\) 于 \((-M,M)\)。由 (4) 去掉吸收得
\[
 \begin{aligned}
 q_*(t)&=c\,1_{(-M,M)}(t)+e(t+M)+e(M-t),\\
               G*q_*&=p_0\qquad (-M<t<M).
 \end{aligned}                                                              \tag{5}
\]
具体地，区间外 \(q_{\kappa,*}(t)=e_\kappa(M+|t|)\)，没有常数尾。固定 \(M\) 后先在屏内紧子区间测试即可用支配收敛，核在零点至多对数增长，远处一致为 \(O(r^{-1/2})\)，由 [DLMF 10.8](https://dlmf.nist.gov/10.8) 和 [10.17.5](https://dlmf.nist.gov/10.17.E5)。不需要对无吸收半线常数尾直接交换条件收敛的积分。

回到[第 1006 轮 §二](screen-1006.md) 的平屏能量空间。记
\[
 \beta=\sqrt{1-\xi^2},\quad \Re\beta,\Im\beta\ge0,\quad
 m(\xi)=i/(2\beta),\qquad
 \|q\|_W^2=\int_{\mathbb R}|m(\xi)|\,|\widehat q(\xi)|^2\,\frac{d\xi}{2\pi}.
\]
这里 \(m\) 是全线单层乘子，由 (3) 令吸收趋零得到。区间试验空间为
\(E_M=\widetilde H^{-1/2}(-M,M)\)，取实线补零范数。\(W\) 在其上控制 \(H^{-1/2}\) 范数，反向常数可依赖 \(M\)，因为紧支使低频 Fourier 取值连续受控。乘子形式
\[
            \mathfrak b(q,v)=\int m(\xi)\widehat q(\xi)
                                     \overline{\widehat v(\xi)}\frac{d\xi}{2\pi}
\]
在 \(W\) 上连续常数一，且 \(\Re(e^{-i\pi/4}\mathfrak b(q,q))=\|q\|_W^2/\sqrt2\)。这给区间方程解的存在唯一性，物理解释同第 1006 轮。令
\[
           q_{\rm in}=1_{(-M,M)}q_*,\qquad r_M=q_*-q_{\rm in}.
\]
由 (4)，\(q_{\rm in}\in L^{4/3}\) 且属于 \(E_M\)，用实线 \(H^{1/2}\hookrightarrow L^4\) 对偶和区间内光滑紧支逼近即可。区间外的 \(r_M\) 满足
\[
         \|r_M\|_1\le CM^{-1/2},\qquad
         \|r_M\|_2\le CM^{-1},\qquad
         \|r_M\|_W\le CM^{-3/4}.
\]
末式将 \(\pm1\) 各自半径 \(1/M\) 内的乘子积分用第一界及可积平方根奇性估计，外面用 \(|m|\le C\sqrt M\) 及 Plancherel。

故 \(q_*\) 有限能量，(5) 在区间空间的弱形式为
\(\mathfrak b(q_P-q_*,v)=0\) 对所有 \(v\in E_M\) 成立。可先用紧支光滑 \(v\)，此时 \(m\widehat v\) 可积，\(q_*\in L^1\)，实空间与 Fourier 形式一致，再用密度。以 \(q_P-q_{\rm in}\) 测试并用强制性，得到
\[
              \|q_P-q_{\rm in}\|_W\le\sqrt2\|r_M\|_W,\qquad
              \|q_P-q_*\|_W\le CM^{-3/4}.                                 \tag{6}
\]
对任意 \(x\) 及 \(s\ge1\)，全线点源公式
\[
   \widehat g_X(\xi)=m(\xi)e^{-ix\xi+is\beta},\quad
   \widehat Q_X(\xi)=e^{-ix\xi+is\beta},\qquad
   \sup_{x,\ s\ge1}\|Q_X\|_W<\infty
\]
立即给 \(|\langle g_X,q\rangle|\le C\|q\|_W\)。双线性配对中的频率反号不影响界。在 \(|\xi|>1\) 用 \(e^{-s\sqrt{\xi^2-1}}\)，两端奇性仍可积。于是 (6) 可以在任意水平位置使用。由 (4) 的一致一范数和 \(\sup_t|g_X(t)|\le Cs^{-1/2}\)，
\[
          \langle g_X,q_P\rangle
             =c\int_{-M}^M G(\sqrt{s^2+(t-x)^2})\,dt
                                      +O(s^{-1/2}+M^{-3/4}).               \tag{7}
\]
这里保留了端点附近的积分，不把任何一侧半线直接补成整线。

## 四　有限区间的 Fresnel 估计

在 (7) 中写 \(u=t-x,\ r=\sqrt{s^2+u^2}\)。大参数展开给
\[
 G(r)=\frac{e^{i\pi/4}}{\sqrt{8\pi}}e^{ir}r^{-1/2}+O(r^{-3/2}).
\]
余项在全实轴积分的绝对值上界为 \(Cs^{-1/2}\)。对主项令 \(v=v_s(u)\)，则
\[
     r=s+v^2,\qquad u=v\sqrt{2s+v^2},\qquad
     r^{-1/2}du=2\sqrt{(s+v^2)/(2s+v^2)}\,dv=:a_s(v)\,dv .
\]
在**任意**有限区间上，把 \(a_s(v)\) 换为 \(\sqrt2\) 所致振荡积分误差至多 \(Cs^{-1/2}\)。确实，
\[
    \frac{a_s(v)-\sqrt2}{v}
        =s^{-1/2}H_1(v/\sqrt s),\qquad
    H_1(w)=\frac{2\sqrt{(1+w^2)/(2+w^2)}-\sqrt2}{w}.
\]
\(H_1\) 在零点光滑可去，且无穷远导数为 \(O(|w|^{-2})\)，故上确界和总变差均有限。对 \(d(e^{iv^2})=2iv e^{iv^2}dv\) 分部一次即得误差。

乘回 \(c=-2ip_0\)，(7) 因而等于
\[
 p_0e^{is}\frac{e^{-i\pi/4}}{\sqrt\pi}
      \int_{v_s(-M-x)}^{v_s(M-x)} e^{iv^2}\,dv
                              +O(s^{-1/2}+M^{-3/4}).
\]
由偶性可以取 \(x\) 换成 \(|x|\)。当 \(M\ge s\) 时，
\[
 |v_s(-M-|x|)|^2\ge\sqrt{s^2+M^2}-s\ge(\sqrt2-1)M .
\]
对 \(B>0\)，分部一次得 \(|\int_B^\infty e^{iv^2}dv|\le 1/B\)，端点和余项各至多 \(1/(2B)\)。所以左端改为负无穷的代价至多 \(CM^{-1/2}\)。这就证明 (1)。

由高斯积分取阻尼趋零，\(\mathcal F(0)=1/2\)，\(\mathcal F(+\infty)=1\)。如需核查此极限，对 \(e^{(i-\lambda)v^2}\) 的尾端作同一分部，\(\lambda\ge0\) 一致保留 \(1/B\) 界。因此对实 \(A\)，
\[
 \Re\mathcal F(A)\ge
 \begin{cases}
   1/2-\sqrt{2/\pi},& |A|\le\sqrt2,\\
   -1/\sqrt{2\pi},& A\le-\sqrt2,\\
   1-1/\sqrt{2\pi},& A\ge\sqrt2 .
 \end{cases}
\]
在 (2) 的带内写 \(y=L/2+\pi/2+\delta\)。有 \(e^{2is}=-e^{-2i\delta}\)，故由 (1)，
\[
 |U(x,y)|\ge \Re\left(e^{2i\delta}
                   +\mathcal F(v_s(M-|x|))\right)-O(L^{-1/2})
     \ge \cos(0.1)-1/\sqrt{2\pi}-O(L^{-1/2}).
\]
下界趋近的常数大于 \(0.59\)，足以给 (2)。薄屏端点没有排除在一致估计之外。

状态为纸笔推导，未作 Lean 核验或外部评审。
