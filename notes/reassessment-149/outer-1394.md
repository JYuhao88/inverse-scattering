# 第 1394 轮　容许固定距离外伸时，乘积一阶界给测度边值与容量限制

[内侧截断](flux-1394.md) · [调和替换](hybrid-1393.md) · [测度外边值](edge-1393.md)

## 一　允许外伸

固定合法闭体 K，\(S=\partial K,\ \Omega=\mathbb R^3\setminus K,\ p=1-e_K,\ b=\partial_\nu p>0\)，法线指向流体。任取同球 \(B_R\) 内的原题合法闭体列 \(D_j\)，要求平衡势补 \(P_j\to p\) 局部二范数收敛。K 也严格在此球内。固定真实单束，按[内侧稿](flux-1394.md)定义 \(U_j,m_j=P_jU_j,J_j,J_j^*\)。取固定足够窄的开内领 T，假定
\[
        \sup_j\|m_j\|_{H^1((B_{3R}\setminus K)\cup S\cup T)}<\infty .   \tag{1}
\]
包含穿过 S 的整个领。材料和流体可多次穿过 S。不控制余下的深腔。没有外伸时，[内侧稿](flux-1394.md)只用内领一阶界已经足够。

**结论。** 沿任一子列可再取子列，存在 S 上有限复测度 \(\sigma\)，使
\[
 a_j(\omega,d)\longrightarrow a_K(\omega,d)
       +\frac1{4\pi}\int_S \partial_\nu U_K(y,-\omega)\,d\sigma(y)       \tag{2}
\]
在观察球逐阶成立。记 \(m,J\) 为相同子列在较窄内领的乘积和通量弱极限，\(\theta\) 为该领流体指示的弱星极限。对 S 上任何光滑 h 及其在较窄内领的光滑延拓 g，内端前已截断，有
\[
 \begin{split}
     \int_S b h\,d\sigma &=\int_T(k^2m g-J\cdot\nabla g),\\
     \int_S b |h|\,d|\sigma|
      &\le C\left(\int_T \theta (|g|^2+|\nabla g|^2)\right)^{1/2}.      \tag{3}
 \end{split}
\]
因此即使[调和替换](hybrid-1393.md)出现开流体残量，极限真场在全部 \(\Omega\) 上仍无体源，远幅误差由唯一的测度边值给出。没有声称任意辅助测度表示本身都支在壁上。

## 二　极限通量

用 (1) 及[内侧稿](flux-1394.md)第四节的截断恒等式 (11)，在 \(\Omega\cap B_{2R}\) 和完整较窄领上，\(U_j\nabla P_j,J_j,J_j^*\) 二范数有界。抽列使 \(m_j\to m\) 强二范数、一阶弱收敛，通量分别二范数弱趋 \(J,J^*\)。于 \(\Omega\cap B_{2R}\) 令 \(V=m/p\)。由[势梯度强收敛](flux-1394.md)第三节，抽列使 \(P_j,\nabla P_j,m_j\) 几乎处处收敛，故在此开集
\[
 U_j\nabla P_j\rightharpoonup V\nabla p,\quad
 J=p\nabla V-V\nabla p,\qquad J^*=p\nabla|V|-|V|\nabla p .
\]
首式用有界二范数和几乎处处收敛，末式用
\(J_j^*=\nabla|m_j|-2|U_j|\nabla P_j\)。
在整个较窄领和外侧同时有
\[
                \operatorname{div}J=-k^2m,\qquad
                \operatorname{div}J^*\ge-k^2|m|.                     \tag{4}
\]
这就给 \((\Delta+k^2)V=0\) 于 \(\Omega\cap B_{2R}\)。由 \(\nabla p\) 在 S 非零，\(V\) 直到 S 平方可积。\(m=pV\) 的外迹为零，否则沿法线平方积分发散。

固定球外环没有材料，势有正下界，真场逐阶内紧，故 V 以同一入射及出射条件唯一延至无穷远。可在环内固定球面用收敛的 Cauchy 数据和自由出射表示验证，远幅也逐阶收敛。

## 三　从一阶分布迹得到有限测度

取外侧紧支于固定领的光滑延拓 H，壁值也为 h。把内侧 g 和外侧 \(G=H\epsilon/(\epsilon+p)\) 拼成一阶测试，先不令 \(\epsilon\) 变动。用 (4) 有
\[
 \int_T(k^2m g-J\cdot\nabla g)
                     =\int_\Omega (J\cdot\nabla G-k^2mG).
\]
两边都只积分支撑所在处。非负的两延拓可用模及 \(J^*\) 替换，相应**左边大于等于右边**。这是非负一阶测试的正则逼近，由二范数界保障通过。外侧利用 \(J=\nabla m-2V\nabla p\) 及 m 的零迹分部，右端等于
\[
 -\int_\Omega V(\Delta+k^2)(pG)
       =\int_\Omega V H\frac{2\epsilon^2|\nabla p|^2}{(\epsilon+p)^3}
                 +o(1).                                            \tag{5}
\]
因为 \(pG=H F_\epsilon(p)\)，其中 \(F_\epsilon(t)=\epsilon t/(\epsilon+t)\)，
\(F_\epsilon,F_\epsilon'\) 有界且正处趋零，p 调和，余项按 \(|V|\) 支配。模的式子也有同一展开，V 换成其模。

先取两边延拓在 S 附近均为一且非负。故正核乘 \(|V|\) 在固定较小外领上的积分有界。其余外领远离 S，积分趋零。在该闭领上把正核乘 V 和乘 \(|V|\) 同时取测度弱星极限，分别记为 \(\lambda,\lambda^+\)，支于 S，且 \(|\lambda|\le\lambda^+\)。由 (5) 得到 (3) 第一行，其中 \(d\sigma=b^{-1}d\lambda\)。第二行先取非负 g，以
\[
  \int_S h\,d\lambda^+\le
       \int_T(k^2|m|g-J^*\cdot\nabla g)
            \le C\left(\int_T\theta(|g|^2+|\nabla g|^2)\right)^{1/2}
\]
得到，最后一步回到原列在流体上用 Cauchy 再取极限。一般 g 用正则模。

## 四　读出远幅

在外侧改取 \(G=U_K(x,-\omega)/p\)，光滑到 S，迹为 \(h=\partial_\nu U_K/b\)。其对应真测试场记为 Z。在任一大球包围的截域中
\[
       Z\nabla V-V\nabla Z=G J-m\nabla G .
\]
右边的外向穿球通量等于
\(\int_T (J\cdot\nabla g-k^2 m g)=-\int_S b h\,d\sigma\)。
确实 \(GJ\) 在内外分部用 (4) 和内侧延拓 g，\(m\nabla G\) 在 S 没有法向贡献，而外侧散度之差为零。外球通量又等于 \(-4\pi(a_V-a_K)(\omega,d)\)，由减去 \(U_K(\cdot,d)\) 后的同入射出射差场与 Z 用远场表示得到。证得 (2)。由[测度迹](edge-1393.md)及 Rellich，V 在外域恰为 \(U_K(\cdot,d)\) 加该测度的出射解。

因此[内侧稿](flux-1394.md)的曲线消去、带权容量条件在 (1) 下仍适用。若一侧每个极限 \(\theta\) 均允许在整壁取一且在领内加权能量趋零的截断，则整列远幅趋于 K 的真值。两侧分别满足且逐球谐趋同即可提取。是否存在不同合法极限满足全部输入仍然未定。

## 五　确定辅助测度本身，允许非零的极限误差

沿已选子列，对[调和替换](hybrid-1393.md)的每个固定小正则值 s 有
\[
 \lambda_{j,s}\stackrel{*}{\rightharpoonup}\lambda_s,\qquad
 \operatorname{supp}\lambda_s\subset\{p=s\},\qquad
 \lambda_s\stackrel{*}{\rightharpoonup} b\sigma\quad(s\downarrow0).
\]
更精确地，对固定水平面上的任意光滑 h，在 \(0<p<s\) 取真壁零、水平为 \(s h\) 的调和解 W，则
\[
             \lambda_s(h)= k^2\int_{0<p<s} V W
                                  +\int_S\partial_\nu W\,d\sigma . \tag{6}
\]
所以极限中作用于开流体的那部分测度确实消失。此结论比只确定外部辐射强。

首先固定 s 的总变差界自动成立。取光滑 \(\chi\) 在 \(s/3\) 以下为零，在 \(2s/3\) 以上为一。按[穿孔比较](rflux-1394.md)中的截断想法，记 \(v=v_{j,s}[h]\) 为真低势区的调和提升，\(\|h\|_\infty\le1\)，故 \(|v|\le P_j\)。利用 v 调和以及 \((1-\chi(P_j))U_j\) 在上水平附近恒零、在真壁与 v 同时取零，得
\[
  \lambda_{j,s}(h)=\int_{0<P_j<s} v[-\Delta(\chi(P_j)U_j)] .
\]
先用光滑数据即可。右端涉及 \(U_j,\ \nabla P_j\cdot\nabla U_j,\ U_j|\nabla P_j|^2\)，只在 \(P_j\ge s/3\) 读取。该处最终位于 \(\{p\ge s/6\}\)，用补零次调和均值即可。由 (1) 和第二节，
\(U_j,\nabla U_j,U_j\nabla P_j,\nabla P_j\) 在所需区域均有二范数界，常数可依赖 s。Cauchy 给固定 s 的总变差界，未用深腔的乘积一范数。

取 \(f,W_j,W\) 如[穿孔比较第七节](rflux-1394.md)，这里暂指带源辅助解。对每个固定小正则值 s 有
\[
               \int_{\{P_j>s\}\cap B_{2R}}|U_j-V|\longrightarrow0 .
\]
用 \(m_j\to pV\) 强二范数，分母 \(P_j\ge s\) 及势收敛即得。更大球外环也有逐阶收敛。故同稿 (H) 和球面积分配对给任意弱星极限
\[
 \lambda_s(W/p)=\int_\Omega Vf
   -\int_{\partial B_{R'}}(W\partial_r V-V\partial_r W)
             =k^2\int_{0<p<s} VW+\int_S\partial_\nu W\,d\sigma .
\]
最后的等号对光滑边值由 Green 公式，S 的外域法向是 \(-\nu\)。一般有限测度在[组合层](edge-1393.md)表示中逼近密度，保持总变差有界。体积分传极限用 \(C|x-y|^{-2}\) 核的三维局部一范数尾一致趋零，壁法导连续。W 在 S 附近调和并光滑到壁。

先取 W 紧支于 \(p>s\)，即得 \(\lambda_s\) 在该开集为零。原支撑的极限只可能在 \(p\ge s\)。再将 (6) 所需的调和解跨水平光滑延拓并截断，令 \(f=(-\Delta-k^2 1_{\{p>s\}})W\)，给出 (6)，也就确定全部弱星极限。

最后 \(|W|\le p\|h\|_\infty\) 给 \(|\partial_\nu W|\le b\|h\|_\infty\)，故各 \(\lambda_s\) 有一致总变差界。对任一固定光滑环境测试 h，\(W-ph\) 在低势领两端零值，Laplace 项一致有界。因 \(-\Delta(p(s-p))=2|\nabla p|^2\) 在此有统一正下界，比较得 \(|W-ph|\le C_h p(s-p)\)，于是 \(\partial_\nu W=b h+O_h(s)\)。体积分由 V 可积趋零，即得最后的测度极限。

## 六　只有内侧一阶界且任意外伸的判据

此节另取[穿孔比较](rflux-1394.md)的正势 \(u_j\)，不再假设 (1)。用固定 \(K_j=K\)，一切面积、深度只在 K 内量取。若
\[
 \sup_j\|u_j U_j\|_{H^1(T)}<\infty,\qquad
 \sup_{0<l<u/2}\liminf_j\int_l^u\frac{dt}{A_j(t)}=\infty
                    \quad\text{对每个充分小的固定 }u>0,            \tag{7}
\]
则 \(a_j\to a_K\) 逐阶成立。这里 \(A_j(t)\) 是[内侧稿](flux-1394.md)第四节的截面流体面积。第一项只控制一种由几何和 k 加权的真总场，任意固定距离伸出的薄材料及其邻域不需要声场界。与无外伸的 (12) 相比，(7) 有意先固定下端 l，因这次无法把乘积任意反射穿过带材料的外领。

证明。若失败，由穿孔比较 (A) 可取子列，其 \(\int_{T_j}\widehat b_j|U_j|\) 有固定正下界。用 (A) 的第一式替换内侧稿 (2)，取截面截断得该稿 (10)，其中 \(B_j\) 可取某个固定 \(c>0\)，并在内领用 \(u_j\) 代 \(P_j\)。同样有局部 (11)。记 \(n_j=u_j U_j\)，在 T 取一阶弱、二范数强极限 n，外迹沿子列强二范数收敛，由固定光滑领的迹紧性。

若 n 的外迹不为零，则某个固定 \(\epsilon>0\) 及一块固定正面积的集合上该迹模超过 \(2\epsilon\)。一阶界给沿法线取值的切片与外迹在面二范数中至多相差 \(C\sqrt t\)，故对某一小 u，所有充分大的 j 在 \(0<t<u\) 的几乎所有切片都有统一正面积上 \(|n_j|>\epsilon\)，与 (7) 矛盾。因此 n 的外迹为零。

再取 u 小使内侧稿中 \(M_j(u)\le C\sqrt u<c/2\)。在该稿 (11) 取 \(\chi=1\) 于 \([l,u]\)，在 \([l/2,l]\) 导数至多 \(C/l\)，在 \([u,2u]\) 上至多 \(C/u\)。先固定 l，强二范数收敛给
\[
 \limsup_j \|n_j\nabla\chi\|_2^2
                     \le C\int_T |n|^2/t^2\le C'\|n\|_{H^1(T)}^2 ,
\]
末步为外迹为零时沿法线的一维 Hardy 不等式，亦可由对 \(-1/t\) 分部和 Cauchy 得到。上界与 l 无关。故该稿 (10) 令 j 取此子列的上极限，对所有 \(0<l<u/2\) 给倒面积积分的一致上界，又与 (7) 矛盾。证毕。此证明实际给穿孔比较中的 \(B_j\to0\)。

条件 (7) 未把修改势换回静态势，也未推出每列真实逼近都自动满足它。已知的[强二范数反模型](rprod-1393.md)必须失去相应的内领一阶控制。
