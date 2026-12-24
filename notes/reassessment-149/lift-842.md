# 第 842 轮　星形内件的径向通量与不含壁面积的双壁判据

取固定 \(k>0\)、单位方向 \(d\) 及 \(p=e^{ikd\cdot x}\)。以下以星形中心为原点，换中心时可共转常相使入射仍为此式。内件 \(I\) 有界光滑，\(0\in I\)，外域连通，假设每条从原点出发的射线与 \(I\) 交于初始区间，且 \(n\cdot\nu_I\ge0\)。这里 \(r=|x|,\ n=x/r=\omega\)，\(\nu_I\) 从实体指向外域。不需要严格的统一正下界。取 \(I\subset B_A\)，令 \(u\) 是物理总场，\(V=p-u\) 是出射场，在内壁上 \(V=p\)。

## 1　径向一阶系统

记 \(\nabla_T=r^{-1}\nabla_S\)，其中 \(\nabla_S\) 是单位球角梯度。对每一外域点定义切向量
\[
 L(r,\omega)=-\int_r^\infty e^{ik(s-r)}\nabla_S V(s\omega)\,\frac{ds}{s}.
\]
射线从给定外点继续向外始终在外域。出射层势给 \(V=e^{ikr}(a(\omega)/r+O(r^{-2}))\)，余项可作所需的有限次角微分及去相位径向微分。因此积分及所需角导数收敛，\(L=O(r^{-1})\) 已足够。直接微分得
\[
 (\partial_r+ik)L=\nabla_T V,\qquad
 \operatorname{div}L=(ik-\partial_r-1/r)V .
\]
第二式用 \(r\operatorname{div} L=\operatorname{div}_S L\) 及
\[
 \partial_s\{e^{ik(s-r)}(s\partial_sV+V-iksV)\}
 =e^{ik(s-r)}(s\partial_s^2V+2\partial_sV+k^2sV).
\]
上端极限为零。对可能的径向切触点，可将近场 \(V\) 从光滑外壁光滑延到内侧用于积分的求导，原外点从未用到内侧值，故所得外侧迹有界。无需把光滑延拓当成齐次解。

对任意光滑标量 \(W\) 和切向量 \(M\)，置
\[
 J(W,M)=(|W|^2-|M|^2)n+2\Re(\bar W M).
\]
上述无源系统给 \(\operatorname{div}J(V,L)=-2|L|^2/r\)。若内壁写为正则图 \(r=a(\omega)\)，则以 \(\tau=\nabla_S\log a\) 有
\[
 \frac{\nu_I\cdot J(V,L)}{\nu_I\cdot n}=1+|\tau|^2-|L+p\tau|^2 .
\]
下一步直接绕开这里的正斜率平方，在 \(n\cdot\nu_I=0\) 时也无需作除法。

## 2　利用辅助场消掉正壁项

任取分段光滑且连续的标量 \(w\)、切向量 \(l\)，令它们支撑在 \(r\le B\)，在内壁只要求 \(w=p\)。写
\[
 \begin{split}
 W&=V-w,\quad M=L-l,\\
 D&=\operatorname{div}l-(ik-\partial_r-1/r)w,\qquad
 H=(\partial_r+ik)l-\nabla_T w .
 \end{split}
\]
于是 \(\operatorname{div} M=(ik-\partial_r-1/r)W-D\)，且 \((\partial_r+ik)M=\nabla_TW-H\)。对正的连续分段光滑径向权 \(F\) 设
\[
 v=-F',\qquad h=F'+2F/r.
\]
分别展开径向与切向散度，两项 \(2\Re(\bar M\cdot\nabla_T W)\) 相消，得到
\[
 \operatorname{div}(FJ(W,M))
 =-v|W|^2-h|M|^2+2F\Re(\bar M\cdot H-\bar W D).
\]
在内壁 \(W=0\)，故
\[
 F J(W,M)\cdot\nu_I=-F(n\cdot\nu_I)|M|^2\le0 .
\]
外域在内壁的外法向恰为 \(-\nu_I\)，因此散度积分的内壁贡献非负。假设 \(v>0,\ h\ge0\)，\(h=0\) 处 \(H=0\)，远处 \(F=O(r^{-2})\)。在外域 \(\Omega=\mathbb R^3\setminus\bar I\) 配方并保留边界项，得到精确式
\[
\boxed{\displaystyle
 \int_\Omega \left(v|W+FD/v|^2+h|M-FH/h|^2\right)\,dx
 +\int_{\partial I}F(n\cdot\nu_I)|M|^2\,dS
 =\int_\Omega F^2\left(\frac{|D|^2}v+\frac{|H|^2}h\right)\,dx .}
\tag{1}
\]
凡 \(h=H=0\) 时含 \(h\) 的整项按零。远球通量趋零，各分段界面连续，无额外跳项。可先在有限环域作散度积分，再由非负配方取极限。

取 \(A<B\le 3R/4\)，\(C=B(3R/2-B)\)，用权
\[
 F(r)=
 \begin{cases}
 C/r,&r\le B,\\
 3R/2-r,&B<r\le R,\\
 R^3/(2r^2),&r>R .
 \end{cases}
\]
三段的 \((v,h)\) 分别为
\[
 (C/r^2,C/r^2),\qquad(1,3R/r-3),\qquad(R^3/r^3,0).
\]
特别地 \(v\ge1\) 于 \(r\le R\)，且在辅助场支撑内 \(F/v=F/h=r\)。对任何 \(B<R\) 也能使用同式，只需把内区 \(v\ge1\) 改成 \(\min(1,C/B^2)\)。选 \(C/r\) 是为了使两项配方权相同，同时把已知源代价降至体量 \(O(B^2R)\) 乘无量纲系数。

## 3　对反足方向无奇性的平面波辅助场

置 \(c=d\cdot\omega,\ t=1+c,\ e_-=e^{-ikr}\)。令
\[
 P=\frac{\nabla_S c}{1+c}(p-e_-)
   = e_-\,\nabla_S c\,\frac{e^{ikrt}-1}{t}.
\]
商在 \(t=0\) 可去。用 \(\Delta_S\log(1+c)=-1\) 于 \(t>0\)、\(|\nabla_S c|^2=1-c^2\)，并由光滑性延至全方向，得到
\[
 (\partial_r+ik)P=\nabla_T p,\qquad
 \operatorname{div}P=(ik-\partial_r-1/r)p+\frac{e_-}{r}.
\]
必须保留最后一项。取 \(0\le\chi\le1\) 为连续分段光滑径向截断，\(r\le A\) 取一，\(r\ge B\) 取零。选
\[
 w=\chi p,\qquad l=\chi P,\qquad
 D=\chi'p+\chi e_-/r,\qquad H=\chi'P .
\]
由 (1) 的非负性，代价积分可扩大到整个 \(B_B\)。以 \(\langle\cdot\rangle\) 表示归一化角平均。设
\[
 \begin{split}
 m(z)&=\int_0^2(2/t-1)(1-\cos(zt))\,dt,\\
 s(z)&=\frac{\sin(2z)}{2z},\quad s(0)=1,\\
 \mathcal D&=\int_0^B[(r\chi')^2(1+m(kr))+\chi^2+2r\chi'\chi\,s(kr)]\,dr,\\
 \mathcal Q&=\int_0^B r^2[(r\chi'-\chi)^2+\chi^2+
                    2(r\chi'-\chi)\chi\,s(kr)]\,dr.
 \end{split}
\]
确实 \(\langle |P|^2\rangle=m(kr)\)，\(\Re\langle p\bar e_-\rangle=s(kr)\)。写 \(Q=(r\chi'-\chi)p+\chi e_-\)，则
\[
 W+FD/v=V+Q,\qquad
 \int_{B_B}|Q|^2\,dx=4\pi\mathcal Q,\qquad
 \int_\Omega F^2\left(\frac{|D|^2}v+\frac{|H|^2}h\right)dx
 \le 4\pi C\mathcal D .
\]
故有两个均不含壁面积与斜率的估计
\[
 \boxed{\displaystyle
 \int_{\{B<r<R\}}|V|^2\,dx\le4\pi C\mathcal D,\qquad
 \|V\|_{L^2(\Omega\cap B_R)}
 \le\sqrt{4\pi}\,(\sqrt{C\mathcal D}+\sqrt{\mathcal Q}).}
\tag{2}
\]
前式只用 \(Q\) 在 \(B_B\) 外为零，后式在 \(B_R\) 内直接用三角不等式。若知道实际内件，可在代价及修正项中扣掉 \(I\)，因 \(\chi=1\) 于内件，分别扣掉 \(C\int_I r^{-2}\,dx\) 及 \(\int_I|e_--p|^2\,dx\)，这里指未除以 \(4\pi\) 的平方量。

### 线性截断的显式常数

在 \(A<r<B\) 取 \(\chi=(B-r)/(B-A)\)，记
\[
 K=\int_0^B\chi^2dr=(B+2A)/3,\qquad
 T=\int_0^B(r\chi')^2dr=\frac{B^3-A^3}{3(B-A)^2}.
\]
由 \(1-\cos u\le\min(u^2/2,2)\) 在 \(t=2/z\) 分段，得 \(m(z)\le m_*(z)\)，其中
\[
 m_*(z)=\begin{cases}2z^2,&0\le z\le1,\\2+4\log z,&z\ge1.\end{cases}
\]
利用 \(\chi'\le0\)、\(-2\int_0^B r\chi'\chi\,dr=K\)，有
\[
 \mathcal D\le 2K+(1+m_*(kB))T,\qquad
 \mathcal Q\le B^2(T+6K).
\]
如 \(B=2A\le3R/4\)，即 \(K=4A/3,T=7A/3\)，可取
\[
 C=A(3R-4A),\qquad
 \mathcal D\le A(5+\tfrac73 m_*(2kA)),\qquad
 \mathcal Q\le \tfrac{124}3 A^3 .
\]
这是粗显式界。需要较准常数时直接用上面的单积分。此选取给出 \(O(A^2R[1+\log(2+kA)])\) 的全域平方界。这里没有证明对数损失必需。

## 4　如何同时使用双壁

若 \(I\Subset O\subset B_R\) 且同测，Rellich 与外域唯一延拓使内件场在 \(\partial O\) 上零。夹层 \(G=O\setminus\bar I\) 上 \(u=p-V\) 为非零 Dirichlet 模。以下下界对夹层形状没有星形假设。

因 \(\operatorname{div}\Im(\bar u\nabla u)=0\)，以 \(d\cdot x\) 加权并用零迹可得 \(\Im\int_G\bar u\partial_d u=0\)，实部也由分部积分为零。故 \(u,\partial_d u\) 正交。若有横向 Poincaré 下界
\[
 \int_G |\nabla u-d\partial_d u|^2\ge\lambda_\perp\int_G|u|^2,
\]
则 \(\|\partial_d u\|^2\le(k^2-\lambda_\perp)\|u\|^2\)。如 \(\lambda_\perp\ge k^2\) 已经排掉非零模。否则，\(p\) 对两正交向量的内积绝对值之比为 \(1:k\)，由 Bessel 不等式
\[
 \frac{|\langle u,p\rangle|^2}{\|u\|^2}
 \le |G|\frac{k^2-\lambda_\perp}{2k^2-\lambda_\perp}.
\]
投影到 \(u\) 的正交补，得
\[
 \boxed{\displaystyle
 \frac{|G|}{2-\lambda_\perp/k^2}\le\int_G |p-u|^2
 \le 4\pi(\sqrt{C\mathcal D}+\sqrt{\mathcal Q})^2 .}
\tag{3}
\]
可用 \(\lambda_\perp=0\)，或把 \(H^1_0(G)\) 零延到包含 \(B_R\) 的轴向圆柱后逐横截面用 Poincaré 不等式。若夹层体积违反 (3)，则排除同测。外壁可有径向折返，不需其面积、法向下界或同一星形中心。该论证也可用于任一已知 \(u\) 为零迹非零模的有界外部子域。

另有不经双壁下界的精确式。对同一 \(V,L\) 于 \(G\) 直接用无源系统，得
\[
 \int_G (v|V|^2+h|L|^2)\,dx =
 \int_{\partial I} FJ(V,L)\cdot\nu_I\,dS
 -\int_{\partial O} FJ(V,L)\cdot\nu_O\,dS.
\]
第二项所减掉的总通量非负，因为外壁外部仍有同一无源系统并可积分至无穷。这一事实不依赖 \(\partial O\) 的逐点法向符号。对于辅助场系统，第二壁若完全在 \(B_B\) 外也可保留其外域的全部非负余量，直接从 (1) 读取。

## 5　不能直接移除内件星形的原因

若内件有折返，单点 \(V\) 可能沿向外射线再次撞壁，前述 \(L\) 在整外域上的定义即失去依据。把 \(u\) 在内件补零、\(V\) 在内件补为 \(p\)，虽使积分重新有定义，却不是无源系统。写 \(q=\partial_{\nu_I}u\)，此时分布意义下 \((-\Delta-k^2)V=q\,dS_{\partial I}\)，故
\[
 \operatorname{div}L=(ik-\partial_r-1/r)V+
 \frac1r\int_r^\infty e^{ik(s-r)}s(q\,dS_{\partial I})(s\omega)\,ds.
\]
在所有穿越均横截的射线上，积分为对后续交点 \(s_j>r\) 的和，每项为 \(e^{ik(s_j-r)}s_j q(s_j\omega)/|\nu_I(s_j\omega)\cdot\omega|\)。该项与 \(\bar W\) 的交叉部分无固定符号。独立地，在折返部分 (1) 左边的内壁平方项也会变负。因而这里没有得到任意非星形内件的无面积上界。下界与外壁不受星形限制的结论保持原样。

## 6　另一个局部流去掉高频对数，并给非星形缺项

以下独立于第一节的射线积分。仍取 \(I\subset B_A\)，现在可先允许非星形内件。令 \(\chi\) 在 \(r\le A\) 为一，在 \(r\ge B\) 为零，连续可微且分段二次可微。令
\[
 W=V-\chi p,\qquad
 f=(\Delta+k^2)W=-(\chi''+2\chi'/r+2ikc\chi')p .
\]
因此 \(W\) 在内壁为零，在远区出射，\(f\) 支撑于 \(A\le r\le B\)。记
\[
 m_0=(\partial_r+1/r)W,\qquad m=m_0-ik W,\qquad N=\nabla_T W.
\]
直接微分得到
\[
 (\partial_r+1/r+ik)m+\operatorname{div} N=f,\qquad
 (\partial_r+2/r-ik)N=\nabla_T m .
\]
由此局部流
\[
 Z=(|m|^2-|N|^2)n+2\Re(\bar m N)
\]
满足
\[
 \operatorname{div}Z=2|N|^2/r+2\Re(\bar m f),\qquad
 \operatorname{div}(r Z)=|m|^2+|N|^2+2r\Re(\bar m f).
\]
特别是壁上 \(m=(n\cdot\nu_I)\partial_{\nu_I}W\)，\(N=(\nu_I-(n\cdot\nu_I)n)\partial_{\nu_I}W\)，所以
\[
 r Z\cdot\nu_I=(x\cdot\nu_I)|\partial_{\nu_I}u|^2 .
\]
这里 \(W=-u\) 至一阶。由出射展开 \(m=O(r^{-3})\)，\(N=O(r^{-2})\)，远球上的 \(rZ\) 通量趋零。积分后有
\[
 \int_{\Omega} (|m|^2+|N|^2)\,dx+
 \int_{\partial I}(x\cdot\nu_I)|\partial_{\nu_I}u|^2\,dS
 =-2\Re\int_\Omega r\bar m f\,dx.
\tag{4}
\]
这也可视为出射 Morawetz 乘子恒等式的局部推导。

令
\[
 P_-=\int_{\partial I}(-x\cdot\nu_I)_+|\partial_{\nu_I}u|^2\,dS,\quad
 X_T=\int_{\Omega\cap B_T}(|m_0|^2+k^2|W|^2+|N|^2)\,dx .
\]
对 \(T\ge B\)，用 \(\operatorname{div}\Im(\bar W\nabla W)=\Im(\bar W f)\) 并乘 \(T-r\) 积分。内壁零迹且球上权零，给
\[
 \int_{\Omega\cap B_T}\Im(\bar W\partial_r W)\,dx
       =\int_\Omega(T-r)\Im(\bar W f)\,dx .
\]
再由 \(|m|^2=|m_0|^2+k^2|W|^2-2k\Im(\bar W\partial_r W)\)，保留 (4) 的球内项，得到
\[
 \begin{split}
 X_T
 &\le P_- -2\Re\int r\bar m_0 f +2kT\Im\int\bar W f\\
 &\le P_-+2\sqrt{X_B}\,D_T,\qquad
 D_T=\left(\int_\Omega (r^2+T^2)|f|^2\,dx\right)^{1/2}.
 \end{split}
\]
这给非星形时的精确补偿上界
\[
 \sqrt{X_B}\le D_B+\sqrt{D_B^2+P_-},\qquad
 X_R\le P_-+2D_R(D_B+\sqrt{D_B^2+P_-})\quad(R\ge B).
\tag{5}
\]
该方式没有射线跨越的缺项，仍须对负法向压力 \(P_-\) 作独立估计。星形内件 \(P_-=0\)，于是
\[
 \boxed{\displaystyle
 k^2\|W\|_{L^2(\Omega\cap B_R)}^2
     \le4D_BD_R\le8BR\|f\|_{L^2}^2 .}
\tag{6}
\]

取 \(B=2A\)，在过渡段令 \(t=(r-A)/A\)，\(\chi=1-3t^2+2t^3\)。对角积分用 \(\langle c^2\rangle=1/3\)，分部积分用 \(\chi'\) 两端为零，得
\[
 \begin{split}
 \frac{\|f\|_2^2}{4\pi}
 &=\int_A^{2A}\left[r^2(\chi'')^2+2(\chi')^2+
                        \frac43 k^2r^2(\chi')^2\right]dr\\
 &=\frac1A\left(\frac{156}5+\frac{128}{35}(kA)^2\right).
 \end{split}
\]
三个无量纲积分依次用到 \(\int_0^1(1+t)^2(\ddot\chi)^2dt=144/5\)，\(\int_0^1\dot\chi^2dt=6/5\)，\(\int_0^1(1+t)^2\dot\chi^2dt=96/35\)。因 \(\|\chi p\|_2\le\sqrt{4\pi(2A)^3/3}\)，(6) 给
\[
 \frac{\|V\|_{L^2(\Omega\cap B_R)}}{\sqrt{4\pi}\,A\sqrt R}
 \le 4\sqrt{\frac{156}{5(kA)^2}+\frac{128}{35}}
      +\sqrt{\frac{8A}{3R}} .
\tag{7}
\]
高频端不再有对数。

## 7　一个全频、无面积的粗常数

取 \(R\ge8A/3\)。当 \(kA\ge5\)，(7) 右端小于 \(10\)。当 \(kA\le5\)，第三节用线性截断及 \(B=2A\)，在 \(1-\cos u\le\min(u^2/2,2)\) 的积分中保留 \((2/t-1)\) 的第二项，得到更小的单调上界
\[
 m(z)\le
 \begin{cases}
 2z^2/3,&0\le z\le1,\\
 4\log z-2+8/(3z),&z\ge1 .
 \end{cases}
\]
故 \(0\le kr\le10\) 时 \(m(kr)<15/2\)，可用 \(\log10<2.305\)。于是 \(\mathcal D\le(45/2)A,\ \mathcal Q\le(124/3)A^3\)。置 \(y=A/R\)，由 (2) 与二维 Cauchy 不等式
\[
 \frac{\|V\|_{L^2(\Omega\cap B_R)}}{\sqrt{4\pi}\,A\sqrt R}
 \le \sqrt{(3-4y)\,\tfrac{45}2}+\sqrt{y\,\tfrac{124}3}
 \le\sqrt{3(\tfrac{45}2+\tfrac{31}3)}<10.
\]
故任意 \(k>0\)、任意一束平面波都有
\[
 \boxed{\quad \int_{\Omega\cap B_R}|p-u|^2\,dx
                  <400\pi A^2 R,\qquad R\ge8A/3.\quad}
\]
与第四节合用，真嵌套同测必须满足 \(|O\setminus\bar I|<800\pi A^2R\)。在 \(R<8A/3\) 时该体积必要条件也由包围球体积平凡成立。这里未优化常数，且体积条件仅排除夹层相对足够大的情形。若内件非星形，可保留 (5) 中的实际负法向压力，不能把它无条件置零。下文另在 (4) 处直接保留整项。



## 8　任意形状下保留整壁压力，允许球心在外

本节只用第六节，令 \(c_0\) 为任意中心，\(r=|x-c_0|\)，\(n=(x-c_0)/r\)，\(\bar I\subset\overline B_A(c_0)\)。取消第一节的星形及原点在内条件。球心落在闭外域时，先挖半径 \(\epsilon\) 的球。因 \(W,\nabla W\) 有界，\(m=O(r^{-1})\)，\(rZ\) 的球面余项 \(O(\epsilon)\)，全部体积局部可积。沿正则半径令 \(\epsilon\to0\)。乘平移产生的常相不改任何估计。

可把 \(\chi p\) 换成任意紧支于 \(\bar B_B(c_0)\) 的光滑提升 \(w\)，只要求在内壁有 \(w=p\) 和 \(\partial_\nu w=\partial_\nu p\)，分段 \(C^2\) 且整体 \(C^1\) 也可。设 \(W=V-w,\ f=-(\Delta+k^2)w\)，\(R\ge B>A\)。定义
\[
 P=\int_{\partial I}(x-c_0)\cdot\nu\,|q|^2\,dS,\qquad
 x_0=\sqrt{X_B},\quad y=X_R,\quad t=R/B,\quad D=\sqrt{2}B\|f\|_{L^2(\Omega)}.
\]
第六节的 (4) 保留整项后，因 \(D_B\le D,\ D_R\le tD\)，有
\[
 x_0^2+P\le 2Dx_0,\qquad y+P\le 2tDx_0 .
\]
第一式乘 \(t\) 加第二式，然后保留配方余项，分别有
\[
 \begin{split}
 x_0^2+2P+(x_0-2D)^2&\le 4D^2,\\
 y+(1+t)P+t(x_0-2D)^2&\le 4tD^2 .                              \tag{8}
 \end{split}
\]
这允许非星形情形中正向壁压抵消折返壁压。若 \(P\ge0\)，第六节高频式 (7) 保留原常数。仍未证明任意件总有一个有用位置的中心满足此符号。

低频也能只使用这个有符号量。把 \(W\) 零延进内件，利用 \(W\) 零迹，射线上 \(\partial_r(rW)=r m_0\)（右侧也按零延拓）。对每个 \(s\le B\) 积分并用 Cauchy，得
\[
       \int_{\partial B_s}|W|^2\le s X_B .
\]
\(s\ge B\) 时 \(W=V\) 出射，球面模平方积分非增，见 [841 第五节](radial-841.md)。故内外两部分相加得
\[
 \|W\|_{L^2(\Omega\cap B_R)}^2\le (BR-B^2/2) X_B .
\]
这一步也允许 \(c_0\notin I\)，因为 \(rW\) 起始为零。

回到 [840](cost-840.md)，用 \(Q\) 记其中非空差室，取 \(R\) 包住填充体。任意固定一束若同测必有
\[
 \frac{|Q|+C_d(Q)}{2}
 <\left(\|w\|_{L^2(\Omega)}+\sqrt{\min(U_1,U_2)}\right)^2,\qquad
 \begin{cases}
 U_1=k^{-2}\{4tD^2-(1+t)P\},\\
 U_2=(BR-B^2/2)(4D^2-2P).
 \end{cases}                                                    \tag{9}
\]
若右端任一根号内出现负上界，则输入已与单件正问题冲突。估计 \(U_2\) 不含低频反幂，\(U_1\) 在高频没有对数。给定真实压力时可在所有中心和提升上求上界。第 843 轮勘误。这里对固定 \(Q,k,d,I\) 取所有合法球心、半径及提升的下确界后仍然严格。逐项严格本身不能保证这一点，但中间有同一不变的 \(\int_Q|V|^2\)，详见[下确界复算](cancel-843.md)。更粗的 \(2(\|w\|^2+U_1)\) 版本同样有效，核验时将 (8) 各能量除以 \(k^2\)，\(x_0,D\) 除以 \(k\)。

**覆盖和限制。** 第七节的无面积估计与 840 结合，使任意星形件、任意对手（可有口袋）均须满足 \(|Q|+C_d(Q)<800\pi A^2 R\)；当半径太小结论由体积界平凡成立。一般非星形件可使用 (9)，只用一个有符号压力矩，避免逐条估计 841 的射线回返。与 841 不同，两种频率使用同一局部流。最差情况下 \(P\) 可能很负。不能假定 \(P\) 由同一束的远幅单独确定，夹层模会改变它。下一项直接检查此压力矩怎样随实际双壁拼接改变。

## 9　核验范围

第一至七节由独立 AI 起草。复算了 \(e_-/r\) 的修正、(1) 内壁朝向、(4) 的交叉项及 (7) 的三次截断常数。第八节由主线推导。[Lean 4 模块](../../InverseScattering/SignedWallPressure.lean) 核验 840 的标量能量展开、(8) 两式及 (9) 的粗排除式。[远端记录](../../experiments/devcloud/20261218T050846Z-3f2c09a1/lean-axioms.log) 为四个公理查询。积分、出射展开、常数和边界正则性均在形式化范围之外。
