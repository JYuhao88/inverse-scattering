# 第 1336 轮　有固定宽度连接柱时，首个半波厚度的两张起伏零壁消去中心角谱

[共同屏](screen-1006.md) · [长走廊](axial-1038.md) · [双远壁](strip-1237.md) · [临界角密度](circle-1238.md) · [缓变壁](angles-1239.md)

## 一　假设与结论

考虑把分离的远端控制件改成一件连到中心的材料，在它的受照侧还需要同一真实场的第二张完整零壁。下文容许任意固定宽度的连接柱，包括横向可传播的情形。允许改变两壁、连接及共同远场。所得结论涉及一列几何的中心极限，使用一个关于真实柱段压力的条件。

用波数的倒数为长度单位，故 \(k=1\)，取入射 \(e^{iy}\)，\(X=(x,y)\in\mathbb R^2\times\mathbb R\)。令 \(L\to\infty\)，
\[
 s=L-y,\qquad \delta=L^{-1/2},\qquad r=|X|,\qquad
 \rho(u)=\sqrt{1+|u|^2},\quad \omega(u)=(u,1)/\rho(u),\quad
 \beta(u)=1/\rho(u).
\]
取非空有界连通开窗 \(\Omega\Subset\mathbb R^2\setminus\{0\}\)。所有局部结论都在任意相对紧的较小窗内使用。在屏上用 \(u=x/L\)，在过中心的射线上用 \(u=x/y,\ y>0\)，二者只在有界 s 内差 \(O(L^{-1})\)。

令 \(D_L\) 为原题的一件真体，\(U_L\) 为它的总场，向实体补零。记
\[
 \sigma_L=(\Delta+1)U_L=\partial_{\nu_{D_L}}U_L\,dS,\qquad
 v_L=\Re(e^{-iL}U_L)
\]
其中 \(\nu_{D_L}\) 从实体指向流体。使用以下假设。

1. 在 \(x/L\in\Omega\) 上有两张光滑图 \(s=h_i(x)\)，
   \[
       |h_0|\le C\delta,\qquad |h_1-\pi|\le C\delta .                \tag{1}
   \]
   开条带 \(h_0<s<h_1\) 全在本件外域，\(U_L\) 从条带侧在两图上取零。两张图都可为流体中的零面，也允许远图是本件真壁。无需图的各阶导数一致有界。
2. 对某个固定 \(W>0\)，
   \[
    \overline D_L\cap\{s\ge\pi/2\}\ \subset\
               \{|x|\le W,\ s\le L+W\}.                            \tag{2}
   \]
   允许此前的远端部分任意延伸。对某个固定 \(B\ge0\)，\(\|\sigma_L\|_{\rm TV}\le C L^B\)。记
   \[
    M_j=|\sigma_L|\{s\ge\pi/2,\ j\le y<j+1\}\qquad(j\in\mathbb Z).
   \]
   另设
   \[
    \lim_{\eta\downarrow0}\limsup_{L\to\infty}
             \frac1L\sum_{|j|\le\eta L+2}M_j^2=0 .                  \tag{3}
   \]
   例如 \(M_j\) 一致有界即可。没有要求整个长柱压荷趋零。
3. 在 \(X=r\omega(u),\ u\in\Omega,\ r_0<r\le L/2\) 有
   \[
                         |v_L(X)|\le C(1+r)^A                       \tag{4}
   \]
   对某些固定 \(A\ge B,\ r_0>0\)。可增大 \(r_0\) 使这些点全在柱外，因为 \(\inf_{\bar\Omega}|u|/\rho(u)>0\)。只需这一实相的中心增长界。

**定理。** 对每个中心开锥 \(r>r_0,\ \omega\in\omega(\Omega)\) 上的局部子列极限 v，两个径向读数在这个角窗都为零。具体地，取 \(\psi\in C_c^\infty(\omega(\Omega))\)，在球面其它地方延零，取整数 \(N>A+1\)，令
\[
 G=e^{-ir}r^{-1}\sum_{\ell=0}^N r^{-\ell}\psi_\ell(\omega),\qquad
 \psi_0=\psi,\qquad
 2i(\ell+1)\psi_{\ell+1}
          =-(\Delta_{S^2}+\ell(\ell+1))\psi_\ell .
\]
则
\[
 \boxed{\displaystyle
     \lim_{R\to\infty}\int_{r=R}(G\partial_r v-v\partial_rG)\,dS=0
       }\,,                                                       \tag{5}
\]
亦可将 G 换成 \(\bar G\)。只积测试支撑处。若 v 在锥内等于有限测度整波
\[
                       \int_{S^2}e^{iX\cdot n}\,d\mu(n),
\]
则 \(\mu\) 在 \(\omega(\Omega)\) 上为零。特别地，非零实解析角密度整波不能是此极限。若原复场在锥内某开集趋于有解析角密度的整波，且该整波实虚两相独立，则取 \(e^{-iL}\) 的收敛子列，(4)、内估计和唯一延拓即给矛盾。

这将 [1238](circle-1238.md) 的有界密度结论在上述条件下加强为零密度。首个半波厚度用于消去条带中的非零切频。柱宽没有小量限制，[1038](axial-1038.md) 的差室横截谱隙在此不需要。条件 (2)–(4) 并非连通性本身的推论。

## 二　平面上的精确入射等式

以下将 \(U_L,v_L\) 等也写为 \((x,s)\) 的函数。设
\[
 E=e^{-iL}U_L+2i\sin s,\qquad a+ib=E/\delta,\qquad a,b\ \text{实值}.
                                                                    \tag{6}
\]
特别有 \(v_L=\delta a\)。基本解 \(\Phi_1(X)=e^{i|X|}/(4\pi |X|)\) 满足
\((\Delta+1)\Phi_1=-\delta_0\)，由补零和出射性
\[
           U_L=e^{iy}-\Phi_1*\sigma_L,\qquad
                 E=e^{is}-e^{-iL}\Phi_1*\sigma_L .                 \tag{7}
\]
反转竖坐标不改变核。每个单位球上 \(\Phi_1\) 的二范数一致有界，故 \(U_L\) 在每个单位球的二范数至多 \(C(1+L^B)\)。也可得同阶全空间上确界。确实 \((\Delta+1)|U_L|\ge0\)，在流体内由模长的凸性得出，补零可先对 \((|U_L|-\epsilon)_+\) 用此不等式再令 \(\epsilon\downarrow0\)。对 \(e^t|U_L(X)|\) 用四维次调和均值即可。因此 (4) 也以同一增长阶延至 \(r>L/2\)。

取切向 Fourier 变换 \(\widehat f(\xi)=\int e^{-ix\cdot\xi}f(x)\,dx\)，逆变换因子为 \((2\pi)^{-2}\)。写 \(D_x=-i\partial_x,\ \lambda(\xi)=\sqrt{1-|\xi|^2}\) 于 \(|\xi|<1\)。对任意 \(\chi\in C_c^\infty(\{|\xi|<1\})\)，有
\[
\begin{split}
 \chi(D_x)(\partial_s-i\lambda(D_x))E(x,s)
     &=-e^{-iL}\mathcal R_\chi(x,s),\\
 \mathcal R_\chi(x,s)
     &= (2\pi)^{-2}\int_{s'>s}\int
         e^{i[(x-x')\cdot\xi+\lambda(\xi)(s'-s)]}
               \chi(\xi)\,d\xi\,d\sigma_L(x',s') .                 \tag{8}
\end{split}
\]
此处和下文 \(\lambda(D_x)\) 只和相应截断一起使用。事实上 \(\widehat{\Phi_1}(\xi,t)=i e^{i\lambda|t|}/(2\lambda)\)，可先取波数 \(1+i\epsilon\) 解一维常系数点源方程，再于截断内取极限。作用 \(\partial_s-i\lambda\) 时，\(s>s'\) 的项为零，\(s<s'\) 的项给 \(e^{i\lambda(s'-s)}\)，平面项也消失。这说明 (8) 的符号和无额外系数的归一。等式在 s 分布意义及几乎每层成立。若固定层的源质量为正，可取单侧极限，下文不会在这样的层上要求等式。

截断乘子在 x 上有迅降卷积核。为核查从全平面局部化的代价，注意对几乎每个 s，每个切向单位盘上 \(E,\partial_s E\) 的一范数均至多 \(C(1+L^B)\)，与 s 一致。对法导，只需在 (7) 中对单源估计
\[
 |\partial_t\Phi_1(x,t)|
 \le C |t|\big[(|x|^2+t^2)^{-3/2}+(|x|^2+t^2)^{-1}\big].
\]
第一项全平面积分一致有界，第二项在任意单位盘上一致可积。用 Fubini 即可，包括穿过材料的层。在本文的测窗内，距两端图固定正距的紧子条带中可另用齐次方程的内估计。测点离一段截断支集至少 \(cL\) 时，该段与任一固定迅降核的卷积因此是任意负幂，包括除以 \(\delta\) 后。

## 三　首半波条带只有一个局部慢模

令一个胞指固定边长 1 的水平正方形及其上的开条带，采用稍大工作窗留余量。本节证明在每个较小窗一致地
\[
 \|E\|_{L^2(\text{胞})}\le C\delta .                                 \tag{9}
\]
这也是 [1237 (5)](strip-1237.md) 的特例。下面用 (8) 补出本稿直接所需的证明。

在 \(|s-\pi/2|\le1/8\) 且 \(x/L\) 在一个较小窗时，取 \(\chi\) 为零频附近等于一、支撑足够小的截断。则
\[
                       \mathcal R_\chi=O_N(L^{-N})                 \tag{10}
\]
对每个 N 成立。对 \(s'\ge\pi/2\) 的源，由 (2) 有 \(|x'|\le W,\ 0\le s'-s\le L+O(1)\)，故
\[
       |x-x'-(s'-s)\xi/\lambda(\xi)|\ge cL .
\]
对 \(s<s'<\pi/2\) 的源，若 \(x'/L\) 在稍大窗就违反开条带畅通，故 \(|x-x'|\ge cL\)。两部分相位的二阶以上导数至多 \(C_j L\)。用相位梯度除以其模平方作分部积分，每次得 \(O(L^{-1})\)，源总质量的多项式代价可吸收。该论证只用一小段零频，不要求避开中心的所有斜向通路。

若 (9) 不成立，取一列胞使二范数除以 \(\delta\) 趋于无穷。每个 L 可平移整数格使所取胞为一格。以此为原点，在稍大窗内按 \((1+|j|)^{-P}\) 乘第 j 胞的二范数取最大，\(P>B+2\)。选中最大值的胞中心距原点 \(o(L)\)，因为全局胞范数至多 \(C(1+L^B)\) 而最大值至少为原点胞范数。将新中心移到零，除以该胞二范数 M。则 \(M/\delta\to\infty\)，归一场在相对编号 j 的胞内二范数至多 \(C(1+|j|)^P\)，直到固定正倍 L 的距离。

在每张图上 \(|E|\le C\delta\)。对 \(E/M\) 的任一正负实分量 w，取 \(z=(w-C\delta/M)_+\)，C 足够大使 z 在两壁取零。向外补零，在任意固定小区用空间截断 \(\zeta\) 得
\[
 \int|\nabla(\zeta z)|^2=\int\zeta^2 z(z+C\delta/M)+\int|\nabla\zeta|^2z^2 .
\]
故正负截断的差有局部 \(H^1\) 界，与补零原分量仅相差 \(o(1)\) 于局部二范数。抽取强局部 \(L^2\) 极限 F，支于 \(0\le s\le\pi\)，局部 \(H^1\)，有平壁零迹。中心胞范数为一，故 F 非零。在开条带解 Helmholtz，切向至多多项式增长。

对 \(F_\ell(x)=\int_0^\pi F(x,s)\sin(\ell s)\,ds,\ \ell=1,2,\ldots\)，弱方程给
\[
             (|\xi|^2+\ell^2-1)\widehat F_\ell(\xi)=0 .
\]
这里可用零迹测试函数逼近，故各 \(\ell\ge2\) 均消失，\(\ell=1\) 的系数是调和多项式。于是 \(F=A(x)\sin s\) 且 \(\widehat A\) 支于零。对 (8) 除以 M，(10) 仍趋零。在 \(|s-\pi/2|<1/8\) 内取极限，内估计给局部光滑收敛，定幂增长和迅降卷积给距中心至固定正倍 L 的可求和控制，之外的尾项由第二节处理。于是
\(\chi(D_x)(\partial_s-i\lambda(D_x))F=0\)。取 \(s=\pi/2\) 给 \(\chi\lambda\widehat A=0\)，只可能 \(A=0\)。矛盾，(9) 得证。

再用 a 的**精确**零迹。向两图外补零只为本段的局部极限。任取较小窗中的平移中心，a 都可抽出局部强 \(H^1\) 极限 \(A\sin s\)（在 \(0<s<\pi\) 外补零），此处 A 是实常数。确实同上有弱 \(H^1\)、强 \(L^2\) 极限，此次各胞二范数一致有界，调和多项式只能是常数。且
\[
       \int |\nabla(\zeta a)|^2
              =\int(\zeta^2+|\nabla\zeta|^2)a^2
\]
对本列和极限都成立，给出强收敛。在固定内部层还有全阶内收敛。

因此在任一较小窗可取
\[
                   A_L(x)=a(x,\pi/2),\qquad
        \sup |A_L|\le C,\qquad \sup|\nabla_x A_L|=o(1),              \tag{11}
\]
并且在实际条带内一致有
\[
           \sup_{\rm 胞}\|a-A_L(x)\sin s\|_{H^1(\text{胞})}=o(1).     \tag{12}
\]
若一致估计失效，沿违反估计的胞平移抽取上述极限即反证。对可能超出平带的小部分，\(\sin s\) 及其导数有界，体积趋零。最后，对任意固定乘子 \(m\in C_c^\infty(\{0<|\xi|<1\})\)，在 \(e\le s\le\pi-e,\ 0<e<1/2\) 内有
\[
                     m(D_x)\partial_s a=o(1)                       \tag{13}
\]
在较小窗一致成立，层值按几乎处处理解。此式使用 (6) 的全空间定义。任一胞平移的内极限切向恒定，被 m 消去。迅降尾在更大窗内用 (9) 和内估计，窗外用第二节的多项式界。

## 四　第二实相在径向切频处的消失

置 \(\phi(x)=\sqrt{L^2+|x|^2}=L\rho(x/L)\)。对任何在 u 变量紧支于 \(\Omega\)、在 \(-1\le s\le\pi+1\) 光滑的固定复值 c，证明
\[
 \frac1{L^2}\int_{\rm 条带} b(x,s)\,e^{\pm i\phi(x)}
                      A_L(x)c(x/L,s)\,dx\,ds\ \longrightarrow\ 0 .  \tag{14}
\]
由 (9) 得 b 在各胞的二范数一致有界。所以在 \(s\notin[e,\pi-e]\) 的损失至多 \(C\sqrt{e+\delta}\)。以下先固定 \(0<e<1/2\)。

### 分窗与非驻相

在 c 的水平支撑附近，映射
\[
       \Xi(u)=u/\rho(u),\qquad \Xi^{-1}(\xi)=\xi/\lambda(\xi)
\]
及其逆在所用紧集上一致 Lipschitz。取充分小 \(0<\eta<1/4\)，用边长 \(\epsilon\eta\) 的方格和稍大开格在 u 平面作光滑单位分解 \(\theta_j\)，只保留遇到 c 支撑的格子。开格 \(U_j\) 覆盖对应支撑，重叠度有绝对上界，\(\epsilon>0\) 固定充分小。对每格取 \(0\le\chi_j\le1\) 实偶光滑乘子，在 \(\pm\Xi(\operatorname{supp}\theta_j)\) 附近等于一，支于 \(\pm\Xi(U_j)\) 的并。所有频窗都在固定紧环 \(0<\lambda_- \le |\xi|\le\lambda_+<1\) 内，重叠度也有统一上界。可以取这些格子使 \(u\in U_j,\ \xi\in\operatorname{supp}\chi_j\) 时
\[
    \min\{|\xi/\lambda-u|,\ |\xi/\lambda+u|\}
                           \le \eta\inf_{\bar\Omega}|u|/10 .         \tag{15}
\]
这是在 u 坐标内只需保证开格直径的要求。窗数及导数可依赖 \(\eta\)。

置 \(m_j=\chi_j/\lambda\)。对 \(x/L\in U_j,\ e\le s\le\pi-e\) 考察 (8) 的 \(\mathcal R_{m_j}\)。将源分成

* \(s<s'<\pi/2\) 的部分，
* \(s'\ge\pi/2\) 且 \(|s'-L|>\eta L\) 的部分，
* \(s'\ge\pi/2\) 且 \(|s'-L|\le\eta L\) 的部分。

第一部分若非空，则 \(h_0<s<s'<\pi/2<h_1\) 在稍大工作窗成立，所以源在工作窗外，横距至少 \(c_0L\)，竖距有界。第二部分只取 \(s'>s\)。写 \(t=(s'-s)/L\in[0,1+O(1/L)]\)，则 \(|1-t|\ge\eta-O(1/L)\)，且 \(|x'|\le W\)。相位的 \(\xi\) 梯度除以 L 为
\[
                u-\frac{x'}{L}-t\,\frac{\xi}{\lambda}.
\]
由 (15)，此向量与 \((1-t)u\) 或 \((1+t)u\) 的距离至多 \(W/L+2\eta\inf_{\bar\Omega}|u|/10\)，故模至少 \(c_1\eta\)。两部分中相位二阶以上导数仍至多 \(C_j L\)，所以每个固定 \(\eta,e\) 下均给任意负幂的误差，如 (10)。

### 近中央柱段的平方和

记第三部分源为 \(\sigma^0\)，它全在 \(s'>s\)，相应 (8) 右端积分记为 \(\mathcal R^0_{m_j}\)。由 Plancherel 和频窗重叠度，取一张固定的实光滑截断 \(\chi_0\) 在上述紧环为一，支于 \(0<|\xi|<1\)，则
\[
\begin{split}
 \sum_j\|\mathcal R^0_{m_j}(\cdot,s)\|_{L^2(\mathbb R^2)}^2
 &\le C\int|\chi_0(\xi)|^2
    \left|\int e^{-ix'\cdot\xi+i\lambda s'}\,d\sigma^0(x',s')\right|^2d\xi\\
 &\le C'\sum_{|l|\le\eta L+2} M_l^2 .                              \tag{16}
\end{split}
\]
常数不依赖 \(\eta,e,s,L\)。为证第二步，把模方展开。两源横距至多 \(2W\)，\(\xi\) 上的相位梯度为
\(- (x'-x'')-(s'-s'')\xi/\lambda\)。在 \(\chi_0\) 支撑上若 \(|s'-s''|\) 足够大，梯度模至少 \(c|s'-s''|\)，故积分核至多 \(C_N(1+|s'-s''|)^{-N}\)。小竖距直接用有界性。按长度一的 y 层分组，\(|s'-s''|=|y'-y''|\)，用可求和序列和 \(2M_lM_{l'}\le M_l^2+M_{l'}^2\) 即得。此处先把小窗合并到固定频带才做核估计，未付随 \(\eta\) 发散的分部积分常数。

在 (8) 取 \(\chi=m_j\)，除以 \(\delta\) 再取实部。实偶乘子保持实函数，故
\[
  \chi_j(D_x)b=-m_j(D_x)\partial_s a
                    -\delta^{-1}\Re(e^{-iL}\mathcal R_{m_j}) .
\]
由 (13)、非驻相及 (16)，对固定 \(\eta,e\) 有
\[
 \frac1{L^2}\sum_j\int_e^{\pi-e}\int_{x/L\in U_j}
           |\chi_j(D_x)b|^2\,dx\,ds
 \le o_{\eta,e}(1)+\frac{C}{L}\sum_{|l|\le\eta L+2} M_l^2 .         \tag{17}
\]
这里 \(L^{-2}\delta^{-2}=L^{-1}\)，最后一项的 C 可统一。

### 把频窗移到试波上

令
\[
   f_j(x,s)=e^{\pm i\phi(x)}A_L(x)c(x/L,s)\theta_j(x/L).
\]
在固定稍大工作窗外补零。因 \(\chi_j\) 为偶函数，双线性配对下可把 \(\chi_j(D_x)\) 从 b 移到 \(f_j\)。对固定 \(\eta\)，有
\[
            \|\chi_j(D_x) f_j-f_j\|_\infty=o_{\eta,e}(1)
                    \qquad(e\le s\le\pi-e).                        \tag{18}
\]
具体地，记 \(K_j\) 为该乘子的逆 Fourier 核。除相位外的振幅一致有界，梯度为 \(o(1)+O_\eta(L^{-1})\)，且 \(\|\nabla_x^2\phi\|_\infty\le C/L\)。卷积时将振幅冻结在 x，相位换成 \(\pm(\phi(x)-z\cdot\nabla\phi(x))\)，余项由 \(|K_j(z)|\) 的一、二阶绝对矩乘以上述小量。主项为 \(\chi_j(\pm\Xi(x/L))f_j=f_j\)，得 (18)。积分配对时，在稍大窗内用 (9) 和总水平面积 \(O(L^2)\)，窗外因与各 \(f_j\) 支撑相距至少 \(cL\)，迅降核的尾积分乘第二节的全局多项式上界仍为任意负幂。这说明以 \(L^{-2}\) 归一后移窗误差确实趋零。

于是 (14) 在内层的积分等于
\[
         L^{-2}\sum_j\int_e^{\pi-e}\int f_j\,\chi_j(D_x)b\,dx\,ds+o_{\eta,e}(1).
\]
因 \(L^{-2}\sum_j\|f_j\|_2^2\le C\) 一致，由 Cauchy 不等式和 (17) 得上极限至多
\[
            C\left(\limsup_{L\to\infty}
                    L^{-1}\sum_{|l|\le\eta L+2}M_l^2\right)^{1/2}.
\]
先送 \(\eta\downarrow0\) 用 (3)，再送 \(e\downarrow0\)，即得 (14)。

## 五　两张真零图的边界项

先在工作窗中将 a 从条带补零为 \(\tilde a\)，只在本节用这个延拓。设 n 是条带外法向。两图的压力总变差有
\[
           \int_{\text{两图，较小窗}}|\partial_n a|\,dS\le C L^2 .  \tag{19}
\]
确实，\((\Delta+1)\tilde a_\pm\ge0\)，可从开条带内的正阈值截断取极限。这两个非负测度之差为 \((\Delta+1)\tilde a\)，在两壁等于 \(-\partial_n a\,dS\)，其绝对值由两测度之和支配。用支于稍大窗、在所需两壁为一的非负截断测试，横向按 \(x/L\)，竖向支于固定有界区间。由 (9) 和 \(O(L^2)\) 个胞即得 (19)。每个固定 L 下两侧法导按条带内光滑解读，若远图接触真壁，使用真解从流体侧的光滑性。

用第一节的 G，再定义
\[
 W_L=L^{-1}e^{-i\phi(x)}\,\rho(u)^{-1}\psi(\omega(u))
           \frac{\sin(\beta(u)(\pi-s))}{\sin(\pi\beta(u))},
                        \qquad u=x/L .
\]
因 \(0<\beta<1\) 且支撑紧含于此范围，分母一致离零。代入方程得
\[
        (\Delta+1)G=O_{\psi,N}(r^{-N-3}),\qquad
        (\Delta+1)W_L=O_\psi(L^{-2})\quad(-1\le s\le\pi+1).
\]
前者逐项用球坐标及所给递推，后者用
\(1-|\nabla_x\phi|^2=\beta^2\)，使主阶法向正弦项抵消。

固定 \(R>r_0\)，取 L 足够大。在中心锥中从 \(r=R\) 向上积分到 \(s=\pi/2\)，再用 \(x/L\) 作水平窗，从 \(s=\pi/2\) 积到 \(h_0\)。第一段由 (2) 和 \(r_0\) 的选择在流体中，第二段由 (1) 的开条带假设在流体中。两段对 \(G,v_L\) 用 Green 式。可以用支撑有固定余量的分片光滑锥窗和水平窗，所有侧边均无测试项，在接缝 \(s=\pi/2\) 上两份测试支撑都落入两窗内部，界面积分相消。这个分段不要求每条射线只遇图一次。再对整个图间条带用 \(W_L,v_L\) 的 Green 式相减，远端图 \(h_0\) 的外法向两次相同。两图上 \(v_L=0\)，因此
\[
\begin{split}
 \int_{r=R}(G\partial_r v_L-v_L\partial_r G)\,dS
   &= \int_{h_0}(G-W_L)\partial_n v_L\,dS
           -\int_{h_1} W_L\partial_n v_L\,dS\\
   &\quad +O_{\psi,N}(R^{A-N})+O_\psi(\delta).                     \tag{20}
\end{split}
\]
第一体误差由 (4) 及第二节延伸后的增长界对 \(r^{A-N-1}\) 积分给出，第二体误差由 (9) 和 \(v_L=\delta a\) 得到。

令 \(P(u,s)=\sin(\beta(u)(\pi-s))/\sin(\pi\beta(u))\)。由
\[
 r=\phi(x)-\beta(u)s+O(L^{-1}),\qquad
             X/r=\omega(u)+O(L^{-1})
\]
在有界 s 范围一致成立，令 \(T_0=G-W_L,\ T_1=-W_L\)，则
\[
     T_i(x,s)=L^{-1} e^{-i\phi(x)} c(u,s)\sin s+O_{\psi,N}(L^{-2}),
                    \quad s=h_i(x),\quad i=0,1.                   \tag{21}
\]
这里 c 在 \(s=0\) 和 \(s=\pi\) 的固定小邻域中分别取
\[
  \rho^{-1}\psi(\omega(u))\frac{e^{i\beta s}-P(u,s)}{\sin s},
    \qquad
  -\rho^{-1}\psi(\omega(u))\frac{P(u,s)}{\sin s}.
\]
两商均可光滑补齐相应的简单零点，乘竖向截断后相加得固定光滑函数 c。误差支于稍大水平窗。由 (19) 及 \(v_L=\delta a\)，(21) 的余项在 (20) 中贡献 \(O(\delta)\)。

现在使用完整复零迹。在两图上有 \(a=0,\ \delta b=2\sin s\)。以 \(C_L(x,s)=e^{-i\phi(x)}c(x/L,s)\) 记振幅及相位，(20) 中两个壁项的主部恰为
\[
 \begin{aligned}
 \frac{\delta^2}{2L}\int_{\text{两图}} C_L b\,\partial_n a\,dS
     &=\frac1{2L^2}\int_{\rm 条带}
           b\big(2\nabla C_L\cdot\nabla a+a\Delta C_L\big)\,dx\,ds . \tag{22}
 \end{aligned}
\]
这里 \(\nabla,\Delta\) 包括 s。第一步从边界进入条带，对
\(C_L(b\nabla a-a\nabla b)\) 用散度公式，两场的质量项抵消。再把 \(-a\nabla C_L\cdot\nabla b\) 分部积分，因 a 在两图为零，不生边项。这一步避免了控制 b 在起伏壁附近的导数。系数用 \(\delta^2=L^{-1}\)。

由 (9)、(11)–(12) 和 Cauchy 不等式，(22) 中 a 和 \(\nabla a\) 可分别换成
\[
          A_L(x)\sin s,\qquad A_L(x)\cos s\,e_s ,
\]
误差为 \(o(1)\)，其中 \(e_s\) 为 s 方向单位向量。又
\[
  \partial_s C_L=e^{-i\phi}\partial_s c,\qquad
  \Delta C_L=e^{-i\phi}
      \big(\partial_s^2c-|\Xi(u)|^2c+O(L^{-1})\big)
\]
一致成立。代回后主部是 (14) 的形式，故趋零。换 \(\bar G\) 时共轭测试即可。

在中心开锥的紧集上由 (4) 得局部光滑紧性。先沿任一收敛子列取 L 极限，(20) 左边变为 v 的对应积分，模至多 \(C_{\psi,N}R^{A-N}\)。再令 \(R\to\infty\) 即得 (5)。

## 六　读数的常数及范围

对单个平面波 \(e^{iX\cdot n}\)，(5) 左边主项为
\[
 i R\int_{S^2} e^{iR(\omega\cdot n-1)}
                   (1+\omega\cdot n)\psi(\omega)\,d\omega .
\]
用 \(t=\omega\cdot n\) 及方位角积分，球面元为 \(dt\,d\varphi\)。纬圈积分光滑到两端且各固定阶界对 n 一致，可将光滑函数在极点的切平面坐标展开，奇次项的方位平均为零。分部积分两次，负端被 \(1+t\) 消去，正端给 \(4\pi\psi(n)\)，余项 \(O_\psi(R^{-1})\)。其余各项至少少一个 R 因子，同样趋零。因此有限测度整波的 (5) 左边等于 \(4\pi\int\psi\,d\mu\)。另一测试 \(\bar G\) 给 \(4\pi\int\bar\psi(-n)\,d\mu(n)\)。证明了第一节的角谱断言。

上述常数均在 \(k=1\) 坐标中使用。一般固定正 k 时先以 \(X_{\rm new}=kX_{\rm phys}\) 作刚体选轴后的尺度变换，\(L=kL_{\rm phys}\)，相应竖向半波厚度为 \(\pi/k\)，允许的物理高度误差为 \(O(k^{-1}L^{-1/2})\)。柱层长度为 \(1/k\)，新坐标法导为物理法导除以 k，面积乘 \(k^2\)，故每层压力总变差乘 k。坐标平移引起的入射常相位应先从总场中去掉。

**范围。** 在严格嵌套中，内件总场若在外件壁上有相同数据给出的零迹，可以用内件作为本稿的 \(D_L\)。检验仍须确认整片条带连同两壁的同一份解、柱条件及增长界。单纯保留 [1006](screen-1006.md) 的远屏只提供一张受照零图。在更高半波厚度，第三节可能还有非零切频的传播模。若中心需要的极限正好在所测角窗无径向读数，本结果也不给矛盾。一般固定同测对及连通反例仍未定。
