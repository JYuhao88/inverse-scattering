# 第 1395 轮　有限通量检验复核、降阶和必要的增长量

按 [filter](filter-1395.md) 记号。按 S 包围源球的通常解释，其主定理及第四节提取通过复核。下列降阶仍只针对合成后的完整配对，不给高阶原始读数的噪声界。

## 一　符号与范数

**须明写 S 包围源球，或要求 S 及其整个外部都在自由出射区。** 仅写“S 在此自由区内”若允许一个与源球分离的偏心小球，则所有通量恒零，主定理不成立。严格反例如下。固定非零纯束远幅 \(A_d\) 的合法件，记 F 为该件的 Herglotz 到远幅算子。在远离实体的上述偏心小球取通量。令 \(b=\tau h+\sigma A_d\)，h 为与 \(A_d\) 线性无关的固定二范数函数，\(\sigma,\tau\) 为实数。实方程 \(\operatorname{Re}\langle\bar b,A_d+Fb\rangle=0\) 在原点对 \(\sigma\) 的导数为 \(\|A_d\|_2^2>0\)，故对小的非零 \(\tau\) 有非零修正且远幅仍非零。原稿全部误差为零，可令上界 M 趋于无穷，结论矛盾。若 S 按惯例指同心包围球，则建议直接将惯例写进假设。

S 的法向取离开内球的方向，对纯平面波 \(p_\omega=e^{i\omega\cdot x}\) 有
\[
  4\pi A(\omega)=\int_S(W\partial_\nu\bar p_\omega-
                                \bar p_\omega\partial_\nu W).
\]
故 \(\mathcal B(H_b,W)=2\pi i\langle\bar b,A\rangle\)。\(\mathcal B\) 第一槽反线性，第二槽线性，分布配对 \(\langle\ ,\ \rangle\) 双线性。交换两槽时 \(2\pi i\) 变负，正好给主稿 E 的两项相减。特别 \(E(I,I)=2i\operatorname{Im}\langle\bar b,a\rangle\)。任意两整波的配对由球内 Green 公式为零。空间平移导数除以 i 后在两份角数据上都给同符号乘法，三个旋转生成元的平方和给球面 Laplace。 \(D_L\) 的实系数及双线性形式自伴性使第二项能转到 \(\overline{fa}\) 上。常数投影取 \(1/(4\pi)\) 倍积分。对 f 的 E 是反线性泛函，因此确为 \((n+1)^2\) 个复数的二范数。

球壳到迹只用固定自由内估计。远幅展开到 \(\ell-2\) 的 Taylor 多项式乘至多一次角因子仍低于 \(\ell\) 阶，得主稿 (3)。用 \(\|u\|_\infty\le(n+1)\|u\|_2/\sqrt{4\pi}\) 作乘积截断，\(l>L\) 处的乘子虽可指数增长，\([l(l+1)]^L/(L!)^2\le e^{Cl}\) 对所有 L 成立。取有限 t 阶、对 b 用负范数只损固定幂。主稿 (4) 中 \(M^{-4+o(1)}\) 配 b 后为 \(M^{-3+o(1)}\)，舍去 a 的尾与 b 配对为 \(M^{-2+o(1)}\)，指数无误。第四节只需 [rooms 第三节](rooms-1395.md) 的单件双侧逼近结果，归一前整修正已在固定球所有固定阶趋零，这一步不用双件的公开横交假设。

## 二　少一项检验，降低常数

令
\[
       v=\langle b,g\rangle,\quad s=\|P_n a\|_2^2,\qquad
       \epsilon_* = |\operatorname{Re}\langle\bar b,a\rangle|
                              +\sup_f |E(T_f,R_g)|.
\]
可删 \(E(I,I)\)。事实上取 \(f=g\) 合格，主稿末式直接给
\(4\pi E(T_g,R_g)=s(\bar v-v)+\mathrm{误差}\)，恢复 \(\operatorname{Im}v\)。取任意固定 \(\theta\ge0\)，
\[
 n=\lceil\alpha J\rceil,\qquad L=\lceil\lambda J\rceil,
        \qquad \alpha>2+\theta,\quad\lambda>\alpha+2+\theta .
\]
有
\[
 \|P_n b\|_2+\|H_b\|_{C^{p_0}(K)}
      \le C\{\epsilon_*+M^{2-\alpha+o(1)}
                           +M^{2+\alpha-\lambda+o(1)}\}.
\tag{1}
\]
确实 \(s\to1\)，替换 \(D_L\) 为常数投影后两项总误差为第二个幂次，第一个幂次控制 \(|\operatorname{Re}v|\) 所需的截尾误差。再按原稿取上确界，整波余项仅 \(M^{1-\alpha+o(1)}\)。所以原稿 \(M^{-1/2}\) 精度允许取 \(\alpha>5/2,\ \lambda>\alpha+5/2\)，而极限提取只需 \(\alpha>2,\ \lambda>\alpha+2\)。

还可把唯一的实数条件换成 \(|\operatorname{Re}v|\)，记新误差为 \(\epsilon_{\rm low}\)。只用有限阶出射球谐先组成其真实外出射场 \(W_{\le n}\)，由 \(\mathcal B(H_b,W_{\le n})/(2\pi i\|A\|_2)\) 的实部读取，等价于将出射远幅余项扣除后再作原实数检验。取包围全部源的同心自由球，低阶外出射场由球 Hankel 系数给出。这是更换一个标量读数，并未断言在较小 n 时两读数自动近似。此时 (1) 可改为
\[
 \|P_n b\|_2+\|H_b\|_{C^{p_0}(K)}
      \le C\{\epsilon_{\rm low}+M^{1-\alpha+o(1)}
                           +M^{2+\alpha-\lambda+o(1)}\},
 \qquad\alpha>1+\theta,\quad\lambda>\alpha+2+\theta .
\tag{2}
\]
因控制 \(|\operatorname{Re}v|\) 已无截尾误差。\(M^{-1/2}\) 精度可取 n、L 分别略大于 \(1.5J,4J\)，仅趋零可分别略大于 \(J,3J\)。

单独的实信息一般不能也删去，甚至固定真件也不行。写纯束远幅 \(A_d\ne0\)，Herglotz 到远幅的有界算子为 F。取充分小的非零实常数 c，令 \(b=c(I-cF)^{-1}A_d\)，则此实际混合实验的 \(A=A_d+Fb\ne0,\ b=cA\)。一切 \(E(T,R)\) 均为零，因 \(b\) 与归一远幅为同一实倍数。整修正非零。可固定实验而让允许上界 M 趋无穷。

## 三　原实数检验的截尾代价

主稿第一节仅要求 W 在固定球外真实出射，未要求内侧存在零迹壁。对这个精确适用范围，当 \(\limsup n/J<2+\theta\)，并且 L 足够大到下文 \(\ell\le L\)，一般无法对原 \(\epsilon\) 得到 \(O(\epsilon+M^{-\theta})\) 的界，\(\theta>0\)。取小 \(\eta>0\) 使
\[
 \ell=\lfloor(2+\theta-\eta)J\rfloor>n,\qquad
 \delta=M^{-1-\theta+\eta/2},\quad
 a=\frac{Y_0+\delta Y_\ell}{\sqrt{1+\delta^2}},\quad
 b=\frac M2(-\delta Y_0+Y_\ell)
\]
其中 \(Y_0,Y_\ell\) 为实二范数单位球谐。取远幅为 a 的有限球 Hankel 和 W。固定球壳上第 \(\ell\) 阶单位远幅的出射项一阶范数至多
\(\exp(\ell\log\ell+O(\ell))\)，由球 Hankel 三项递推及一阶导公式即得。故 W 的壳范数 \(O(1)+M^{1-\eta/2+o(1)}\)，连同 b 满足先验上界。此时 \(\langle\bar b,a\rangle=0,\ g\) 为常数。\(D_L\) 已消掉两份高项，\(T_f\) 则无法将高项送至零阶。两份常数成实比例，故全部被测 E 精确为零。可是 \(\|P_n b\|_2=M^{-\theta+\eta/2}/2\)，且在原点的整修正同阶。仅需否定趋零时取 \(\theta=0,\ \delta=M^{-1}\) 和 \(\ell=\lfloor(2-\eta)J\rfloor\) 即可。这解释 (1) 的 \(\alpha\) 门槛，未证明 L 的最优性，也不把此出射反模型说成真声软壁。

## 四　固定合法球的更低阶反例

以下 W 确由声软壁产生。取固定小正半径 \(\rho\) 的球，实束方向北极，固定包围球和外部自由球壳。令 \(Y_{\ell\ell}\) 为二范数单位复球谐，方位阶即 \(\ell\)，
\[
     b=B_\ell Y_{\ell\ell},\qquad
     B_\ell=(4\pi j_\ell(1))^{-u},\qquad 0<u\le1 .
\]
\(j_\ell\) 为球 Bessel 函数，充分大 \(\ell\) 时 \(4\pi j_\ell(1)>0\)。取 \(K=\{|x|\le1\}\)，则
\[
 \|H_b\|_{L^2(|x|=1)}=(4\pi j_\ell(1))^{1-u},\qquad
       \log B_\ell=u\ell\log\ell+O(\ell).
\tag{3}
\]
这是平面波展开和 \(j_\ell(1)=(1+O(1/\ell))/(2\ell+1)!!\) 的直接结果。

记指向北极的纯束远幅为 \(A^0\)，它只含方位零阶。球上给 Herglotz 输入 \(Y_{\ell\ell}\) 的远幅恰为
\[
 \gamma_\ell Y_{\ell\ell},\qquad
 \gamma_\ell=4\pi i\, j_\ell(\rho)/h_\ell^{(1)}(\rho),\qquad
 |\gamma_\ell|\le \rho^{2\ell+1}\exp(-2\ell\log\ell+C\ell).
\]
前式由逐阶零迹和 \(h_\ell^{(1)}(r)\sim(-i)^{\ell+1}e^{ir}/r\) 给出。上界对 \(0<\rho<1/2\) 一致，因 \( |j_\ell(\rho)|\le C\rho^\ell/(2\ell+1)!!\)，由 \(h_{m+1}=(2m+1)h_m/\rho-h_{m-1}\) 和头两项显式式子有 \(|h_\ell|\ge\ell!\rho^{-\ell-1}\)。同样展开北极入射，其第 m 阶输入系数为 \(\sqrt{(2m+1)/(4\pi)}\)，可知 \(\|A^0\|_2\asymp \rho\)，纯束 W 的固定壳一阶范数 \(O(\rho)\)。修正项的壳范数至多
\(B_\ell|\gamma_\ell|\exp(\ell\log\ell+C'\ell)\)，故预先取 \(\rho\) 充分小即为 \(O(\rho)\)。另由方位正交，实际远幅范数不小于 \(\|A^0\|_2\)。因此可取 \(M=2B_\ell\)，得 \(J\sim u\ell\)，即使 t 取零也满足条件。

只要 \(n<\ell\)，\(g=\overline{P_n a}\) 仍为方位零阶。对每个 f，乘 f 的方位偏移至多 n，乘 g 和 \(D_L\) 均不改方位阶。故 E 中涉及 \(A^0\) 与 b 的所有项为零，只剩修正的自作用。由于 \(D_L\) 在至多 \(\ell+n\) 阶上的乘子绝对值至多 \(e^{C(\ell+n)}\)，对任意 L 有
\[
     \epsilon+\epsilon_{\rm low}
             \le e^{C''\ell} B_\ell^2|\gamma_\ell|/\rho .
\tag{4}
\]
当 \(L\ge\ell+n\) 时 \(R_g\) 甚至将两份高项精确消去。选定 \(\rho\) 足够小，(4) 对 \(u=1\) 指数趋零，但 (3) 不趋零。故 \(\limsup n/J<1\) 不能保证整修正消失。对目标精度 \(M^{-\theta}\)，若 \(\limsup n/J<1+\theta\)，取 \(1/(1+\theta)<u<1\) 且 \(u\limsup(n/J)<1\)，则最终 \(n<\ell\)。这时 (4) 为
\(\exp(-2(1-u)\ell\log\ell+O(\ell))\)，而 (3) 为
\(\exp(-(1-u)\ell\log\ell+O(\ell))\)，同时远大于该误差和 \(M^{-\theta}\)。特别 (2) 的 n 主系数已经不能再降。此固定球例否定的是先验估计，未构造两个分离真件逼近同测。

若改测所有原始平移、旋转微分词，也不能在一般合法件上只取 \(o(J)\) 阶。取 \(u=1,\ \rho=1/\ell\)，此时仍有上述一致的外壳界。任两个长度至多 m 的词在 \(2m<\ell\) 时仍使北极束与修正交叉项严格为零，因为每步方位偏移至多一。由球面一阶导数估计，作用在 \(Y_{\ell\ell}\) 上的二范数至多 \((C(1+\ell+m))^m\)。故各配对余项至多
\[
       (C(1+\ell+m))^{2m} B_\ell^2|\gamma_\ell|/\rho
          \le \exp(-2\ell\log\ell+2m\log\ell+O(\ell)).
\]
即使合计指数个词对仍趋零，而修正在单位球上保持非零。这里变化的几何只是一列缩小的实心球。
