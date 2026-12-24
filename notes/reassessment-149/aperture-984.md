# 第 984 轮　同一频率下角窗中的全部入射测度与解析误差

[983 单射线](read-983.md) · [981 半线谱](probe-981.md) · [757 近频读数](arc-757.md)

## 一　结论与输入

沿用 983 的局部数据。固定一个实零点 \(p\)，在方向开集 \(W\subset S^2\) 中取
\[
        c_\omega=p-R\omega,\quad X=1+s/R,\quad
             c_\omega+RX\omega=p+s\omega,\quad\kappa=kR .
\]
半射线从 \(c_\omega\) 经过 \(p\) 到无穷，在同一场的解析域内。远区由有限复测度 \(\mu\) 的入射及真实出射解组成。允许有限测度有奇异连续部分。对每个 \(\omega\)，只用 983 的单点圆平均序列计算 \(\widetilde U_R(s,\omega)=\mathcal U(1+s/R)\)。本步不输入任何远场读数，也不需要移动波数。

对任意 \(\varphi\in C^\infty_c(W)\)，定义双线性分布读数
\[
 \mathcal A_R(\varphi)=
  -\frac{ik}{2\pi}\lim_{T\to\infty}\frac1T
   \int_1^T s e^{iks}\int_W\widetilde U_R(s,\omega)\varphi(\omega)\,d\omega\,ds .
\]
则存在 \(W\) 上实解析的复密度 \(b_R\)，使
\[
   \boxed{\quad
     \mathcal A_R(\varphi)
       =\int_{S^2}\varphi(-d')e^{ikd'\cdot p}\,d\mu(d')
                     +\int_W b_R(\omega)\varphi(\omega)\,d\omega .
      \quad}                                                        \tag{1}
\]
对任何紧角窗 \(W'\Subset W\)，当 \(R\downarrow0\)，有 \(\|b_R\|_{L^\infty(W')}\le C R\)。还可在一个固定局部复邻域上得同界。因此固定半径已经读出入射在 \(-W\) 上的奇异部分，先取长平均再送 \(R\to0\) 可恢复该窗内**全部**入射。固定半径的结果不能由单条直线上的原子识别直接推出。密度误差不是已知为零。

## 二　证明

把测试函数在球上补零。均匀于 \(d'\)，纬线积分及两次分部给
\[
 \int_{S^2}e^{iks d'\cdot\omega}\varphi(\omega)d\omega
   =\frac{2\pi}{iks}
       \{e^{iks}\varphi(d')-e^{-iks}\varphi(-d')\}+O_\varphi(s^{-2}).
\]
纬线圆平均在两极光滑可用局部坐标 Taylor 展开，角平均消去奇次项，旋转群紧性给一致余界。故对真场 \(U(p+s\omega)\) 的上述读数恰给 (1) 第一项，出射场首项乘了 \(e^{2iks}\)，长平均消失。这里不要求入射密度存在。

再看 983 §三的内段误差。对每个 \(\omega\)，记
\[
 f_\omega(t)=e^{-t/2}U(p-R(1-e^{-t})\omega),\qquad
 \rho_\omega(B)=\ell E_{H_\kappa}(B)f_\omega.
\]
因 \(U(p)=0\)，这是一份总变差不超过 \(C_\kappa\|f_\omega\|_{H^2}\) 的测度。按 981、983，
\[
       \widetilde U_R(s,\omega)-U(p+s\omega)
                 =X^{-1}\int Y(X,\lambda)\,d\rho_\omega(\lambda).
\]
由 981 的实谱计算，
\[
    Y(X,\lambda)=A_\kappa(\lambda)e^{-i\kappa X}
             +\overline{A_\kappa(\lambda)}e^{i\kappa X}+o_\lambda(1).
\]
在实谱上有统一上界，对固定 \(\kappa\) 先用控制收敛及 Cesaro 平均，注意 \(s/X\to R\)，\(ks-\kappa X=-\kappa\)，得
\[
           b_R(\omega)=-\frac{i\kappa e^{-i\kappa}}{2\pi}
                          \int A_\kappa(\lambda)\,d\rho_\omega(\lambda).
                                                                    \tag{2}
\]
它是 \(f_\omega\) 的有界线性泛函。内段紧致和真场解析性给角坐标中取值于 \(H^2\cap H^1_0\) 的解析映射，故密度实解析。控制收敛可先逐角使用，随后由紧角窗上一致的图范数界作角积分。

当 \(0<\kappa\le1/2\) 时 \(\lambda+1/4\ge0\)，981 的递减能量直接给 \(|Y'|\le1,\ \kappa |Y|\le1\)，故 \(\kappa |A_\kappa|\le1\)。测度总变差估计常数也可统一。实际上 \(\|\ell(H_\kappa+2)^{-1}\|\) 由方程 \(u''=-H_\kappa u-\kappa^2 e^{-2t}u\)、谱下界和一维迹界统一控制。由 \(U(p)=0\)，在 \(p\) 的一个固定解析球内沿长度至多 \(R\) 积分，有
\[
     |f_\omega|+|f_\omega'|+|f_\omega''|
                         \le C R e^{-t/2}
\]
且对有界小复角邻域一致。代 (2) 即得所需误差。没有取任何频率趋零极限，\(\kappa\to0\) 来自半径。

## 三　固定两件的覆盖及反查

对原题假想同测不同对，按 983 在支撑方向 \(e\) 上的公开点取任意紧含于 \(\omega\cdot e>0\) 的角窗。假想公共场的压力在所属原壁给出 (1) 的全部输入，正隙使另一件保证实际延拓。支撑方向取三对正交轴的正负方向，六个略缩半球仍覆盖 \(S^2\)。X 可以逐窗交换两件，使用同一入射和公共无界外域，不要求口袋内等场。乘上相应的反相和分割函数后，(1) 可恢复整个 \(\mu\)。对严格嵌套可始终以实际内件为载体。

本步的量词是从一份已有完整延拓的场恢复谱。若只有壳模，所定义的解析芽继续和极限都必须验，失败能排除该候选。**不能**由全部读数等于 \(\delta_d\) 推出两壁已经同测。特别地，若事先输入的是纯束真外件的压力且可向内少许延拓，此检验本来就通过。小半径时也可由 983 §五直接恢复一切射线值，故不足以用此项支持新的唯一性声称。其独立内容是固定球可被遮断时的解析误差公式及缩放估计。停止仅改进恢复率或增加角窗个数。本文为 AI 纸笔推导。
