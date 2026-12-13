# 第四十六轮　长通道壁层的振荡估计与离散抽样

**主结论。** 归一化到波数一。对于分段容量小的任意长通道，真实出射单层势的横向梯度满足
\[
 \left(\sum_{\ell\in\mathbb Z}
 \sup_{\ell\le\tau\le\ell+1,\ |X|\ge R}
        |\nabla_X F(X,\tau)|^2\right)^{1/2}
 \le C R^{-1/4}\sqrt{\eta}\,\|b\|_{\ell^2},
 \qquad R\ge10 .
\]
每一格可以独立在整个外侧区域选择最差观察点。轴距 \(N\) 大于或小于横距 \(R\) 时，分别从 \(R^2/N\) 和 \(N^2/R\) 读取振荡增益。两侧的估计都可以跨尺度求和。第 5 节给出壁源记号和推导。这一结果单独不排除同远场的两体。

[增强版入图事实 71edb566229508f6](../../experiments/danus/signed-runs/round46-oscillation/71edb566229508f6.md) · [文本审稿 f427fc44fc06ca2e](../../experiments/danus/signed-runs/round46-oscillation/verification.json) · [回执](../../experiments/danus/signed-runs/round46-oscillation/receipt.json)。第 1 至 3 节和第 5 节主估计获 Danus 独立文本审稿通过，未作 Lean 验证。较早的有限尺度版本含第 4 节例子，[初次](../../experiments/danus/signed-runs/round46-oscillation/gateway-error/receipt.json)及[重试](../../experiments/danus/signed-runs/round46-oscillation/gateway-error2/receipt.json)都写出本地 correct，后因 HTTP 500 未入图。

## 1　含位移及测度的命题

设
\[
 R\ge10,\qquad N\ge1/8,\qquad M=\max(R,N),\qquad
 \Lambda=\frac{N^2R^2}{M^3}\le N .
\]
正 Borel 测度 \(\mu\) 在 \((s,y)\in\mathbb R\times\mathbb R^3\) 上，\(\nu\) 在 \(o=(t,\tau,X)\in\mathbb R\times\mathbb R\times\mathbb R^2\) 上。对任一长为一的闭区间 \(I\)，要求
\[
  \mu\{s\in I\}\le1,\qquad \nu\{t\in I\}\le1.
\]
容许右边任意固定常数，算子界乘以两常数乘积的平方根。假设
\[
       |y|\le A,\qquad|\tau-t|\le A,\qquad R/2\le|X|\le4R .
\]
记 \(z(o,s)=(X,\tau-s)\)。设 \(a(o,s)\) 为 Borel 函数，支撑在
\[
  \{N/2\le t-s\le4N\}\ \cup\ \{N/2\le\tau-s\le4N\}
\]
且每一行都满足
\[
   \sup_s |a(o,s)|+\operatorname{Var}_s a(o,\cdot)\le1/N .
\]
总变差用逐点函数定义，计入端点的跳跃。因此锐截断、离散输入的指定端点值都在允许范围。对 \(o\) 不要求连续性。定义
\[
   Tf(o)=\int e^{i|z(o,s)+y|}a(o,s)f(s,y)\,d\mu(s,y).
\]
则有
\[
 \boxed{\quad\|T\|_{L^2(\mu)\to L^2(\nu)}\le C_A(1+\Lambda)^{-1/4}.\quad} \tag{1}
\]
若支撑上 \(Z=z(o,s)+y\) 满足 \(|Z|\ge cM\)，可将指数核换成以下两个核中的任一个，常数换成 \(C_{A,\gamma,c}\)
\[
 G(Z)=\frac{e^{i|Z|}}{4\pi |Z|},\qquad
 K_1(Z)=M\partial_Z^\gamma G(Z),\qquad
 K_2(Z)=\frac{M^2}{R}\partial_Z^\gamma\partial_{Z_j}G(Z),
 \quad j\in\{1,2\}.
\]
这里 \(\gamma\) 是任意固定空间多指标。关于另一轴向的版本由反射得到。观察横距仅随 \(t\) 可测变化的实线算子取 \(\tau=t,\ X=(r(t),0)\)，让 \(\nu\) 为线 Lebesgue 测度在此图上的推前即可。当 \(N\ge R/64\) 时 \(\Lambda\ge64^{-3}R^2/N\)，故原参数 \(\lambda=R^2/N\) 下得到 \(C_A\lambda^{-1/4}\)。

## 2　连续源与 \(TT^*\)

当 \(N\le1000(1+A)\) 时，\(N\ge1/8\)、\(\Lambda\le N\)。任一行列的支撑测度均为 \(O_A(1+N)\)，振幅为 \(O(1/N)\)，故 Schur 检验直接给出 (1)。对于空间导数核，注意
\[
 \partial_{Z_j}G(Z)=\frac{e^{i|Z|}}{4\pi}\,Z_j
          \left(i|Z|^{-2}-|Z|^{-3}\right),\qquad |Z_j|\le4R+A
\]
且分离条件保证了 \(K_1,K_2\) 一致有界。以下只考虑大 \(N\)。

先令源变量为 \(x\)，测度为 \(dx\)，无源位移，相位为 \(\phi_o(x)=|z(o,x)|\)。允许振幅 \(b(o,x)\) 在 \(N/4\le\tau-x\le8N\) 上支撑，逐行上确界加总变差至多为 \(B/N\)。目标测度不变。先用绝对值 Schur 检验保证算子有界。在 \(TT^*\) 核中，振幅 \(b(o,x)\overline{b(o',x)}\) 的上确界加总变差至多 \(CB^2/N^2\)。两窗不交则核为零，只需处理 \(|\tau-\tau'|\le8N\)。

记
\[
 u=(\tau-x)/N,\quad v=(\tau'-x)/N,\quad
 h=N/M,\quad b_0=R/M,\quad p=|X|/R,\quad q=|X'|/R,\quad
 \delta=|u-v| .
\]
在两窗交集上，\(1/4\le u,v\le8,\ 1/2\le p,q\le4\)。\(v-u\) 为常数。相位差为 \(\Lambda D(u)\)，其中
\[
 D(u)=\frac{\sqrt{h^2u^2+b_0^2p^2}-\sqrt{h^2v^2+b_0^2q^2}}
               {h^2b_0^2}.
\]
设 \(r=u/p,\ w=v/q\)，它们在 \([1/16,16]\) 内。直接求导得
\[
 \begin{aligned}
 D'&=J(r)-J(w),\qquad
       J(z)=\frac{z}{b_0^2\sqrt{h^2z^2+b_0^2}},\\
 D''&=H(r)/p-H(w)/q,\qquad H(z)=J'(z)=(h^2z^2+b_0^2)^{-3/2}.
 \end{aligned}
\]
因 \(\max(h,b_0)=1\)，\(H\) 一致正且有界 Lipschitz。由中值定理 \(|D'|\ge c_1|r-w|\)。二阶式再控制 \(|1/p-1/q|\)，故
\[
       |D'|+|D''|\ge c_2|pr-qw|=c_2\delta .                       \tag{2}
\]
这一步允许两行的斜率恰好相同。

当 \(\delta>0\) 时，二阶导数的零点由
\[
     p^{4/3}(h^2v^2+b_0^2q^2)=q^{4/3}(h^2u^2+b_0^2p^2)
\]
给出。因为 \(v-u\) 是非零常数，两边的差是非零的至多二次多项式。于是 \(D'\) 的单调区间至多三个。在每个区间以 \(D'=\pm c_2\delta/2\) 分段。若 \(\Lambda\delta\ge1\)，当 \(|D'|\ge c_2\delta/2\) 时，分部积分和单调性给出 \(C/(\Lambda\delta)\)。其余区间由 (2) 有 \(|D''|\ge c_2\delta/2\)。再剔除 \(|D'|\le\sqrt{\delta/\Lambda}\) 的部分，其长度至多 \(C/\sqrt{\Lambda\delta}\)，余下部分仍用一阶估计。故任一子区间上 \(e^{i\Lambda D}\) 的积分模至多 \(C(1+\Lambda\delta)^{-1/2}\)，小参数或 \(\delta=0\) 时用区间长度即可。

对 BV 振幅作 Stieltjes 分部积分并还原 \(dx\)，得到
\[
 |K(o,o')|\le \frac{CB^2}{N}
   {\bf1}_{|\tau-\tau'|\le8N}
   \left(1+\Lambda\frac{|\tau-\tau'|}{N}\right)^{-1/2}.
\]
每个长为一的 \(\tau\) 区间上，目标质量至多 \(C_A\)。按单位距离分段求和，行列积分均至多
\[
 C_A B^2\big[N^{-1}+(1+\Lambda)^{-1/2}\big]
 \le C_A' B^2(1+\Lambda)^{-1/2}.
\]
这里保留第一项是为了允许目标测度有原子。用到 \(\Lambda\le N\)。对 \(TT^*\) 用 Schur 即得所需算子界 \(C_A B(1+\Lambda)^{-1/4}\)。

## 3　任意抽样和三维偏移

直接在任意离散源测度上对相差积分使用连续的一阶导数估计缺少依据。下面先转到 Lebesgue 源。

在每个源点插入 \(x\in[s,s+1]\) 的单位平均。保留原有相位与额外乘子，先把 \(a(o,s)\) 换成 \(a(o,x)\)。误差算子的绝对行积分不超过 \(C/N\)。确实，对 \(s\in[j,j+1)\) 振幅差不超过 \(a(o,\cdot)\) 在 \([j,j+2]\) 的变差，每格源质量至多一，按奇偶求和至多两倍全变差。绝对列积分不超过 \(C\)，因为目标 \(t\) 只在长 \(O_A(N)\) 的区间中。这里 \(N\) 充分大使两种支撑的并集均有 \(|Z|\asymp M\)。Schur 给出误差 \(O(N^{-1/2})\)，足以并入 (1)。

对主项置 \(w=y+(x-s)e_3\)，于是 \(|w|\le A+1,\ Z=z(o,x)+w\)。提出 \(e^{i\phi_o(x)}\) 后，余因子为
\[
        \exp i\big[|z(o,x)+w|-|z(o,x)|\big]
\]
乘以 \(1\) 或 \(e^{-i|Z|}K_j(Z)\)。用在 \(|w|\le A+1\) 等于一、在 \(|w|\ge2(A+1)\) 等于零的光滑截断，将它在边长 \(8(A+1)\) 的立方体内周期化。记 Fourier 系数为 \(B_n(o,x)\)，\(n\in\mathbb Z^3\)。当 \(N/4\le\tau-x\le8N\)，有
\[
    |B_n|+N|\partial_x B_n|\le C(1+|n|)^{-6}.                     \tag{3}
\]
这是因为长度函数的 \(j\ge1\) 阶导数为 \(O_j(M^{1-j})\)，两长度之差的一阶 \(x\) 导数还由中值定理给出 \(O_A(M^{-1})\)。\(K_1\) 去掉指数后是 \(M\) 乘若干项，每项为 \(|Z|^{-l}\) 乘单位方向的光滑函数，\(l\ge1\)。\(K_2\) 由第 2 节横向导数公式得到，保留 \(Z_j\) 的项由 \(|Z_j|\le 4R+2(A+1)\) 控制，若导数作用于 \(Z_j\)，以一替代也足够。尤其 \(x\) 导数不作用于横向因子 \(Z_j\)。故截断后的所有 \(w\) 导数有界，再作一次 \(x\) 导数均为 \(O(1/M)\)。在周期立方体上分部积分得 (3)。

原振幅 \(a(o,x)\) 支撑严格落在扩大的轴距窗内，\(a B_n\) 补零后可用第 2 节，参数 \(B\le C(1+|n|)^{-6}\)。设相应频率为 \(\xi_n\)，输入为
\[
 g_n(x)=\int_{x-1\le s\le x}
       e^{i\xi_n\cdot[y+(x-s)e_3]} f(s,y)\,d\mu(s,y).
\]
由单位格质量界及 Cauchy–Schwarz，积分于 \(x\) 得 \(\|g_n\|_{L^2(dx)}\le\|f\|_{L^2(\mu)}\)。逐项应用第 2 节并求和即可。换序可先对有界紧支撑输入作，再用稠密性推广。

## 4　最优性（附加纸笔推论）

取 \(R=N\to\infty,\ \tau=t,\ X=(t,0)\)，目标为 \(5N/4\le t\le7N/4\) 上的 Lebesgue 测度推前。源为实线 \(ds\)，\(y=0\)。取
\[
 a=\frac1{4N}{\bf1}_{N\le t-s\le2N},\qquad
 f=h^{-1/2} e^{is/\sqrt2}{\bf1}_{[0,h]}(s),\qquad
 h=\epsilon\sqrt N.
\]
每一行在 \(s=0\) 的相位导数皆为 \(-1/\sqrt2\)，且整个源窗上二阶导数为 \(O(1/N)\)。固定小 \(\epsilon>0\) 后，输入调制使每行的相位变化不超过 \(C\epsilon^2\)，且全源窗均在锐截断内。于是 \(|Tf|\ge c\sqrt h/N\)。输入二范数为一，输出二范数至少为 \(cN^{-1/4}=c\Lambda^{-1/4}\)。

## 5　真实壁源的横向梯度

采用[长通道的局部源估计](../../experiments/danus/signed-runs/round46-channel/57a9a90a435d6692.md)，取 \(\Gamma\subset\{|x'|\le1/4\}\)，
\[
  Q=q\,dS,\qquad Q_j=\chi_jQ,\qquad b_j=\|Q_j\|_{H^{-1}(\mathbb R^3)},
  \qquad G(Z)=\frac{e^{i|Z|}}{4\pi |Z|}.
\]
其中 \(q\) 是光滑复密度。每个 \(\Gamma\cap\{|t-j|\le2\}\) 的牛顿容量至多 \(\eta\)。\(\chi_j\) 是原有的光滑单位分拆。记 \(F=G*Q\)。对每格 \(\ell\) 先限制 \(X\) 到横向圆环 \(R\le |X|\le2R\)。以下证明对任意选择的 \(\ell\le\tau\le\ell+1\) 和此环内的 \(X\)，横向梯度都有统一的 \(\ell^2\) 估计，最后再取上确界。

在固定立方体 \(B=[-2,2]^3\) 内以 \(y=(0,0,j)-x\) 平移并反射源。局部估计给出 \(Q_j\) 测试 \(u\in C^1(B)\) 的代价至多 \(C\sqrt\eta\, b_j\|u\|_{C^1(B)}\)。把 \(u\mapsto (u,\partial_1u,\partial_2u,\partial_3u)\) 嵌入 \(C(B)^4\)，用 Hahn–Banach 及 Riesz 表示，得到作用于这四个分量的四个复测度，总变差之和不超过 \(C\sqrt\eta\,b_j\)。测试函数是 \(u(y)=\partial_{Z_i}G((X,\tau-j)+y)\)，\(i=1,2\)。一次 \(y\) 导数只再增加一阶空间导数。对每个分量和 \(b_j>0\)，在 \(s=j\) 放置该测度的绝对值除以 \(C\sqrt\eta\,b_j\)，输入函数为该常数因子 \(C\sqrt\eta\,b_j\) 乘以测度的极相位。零项略去。每个闭单位区间源质量至多二，输入二范数至多 \(C\sqrt\eta\|b\|_{\ell^2}\)。

在 \(t=\ell\) 放置一个目标原子，采用该行独立选取的 \((\tau,X)\)。以 \(N=1,2,4,\ldots\) 切分
\[
      N\le|\ell-j|<2N
\]
并把轴距正负号分开，反向块由反射处理。振幅为相应区间的示性函数除以 \(3N\)。锐截断作用在光滑分块的编号上，未把不连续函数乘在 \(H^{-1}\) 源内。横向分离至少为 \(R-2\sqrt2\)，大 \(N\) 时轴向分离还至少为 \(N-3\)，故 \(|Z|\ge cM\)。目标每单位区间也至多两个原子。由 (1) 的 \(K_2\) 版本，还原归一化以后，每一块的二范数不超过
\[
 C\frac{NR}{M^2}(1+\Lambda)^{-1/4}\sqrt\eta\|b\|_{\ell^2}.
\]
注意
\[
 \frac{NR}{M^2}(1+\Lambda)^{-1/4}
 \le R^{-1/4}
 \begin{cases}
      (N/R)^{1/2},&N\le R,\\
      (R/N)^{3/4},&N\ge R .
 \end{cases}
\]
对角项 \(j=\ell\) 直接对偶估计为 \(C\sqrt\eta\, b_\ell/R\)。故对全部轴距求和仍有 \(R^{-1/4}\) 的衰减。有限多行上独立选取接近各自上确界的点，再放开行数，最后对从 \(R\) 开始的所有二倍横向圆环求和，得到
\[
 \boxed{\quad
 \left(\sum_{\ell\in\mathbb Z}
 \sup_{\ell\le\tau\le\ell+1,\ |X|\ge R}
        |\nabla_X F(X,\tau)|^2\right)^{1/2}
 \le C R^{-1/4}\sqrt\eta\,\|b\|_{\ell^2}.\quad}                       \tag{4}
\]
若 \(Q\) 为单位平面波在轴长 \(L\) 的此类参考壁上的真实物理源，且 \(\eta\) 充分小，上引估计还给 \(\sum_j b_j^2\le C\eta(2+L)\)。故 (4) 右端可写为 \(C R^{-1/4}\eta\sqrt{2+L}\)。

**使用边界。** (4) 可控制横向梯度很大的格数，仍未逐点去掉轴长损失。对于无横向微分的真单层势，在单一轴距块可用 \(K_1\) 得到 \(C(N/M)(1+\Lambda)^{-1/4}\sqrt\eta\|b\|_{\ell^2}\) 的相应界。当 \(N\gg R^2\) 时该系数已不衰减，不能照搬横向梯度的跨尺度求和。
