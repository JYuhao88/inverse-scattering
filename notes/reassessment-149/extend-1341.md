# 第 1341 轮　交叠区的全谱计数与异场口袋能承担的低模数

[1340 首根与四维球面](hidden-1340.md) · [442 室并](union-442.md) · [1201 等场选面](return-1201.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　任意有界开集的计数式

对三维有界开集 Y 和频率 \(t>0\) 记
\[
                 N_Y(t)=\#\{j:\lambda_j^D(Y)\le t^2\}.
\]
用 \(H^1_0\) 及重复计数，空集取零。记 \(\Omega_1,\Omega_2\subset A\) 为任意这样的开集，\(H=\Omega_1\cap\Omega_2\)。存在绝对常数 \(C_*>0\)，对 \(k>0,\ M>C_*k\) 有
\[
 \boxed{\quad N_{\Omega_1}(k)+N_{\Omega_2}(k)
            \le N_A\!\left(\frac{k}{1-C_* k/M}\right)+N_H(M).\quad}    \tag{1}
\]
允许 H 有任意多低模。右端的交叠谱计数只取一份。由此在固定同测对中，每个不等场口袋 B 能抵销的低模数至多为 \(N_B(M)\)，还受它所接两侧黑室的低模数限制，见第七节。

[1340](hidden-1340.md) 在 \(N_H(M)=0\) 时已有对应计数。此处从第一侧模态系数中扣除至多 \(N_H(M)\) 个实线性条件，使改进的局部 Poincaré 估计仍然成立。条件是三维球均值为零，不能把它直接用于随第四变量演化的调和提升。以下先用调和提升取得局部上界，然后在四维球面计算中把三维函数沿第四变量取常值，保留 Poisson 方程的右端。

## 二　用交叠谱数选球

下文 C 表示可变化的绝对常数。取足够大的绝对常数 L，置 \(r=L/M\)。考虑所有满足
\[
                 \lambda_1^D(H\cap B_r^3(z))<M^2
\]
的球，取其中两两不交且不能再加入一球的有限族 \(B_r^3(z_j)\)，球数 n 不超过 \(N_H(M)\)。确实各球内能取一个支在交叠开集内的严格低 Rayleigh 商函数，不交补零后用极小极大原理。逐个添加必在有限步结束。每个满足条件的球都在某个 \(B_{3r}^3(z_j)\) 内。三倍球重叠数有绝对上界。

令 \(f_i\) 是 \(\Omega_i\) 中任意实低模组合，波数不超过 k，向外补零。只给 \(f_1\) 加 n 个线性条件
\[
                    \int_{B_{3r}^3(z_j)} f_1=0 .                      \tag{2}
\]
给常数 \(a_1,a_2>0\) 及任意球心 x，记
\(\psi=\min_i |f_i|/a_i\)，即先逐项除后取最小。若 \(s\ge12r\)，则
\[
 \int_{B_{2s}^3(x)}\psi^2
     \le C r^2\sum_i a_i^{-2}
       \int_{B_{3s}^3(x)} \big(|\nabla f_i|^2+s^{-2}|f_i|^2\big).     \tag{3}
\]
证明时先用紧支逼近和 \(H^1\) 的格运算连续性得 \(\psi\in H^1_0(H)\)。令 g 为 \(\psi\) 乘以一个在 \(B_{2s}^3(x)\) 上为一、紧支于 \(B_{5s/2}^3(x)\)、梯度至多 \(C/s\) 的 \([0,1]\) 截断。在整个三维空间取从固定网格缩放得到的光滑平方分割 \(\sum_\ell\chi_\ell^2=1\)，每项紧支在一个半径 r 球内，\(\sum_\ell|\nabla\chi_\ell|^2\le C/r^2\)。例如以间距 \(r/2\) 平移一个在同心半径 \(r/2\) 球内为一的径向截断，再除以总平方和的平方根。

对所在球不满足上面严格低根条件的项，\(\chi_\ell g\) 可在交叠与该球的开交内用 \(M^2\) 的 Poincaré 估计，平方范数之和至多
\[
        M^{-2}\left(\int|\nabla g|^2+C r^{-2}\int g^2\right).
\]
其余项的平方范数和至多为 g 在所选三倍球并上的平方积分。凡三倍球遇 g 支集都在 \(B_{3s}^3(x)\)，因为 \(6r\le s/2\)。在每个这样的球用 \(g\le |f_1|/a_1\)，由 (2) 及通常球上均值 Poincaré 估计，其总贡献至多
\[
                 C r^2 a_1^{-2}\int_{B_{3s}^3(x)}|\nabla f_1|^2 .
\]
取 L 足够大以吸收 \(C/(Mr)^2\) 项，估计 \(\nabla g\) 即得 (3)。此处小球和三倍球都不必包含在 H 内，均值针对已补零的三维函数。

## 三　低模组合的局部尺度

写 \(R=1/k\)，取实正交规范 Dirichlet 基并略去侧指标，
\(f=\sum_{\lambda_j\le k^2}c_j\phi_j\)，令 \(g=\sum\lambda_j c_j\phi_j\)，均向外补零。在本侧开集内 \(-\Delta f=g\)。取两个调和提升
\[
 V(y,t)=\sum c_j e^{\sqrt{\lambda_j}t}\phi_j(y),\qquad
 W(y,t)=\sum R^2\lambda_j c_j e^{\sqrt{\lambda_j}t}\phi_j(y).
\]
取 \(0\le\chi\le1\) 光滑紧支于 \(B_5^3\)，在 \(B_4^3\) 为一。对任一 x 置
\[
 A_f(x)=R^{-2}\left(\int_{-4R}^{4R}\int_{\mathbb R^3}
            \chi((y-x)/R)^2(V^2+W^2)\,dy\,dt\right)^{1/2}.
\]
则
\[
 \begin{split}
 \sup_{B_{3R}^3(x)}(|f|+R^2|g|)&\le C A_f(x),\\
 \|A_f\|_2+R\|\nabla A_f\|_2&\le C\|f\|_2 .                          \tag{4}
 \end{split}
\]
第一式在开集内取点值，外部取补零值。两份提升平方补零后在四维弱次调和，因为可用本身乘光滑紧支函数作柱内零迹测试。因此内点可用半径 R 的次均值不等式。第二式由正交性及在 \(L^2(dy\,dt)\) 范数内对截断求导得到。

以下固定 x，使 \(f_1(x) f_2(x)\ne0\)，故 x 在 H 内。平移 x 为零。记 \(A_i=A_{f_i}(x)>0\)，欲证
\[
                  |f_1(x) f_2(x)|\le C (r/R)^2 A_1 A_2 .             \tag{5}
\]
只需在 \(r/R\) 足够小时证明。在四维中改用 \(F(y,t)=f(y)\)，\(G(y,t)=g(y)\)。取 \(\sigma=|S^3|\)，球面范数与配对均用归一面积。设 \(v_s=F(s\,\cdot)\)，
\[
 D(s)=|F(0)|^2+\sigma^{-1}\int_{B_s^4}|z|^{-2}|\nabla F|^2,\qquad
 E(s)=\sigma^{-1}\int_{B_s^4}|z|^{-2}FG .
\]
这里 F 的梯度只有三个空间分量。弱恒等式 \(\Delta F^2=2|\nabla F|^2-2FG\) 在整个四维成立，因为 \(F\varphi\) 可以作开柱内的零迹测试。由球平均求导、再对径向积分，几乎处处有
\[
 \begin{aligned}
  D(s)&=\|v_s\|_2^2+\langle v_s,s\partial_s v_s\rangle+E(s),\\
  \langle v_s,s\partial_s v_s\rangle
        &=(\sigma s^2)^{-1}\int_{B_s^4}(|\nabla F|^2-FG),\\
  sD'(s)&=\|s\partial_s v_s\|_2^2+\|\nabla_S v_s\|_2^2 .              \tag{6}
 \end{aligned}
\]
球心在两侧内部，零处核可积。式 (6) 也可先对径向光滑测试积分，再用球面切片。D 单调。对 \(s\le2R\) 令 \(a(s)=A_f(x)(s/R)^2\)，
\(L_s=\operatorname*{ess\,sup}_{0<t\le s}\|v_t\|_2\)。由 (4)(6) 给
\[
        |E(s)|\le C a(s)L_s,\qquad
        L_s^2\le D(s)+C a(s)L_s,\qquad
        L_s\le C\big(\sqrt{D(s)}+a(s)\big).                          \tag{7}
\]
第二式用第二行的梯度项非负。又 \(D(R)\le C A_f(x)^2\)。确实柱内用 \(F\varphi^2\) 测试和 (4) 得
\(\int_{B_{2R}^4}|\nabla F|^2\le C R^2 A_f(x)^2\)，在 \([R,2R]\) 中选一半径使 \(\|s\partial_s v_s\|_2\le C A_f(x)\) 且 (6) 成立，用第一式及单调性即得。

## 四　控制静态提升的右端误差

取足够大的绝对常数 K，对每一侧另置
\[
 D_*(s)=\max\{D(s),K^2a(s)^2\},\qquad
 z(s)=\frac{K a(s)}{\sqrt{D_*(s)}},\qquad
 \mathcal D(s)=D_*(s)e^{z(s)} .
\]
这里 \(0\le z\le1\)。三者局部绝对连续，零处按极限取值。令 \(b=sD_*'/D_*\)，则
\[
          \mathfrak b=\frac{s\mathcal D'}{\mathcal D}
                       =(1-z/2)b+2z\ge0.                             \tag{8}
\]
在 \(D_*=K^2a^2\) 处几乎处处 \(b=\mathfrak b=4\)，这也包括两份函数相等的正测度集。设
\(\mathcal L=\{s:\mathfrak b_1+\mathfrak b_2<4\}\)。在该集上两侧均有 \(D_*=D\)、\(b<4\)，以下忽略零测例外。由 (7)，\(|E|\le C(z/K)D\)，取 K 足够大使此项不超过 \(D/2\)。由 (6)
\[
 \|v_s\|_2\ge c\sqrt D,\qquad
 b\ge 2\alpha(v_s)(1-Cz/K),\qquad
 \alpha(v)=\sqrt{1+\|\nabla_S v\|_2^2/\|v\|_2^2}-1 .                   \tag{9}
\]
第一项因 \(D/2\le\|v_s\|^2+2\|v_s\|\sqrt D\)。第二项用
\[
 \|s\partial_s v_s\|^2+\|\nabla_S v_s\|^2
    \ge 2\alpha(v_s)\big(\|v_s\|^2+\langle v_s,s\partial_s v_s\rangle\big).
\]
这是 Cauchy 不等式和一个平方。可使 \(\alpha(v_s)\le3\)。

在 \(\mathcal L\) 上令 \(w_i=|v_{i,s}|/\|v_{i,s}\|\)，\(\eta=\|\min(w_1,w_2)\|_2\)。断言
\[
                    4-\mathfrak b_1-\mathfrak b_2\le C\sqrt\eta .     \tag{10}
\]
只需考虑 \(\sqrt\eta\le 1/4\)。取 \(u_i=(w_i-\sqrt\eta)_+\)，令 \(t_i\) 为其正集归一面积。两正集交面积至多 \(\eta\)，\(\eta=0\) 时直接成立。又 \(\|u_i\|\ge1-\sqrt\eta\)，截断不增梯度，故
\[
  (1-\sqrt\eta)(1+\alpha(u_i))\le 1+\alpha(v_{i,s})\le4 .
\]
按 [1340 §二](hidden-1340.md) 的四维球帽首根估计，\(\alpha(u_i)\ge\pi/\theta_i-1\ge 2(1-t_i)\)，其中 \(\pi t_i=\theta_i-\sin(2\theta_i)/2\)。因此 \(t_i\ge c_0>0\)，且
\(\alpha(v_{i,s})\ge 2(1-t_i)-C\sqrt\eta\)。写 \(h_i=2(1-t_i)\)。由 (8)(9)，
\[
   \mathfrak b_i\ge 2h_i+(2-h_i)z_i-Cz_i/K-C\sqrt\eta
                 \ge 2h_i-C\sqrt\eta .
\]
末步一次固定 K 足够大，因为 \(2-h_i=2t_i\ge2c_0\)。用 \(t_1+t_2\le1+\eta\) 即得 (10)。保留 (8) 中的正项使右端误差可以在所有半径上吸收。

## 五　从局部均值约束恢复乘积估计

若 \(12r\le s,\ 4s\le R\)，则
\[
 \int_{[s,2s]\cap\mathcal L}\eta(t)^2\,\frac{dt}{t}
        \le C(r/s)^2\sum_{i=1}^2\frac{\mathcal D_i(4s)}{\mathcal D_i(s)}.  \tag{11}
\]
事实上在所积半径上 \(\|v_{i,t}\|\ge c\sqrt{\mathcal D_i(s)}\)，由 (9)、\(e^{z_i}\le e\) 和单调性。取 \(a_i=\sqrt{\mathcal D_i(s)}\) 用 (3)，因 F 沿第四坐标恒定，上式左端至多
\[
 C s^{-4}\int_{B_{2s}^4}\min_i\frac{|F_i|^2}{a_i^2}
        \le C s^{-3}\int_{B_{2s}^3}\psi^2 .
\]
而定义与 (7) 给
\[
 \int_{B_{3s}^3}|\nabla f_i|^2\le C s\,\mathcal D_i(4s),\qquad
 \int_{B_{3s}^3}|f_i|^2\le C s^3\mathcal D_i(4s).
\]
这里 \(B_{3s}^3\times(-s,s)\subset B_{4s}^4\)，第二式在四维球内按球平均积分。代 (3) 得 (11)。

沿用 [1340 §三](hidden-1340.md) 的分组，写 \(P(s)=\mathcal D_1(s)\mathcal D_2(s)\)，令 \(s_j=12r\,2^j\)，\(s_J\le R<2s_J\)。取
\[
                 d_j=4\log 2-\log(P(s_{j+1})/P(s_j)),\qquad j<J .
\]
\(j<J-1\) 时，若 \(P(4s_j)\le 2^8 P(s_j)\)，则 (10)(11) 与 Hölder 得 \(d_j\le C(r/s_j)^{1/2}\)。否则 \(d_j+d_{j+1}<0\)，遇 \(d_j>0\) 就与下一项配对，这些配对不交。最后一项至多 \(4\log 2\)，因此 \(\sum d_j\le C\)。按 (7)(8) 及第三节末的上界，
\[
 |f_1(x)f_2(x)|^2=P(0)\le P(s_0)\le C(r/R)^4 P(R)
                            \le C(r/R)^4 A_1^2 A_2^2 .
\]
这证明 (5)。若 \(12r>R\)，直接由 (4) 也有 (5)。

## 六　从系数空间扣除约束

设 \(p=N_{\Omega_1}(k)+N_{\Omega_2}(k)\)，\(l=p-n\)，其中 n 为 (2) 条数。若 \(l\le0\) 已得 (1)。否则令 \(\Pi\) 为 A 的前 \(l-1\) 个模的投影。在原 p 维实系数空间里加上 (2) 与 \(\Pi(f_1+f_2)=0\)，共至多 \(p-1\) 条实线性条件，故能取 \(\|f_1\|_2^2+\|f_2\|_2^2=1\)。

对选好的组合令 \(\tau_i=C(r/R)A_{f_i}\)，C 取足够大，使 (5) 给
\(|f_1f_2|\le\tau_1\tau_2\)。按 [1340 §四](hidden-1340.md)，
\(u_i=(f_i-\tau_i)_+-(-f_i-\tau_i)_+\in H^1_0(\Omega_i)\)，两支及梯度几乎处处不同时非零。归属可对固定的非负阈值用紧支逼近。令 \(u=u_1+u_2\)，由 (4) 及 \(\|\nabla f_i\|\le k\|f_i\|\) 得
\[
  \|(1-\Pi)u\|_2\ge1-Cr/R,\qquad
  \sqrt{\lambda_l(A)}\,\|(1-\Pi)u\|_2\le\|\nabla u\|_2\le k(1+Cr/R).
\]
第一式先由互斥得 \(\|u\|\ge1-Cr/R\)，再用 \(\|\Pi u\|\le\|u-f_1-f_2\|\le Cr/R\)。取绝对常数 \(C_*\) 足够大，用 \(r/R=Lk/M\) 即得 (1)。本证明既不用 H 的首根下界，也没有丢掉两侧的重数。

以上实际得到比 (1) 多一项位置限制。若两侧低模和超过右侧第一项 l 个，则任何第二节中的极大族都至少有 l 个球。这些两两不交的半径 \(L/M\) 球内各有一块交叠开集，首根严格低于 \(M^2\)。此处 l 专指低模缺额。

## 七　同测几何的口袋计数

沿用 [1340 §五](hidden-1340.md) 的互不包含同测对、黑室、白室和有界包围开集 A。两侧黑室分别组成集合 \(\mathcal B_1,\mathcal B_2\)。以 \(p_V=N_V(k)\) 为室权，令 \(p_0\) 为所有有界白室的室权之和。每个室权至少三。每个异场口袋 B 恰在两侧各一间黑室内，给这对顶点连一条容量 \(N_B(M)\) 的边。忽略零容量，剩下有限条，因为这些开袋两两不交且都在 A 内。

**必要条件。** 设 \(K_0=k/(1-C_* k/M)\)。网络上能送出至少
\[
          \left(p_0+\sum_{V\in\mathcal B_1\cup\mathcal B_2}p_V
                                      -N_A(K_0)\right)_+                \tag{12}
\]
个整数单位的流，每份由第一侧经一条袋边到第二侧。每间黑室总流量不得超过其室权，每袋不得超过其容量。

事实上任取 \(U\subset\mathcal B_1,\ V\subset\mathcal B_2\)，将 U 的室与有界白室合并为第一开集，V 的室合并为第二开集。交叠恰为两端属于 U、V 的袋的并。每份不交开并的 Dirichlet 计数相加，由 (1) 得
\[
      p_0+\sum_{X\in U\cup V}p_X-N_A(K_0)
                 \le\sum_{B:\,\text{两端分别在 }U,V}N_B(M).          \tag{13}
\]
从源向左室、右室向汇各按室权连边，袋边从左向右。任一源汇割，以 U 为留在源侧的左室、V 为留在汇侧的右室，其容量恰为 (13) 右端加上 \(U\cup V\) 以外的室权之和。最小割和整数最大流定理给出 (12)。

例如 \(\lambda_4(A)>k^2\) 时，两侧各一黑室且无有界白室，因为同侧各室已有严格的谱预算。取
\[
             M=\frac{2 C_*k}{1-k/\sqrt{\lambda_4(A)}} .
\]
则 \(N_A(K_0)\le3\)，所以所有不等场袋合计至少有三个频率不超过 M 的模。若只有一个有界公共分量 B，则它必须异场且 \(\lambda_3(B)\le M^2\)。即使存在很多口袋，也不能单凭一袋首根通过就认定满足计数。尚未排除能容纳足够多低模的口袋，也未从同测强迫一般包围域的谱缺口。

## 八　端点核对

可把 (1) 最后一项及 (12)(13) 各袋的容量同时换成 \(\#\{\lambda_j<M^2\}\)。第二节选择球用严格低于 \(M^2\) 的试验，因此所得有限维子空间最大 Rayleigh 商严格低于此值。未选中的好球只须首根不低于 \(M^2\)。其余估计及割容量论证不变。包围域的计数仍保留原来的闭端点。
