# 第 1475 轮　弱实相逼近时，两个反向角峰与每个横向的辐射代价

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [公开共同荷](common-1007.md) · [两实相乘积](product-1297.md) · [球谐截断](visible-1383.md) · [平移出射](motion-893.md)

**纸笔候选，待独立核查。** 固定包围球及波数，取任意一对原题相异全角同测件。无须压力上界、几何正则常数、谱隙或近特殊几何。公共远幅 A 以 \(e^{ik|x|}/|x|\) 归一，使用通常球面积。记 \(G\) 为无界公共流体，\(V=1_G U_i,\ W_i=1_{X_i\setminus\bar G}U_i\)，不同侧保留有界公共口袋中的不同场。取 \(\theta\) 使
\[
 a^2=\sum_i\|\Re(e^{-i\theta}W_i)\|_2^2
  \quad\text{最小},\qquad b^2=\sum_i\|\Im(e^{-i\theta}W_i)\|_2^2 .
\]
二者是 [1292](pressure-1292.md) 两份真实压力矩阵之和的特征值。两者正，因至少一室非空且每个开片两实相独立。以下考虑 a 充分小，定义两个实数 \(n,N>1\)
\[
             n\log n=\log(1/a),\qquad N\log N=\log(e^2+b).
\]
所有常数仅依赖固定球及 k。

## 一　固定对的不等式及其后果

给任意单位 \(e\perp d\)。当 \(N\le n^2\) 时，
\[
 N\ge n-C n/\log n,\qquad
 \boxed{\quad T_e=\int_{S^2}(\omega\cdot e)^2 |A(\omega)|^2\,d\omega
       \ \ge\ \frac{c n}{(N-n)_++n/\log n} .\quad}                 \tag{1}
\]
超出范围已要求强实相极大，未用 (1) 推断该支的同阶下界。两横向总和满足更广的界，任意 N 均有
\[
 T_{e_1}+T_{e_2}\ \ge\ \frac{c}{\log^+(N/n)+1/\log n}              \tag{2}
\]
其中 \(e_1,e_2\) 正交且垂直 d。另有逐壁必要条件。令 \(q_i=\partial_{\nu_i}U_i,\ y_i=\Im(e^{-i\theta}q_i),\ \nu_{i,e}=\nu_i\cdot e\)，法向指向流体，\(e_T=e-\nu_{i,e}\nu_i\)。则
\[
  a\,\left\|2\nu_{i,e}\partial_{e_T}y_i+
             y_i\operatorname{div}_{\partial D_i}(\nu_{i,e}e_T)\right\|_\infty
                   \ge c T_e\qquad(i=1,2).                        \tag{3}
\]
例如若 \(b=O(1/a)\)，每一张壁上大相的压力及切向一阶导数按 b 归一后，\(\|\nabla_\Gamma y_i\|_\infty/b+\||\mathrm{II}_i|y_i\|_\infty/b\) 至少按 \(c\log n\) 发散。

任一列若 \(a\to0,\ \log b/\log(1/a)\to1\)，则每个横向的**未归一**能量 \(T_e\) 一致趋无穷。但其占比一致趋零。写 \(K_j(\omega,p)\) 为通过 j 阶的球谐正交投影核，\(j=\lfloor n\rfloor\)，必有
\[
 \left\|A-\frac{2\pi i}{k}
    \left[K_j(\cdot,d)+e^{2i\theta}K_j(\cdot,-d)\right]\right\|_2=o(n),
 \qquad  \|A\|_2^2=\left(\frac{2\pi}{k^2}+o(1)\right)n^2.          \tag{4}
\]
归一强度弱趋于两极各半的点质量，方向可逐件转正。给出了两极之间仍不可消失的传输代价，未证明此类真件列存在。

## 二　用真实全角列在低、高阶各锁一端

写 \(L=\Delta+k^2,\ e^{-i\theta}LV=\mu+i\chi\)，其中 \(\mu,\chi\) 是实测度。由 [1007 第二节](common-1007.md) 对两实投影的测度控制，测试固定球上等于一的截断，得
\[
 \|\mu\|_{\rm TV}+\sum_i\|\Re(e^{-i\theta}q_i)\|_{L^1(\partial D_i)}
               \le Ca,\qquad \|\chi\|_{\rm TV}\le Cb .             \tag{5}
\]
这里使用相异连通件在公开面上的共同壁荷为零，不能移用于一般近似列。以 \(\widehat\lambda(\xi)=\int e^{-i\xi\cdot x}d\lambda(x)\) 记 Fourier 变换，出射表示给
\[
      e^{-i\theta} A=-(\widehat\mu(k\omega)+i\widehat\chi(k\omega))/(4\pi).
\]
取 \(H=\lceil N+C_1N/\log N\rceil\)，\(C_1\) 充分大。由指数核 Taylor 截断，
\[
 \|(1-\Pi_H)A\|_2\le C e^{-c H},\quad
 |[(1-\Pi_H)A](d)|\le C e^{-c H},\qquad \|A\|_2\le C N .           \tag{6}
\]
前两式因一致余项 \(Cb(C/H)^H\)，投影从二范数到上确界损失 \(O(H)\)。最后用 \(k\|A\|_2^2=4\pi\Im A(d)\) 和投影点值界。常数可加大使尾部统一小于任一预先固定小量。

设 \(K=G^c\)，其体积有固定正下界，因包含非空差室。从 [1297 第一节](product-1297.md) 的实层分解得
\[
 F(x)=\int e^{ik\omega\cdot x}d\lambda(\omega),\qquad
 \lambda=\tfrac12(e^{-i\theta}\delta_d+e^{i\theta}\delta_{-d})
                         +\tfrac{k}{16\pi^2}\widehat\chi(k\omega)\,d\omega,
 \quad \|F\|_{L^2(K)}\le Ca .                                       \tag{7}
\]
事实上 F 在 K 上等于余弦层作用于 \(\mu\)，用局部平方可积核和 (5) 已够。由 (5)(6) 有 \(\|\lambda\|_{\rm TV}\le C N\)。

设 \(N\le n^2\)，\(J=\lfloor n-C_2 n/\log n\rfloor\)，\(C_2\) 充分大。则
\[
 \Big\|\Pi_J A-\frac{2\pi i}k
    [K_J(\cdot,d)+e^{2i\theta}K_J(\cdot,-d)]\Big\|_2\le C e^{-c n}. \tag{8}
\]
逐项核查如下。K 上有体积固定正下界的集合满足 \(|F|\le Ca\)。在包含 K 和固定原点小球的大球中，(7) 取到 \(2\lceil n\rceil\) 次 Taylor 多项式，一致误差至多 \(C n^2(C/n)^{2n}\le a\)。从大球任一点作射线，对上述集合用极坐标积分，某条射线上有固定正长度的好集。取次数加一的节点，点距至少 c 除以次数，按序排列后 Lagrange 权的分母含两个阶乘，故外推至射线起点损失至多 \(e^{Cn}\)。全大球有 \(|F|\le Cae^{Cn}\)。在 \(0<kr_0\le1/2\) 的固定小球面投影，乘子为 \(4\pi i^\ell j_\ell(kr_0)\)；由球 Bessel 交错级数，至 J 阶逆乘子至多 \(\exp(J\log J+CJ)\)。取 \(C_2\) 足够大得 \(\|\Pi_J\lambda\|_2\le Ce^{-cn}\)。最后将 \(\widehat\chi\) 换回 A，(5) 的误差为 \(O(a)\)，给出 (8)，包括其复相位。由 (6)(8)，至少每隔一阶有一整层的原子系数不能在尾部，故 \(H\ge J-1\)，即第一节的 N 下界。以下可将 H 再增二，以保证 H 大于 J。

## 三　逐个横向，避免将总和下界拆开

取 e 为球谐极轴，d 为赤道零方位。令 \(A_{\ell m}\) 为标准复球谐系数，\(z_{\ell m}=\overline{Y_{\ell m}(d)}\)。当 \(\ell+m\) 偶且 \(0\le m\le\ell/2\) 时
\[
 |z_{\ell m}|^2=\frac{2\ell+1}{4\pi}
     \prod_{\pm} 2^{-(\ell\pm m)}
                    \binom{\ell\pm m}{(\ell\pm m)/2}
                       \asymp 1.                                  \tag{9}
\]
取两种奇偶中使 \(|1+(-1)^\ell e^{2i\theta}|\ge\sqrt2\) 的一种。令 j 是 J 以下含 J 的最后一个该奇偶阶，l 是大于 H 和 j 的首个该奇偶阶。对 \(0\le m\le j/2\) 与 j 同奇偶，按步长二从 j 走至 l，设
\(u_{hm}=A_{hm}/z_{hm}\)。由 (8)(9) 及 (6)，有 \(|u_{jm}-u_{lm}|\ge c\)。

球谐乘 \(\omega\cdot e\) 的相邻阶递推系数为
\(b_{hm}=\sqrt{(h^2-m^2)/(4h^2-1)}\)，对应 h 与 \(h-1\)。在 d 处相乘为零，故对上述各步
\[
  [(\omega\cdot e)A]_{h+1,m}
   = b_{h+1,m} z_{hm}(u_{hm}-u_{h+2,m}).
\]
用 (9) 及 Cauchy 不等式，平方和对每个 m 至少为 \(c/(l-j)\)。可取的 m 至少 \(cn\) 个，各取不同的正交系数。再用 \(l-j\le C[(N-n)_++n/\log n]\) 得 (1)。这一步不需要远幅在 d 周围有任何旋转对称性。

## 四　两横向总和与任意大的 N

此处改以 d 为极轴，\(t=\omega\cdot d,\ c_j=\int A(\omega)P_j(t)d\omega\)，\(P_j(1)=1\) 为 Legendre 多项式。记 \(T=\int(1-t^2)|A|^2\)。对 \(\sqrt{1-t^2}A\) 用正交族 \(\sqrt{1-t^2}P_l'(t)\) 作 Bessel 不等式给
\[
   T\ge\sum_{l\ge1}\frac{l(l+1)}{4\pi(2l+1)}
                                     |c_{l-1}-c_{l+1}|^2 .
\]
这里用了 \((1-t^2)P_l'=l(l+1)(P_{l-1}-P_{l+1})/(2l+1)\)。当 \(N\le n^2\)，从第三节同样选的 j 至 l，两个端点系数差有固定下界。按步长二求和并用带权 Cauchy 不等式，\(T\ge c/\log(l/j)\)，给 (2)。

当 \(N>n^2\)，(7) 和 K 的体积下界仍给 \(\int |A|\ge c\)，因为固定球内 \(|\cos(kd\cdot x-\theta)|\) 小于 \(\epsilon\) 的体积至多 \(C\epsilon\)，再用 (5)。由 (6) 可去掉两极半径 \(c_0/N\) 的帽，仍留一半一范数。余下区域 \((1-t^2)^{-1}\) 的积分至多 \(C\log N\)，得 \(T\ge c/\log N\)。此时 \(\log N<2\log(N/n)\)。

## 五　压力梯度和角峰

对任一原壁，令 \(Z=\partial_e U_i\)。因 \(e\perp d\)，Z 纯出射且远幅为 \(ik(\omega\cdot e)A\)。壁值为 \(\nu_{i,e}q_i\)，法导为
\(\partial_{e_T}q_i-H_i\nu_{i,e}q_i\)，其中 \(H_i=\operatorname{div}_{\partial D_i}\nu_i\)。出射通量、壁上分部及 \(x_i=\Re(e^{-i\theta}q_i)\) 给
\[
  k^3 T_e=\int_{\partial D_i}\nu_{i,e}
                   (x_i\partial_{e_T} y_i-y_i\partial_{e_T}x_i)
         =\int_{\partial D_i} x_i
              [2\nu_{i,e}\partial_{e_T}y_i+y_i\operatorname{div}_\Gamma(\nu_{i,e}e_T)] .
\]
由 (5) 即得 (3)。若 \(b\le C/a\)，则 \(N-n\le C'/\log n\)，故 \(T_e\ge c\log n\)。

最后假设 \(N/n\to1\)。球谐加法公式给双峰模板在 J 阶以内的二范数平方为
\(2\pi J^2/k^2+O(J)\)，因反足交叉核只有 \(O(J)\)。这已由 (8) 锁定。中间 \(J<\ell\le H\) 在 d 的点值为 \(o(n^2)\)，因为有 \(o(n^2)\) 维、在 d 的投影核对角为 \(o(n^2)\)，再用 (6)。由光学恒等式及 (8) 的正向值
\(A(d)= i n^2/(2k)+o(n^2)\)
得总质量恰为上述首项加 \(o(n^2)\)，故过渡带二范数为 \(o(n)\)，截断阶换成 \(\lfloor n\rfloor\) 也只损失 \(o(n)\)，得 (4)。单峰核的归一能量集中于相应极，因
\(\int (1-\omega\cdot d)|K_j(\omega,d)|^2d\omega=(j+1)/(4\pi)\)
（用 Legendre 相邻阶递推）。另一极同理，两峰交叉项归一后对有界权一致为小。由 (4) 和有界乘子得所述弱收敛及横向占比。

本稿约束假想精确异对。未由窄峰方向的极限推出单件散射算子在其它入射方向有同样极限，也没有从 (3) 获得对一般几何相反方向的上界。
