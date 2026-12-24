# 第 1513 轮　两次未签收后的逐项补算

[波动原稿](wave-1513.md) · [第二稿全文](../../experiments/danus/signed-runs/round1513-wave/proposal-02.json) · [复核报告](../../experiments/danus/signed-runs/round1513-wave/gateway-02.json)

以下按第二稿记号。只用有限时间上确界，强行的符号用 Legendre 在负虚轴上的正系数估计。保留两份报告的拒绝状态。本稿未获 Danus 签收。

## 一　闭球壳端点

设 \(x=|\log(r/b)|\)，每一侧长度 L 固定，\(l+1/2>R\)。归一化端点解 \(v(0)=1,v(L)=0\) 满足
\(v''=a_l v,\ a_l=(l+1/2)^2-r(x)^2\)。
由实最大原理 \(0\le v\le1\)。由 Rolle 的中值式某处 \(v'=-1/L\)，故
\(\|v'\|_\infty\le1/L+L\|a_l\|_\infty\le C(l+1)^2\)。
对每一固定 n 有 \(\max_{j\le n}\|a_l^{(j)}\|_\infty\le C_n(l+1)^2\)，故
\[
 \|v^{(n+2)}\|_\infty\le
 \sum_{j=0}^n {n\choose j} C_n(l+1)^2\|v^{(n-j)}\|_\infty,\qquad
 \|v^{(j)}\|_\infty\le C'_j(l+1)^{2j}.
\]
末式从零阶、一阶归纳，指数不求最佳。乘回半密度、换为 r 导的系数在闭环上全有界。于是每个固定 j，\(|z|\le Z\) 上径向 j 导数的 l 项至多
\[
 C_{j,Z}(1+l)^{2j+1}\frac{(C(1+2Z))^l}{l!},
\]
和在闭环一致收敛，先放大 Z 一再由 Cauchy 估计允许任意给定角导数。级数在实球的每阶投影恰为弱解投影，对几乎每个 r 用可数交和完备性得函数几乎处处相同，故该光滑和是 H¹ 解的代表，包含端点的经典迹与弱迹相符。有限多的低阶由实际一维初值表示，任一固定解上导数全有限。没有在共振阶取商。

## 二　有限时间的边界测量

对 \(0<x<L,\ t\ge0\)，实光滑场 w 满足
\(w_{tt}-w_{xx}=V_0w,\ |V_0|\le K,\ w(0,t)=g(t),w(L,t)=0\)。
取 \(B\ge2,\ K/B^2\le1/2\)。记 N 为 \(0\le t\le T\) 乘 \(e^{-Bt}\) 后时空上确界，D 是初位移 \(C^1\) 与初速 \(C^0\) 范数之和。取固定光滑截断 \(\chi\) 等于一在原点附近、支在 \([0,2]\)，令
\[
 \psi=\chi(t)(g(0)+t g'(0)),\quad
 h=(1-x/L)\psi(t),\quad f=g-\psi .
\]
两项初值之和至多 D。于是
\[
 N(h)+N(h_x)+N(h_t)+N(\Box h)+N(\psi)+N(\psi')\le C_L D,\quad
                  \Box h=(1-x/L)\psi''.
\]
补零 f 在负时间为零且一阶连续。以第二稿的延迟和记 \(\mathcal R f\)，\(C_B=2/(1-e^{-2BL})\)，则
\[
 N(\mathcal R f)\le C_B(N(g)+C_LD),\qquad
 N((\mathcal R f)_x)\le C_B(N(g')+C_LD).
\]
因移位至少 \(2nL\)，逐项乘权后有 \(e^{-2nBL}\) 因子。令 \(z=w-h-\mathcal R f\)。它两端零迹，初值范数之和至多 \((1+C_L)D\)。精确的源为
\[
 \Box z=V_0\,\mathbf{w}-\Box h,\qquad N(\Box z)\le K N(w)+C_LD .
\]
这里保留完整 w，提升项已含在 w 内。若将源拆为 \(V_0z+V_0h+V_0\mathcal R f-\Box h\) 也能分别估计，不能把 \(K N(w)\) 读成 \(K N(z)\)。特别不需对未截断的 g 求二次导数。

以奇周期反射作零边界 d’Alembert 公式，初位移延拓 Lipschitz，初速度延拓有界，初值部分的值与一阶空间导数分别受 \(C_L(1+t)D\) 及 \(C_L D\) 控制。源 F 部分是时刻 u 的长度 \(2(t-u)\) 区间积分乘一半再对 u 积分。区间平移 h' 时对称差长至多 \(2|h'|\)，故差商上界为 \(\int_0^t\|F(u)\|_\infty du\)，取边界单侧极限仍成立，z 一阶连续。乘权后值和导数分别至多 \(N(F)/B^2,N(F)/B\)，因
\(\int_0^\infty v e^{-Bv}dv=B^{-2}\) 和
\(\int_0^\infty e^{-Bv}dv=B^{-1}\)。
加回两项给
\[
 \begin{split}
 N(w)&\le C'_L D+C_B N(g)+K N(w)/B^2
       \quad\Longrightarrow\quad N(w)\le 2C'_L D+2 C_B N(g),\\
 N(w_x)&\le C''_L D+C_B N(g')+K N(w)/B\\
 &\le (C''_L+2K C'_L/B)D+2K C_B N(g)/B+C_B N(g').
 \end{split}
\]
各常数对 T 一致。用于两侧 x=0 的和便是第二稿 (B)。

## 三　从 Markov 界到收缩

记 \(m(t)=\sqrt{\cosh t},\,X=\sinh t,\ g(t)=m(t)G(X),\ M(T)=N(g)\)。
\(X\ge1\) 时
\[
 \frac{m(t)}{m({\rm arcsinh}\,u)}\le\sqrt2\quad(X/2\le u\le X),\quad
 m(t)e^{-Bt}\le1,\quad \cosh t/X\le\sqrt2.
\]
故由第二稿第四步的 Markov 界
\[
 \begin{split}
 e^{-Bt}|g'(t)|&\le\tfrac12 M(t)+e^{-Bt}m(t)\frac{\cosh t}{X} X|G'(X)|\\
 &\le \tfrac12 M(t)+C X^{2\beta}\big(1+\sqrt2 M(t)\big).
 \end{split}
\]
早期固定窗内导数有界。由于 M 单调，上式对所有较早时间取最大得
\(N(g')\le C e^{2\beta T}(1+M(T))\)。
记 \(j=m\Im D^\#(-i\sinh t)\)，此处 D 恢复第二稿的界面跳跃记号。两侧应用第二节，正好是 j 的两项，于 \(T=t\) 给
\[
 e^{-Bt}|j(t)|\le C(1+M(t)+e^{2\beta t}(1+M(t)))\le C'e^{2\beta t}(1+M(t)).
\]
(A) 乘 \(m(t)e^{-Bt}\) 给
\[
 b\sinh(t)e^{-Bt}|g(t)|\le e^{-Bt}|j(t)|+C_4m(t)e^{-Bt}.
\]
晚时 \(\sinh t\ge e^t/3\)，得到 \(e^{-Bt}|g(t)|\le C''e^{-(1-2\beta)t}(1+M(t))\)。先选固定 \(t_0\) 使系数小于一半，再在每个有限 \([0,T]\) 分段取最大，不假定 \(M(\infty)\) 有限。后续沿正实轴割开的最大模步骤见第二稿第五步。
