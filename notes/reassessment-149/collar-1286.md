# 第 1286 轮　可达小分量的外侧逼近迫使另一场两实相双指数增长

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1007 壁荷](common-1007.md) · [1033 分离环](locked-1033.md) · [926 阻隔带](band-926.md)

## 一　量词与用途

固定原题的 \(k,d\)。取旧声软配置的真总场 \(u\)，允许旧配置有多个光滑实体分量，流体连通。光滑紧连通闭面 \(\Sigma=\partial T\) 在旧流体内，围住至少一整个旧分量，满足
\[
   \lambda_1^D(T)>k^2,\qquad \inf_\Sigma |u|>0 .
\]
取有界连通 Lipschitz 观测区 B，闭包在旧流体中，含 \(\Sigma\) 的双侧领，\(\min_{\bar B}|u|=\delta>0\)。令 \(C\Subset B\) 为外领 \(0<t<h\)，t 为向外有符号法距，h 预先取得充分小。

取原题任一**不同且精确同测**的合法新对。记 \(G\) 为新对的无界公共外域，\(U_1,U_2\) 为各自在材料内补零的总场。新旧远幅可以不同。给定 \(b>0\)，假定
\[
        |G\cap B|\ge b,\qquad \epsilon=\int_B|U_1-u|.
\]
若 B 沿旧非零路径连到包住全部新件的大球外的一个固定球，第一项自动成立。沿用 1007 的 \(V=1_G U_1,\ w_i=U_i-V,\ Q_i=X_i\setminus\bar G,\ X_i=\mathbb R^3\setminus\bar D_i\)。则存在仅依赖固定资料、B、b、h 的 \(c,\epsilon_0>0\)，使 \(\epsilon=0\) 不可能，且 \(0<\epsilon<\epsilon_0\) 时
\[
 \boxed{\displaystyle
   \min_{\beta\in\mathbb R}
   \|\Re(e^{-i\beta}w_2)\|_{L^1(C)}
                 \ \ge\ \exp\!\big(\exp(c/\epsilon)\big).}             \tag{1}
\]
可换成第二件真实场 \(U_2\) 的同一量。若 \(D_1\subset D_2\)，则 \(w_2=0\)，直接有 \(\epsilon\ge\epsilon_0\)。若改用 \(\epsilon=\int_B|V-u|\)，则无需公共外域测度假设，结论改为
\[
 \min_\beta\sum_{i=1}^2\|\Re(e^{-i\beta}w_i)\|_{L^1(C)}
                       \ge\exp(\exp(c/\epsilon)).                    \tag{2}
\]
两项不能各自断言。没有假设新件在 T 内与旧件接近，也没有全局场界。

[1033 §一](locked-1033.md) 的每个固定远端小环都能取这样的 T 和通向外部的 B。因而对固定的 [1004](focus-1004.md) 构造，两件一起改变数据也须面对 (1)。[1036](gap-1036.md) 的单张无零分隔平面尚不给包住整个长屏的此类闭面。下证不需要旋转对称。

## 二　一侧体误差控制整个公共补集的截面

对 \(U_i,V,w_i\) 中任一场 F，按 1007 它局部 Lipschitz，在相应开集内解 \(L=\Delta+k^2\) 的齐次方程，在其余处为零。用零迹测试，对光滑紧支截断 \(\eta\) 有
\[
 \int\eta|\nabla F|^2=\int(k^2\eta+\tfrac12\Delta\eta)|F|^2.
\]
模长乘 \(e^{ks}\) 在多一个变量后次调和，故在 B 内紧集上模长由 B 内一范数控制。取 \(F=U_1\)，直接观测版取 \(F=V\)。在任一内紧子区有
\[
                     \|F-u\|_{H^1}^2\le C_0\epsilon .                 \tag{3}
\]
确实二范数平方由一致上界乘一范数控制，梯度平方用上式减去 u 的式子，交叉项 \(\int\eta\nabla(F-u)\cdot\nabla\bar u\) 把导数移到光滑项即可。

取含闭领的连通内 Lipschitz 子区 \(B'\Subset B\) 使 \(|B\setminus B'|< b/2\)，可由有限内球加管相连且光滑化取得。令 \(z=1-V/u\)，其梯度几乎处处为 \(-1_G\nabla(F/u)\)，故二范数平方为 \(O(\epsilon)\)。在 \(B'\cap G\) 上 z 的二范数平方亦为 \(O(\epsilon)\)。该集测度至少 \(b/2\)，用减均值 Poincaré 得
\[
      z=1\ \text{于 }K=G^c,\qquad \|z\|_{H^1(B')}^2\le C_2\epsilon .
                                                                    \tag{4}
\]
直接观测 V 时由 (3) 即得，无需测度假设。

取 \(0<a<b_1<b_2<b_3<h\)。在 \(b_1<t<b_2\) 中有总长度至少 \((b_2-b_1)/2\) 的可测集合 E，其上几乎处处有
\[
 \|z\|_{H^1(\Sigma_t)}^2\le C_3\epsilon,\qquad
       |K\cap\Sigma_t|_2\le C_4 e^{-c_0/\epsilon}.                    \tag{5}
\]
这里 \(\Sigma_t\) 是外平行面。第一式用余面积。第二式在固定的光滑面片分割上取 \(p\ge4\)，使用
\(\|z\|_p\le C\sqrt p\|z\|_{H^1}\)，再取 \(p=c'/\epsilon\) 使右侧小于二分之一。该不等式可在平面上由 Fourier 逆变换的 Hausdorff–Young 及 Hölder 得到，因 \((1+|\xi|^2)^{-1/2}\) 的 \(2p/(p-2)\) 范数至多 \(C\sqrt p\)，光滑平行面常数一致。因此对支于 \(K\cap\Sigma_t\) 的任一 \(H^1\) 函数 y，由四次嵌入及 Hölder 有
\[
 \int_{\Sigma_t}|y|^2\le C_5 e^{-c_1/\epsilon}
                \int_{\Sigma_t}(|\nabla_{\Sigma_t}y|^2+|y|^2).        \tag{6}
\]
只需一批有固定总长度的好层，坏层可以稠密。

## 三　差室必须从外侧穿透这些层

固定任一实相，以下下标 \(\beta\) 表示取 \(\Re(e^{-i\beta}\cdot)\)。缩小 h 使 \(T_h=T\cup\Sigma\cup C\) 的首根仍严格大于 \(k^2\)，由光滑小变形拉回能量商即可。取截断 \(\chi=1\) 于 \(T_{b_2}\)，在 \(t\ge b_3\) 前切为零。令
\[
       \phi(t)=\Lambda\int_t^{b_2}1_E(s)\,ds,\qquad
       \Lambda=\exp(c_1/(4\epsilon))
\]
并在两端常值延伸，特别在 T 内取 \(\Lambda|E|\)。对 \(w=w_{i,\beta}\)，以 \(\chi^2e^{2\phi}w\) 在 \(Q_i\) 测试，\(y=\chi e^\phi w\in H^1_0(T_h)\)，得到
\[
 \int(|\nabla y|^2-k^2 y^2)=
      \int|\nabla\chi|^2 w^2+\Lambda^2\int_{t\in E} y^2.             \tag{7}
\]
两梯度支撑分离。左侧控制 \(H^1\) 范数平方，末项由 (6) 吸收。对右端第一项，次调和估计只用 C 内的实相一范数。于是
\[
 \|w_{i,\beta}\|_{L^1(T_{b_1})}
       \le C_6 e^{-\Lambda|E|}\|w_{i,\beta}\|_{L^1(C)} .             \tag{8}
\]
第一件观测时最后一范数对 \(i=1\) 一致有界。

## 四　内侧不能失去任一实相的壁荷

取实光滑 \(\psi=1\) 于 T 及略外一领，支于 \(T_a\)，在外领内切零。任一整 Helmholtz 平面波 H 给
\[
  \langle L F_\beta,\psi H\rangle=\int F_\beta L(\psi H).
\]
右边与旧值之差为 \(O_H(\epsilon)\)，一致于 \(\beta\)。旧值对每个 \(\beta\) 不会随 H 全消失。否则 T 内该相全部旧壁荷的出射单层远幅为零，Rellich 和旧流体连通给单层在旧流体恒零。在每个被包住的旧分量内，连续迹为零且首根大于 \(k^2\)，故单层内外全零，壁荷为零。由零 Cauchy 唯一延拓，旧场该实相恒零，与远方平面波加衰减矛盾。由相位紧性取有限个 H，使最大旧值模有正下界。

[1007 §二](common-1007.md) 的壁荷不等式逐实相仍成立。公开交集两侧真梯度均零，公开独占壁的两份原始荷互奇异，离开公开壁则 \(L U_{i,\beta}=L w_{i,\beta}\)。在公开独占壁 \(LV_\beta\) 等于对侧的 \(-Lw_{i,\beta}\)。用实正负部截断给
\[
 |L F_\beta|\le L(|w_{1,\beta}|+|w_{2,\beta}|).
\]
以非负光滑函数测试，在 \(\operatorname{supp}\psi\) 上取一，支于 \(T_{b_1}\)。故
\[
  c_2\le C_7\sum_i\|w_{i,\beta}\|_{L^1(T_{b_1})}.
\]
结合 (8) 即得 (1)、(2)。若 \(\epsilon=0\)，则 (4) 使 K 在该领测度为零，(7) 取 \(\phi=0\) 即迫零，与壁荷下界矛盾。

这里只得到了极端放大的必要性。原题容许退化细通道与强捕获，未给第二场无条件的反向估计。
