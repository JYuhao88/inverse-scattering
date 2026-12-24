# 第 1493 轮　任意固定解析外件的首层实现与实验例外集

[三阶相容](curl-1493.md) · [不等相位曲率](anisotropic-1493.md) · [主方向相容](depthcheck-1493.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**新纸笔候选，待独立复核。** 沿用三阶稿开头的首层实现定义。固定任意合法实解析外件 O。存在 \((0,\infty)\times S^2\) 上一个非恒零实解析函数，凡某非空开片上有某固定连续正深度 H 的实现，该实验 \((k,d)\) 必在此函数零集。故 [不等相位曲率稿第二条](anisotropic-1493.md) 的两个切片结论对一切固定解析外件成立。球的情形 [旋转稿](localfront-1493.md) 已对全部实验排除，取过球心、平行于给定 d 的轴即可。

这里使用静态像 \(\Psi\)，但无须假设它在任何点为浸入，也无须假设其像的第二基本形式按原壁度量非标量。保留 1403 接触前提，尤其固定 H、先对固定 \(\epsilon\) 取内层极限，后沿 \(\epsilon\downarrow0\)。不把孤立真异对当作这种实现。

## 1　预备与所需见证

以下外壁 \(\Gamma=\partial O\) 非球。按三阶稿记 \(S=d\nu,\ A=\operatorname{tr} S,\ q=\partial_\nu W\)。在 \(q\ne0\) 处将三阶稿的 g、T 同除 k，写
\[
 x=k^{-1}\Im(\nabla q/q),\quad B=\nabla x,\quad
 a=\nabla\log |q|,\qquad
 T=k^{-1}\Im(\nabla^2 q/q)=B+a\otimes x+x\otimes a.
\]
B 对称。由[静态展开](anisotropic-1493.md)及[其复核](anicheck-1493.md)，这些量在零频解析延拓，且
\[
 x|_{k=0}=\nabla(\Psi\cdot d),\quad
 B|_{k=0}=\nabla^2(\Psi\cdot d),\quad a|_{k=0}=\nabla\log q_0 .
\]
对 k、d 的解析性可用静态单层在零附近的解析逆和固定领问题。也可直接看联合解析性。有限阶边界导数随 k、d 解析，且在紧参数的微小复邻域，解析边界齐次 Dirichlet 问题的局部空间解析估计一致（零阶系数有界，局部二范数一致有界）。以下因子分解除有限阶空间光滑性外只需参数解析性。静态像在任何开片上不落入仿射平面，因为 \(\Psi\cdot d=c,\ d\ne0\) 会使 \(\sum d_iV_i-cV_0\) 有零 Cauchy 数据，与远处线性项矛盾。

取局部正交主标架 \(e_1,e_2\)，主曲率 \(\alpha,\beta\) 相异。记 \(x_i=x\cdot e_i,\ R=x^tx,\ X=x^tTx,\ Y=x^tSx\)。当 \(x_1x_2\ne0\) 时以下二行定义 F，令 \(h_i=x_iF_i\)。
\[
 \begin{aligned}
 6(h_1+h_2)&=2\operatorname{tr}T-3X/R,\\
 12(\alpha h_1+\beta h_2)&=-2S:T-2\nabla A\cdot x
                 +(\alpha+\beta-Y/R)(4\operatorname{tr}T-3X/R).       \tag{1}
 \end{aligned}
\]
如在一处一点、一次正频实验有 \(x_1x_2\ne0,\ d(F^\flat)\ne0\)，则取该点[三阶稿第二节](curl-1493.md)的 \(L\mathcal P\) 的面积系数作解析见证即可。这里及下文对 F 的外微分一概**固定入射方向**，字母 d 另用作该方向。静态见证可由连续性移到小正频。仅最后一个主方向分支改取另一个见证。

可在一非空开片假定
\[
 \alpha,\beta>0,\quad \alpha\ne\beta,\quad
                     (4\alpha-3\beta)(4\beta-3\alpha)\ne0.            \tag{2}
\]
确实最远支持球接触处严格椭圆，非球解析壁不可能有全脐开片。若在开片有比值 \(4:3\)，则全壁 \(12 A^2=49\det S\)。高斯曲率非负且某处正，由 Gauss–Bonnet 连通定向闭壁拓扑为球。必有脐点，否则一条主方向线场在球上可定向，违反毛球定理。该脐点由恒等式必为平点。以它的切平面写图，首个非零齐次项 P 的次数 \(m\ge3\)，存在性由解析性与非平面性。最低次给 \(\nabla^2 P\) 同样的迹行列式恒等式。在单位圆上取 \(|P|\) 最大方向，换号使 P 在此为正。径向、角向正交基下 Hessian 对角元为 \(m(m-1)P,mP+\partial_\theta^2P\)，混合元 \((m-1)\partial_\theta P=0\)。恒等式迫第二元也正，但两元比至少 \(m-1\ge2\)，矛盾。

## 2　静态像秩二时的两类极点

若 \(\Psi\) 在某点为浸入，则在稠密开集为浸入，取满足 (2) 的浸入小片。选像的单位法向 \(d_0(p)\)。若某点 \(B(d_0)\) 非标量，已有[静态判别](anisotropic-1493.md)。余下可设 \(B(d_0)=\lambda I\)，并缩片令 \(\lambda\ne0\)，否则像的第二基本形式恒零，像局部平面。此处及本节 \(B(d_0)\) 表示**先固定**该向量取二阶导再在 p 评价。

反设静态 (1) 所定 F 在此片对所有实方向的普通点均闭。固定 p 后，静态数据 \(x,B,T\) 对 d 线性，F 及其空间旋度对 d 为零次齐次有理函数。故可让 d 遍历 \(\mathbb R^3\) 再作形式复化，\((x_1,x_2,d\cdot d_0)\) 为线性坐标。用双线性点积。

**复零锥。** 在 \(x=(1,i)\) 附近，(1) 给
\[
 F=\frac{YX}{4(\alpha-\beta)R^2}(1/x_1,-1/x_2)^t+O(R^{-1}).
\]
仅对 \(R^{-2}\) 微分产生三阶极点。由 \(e_iR=2(Bx)_i\)，有
\[
 0=\left.R^3 d(F^\flat)_{12}\right|_{x=(1,i)}
    =\left.\frac{Y X(x^t Bx)}{(\alpha-\beta)x_1x_2}\right|_{x=(1,i)} .
\]
此处 \(X=x^tBx\)，故 \(x^tBx=0\)。设 \(Z=e_1+i e_2\)，则一切满足 \(d\cdot\Psi_*Z=0\) 的复向量 d，其 x 均为 \((1,i)\) 的复倍。非零倍由齐次性，零倍由连续性，得
\[
 d\cdot(\nabla^2\Psi)(Z,Z)=0,\qquad
              (\nabla^2\Psi)(Z,Z)\ \parallel\ \Psi_*Z.              \tag{3}
\]
另一零方向由共轭亦然。这里 \(\nabla^2\Psi\) 是对原壁逐分量的 Hessian。

**实主方向。** 当 \(x_2=0,\ x_1\ne0\)，两项 \(h_i\) 正则。固定 x，改变 \(d\cdot d_0\)，T 的变化率为 \(\lambda I\)，由 (1)
\[
 \frac{\partial h_2}{\partial(d\cdot d_0)}
                 =\lambda\,\frac{4\alpha-3\beta}{12(\alpha-\beta)}\ne0.
\]
故 \(0=x_2^2 d(F^\flat)_{12}|_{x_2=0}=-h_2 e_1(x_2)\)，迫线性函数
\(e_1(x_2)=d\cdot D_{e_1}(\Psi_*e_2)\) 在 \(d\cdot\Psi_* e_2=0\) 整个平面上为零。D 是环境导数，已含标架变化。交换指标亦同。因此在任意局部主曲线坐标 \(u,v\) 中 \(\Psi_{uv}\) 同时平行于 \(\Psi_u,\Psi_v\)，必为零。在坐标小矩形中
\[
                        \Psi=f(u)+h(v).                             \tag{4}
\]

## 3　两类极点强迫的二次曲面矛盾

在原壁另取等温坐标 z。由于 \(\nabla_{\partial_z}\partial_z\) 平行于 \(\partial_z\)，(3) 给
\[
 P=\Psi_z,\quad Q=\Psi_{\bar z},\quad V=\Psi_{z\bar z},\qquad
 P_z=bP,\quad Q_{\bar z}=\bar b Q .
\]
\(P,Q,V\) 线性无关，因 V 的像法向分量是 \(\lambda\) 乘原壁度量 \(g_{z\bar z}>0\)。记 \(r=b_{\bar z}\)。有
\[
 V_z=rP+bV,\qquad V_{\bar z}=\bar r Q+\bar b V .
\]
比较 \(V_{z\bar z},V_{\bar z z}\) 的 V、P、Q 系数，依次得
\[
      r=\bar r,\qquad r_{\bar z}=\bar b r,\qquad r_z=b r .
\]
若 r 恒零，实向量 V 平行固定非零向量，\(\Psi\) 到其正交平面的投影在原壁上局部调和。由解析延拓全壁调和，紧性迫投影恒定，与浸入矛盾。否则缩片令 r 非零。置 \(U=V/r\)，则 \(U_z=P,\ U_{\bar z}=Q\)，即 \(U=\Psi-c\)，c 常向量。

在复基 \(U,P,Q\) 中定义逐点实对称型 M 的复双线性延拓，令 \(M(U,U)=1,\ M(P,Q)=-r\)，其余独立配对为零。它非退化且为常型。确实，沿 z 的基导数为 \(P,bP,rU\)，代入上述各配对恰给相应导数，例如 \(M(P,Q)+M(U,rU)=0\)，\(M(bP,Q)+M(P,rU)=-r_z\)，故 \(\partial_z M=0\)，共轭同理。

回到 (4) 主曲线坐标。对 \(M(f+h-c,f+h-c)=1\) 混合微分得 \(M(f'(u),h'(v))=0\) 对任意 u、v 成立。但两条曲线的速度各自张成至少二维空间，因 \(\Psi_{uu},\Psi_{vv}\) 的像法向分量分别为 \(\lambda g_{uu},\lambda g_{vv}\)，都非零。非退化三维型下不可能有此两正交子空间。静态秩二分支证毕。

## 4　静态像秩一，先查非主方向

余下静态秩至多一。由静态像不局部平面，在 (2) 内可缩片写成
\[
             \Psi=\gamma(s),\quad w=\nabla s\ne0,\qquad
                       \gamma',\gamma''\ \text{线性无关} .
\]
这是常秩定理，若曲线加速度始终平行速度则局部为直线。记 \(a_1=\gamma'\cdot d,\ b_1=\gamma''\cdot d\)。静态时 \(x=a_1w,\ T=b_1w\otimes w+a_1 T_0\)，\(T_0\) 与 d 无关。

若在某点 \(w,Sw\) 线性无关，(1) 在其邻域给 \(F=(b_1/a_1)F_1(w)+F_0\)，其中 \(F_0\) 与 d 无关，对任一非主方向 E，\(F_1(E)\) 由
\[
  6E\cdot F_1=-|E|^2,\qquad
  12SE\cdot F_1=-2 E\cdot SE+\ell |E|^2,\qquad
                 \ell=A-\frac{E\cdot SE}{|E|^2}>0                  \tag{5}
\]
定义。因此 \(F_1(E)\) 不平行于 E。固定该点，实方向逼近 \(a_1=0,\ b_1\ne0\)，由 \(d a_1=b_1 ds\) 有
\(a_1^2 d(F^\flat)\to -b_1^2 ds\wedge F_1(w)^\flat\ne0\)（右侧取极限方向）。故此分支也有见证。

## 5　静态秩一且处处主方向，改用正频

取 \(e_1=w/|w|\)，取基点 \(p_0\) 及实方向 \(d_0\) 使 \(a_1=0,\ b_1\ne0\)。零频在此
\[
 x=0,\qquad B=T=b_1 w\otimes w=\lambda e_1\otimes e_1,\quad
                     \lambda\ne0 .
\]
由 \(x_1|_{k=0}=a_1|w|\)，球面方向的一个坐标可换成 \(t=x_1\)。用 \((p,k,y,t)\) 为邻域参数，y 是另一个方向坐标。记 \(x_2=U(p,k,y,t)\)，零频时 U 恒零。仍约定**先固定真实方向**算空间旋度，再在参数中取值，特别空间微分 t 不为零。

1. 如 \(U(p,k,y,0)\) 不恒零，取一列趋于基点的 \((p,k,y)\)，其中 \(k>0,\ c=U(p,k,y,0)\ne0\)。任取固定实 \(s_0\ne0\)，令 \(t=s_0 c\)，因 \(U_t\to0\)，此时 \(x=c(s_0,1+o(1))\)。由[不等相位曲率稿第一节](anisotropic-1493.md)，\(c^2 d(F^\flat)_{12}\) 趋于其中齐次旋度 \(\mathcal C(s_0,1)\)，其 B 取上述秩一矩阵。这里允许 c 变号，因主项次数为负二；真场各所需空间导数在邻域内一致有界。S、B 都非标量，故某实 \(s_0\ne0\) 的极限非零。

2. 如 \(U(p,k,y,0)\equiv0\) 但 U 不恒零，取最大整数 \(m\ge1\) 使 \(x_2=t^m W(p,k,y,t)\)。由解析性，任意靠近基点能取 \(k>0\) 和 p、y 使 \(W(p,k,y,0)\ne0\)。固定这些 p、k、y 改变 t。式 \(x=tE,\ E=(1,t^{m-1}W)\) 也保持为真实方向变量下的邻域恒等式。在 \(t=0\)，\(e_1 t\ne0\) 由基点连续性，B 对称迫
\[
       \nabla t=\lambda' E,\qquad B=T=\lambda' E\otimes E,
                    \qquad \lambda'=e_1t\ne0 .                       \tag{6}
\]
这里按固定方向取导，标架导数乘 x 在零点消失。

若 \(m=1\)，则 E 非主方向，\(F=\widetilde F/t\)，由 (1) 约去各分母 t 因子，\(\widetilde F\) 光滑，根处等于 \(\lambda' F_1(E)\)。于是 \(t^2 d(F^\flat)\to -(\lambda')^2 E^\flat\wedge F_1(E)^\flat\ne0\)。

若 \(m\ge2\)，则根处 \(E=e_1\)。两项 \(h_i\) 均光滑，因为 (1) 中 \(X/R,Y/R\) 只用 E 求商。代入 (6) 得根处
\[
  6(h_1+h_2)=-\lambda',\qquad
                   12(\beta-\alpha)h_2=\beta\lambda'\ne0 .
\]
由 \(F_2=h_2/(t^m W), F_1=h_1/t\)（此处下标为分量），得
\[
             t^{m+1}d(F^\flat)_{12}\longrightarrow
                       -m h_2\lambda'/W\ne0 .
\]
确实 \(e_2F_1=O(t^{-2})\)，标架项至多 \(O(t^{-m})\)。两种情况都可取 t 非零且两分量 \(x_i\) 同时非零，得到正频见证。

3. 如 U 为零芽，则 \(J=\Im(\bar q\nabla q)\) 满足 \(\det(J,SJ)\equiv0\) 在整个壁和全部正频实验上。此由先对壁、再对实验解析延拓得到。若有实现，则全壁普通点 \(q\ne0,\ g=kx\ne0\) 需满足[主方向相容式](depthcheck-1493.md) (2)。详言之，普通点在任意片稠密，否则常相旋转后某一实相有零 Cauchy 数据，与单束远处行为矛盾。在实现片普通开部，连续 \(\log H\) 的下接触点稠密（以任一点为中心加大正二次罚项取极小），故主方向相容式由连续性成立。用 \(J/|J|\) 及其正交方向计算方向二次型，清 \(|J|^2, |q|^2\) 的幂后解析延拓到全壁，再回到普通点即可。

在固定 \(p_0\) 取 \(T_0=\Im(\bar q\nabla^2 q)\)，全实验解析函数
\[
   J_1\big((4\alpha-2\beta)(T_0)_{22}-\beta (T_0)_{11}
                                      +2\nabla A\cdot J\big)
\]
于所有实现为零。确实 \(J_1=0\) 时自动为零，否则必沿第一主轴。括号除 \(k|q|^2\) 在基点极限为 \(-\beta\lambda\ne0\)，而附近可令 \(k>0,\ t\ne0\)，故它给所需非恒零见证。

综上，对每个固定解析外件总可选定一个见证。各频率或方向的切片依[复核稿](anicheck-1493.md)所述。没有证明例外实验均不可实现，也没有从任意严格嵌套异对推导两阶段首层假设。
