# 第 776 轮　全部刚体词能分辨绕轴任意多层的标量分支

[方向导数与读数](transverse-773.md) · [消洞](holes-774.md) · [两点反查](sheets-775.md)

## 一　直接的局部完备性结论

\(k=1,\ p=e^{iz},\ w=x+iy,\ I\Subset O\) 为任意合法严格嵌套。令 \(\mu\) 为支于 \(\bar I\) 的紧支分布，允许是内壁上任意复荷。设 \(w\ne0\) 于 \(O\)，其中有一个单值的局部幂分支 \(B=w^\alpha\)，\(\alpha\in\mathbb C\setminus\mathbb Z\)。不要求有单值对数。令 \(h\not\equiv0\) 在 \(\pi(\bar I)\) 的一个连通平面邻域 \(U\subset\mathbb C^*\) 全纯，\(\pi(w,z)=w\)。写 \(f=B h,\ L_-=\bar w\partial_z-2z\partial_w\)。若
\[
 \langle\mu,L_-^m[p\,\partial_w(P(w)\partial_w^j f)]\rangle=0
              \qquad(m,j\ge0,\ P\text{ 任意多项式}),                 \tag{1}
\]
**则 \(\mu\) 消去 \(O\) 内每个 Helmholtz 解。** 配对双线性。轴可以横向移动。若分支和公式只在稍大的合法内件上成立，取该件为 \(O\) 即可。

这是对任意载体的结论。应用于 [773 §2–3](transverse-773.md) 时，\(\mu=\bar q\,dS\)，式 (1) 来自 \(T L_-^{m+1}(p V)=-2i(m+1)L_-^m(p V')\)，\(V=P\partial_w^j f\)。若 \(f=\partial_w(u/p)\) 属于上述类型，则前向读数非零直接给矛盾。反全纯项交换 \(w,\bar w\) 即可。因此在两个导数各自为零、单值或上述类型时，结合 774 和 \(TL_-L_+p=2p\)，恢复 \(u=0\)。特别包括 [775](sheets-775.md) 的螺旋管分支，无需壁荷有平面等效源。

## 二　从一份分支提取全部整数移位

对每个固定的 \(m\)，用
\[
  \Lambda(\phi)=\langle\mu,L_-^m[p\,\partial_w(B\phi(w))]\rangle,\qquad
  D=\partial_w+\alpha/w .
\]
它是支于投影紧集的有限阶分布，且 \(\Lambda(PD^jh)=0\)。在 [774](holes-774.md) 的证明中把 \(f^{(j)}\) 换作 \(D^j h\)。各点仍有某一项非零。故 \(K(z)=\Lambda_w((z-w)^{-1})\) 在无界端延成 \(U\) 上全纯的 \(J\)。取光滑连通中间域 \(V\Subset U\) 包住紧集。在每个洞的领圈上
\[
  b=K-J,\qquad G_j=b\,D^jh=\Lambda_w(D^jh(w)/(z-w)).
\]
若 \(b\not\equiv0\)，则 \(L=(G'_0-G_1)/G_0=b'/b-\alpha/z\)。在洞及窄领圈内 \(G_j'-G_{j+1}=LG_j\)，故逐点选最小消失阶，\(L\) 只有简单极点且留数均为非负整数。若该洞包住零，沿领圈取避零 Jordan 曲线，留数和等于 \(b\) 绕数减 \(\alpha\)，矛盾。因此在此洞必有 \(b=0\)。其余洞用 774 的指数积分延拓 \(b\)，对数导数取 \(L+\alpha/z\)。拼接后 Liouville 给零。在无穷远和零点邻域 \(K\) 都为零（零在外侧时两处同一分量），故 \(\Lambda(w^n)=0\) 对所有 \(n\in\mathbb Z\)。

令 \(\rho=\alpha+n\)。取幂指数 \(\rho+m+1\) 再求导，因无整数共振得
\[
                \langle\mu,L_-^m(pw^{\rho+m})\rangle=0.              \tag{2}
\]
所有幂按 \(B w^{n+m}\) 解释，指数上移只用整数。

## 三　固定角阶时，沿轴的所有频率都可用

记 \(r=|w|\)。令
\[
 R_\rho(\lambda,r)=r^\rho\sum_{j\ge0}
       \frac{((\lambda^2-1)r^2/4)^j}{j!(\rho+1)_j}.
\]
这是径向方程 \(R''+R'/r+(1-\lambda^2-\rho^2/r^2)R=0\) 的一支。\(e^{i\rho\theta}=r^{-\alpha}B e^{in\theta}\) 取原分支。对每个复 \(\lambda\)
\[
       \langle\mu,e^{i\rho\theta}e^{i\lambda z}R_\rho(\lambda,r)\rangle=0.  \tag{3}
\]
事实上在 \(\lambda=1\) 的各阶导除以 \(p w^\rho\) 后都是 \(z,s=r^2\) 的多项式，满足
\[
        4(sP_{ss}+(\rho+1)P_s)+P_{zz}+2iP_z=0.
\]
它由 \(P(z,0)\) 逐系数唯一确定。式 (2) 的被积函数同样如此，其初值为 \((-2)^m(\rho+1)_m z^m\)，因为一旦乘出 \(\bar w\) 就有 \(s\) 因子留存。频率导数初值为 \((iz)^m\)。故 (3) 的 Taylor 系数全零，再用整性。至此只有一个径向分支，不能直接宣称两端 Cauchy 数据为零。

## 四　用无荷端带补回另一端，无需同阶一致的特殊函数估计

先用充分小支撑、积分一的光滑非负径向核卷积 \(\mu\)，得 \(g\in C_c^\infty(O)\)。所有局部 Helmholtz 配对同乘趋于一的球平均常数，故可直接证明 \(g\) 消去所有解。取 \(I\Subset I'\Subset O\) 为外域连通的微放大内件，包住核卷积支撑。取 \(0<a<b,\ A\in\mathbb R,\ P_0>0\)，使 \(\bar I'\) 严格在
\[
               C=\{a<r<b,\ A<z<A+P_0\}
\]
内部。置 \(G=r^{-\alpha}B g\)，只在源附近用 \(B\)，其余补零。写 \(G_n=(2\pi)^{-1}\int e^{in\theta}G\,d\theta\)，合成指数取负号。

对 \(l\ge1,\ \lambda_l=l\pi/P_0\)，取 \(G_n\) 的第 \(l\) 个轴向正弦系数 \(G_{nl}(r)\)。可微调 \(P_0\)，使所有 \(R_\rho(\lambda_l,b)\ne0\)，因每阶在 \(\lambda=1\) 为 \(b^\rho\)，只避开可数集。固定 \(n\)，解
\[
 \begin{split}
 v_l''+v_l'/r+(1-\lambda_l^2-\rho^2/r^2)v_l&=G_{nl},\\
 v_l(b)=0,\qquad (v_l'R_\rho-v_l R_\rho')(a)&=0 .
 \end{split}                                                        \tag{4}
\]
非零解支的 Cauchy 线与右端条件横截，故唯一可解。对 \(\pm\lambda_l\) 使用 (3) 并组合成正弦，得 \(\int_a^b r G_{nl} R_\rho\,dr=0\)，从 Wronskian 恒等式得 \(v_l'(b)=0\)。

高频时置 \(\tau=(\lambda_l^2-1)^{1/2}\)。按 [DLMF 10.25.2](https://dlmf.nist.gov/10.25#E2) 及 [10.40.1、10.40.3](https://dlmf.nist.gov/10.40)，\(R_\rho\) 与 \(I_\rho(\tau r)\) 相差非零常数因子，\(R_\rho'/R_\rho(a)=\tau+O_\rho(1)\)（指在 \(a\) 处取比）。在 (4) 中乘 \(-r\bar v_l\) 积分取实部，左端为
\[
 \int_a^b r (|v'_l|^2+(\tau^2+\Re(\rho^2)/r^2)|v_l|^2)\,dr+
 a\Re(R_\rho'(a)/R_\rho(a))|v_l(a)|^2.
\]
高频下强制，故 \(v_l\) 连同一阶导在 \(L^2\) 中快降，方程递推给所有阶。按正弦合成 \(v_n(r,z)\)，在矩形光滑到边，满足对应二维方程。由 \(r=b\) 双零，解析唯一延拓给右侧整条无源领圈为零。**源的轴向投影紧含在开区间内**，可沿底带接到 \(r=a\) 的左领圈，甚至两条端带上也全零。由此得到两端完整数据。这里用的是固定一个 \(n\) 的二维椭圆方程，没有反演一项随 \(|n|\) 指数放大的 Cauchy 算子。

## 五　合成后在真实外域解开分支

现在 \(v_n\) 在矩形紧支，支撑离边距离可以统一取源投影的距离。对足够大 \(|n|\)，\(\Re(\rho^2)=(n+\Re\alpha)^2-(\Im\alpha)^2\) 给普通零边值能量估计。因 \(G_n\) 对 \(n\) 快降，\(\sum_n e^{-in\theta}v_n=v\) 在 \(H^1\) 收敛，满足
\[
  (\partial_r^2+r^{-1}\partial_r+r^{-2}(\partial_\theta-i\alpha)^2+
                      \partial_z^2+1)v=G .
\]
椭圆正则给光滑。\(C\setminus\bar I'\) 连通，因为外域连通且柱环的内侧边界领圈连通，外域路径可截到此领圈。故由唯一延拓 \(v=0\) 于此。于是 \(r^{-\alpha}B\) 在支撑邻域有原先给定的单值分支，\(V=(r^{-\alpha}B)^{-1}v\) 补零为 \(O\) 内紧支光滑函数，且 \((\Delta+1)V=g\)。分部积分证毕。

此项由独立 AI 复核 771、775 时提出，以上为重新组织的证明。它排除一类可能隐藏误差，未从一般光滑壁推出 \(TF\) 全空间延拓或横向函数的标量绕行，更未证明纯束必失配。研究重心仍在真实两壁。
