# 第 121 轮　单室失紧要有双指数放大和从上方逼近的一阶谱

[第 120 轮稳定性稿 §§1–6、9](round-120-stability.md) · [正负部和外场紧性](round-120.md) · [不同设定下的双指数代价](round-forty-six-coupling.md)

## 1　结论

沿用第 120 轮稳定性稿的原题单束，\(k=1\)，固定实方向 \(d\)。固定光滑内体 \(D\) 及光滑容器 \(K\)，\(\bar D\subset K\)，两外域均连通。比较体 \(C_j\) 仍是原题实体，
\[
 D\subseteq C_j,\qquad \bar C_j\subseteq\bar K,\qquad
 \lambda_2(K\setminus\bar D)>1,\qquad
 E_j=\|A_{C_j}-A_D\|_2\longrightarrow0 .
\]
在第 120 轮的失紧子列上，记穿过整个变化区的参考实相为 \(\phi\)，另一参考相为 \(\psi\)，对应的实际第二相为 \(v_j\)。两参考相来自同一总场的正交实投影，两实际相的投影角允许随 \(j\) 趋向上述投影角。在实体内补零。按前稿固定小外扩 \(T\) 及放大率 \(m_j\)，有
\[
 \lambda_2(T\setminus\bar D)>1,\qquad
 v_j/m_j\longrightarrow e=1_B|\phi|/\|\phi\|_{L^2(B)}
                 \quad\text{强于 }H^1(T),\qquad m_j\to\infty ,
\]
其中 \(B\subseteq\bar K\) 是 \(\phi\) 的一个完整符号室，已选第二相符号使 \(e\) 非负。以下各结论是同时必要条件。

**放大率。** 存在固定 \(\eta,c>0\)，令
\[
  \delta_j=\operatorname{cap}(\bar C_j\cap\{|\phi|\ge\eta\}).
\]
容量按三维 Newton 核 \(1/|x|\) 取。则 \(0<\delta_j\to0\)，且充分晚有
\[
 \boxed{\qquad
   \log\log m_j\ \ge\ \frac{c}{\delta_j}
         \ \ge\ c'\frac{\log|\log E_j|}{E_j|\log E_j|} .\qquad}     \tag{1}
\]
对比前稿 \(\log m_j\ge c|\log E_j|^2\)。尤其只要补零总场在 \(T\) 上的二范数至多为 \(\exp(\exp(E_j^{-\alpha}))\)，其中 \(0<\alpha<1\) 固定，就有前稿的全场局部强收敛和容量结论。只对 \(E_j>0\) 提此上界，精确零项由前稿已经处理。

**首值和泄漏。** 取任一固定光滑小外扩 \(\bar K\subset G\Subset T\)，使 \(G\setminus\bar K\) 是一圈连通光滑外领。则
\[
 \lambda_1(G\setminus\bar C_j)-1\asymp_G m_j^{-2}>0,\qquad
 -\partial_{\nu_G} e_j\asymp_G m_j^{-1}\quad\text{于整个 }\partial G, \tag{2}
\]
其中 \(e_j\) 为该首值的非负二范数单位本征函数，按零迹补入比较体。两侧常数沿选定失紧子列、固定 \(G\) 取，不要求对变化的外领一致。故首值若有一侧不超过一，或从上方偏离一的量大于 (1) 允许的尺度，便排除相应失紧。第 6 节给不涉及 \(C_j\) 的必要条件，允许外迹变号。

未证明 (1)–(2) 能被真实序列实现。谱假设本身已排除这个容器内精确不同的外包同测体。本稿考察相同谱假设下的近例，不把数值近似当成原题反例。

## 2　负部界使大正值集的容量可控

明确使用[前稿 §5](round-120-stability.md)中失控紧集的结论。可在 \(X_D\) 内不同于 \(B\) 的某个 \(\phi\) 符号室中固定连通紧集 \(F\)。它包含 \(X_K\) 内的一颗固定小球，可取为有限个闭球和线段的并。记 \(F_s\) 为闭 \(s\) 邻域。可固定小 \(h_0>0\) 使 \(F_{4h_0}\) 仍在该室，\(|\phi|\ge 2\eta>0\) 于此，且
\[
 \sup_F v_j\to\infty,\qquad v_j\ge-C_0\text{ 于 }F_{4h_0}.
\]
前一条用 \(B\) 的一块 \(\psi<0\) 的正则边界和负部的统一 \(H^1\) 界。后一条由该负部的升维次调和性。初始小球上 \(v_j\) 一致有界。取正则有界连通开集 \(P\)，\(F_{2h_0}\subset P\Subset F_{3h_0}^{\circ}\)。定义
\[
 H_j=2+C_0+v_j,\qquad
 S_j(L)=\{x\in F_{2h_0}: H_j(x)\ge e^L\}.
\]
则对所有 \(L\ge1\) 有
\[
             \operatorname{cap} S_j(L)\le C(\delta_j+L^{-2}).       \tag{3}
\]

取 \(0\le b_j\le1\) 为孔 \(\bar C_j\cap F_{4h_0}\) 附近等于一的紧支光滑截断，梯度平方积分至多 \(C\delta_j\)。零容量时用任意小的正上界，最后令其趋零。此孔的容量趋零由前稿第一相强收敛。以 \(1-b_j\) 乘支在 \(F_{4h_0}^{\circ}\)、在 \(\bar P\) 邻域为一的固定截断，得 \(\zeta_j\)。在流体内
\[
 \Delta\log H_j=-1+(2+C_0)/H_j-|\nabla\log H_j|^2 .
\]
乘 \(\zeta_j^2\) 分部，用 \(H_j\ge2\) 和 Cauchy 不等式给
\(\int_P(1-b_j)^2|\nabla\log H_j|^2\le C\)。于是
\[
       u=b_j+(1-b_j)\min(1,L^{-1}\log H_j)
\]
在 \(P\) 内满足 \(\int |\nabla u|^2\le C(\delta_j+L^{-2})\)。先截断再微分穿孔权重很重要，否则右边会出现未知的峰值。初始小球上 \(u\le b_j+C/L\)，而 \(b_j\) 的局部二范数由 Sobolev 估计控制。固定连通域 \(P\) 上带此小球均值的 Poincaré 不等式给同阶的 \(u\) 二范数平方界。再乘一张在 \(F_{2h_0}\) 为一、紧支在 \(P\) 内的截断，得 (3)。连续 \(H^1\) 测试可稍放大后用光滑逼近。

## 3　穿过连续多层的代价

写 \(M(s)=\sup_{F_s}H_j\)，暂省略 \(j\)。对 \(0\le s<s+h\le h_0\) 设
\[
     L=\tfrac12\log M(s),\qquad \epsilon=\delta_j+L^{-2}.
\]
当 \(L\) 及 \(h/\epsilon\) 均超过固定常数时，
\[
                 \log M(s+h)\ \ge\ c\exp(c h/\epsilon).            \tag{4}
\]

取 \(x\in F_s\) 达到最大值。由于 \(v_j\) 自身补零后未必是次解，在本段改用
\[
          H_j^*=2+C_0+(v_j)^+ .
\]
由正部截断，\(H_j^*\) 是 \(\Delta+1\) 的非负次解。在所用的大值阈值以上两者相等，且以 \(x\) 为心的各闭球上二者的最大值相同。以下均用 \(H_j^*\) 作比较。

取 \(r<h/10\)，记 \(A_i=\max_{\bar B_{ir}(x)}H_j^*\)，\(0\le i\le n=\lfloor h/r\rfloor\)。若 \(A_{i+1}\le2A_i\)，则在半径 \(ir\) 的球面上可取一点 \(y_i\) 使 \(H_j^*(y_i)\ge A_i/2\)。这是因为 \(h_0\) 可足够小，用正解 \(\cos(z_1-x_1)\) 除后应用最大值原理即可，\(i=0\) 直接取球心。由 \(e^t H_j^*(z)\) 的四维次调和均值
\[
            A_i\le C r^{-3}\int_{B_r(y_i)} H_j^*(z)\,dz .
\]
又 \(A_i\ge e^{2L}\)，故 \(B_r(y_i)\cap S_j(L)\) 的体积至少为 \(c r^3\)。

若有至少 \(n/2\) 个这样的下标，选出 \(N\ge c n\) 个，使相邻所选下标相差至少四。在各自交集上均匀放质量 \(1/N\)。每团归一为概率后 Newton 自能至多 \(C/r\)，由球内 \(1/|z|\) 的积分及体积下界即得。第 \(i\) 团和第 \(l\) 团之间的距离至少为 \(c|i-l|r\)，这里按选取的先后重新编号。总概率能量因而至多
\[
           \frac{C}{Nr}\left(1+\sum_{i=1}^{N}i^{-1}\right)
                         \le C\frac{1+\log(h/r)}{h}.
\]
由容量的能量定义及 (3)，必有 \(h/\epsilon\le C'(1+\log(h/r))\)。现在取 \(r=h\exp(-a h/\epsilon)\)，其中固定 \(a>0\) 充分小，得矛盾。因此至少一半步骤使 \(A_i\) 增长超过两倍，得到 (4)。

从 \(s=0\) 开始，若 \(\delta_j\le L^{-2}\)，取 \(h=1/L\)。则 \(h/\epsilon\ge L/2\)，故新 \(L\) 至少翻倍。起始 \(L\to\infty\)，直至停止为止消耗的总长度至多 \(2/L_{\rm initial}<h_0/2\)。若 \(\delta_j=0\) 会无限执行，在固定紧集上与该项场的有限上界矛盾。故充分晚 \(\delta_j>0\)，且在某一步 \(\delta_j>L^{-2}\)。再取 \(h=h_0/2\) 用 (4)，得
\[
                    \log M(h_0)\ge c\exp(c/\delta_j).
\]
另一方面用固定尺度的升维次调和均值并结合 \(T\) 外的局部光滑界，\(M(h_0)\le C(1+m_j)\)。这就证明了 (1) 的第一步。

## 4　远幅误差的换算

由[前稿 §6](round-120-stability.md)中的首模正交实相差 \(a_j=\|e_j^{\rm err}\|_{H^1(T\setminus\bar D)}\) 有 \(\delta_j\le C_\eta a_j^2\)。该节 Wronskian 项的平方根界可由有限球谐截断加强。令 \(A=A_{C_j}-A_D\)。固定一张包围 \(\bar T\) 的大球面，场差的 Cauchy 数据在其上一致有界。外 Green 表示中的远幅核是 \(e^{-i\omega\cdot y}\) 及其法导。在这固定球面上把指数截至 \(n-1\) 阶，一致误差至多 \(C B^n/n!\)。故 \(A\) 有次数至多 \(n\) 的球面多项式逼近且余项有这同一上界。球谐加法公式和 Cauchy 不等式给
\[
             \|A\|_\infty\le C(n+1)(E_j+B^n/n!).
\]
取 \(n\) 为 \(2|\log E_j|/\log|\log E_j|\) 向上取整，充分晚有 \(B^n/n!\le E_j\)。

令 \(b_j=E_j|\log E_j|/\log|\log E_j|\)。于是前稿 (6a) 的 Wronskian 至多 \(C b_j\)，其余归一证明不变。确实若 \(b_j=o(a_j^2)\)，实相差归一后两份球波系数为 \(O(E_j/a_j)=o(1)\)，减掉小的整 Herglotz 解即恢复出射。在 \(T\setminus\bar K\) 的内侧闭面上用单位 \(H^1\) 界及 Green 表示，归一实相差在 \(\partial T\) 附近光滑趋零。由 (6a) 归一差有零极限能量且极限在两壁为零，与首模正交及第二谱隙矛盾。故 \(a_j^2\le C b_j\)，得 (1)。

## 5　激发的首模必从上方接近

固定 §1 中的 \(G\)，写
\[
  L_G=G\setminus\bar D,\quad Q(u,v)=\int_{L_G}(\nabla u\cdot\nabla v-uv),
  \quad Q(u)=Q(u,u),\quad
  \tau_j=\lambda_1(G\setminus\bar C_j)-1 .
\]
设 \(e_j\) 如 (2)。在整个 \(L_G\) 内谈弱极限，比较体内按零延拓。以下只在实空间作配对。所有外边界法导都取 \(\nu_G\)。

**首先 \(e_j\to e\) 强于 \(H^1_0(L_G)\)。** 取 \(\chi\in C^\infty_c(G)\) 在 \(\bar K\) 的邻域为一。用 \(Q(\chi v_j)=\int |\nabla\chi|^2v_j^2=O(1)\) 及 \(\|\chi v_j\|_2\sim m_j\)，得 \(\tau_j\le C m_j^{-2}\)。此时尚没有符号。任一弱收敛子列的极限 \(e_*\) 非负、二范数为一且 \(Q(e_*)\le0\)。又 \(Q(\chi v_j,e_j)=O(1)\)，因为 \(Q(v_j,e_j)=0\)，而 \((1-\chi)v_j\) 在外领有界于 \(H^1\)。除以 \(m_j\) 得 \(Q(e,e_*)=0\)。已知 \(Q(e)=0\)，故由第二谱隙 \(e_*=e\)，且 \(\tau_j\to0\)，梯度强收敛。

取
\[
  \beta_j=\int_{L_G}v_j e_j\sim m_j,\qquad
  Y_j=v_j-\beta_j e_j .
\]
则 \(Y_j\) 在 \(H^1(L_G)\) 中有界。确实将 \(\chi v_j\) 去掉首模投影，得 \(r_j\)。由 \(Q(r_j)=Q(\chi v_j,r_j)=-Q((1-\chi)v_j,r_j)\le C\|r_j\|_{H^1}\)，在移动域第二谱隙下 \(r_j\) 有界。剩下的外领项及其首模投影也有界。由于 \(Q(v_j,e_j)=0\)，
\[
             \tau_j\beta_j^2=Q(Y_j)-Q(v_j)=O(1).                   \tag{5}
\]
这里 \(Q(v_j)=\int_{\partial G}v_j\partial_\nu v_j\to Q(\psi)\)。对一切移动域的零迹测试 \(g\)，有
\[
                   Q(Y_j,g)=-\tau_j\beta_j\int e_jg .               \tag{6}
\]

**去掉首模后的极限在整个 \(B\) 为零。** 取 \(Y_j\rightharpoonup Y\)，并取强 \(L^2\) 和几乎处处收敛。由 (6) 及第一相的容量截断，在 \(B\) 内有 \((\Delta+1)Y=0\)。下面从移动首模方程导出 \(Y|_B\in H^1_0(B)\)，不预设 \(B\) 的边界正则性。

令 \(R_j\) 为 \(\chi Y_j\) 截到 \([-M,M]\)，\(R\) 为极限的相同截断。固定 \(\epsilon>0\)，用 \(R_j^2/(e_j+\epsilon)\) 测首模方程。它是有界于 \(H^1_0(L_G)\) 的移动域零迹测试，弱极限由逐点极限识别。传到极限得
\[
                 Q(e,R^2/(e+\epsilon))=0,\qquad
        \int \frac{R^2|\nabla e|^2}{(e+\epsilon)^2}
                                  \le 4\int|\nabla R|^2 .          \tag{7}
\]
后一式展开前式、舍去非负的 \(\int eR^2/(e+\epsilon)\) 再用 Cauchy 即得。于是 \(R\nabla e/e\in L^2(B)\)。函数 \(Re/(e+\epsilon)\) 属于补零的 \(H^1_0(B)\)，可先把分子中的 \(e\) 换成 \((e-\delta)_+\) 在室内紧支撑逼近。由 (7) 及支配收敛，令 \(\epsilon\downarrow0\) 得 \(R1_B\in H^1_0(B)\)，再令 \(M\to\infty\)。因 \(\chi=1\) 于 \(B\)，所需零迹得证。故 \(Y|_B\) 是首模倍数，由 \(\int Ye=0\) 即为零。

**严格的正偏差。** \(Y-\psi\in H^1_0(L_G)\)，且 \(Q(Y-\psi,e)=0\)。由第二谱隙，
\[
         Q(Y)-Q(\psi)=Q(Y-\psi)>0 .                                \tag{8}
\]
若不严格，则 \(Y-\psi\) 是 \(e\) 的倍数，与 \(Y|_B=0\) 及两相在 \(B\) 内独立矛盾。由 (5) 及下半连续性，\(\tau_j\beta_j^2\) 有严格正的下极限。

在 \(G\setminus\bar K\) 内，\(Z_j=\beta_j e_j=v_j-Y_j\) 在任意离开 \(\bar K\) 的紧子领上有 \(H^1\) 界，也包含直到 \(\partial G\) 的闭外领。由零迹和固定边界椭圆估计，子列光滑收敛至非负 Helmholtz 解 \(Z=\psi-Y\)，在 \(\partial G\) 为零。令 \(\ell=-\partial_\nu Z\)。对实际第二相及实际第一相分别用首模方程分部，有
\[
 \begin{split}
  \int_{\partial G}\psi\,\ell
       &=\lim_j \tau_j\beta_j^2\ \ge Q(Y-\psi)>0,\\
  \int_{\partial G}\phi\,\ell&=0 .                                  \tag{9}
 \end{split}
\]
第一式来自 \(0=Q(v_j,e_j)=\tau_j\beta_j+\int_{\partial G}v_j\partial_\nu e_j\)。第二式中实际第一相有界，\(\tau_j\beta_j\to0\)。故 \(Z\) 非平凡，连通外领中严格正，Hopf 引理给 \(\ell>0\) 于每一点。每个子列都可如此提取，得 (2)。尤其若有一个这样的 \(G\) 使 \(\lambda_1(G\setminus\bar C_j)\le1\)，便不可能沿这些项失紧。

## 6　变号外迹的两个检验

### 6.1　先在已知外领做 Dirichlet 试验

在 \(\bar K\subset G_1\Subset G\) 上选同类小外扩。在 \(G\setminus\overline{G_1}\) 上令 \(P_g\) 解 Helmholtz 方程，外壁取实迹 \(g\)，内壁为零。此域首值严格大于一，否则可和 \(e\) 搭配违反第二谱隙。由 (9) 和第二 Green 公式
\[
            \int_{\partial G}g\,\ell
            =\int_{\partial G_1} Z\,\partial_{\nu_{G_1}}P_g .       \tag{10}
\]
因此对每个实数 \(a\)，取 \(g=(\psi+a\phi)|_{\partial G}\)，右边的法导必须在某点**严格正**。取 \(g=\phi|_{\partial G}\) 则法导必须变号，除非恒为零。恒零将由 Cauchy 唯一性推出 \(\phi=0\) 于 \(\partial G\)。后一情形 \(\phi\) 在 \(L_G\) 内是零迹解，与 \(e\) 同给非正方向，且二者独立，故也不可能。这里 \(\nu_{G_1}\) 指向外领。试验不需要外迹 \(g\) 有固定符号。

### 6.2　在两种固定约束之间估计泄漏

下面只解固定域的变分问题。为实光滑外迹 \(g\) 定义两种提升。

* \(H_g\) 是在 \(L_G\) 内、内壁零迹、在 \(B\) 内为零、外迹为 \(g\) 的最小 \(Q\) 提升。
* \(N_g\) 加强上面的约束，要求提升属于在 \(B\) 内为零、在 \(\bar K\cap\{\phi=0\}\) 邻域为零的函数的 \(H^1\) 闭包。取闭包前也要求内壁零迹和同一外迹。

两种提升都存在且唯一。齐次约束空间上 \(Q\) 强制正定，否则由补零首模 \(e\) 和紧嵌入违反第二谱隙。外领截断给出任意外迹的竞争函数。令
\[
 d_g=N_g-H_g,\quad \Delta(g,h)=Q(d_g,d_h),\quad
 p=\psi|_{\partial G},\quad
 L(g)=Q(H_p,H_g)-\int_{\partial G} g\,\partial_\nu\psi .
\]
则对所有这样的 \(g\) 同时有
\[
 \boxed{\quad
 \left|\int_{\partial G}g\,\ell-L(g)-\tfrac12\Delta(p,g)\right|
       \le \tfrac12\sqrt{\Delta(p,p)\Delta(g,g)} .\quad}            \tag{11}
\]

事实上
\[
             Q(Y,N_g)=\int_{\partial G}g(\partial_\nu\psi+\ell).
\]
先取固定外领支撑的提升，由 \(Y=\psi-Z\) 得到。两提升之差在加强后的齐次空间，先以在上述闭零集附近为零的测试逼近，再避开 \(\bar C_j\) 的其余小容量部分。具体地，测试可先有界截断，随后乘以一减去孔截断，导数中原测试梯度的误差由孔截断在局部 \(L^2\) 趋零和支配收敛控制。其余误差由容量界控制。再用 (6) 即得等式。

设 \(r=Y-H_p\)，属于第一种齐次空间。由前式和极小性，
\[
       \int_{\partial G}g\,\ell=L(g)+Q(r,d_g),\qquad
       Q(r)\le Q(r,d_p).
\]
不等式用 (9) 第一式，并用 \(Q(\psi)=\int p\partial_\nu\psi\)。故在这个正定空间中 \(Q(r-d_p/2)\le Q(d_p)/4\)，对 \(d_g\) 用 Cauchy 即为 (11)。

例如令 \(\gamma=Q(H_p)-Q(\psi)>0\)，严格性由 (8) 对 \(H_p\) 的同一证明。若 \(g\ge0\) 不恒为零，(11) 给出的上端点必须严格正。若 \(g\ge p+a\phi|_{\partial G}\)，则上端点至少为 \(\gamma\)。特别地对 \(g=(p+a\phi|_{\partial G})^+\)，可用连续迹提升将公式推广至此 Lipschitz 迹。检查两种允许的放大符号时分别替换 \(\psi\)。第 120 轮 (12) 只考察负部的最小能量，这里还要求整个探测壁上同一个严格正函数满足 (9)–(11)。

## 7　证据边界

本稿对第 120 轮失控紧集、谱隙、外场估计和相位分解按所链版本使用。新的容量迭代、首值方向及变号通量限制为纸笔证明。它们没有给任意细管的几何下界。若管径、开口及谱调谐允许任意小的参数，(1)–(2) 本身仍不能排除所有一相失紧，更未排除一般较大容器中的两相共振。
