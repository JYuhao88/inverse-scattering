# 第 1531 轮　从指定平均加速度得到逐点均匀的随机层

[应用](threshold-1531.md) · [上轮的单一转速](shell-1530.md)

本稿独立说明一个一维构造，用于在同一径向边缘分布下调整样本图的角向 Hessian。所有随机变量由两个普通均匀参数给出，不需要统计近似。

## 一　给定严格凹函数的相平面

固定 \(0<\tau<1\)，光滑函数 A 满足
\[
 A(0)=A(\tau)=0,\qquad
                 0<l\le-A''(t)\le L,\qquad 0\le t\le\tau .
\]
令 \(t_0\) 是唯一极大点，\(U^2=2A(t_0)\)。取坐标
\[
      s=\operatorname{sgn}(t-t_0)\sqrt{U^2-2A(t)},\quad
        t=F(s),\qquad -U\le s\le U .
\]
这是光滑递增微分同胚，因为在 \(t_0\) 处去掉二次零点后因子严格正，别处 \(-A'/s>0\)。还有
\[
       1/\sqrt L\le F'\le1/\sqrt l .
\]
确实把 \((A')^2\) 的导数 \(2A'A''\) 从 \(t_0\) 向两侧分别积分，得到 \(l s^2\le(A')^2\le L s^2\)。

在半径 U 的球面 \((s,v,w)\) 上，用
\[
             d\mu= F'(s)\,dS/(2\pi U\tau)
\]
取概率。沿 s 作高度，球面积为 \(U\,ds\,d\psi\)，故 \(t=F(s)\) 均匀于 \([0,\tau]\)。再沿 w 作高度，写
\[
 R=\sqrt{U^2-w^2},\quad s=R\cos\eta,\quad v=-R\sin\eta,\quad
 {\cal P}(w)=\int_0^{2\pi}F'(R\cos\eta)\,d\eta,\qquad
                  \Omega(w)=2\pi/{\cal P}(w).
\]
此时 w 的概率密度为 \({\cal P}(w)/(2\pi\tau)\)，给定 w 后
\[
              q=\Omega(w)\int_0^\eta F'(R\cos\xi)\,d\xi             \tag{1}
\]
为均匀相位，按 \(2\pi\) 取模。令 \(u\in(-1,1)\) 均匀，\(w=w(u)\) 由此密度的分布函数等于 \((u+1)/2\) 指定，再独立取 q 均匀。按 (1) 反解 \(\eta\)，记
\(B(u,q)=F(R\cos\eta)\)，则 B 恰为上述均匀高度，且
\[
           B_{qq}=A'(B)/\Omega(w(u))^2,\qquad
                          l\le\Omega^2\le L .                     \tag{2}
\]
事实上先对时间 \(q/\Omega\) 求导，得到 \(\dot B=v,\ \dot v=-s/F'(s)=A'(F(s))\)。频率界由 \(F'\) 的界直接给出。这里单条轨道的高度分布一般不均匀，均匀性来自以指定密度平均 w。

## 二　使相位在实际球面上闭合

允许 \(A=A_\lambda\) 依赖 \(\lambda\in[0,1]\)，关于 \((t,\lambda)\) 光滑并保持相同界。令 \(A_1(t)=a t(\tau-t)/2\)，其中 \(a\in[l,L]\)。上述量按 \(\lambda\) 重新计算，包括 \(w_\lambda(u)\)。简写 \(\omega_\lambda(u)=\Omega_\lambda(w_\lambda(u))\)。

\(B_\lambda(u,q)\) 对 \((\lambda,q)\) 至二阶导有与 u 无关的统一上界。可先将 s 和 w 的自变量除 U 到固定区间。极大点、U 和反图 F 对参数光滑。周期积分是 R 的光滑偶函数，因此是 \(R^2\) 的光滑函数直至 R 为零（有限阶只需对 Taylor 偶次余项求相应阶数）。归一化 w 的分布函数导数有正下界，故 \(w_\lambda(u)/U\) 光滑至两端且固定端点，\((U^2-w_\lambda(u)^2)/(1-u^2)\) 延拓为光滑正函数。于是 \(R=\sqrt{1-u^2}\) 乘光滑有界因子，求 \(\lambda\) 导不损失。对 (1) 用正导数下界作反解，再用周期性得到所需界。二次末端的式子简化为
\[
                B_1=\tfrac\tau2(1+\sqrt{1-u^2}\cos q).             \tag{3}
\]
此处正号由 s 坐标的取向决定。

固定小 \(0<z_0<1/8\)。取光滑开关 \(\lambda(z)\) 在 \(|z|\le z_0\) 为零，\(|z|\ge1/4\) 为一。取 \(\chi(z)\) 在 \(|z|\le1/3\) 为 \(\pi/2\)，在 \(|z|\ge1/2\) 为零，取值在两者之间。以同一个 u 和独立均匀 \(q_0\) 产生整个球面上的图
\[
 \begin{split}
  m(u)&=\left\lfloor\sqrt n\,\omega_0(u)\right\rfloor,\qquad
     q=q_0+m(u)\varphi,\\
  T(z,\varphi)&=
     \begin{cases}
       B_{\lambda(z)}(u,q),& |z|\le1/3,\\
       \tfrac\tau2(1+\sqrt{1-u^2}\sin\chi\cos q+u\cos\chi),& |z|\ge1/3 .
     \end{cases}                                                  \tag{4}
 \end{split}
\]
\(\varphi\) 是球面方位角，\(z=\theta_3\)。两式按 (3) 光滑拼合，两极附近恒定。m 是整数，保证图值周期一致。其对 u 的跳跃不影响任何球面导数。任意给定 \((z,\varphi)\) 时 q 在给定 u 下仍均匀，第一式取值均匀，第二式是球面对固定方向的投影再缩放，也均匀。所用随机参数联合可测。

对每个样本 \(\|\nabla T\|\le C\sqrt n,\ \|\nabla^2 T\|\le Cn\)，而在 \(|z|\le z_0\)
\[
             n^{-1}\nabla^2 T=A_0'(T)d\varphi^2+O(n^{-1/2}).        \tag{5}
\]
在 \(z_0\le |z|\le1/3\) 时，右侧系数换为
\(\omega_0^2 A_{\lambda(z)}'(T)/\omega_{\lambda(z)}^2\)，其模至多 \(L^2\tau/(2l)\)。这里对任意 \(\lambda\)，由 \(A_\lambda'\) 的平均为零且 Lipschitz 常数至多 L，端点模至多 \(L\tau/2\)。在 \(1/3\le |z|\le1/2\) 时相应系数模至多 \(L\tau/2\)。混合导、联络项、取整误差只贡献 \(O(n^{-1/2})\)，z 截断均在 n 之前固定。
