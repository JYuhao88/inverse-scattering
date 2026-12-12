# 第十九轮　固定真实入射相位，取得光滑两参数接触片

[本轮总结](round-nineteen.md) · [起始切片和路径](round-eighteen-slice.md) · [截面不变量的例外支](round-nineteen-planar.md) · [解析延拓](round-nineteen-extension.md)

## 1　结论

取任意两不同的非空有界连通三维光滑开体，各自外域连通。在同一 \(k>0\)、实单位 \(d\)、入射 \(e^{ikd\cdot x}\)、零 Dirichlet 总场、Sommerfeld 散射修正下，假设所有观测方向的复远场相等。可排序为 \(I,O\)。记 \(U=U_I\)。以下不要求嵌套、凸性、谱重数或实壁解析。

沿用[带锚光滑扩张](round-eighteen-whitney.md)。\(Z=X+iV\)，\(\Gamma\) 为圆心 \(X\)、半径 \(\tau=|V|\)、轴向 \(V\) 的实圆周，实点时缩为单点。安全时圆周避开 \(\bar I\)，\(Q_a=(Z-a)\cdot(Z-a)\) 在 \(\bar I\) 上有连续平方根，在一个内点记录根值，取实外域正根出发的连通分支。\(F,G\) 为 \(U,\bar U\) 的全纯提升，\(D\) 为两者共同简单非特征超曲面芽在安全区内的相对闭包。有限极限的光滑扩张保留原全纯喷射，不默认越过接触后仍全纯。点积用复双线性。置
\[
 f=d\cdot Z,\qquad g=\nabla F,\qquad T=g\times d,\qquad
 h=(g\cdot g)(\nabla G\cdot\nabla G)(T\cdot T).
\]
此文 \(g\) 为复梯度，区别于[双模分支的二次型](round-nineteen-double.md)。

[事实 b91f8df8bc8d5404](../../experiments/danus/signed-runs/round19-family/b91f8df8bc8d5404.md) · [审稿 391a1746aaf8ee4e](../../experiments/danus/signed-runs/round19-family/verification.json)

存在实开矩形中的 \(s,u\)、光滑函数 \(R(s,u)\) 和图邻域中实秩三的光滑坐标 \(Z(s,u,r)\)，\(f=s\)。每个 \(r=R\) 的端点满足下列条件。

* 从 \(\partial O\) 的真实暴露零片出发，沿同一 \(f=s\) 的共同简单非特征零面到达端点，最后一段由 \(r\) 递增给出，全程 \(h\ne0\)。终点非实，\(F=G=0\)，圆周碰到 \(\bar I\) 且不进 \(I\)。
* 在**每个**触点上，随 \(r\) 增长的外正有符号距离偏导严格负。端点映射的两个实切向量在复数上张成 \(\ker dF\)。固定 \(r\) 的 \(Z_u\) 与 \(Z_r\) 在实数上张成同一复线 \(\mathbb C T\)。
* 可缩小到一片，使得普通触点数加退化触点数的三倍至多为四，持续退化者恰为四阶，所有角可光滑跟踪。另一种可能是实圆全在一个平面内，此时每个触点都有不进入 \(I\) 的平面邻域，且共同零面可解析穿过接触。没有推出该平面邻域都在物理壁上。

区别于第十八轮的按每个 \(s\) 几乎处处可达，本结论可缩小实相位区间。圆周的参数角、选取路径的辅助角和指定的入射方向相互独立。

## 2　为什么坐标可逆还不够

[事实 2d022b921b90770f](../../experiments/danus/signed-runs/round19-exit/2d022b921b90770f.md) · [审稿 efbcea2e62b05a4b](../../experiments/danus/signed-runs/round19-exit/verification.json)

在任一暴露实种子上要求 \(\nabla U\ne0\)、法向不平行于 \(d\)。此前的局部逆构造只用这两条及实零片。取 \(a\in I\)，用两种符号分别作
\[
 W=h h_0\exp[-iA(\pm 1/Q_a-i\epsilon)],\qquad W=r e^{iu}.
\]
\(h_0\) 是种子非零的附加全纯检验，带光滑边界喷射。第十八轮保证几乎全部标签有实际安全径向弧，端点 \((F,f,W)\) 复微分可逆。由扩张取逆，限制 \(F=0,f=s\)，有 \(Z_r=\xi\in\mathbb C T\)，\(\xi\cdot\xi\ne0,\ Z_u=ir\xi\)。逆的二阶喷射仍为全纯喷射。

取 \(v=V/\tau,\ w=v\times d,\ e=d\cos\theta+w\sin\theta,\ b=e_\theta,\ Y=X-\tau e\)。在一个触点的管状坐标中令 \(H=\rho(Y)\)，\(\rho\) 为外正有符号距离。触点满足 \(H=H_\theta=0,\ H_{\theta\theta}\ge0,\ H_r\le0\)。待排除的是等号 \(H_r=0\)。

若 \(dH\ne0\)，这类点属于 \(H=0\) 到标签 \((s,u)\) 的临界点，其像零测。若 \(dH=0\)，我们证明四变量 Hessian 有正负两个方向。记 \(\nu=\nabla\rho,\ A_1=\nu\cdot e,\ B_1=\nu\cdot v,\ L=(A_1-iB_1)(e+i v)\)。微分 \((Z-Y)^2=0\) 给出
\[
 H_j=\Re(L\cdot Z_j)+(\nu\cdot b)b\cdot Y_j,\quad j=s,u,r .
\]
触点 \(\nu\cdot b=0\)。从 \(r,u\) 的两式得到 \(L\cdot\xi=0\)。由于 \(L\) 为空向量，\(L^\perp\) 由 \(L,b\) 张成，故 \(b\cdot\xi\ne0\)。

* 若 \(H_{\theta\theta}=0\)，由 \(H_\theta=-\tau\nu\cdot b\) 知 \((\nu\cdot b)_\theta=0\)。于是 \(H_{\theta r},H_{\theta u}\) 分别为 \((A_1-iB_1)b\cdot\xi\) 与其乘 \(ir\) 的实部，至少一个非零。含零对角的二阶小块不定。
* 若 \(H_{\theta\theta}>0\)，取本角弧的光滑极小值。由[第十四轮局部 Levi 公式](round-fourteen-contact.md)，其在 \(\Re W,\Im W\) 上的二阶迹为 \(-|b\cdot\xi_1|^2/(\tau^2\alpha)<0\)，其中 \(\xi_1=Z_{\Re W}\)，\(\alpha\) 为沿圆弧长的距离二阶导。这里只用此弧，不要求其他角没有接触。极小图上的负方向给出原 Hessian 的负方向。

秩至少三时，取三个独立一阶偏导方程，局部零集是一维，投影零测。秩二时，取两个独立方程，所得光滑面在该点切于 Hessian 核。若核投影满标签空间，从负方向减去同标签核向量，得到零标签负方向。沿该方向或反向取半射线，可使半径不增。固定标签下，小半径时安全，等半径时所有角距离非负，矛盾。故还是 Sard 临界值。可数坐标覆盖足够。这一步的抽象二阶论证见 [ContactExit](../../InverseScattering/ContactExit.lean)。

几乎处处的端点因而满足所有 \(H_r<0\)。沿整个圆周用紧性取有限个角盒，在其余处保留正余量。各盒的径向零点是光滑函数，首次退出是对紧角集取最小值，故局部 Lipschitz。到终端盒之前的紧安全弧可用有限个逆图扰动延续。根号分支由锚点定号，共同简单芽在安全端点持续，故真正到达上述最小值。好标签开且满测度，这里未断言每个指定 \(s\) 的切片都满测度。

## 3　处理无限阶平坦角

[事实 cd02e78256ee780d](../../experiments/danus/signed-runs/round19-graph/cd02e78256ee780d.md) · [审稿 6f99d30a70de1c96](../../experiments/danus/signed-runs/round19-graph/verification.json)

解 \(H=0\) 为 \(r=P(s,u,\theta)\)，首次退出 \(R\le P\)，活动角取等。有限阶极小角若为 \(j\) 阶，由 \(\partial_\theta^{j-1}P=0\) 隐式给出光滑角。在平坦角，若有任何含角和标签的非零混合导数，选标签总阶最低者，去掉一次非零标签指标。所得函数在该点为零，标签微分非零而角微分为零，故其零面到标签投影临界。按导数指标和坐标盒可数覆盖，Sard 和紧穷竭给出第一纲的例外集。

否则 \(P\) 的 Taylor 喷射与角无关。暂将 \(r=P(s,u,\theta_0)\) 代入，记 \(Z_*\)，不能把这张支撑图当成退出图。此时 \(H\) 关于标签和独立角的全部喷射为零。用两个实壁坐标与 \(\rho\) 作实坐标，得 \(\det(Y_s,Y_u,Y_\theta)\) 全部喷射为零。写
\[
 a_j=w\cdot X_j,\quad b_j=v\cdot X_j,\quad c_j=\tau w\cdot v_j,
\]
则行列式除以 \(\tau\) 为
\[
 D_0=(\cos\theta+a_s\sin\theta-\tau_s)(b_u+c_u\sin\theta)
 -(a_u\sin\theta-\tau_u)(b_s+c_s\sin\theta).
\]
每个标签 Taylor 系数都是三角多项式，故对所有角为零。比较 \(\theta,\pi-\theta\) 得 \(b_u=c_u=0\)，继而 \(b_s=c_s=0\)，均为喷射恒等式。这里 \(a_u\sin\theta-\tau_u\) 不能恒零，否则 \(Z_{*u}=0\) 违反坐标秩。于是 \(v,v\cdot X\) 在支撑图上常到任意阶。

若实暴露片的截线沿线有变化的法向倾角平方或截线曲率平方，在相应种子取
\[
 \Phi_1=(g\cdot d)^2/(g\cdot g),\qquad
 \Phi_2=(T^\mathsf t\nabla^2F\,T)^2/(T\cdot T)^3 .
\]
第二式由沿实单位速截线两次微分 \(F=0\) 得到。取 \(h_0\) 含相应 \(T\cdot\nabla\Phi\) 的清分母分子，全程保持非零。

还要证明支撑图能使用零面的二阶喷射。对 \(F_{\rm ext}(Z(s,u,P(s,u,\theta)))\) 的实部与虚部逐一重复最低阶导数的临界投影论证。活动处函数值为零，含角导数都为零，故去除第一纲标签后纯标签导数也全为零。现在 \(Z_{*s},Z_{*u},Z_{*uu}\) 均在实向量空间 \(\{x+itv:x\cdot v=0,\ x,t\text{ 实}\}\) 中。前二者是 \(\ker dF\) 的复基。其法线可选在同一实空间中，里面的双线性点积为实数。于是 \(\Phi_1\) 取实值。对 \(\Phi_2\) 用
\[
 Z_{*u}^{\mathsf t}\nabla^2F Z_{*u}=-g\cdot Z_{*uu}
\]
并约去 \(g\) 的复比例，也为实值。因 \(T\cdot\nabla\Phi\ne0\)，\(\Im\Phi_{\rm ext}=0\) 在 \((u,r)\) 微分非零，给出光滑面。再去掉投影临界值就有光滑支撑图。

以上每类光滑候选图同 \(R\) 的相等集在图盒中相对闭，可用可数紧片穷竭。对任一开子矩形用 Baire 定理，得到光滑一致的开片。若两项实截线不变量在所有可选种子沿线都不变，[直线或圆截面的独立证明](round-nineteen-planar.md)直接给出光滑图。这就覆盖全部不同匹配对。

## 4　触点预算

在真正的光滑退出图上重做 \(D_0\) 计算，全部活动角都是其根。若 \(D_0\) 非恒零，乘 \(e^{2i\theta}\) 给次数至多四的多项式。按重数分层并缩小开片，所有实根和活动状态可光滑跟踪。具体地，在每一根的弧上保持对应 \(m\) 阶导数不消失，在剩余角上保持无根。用 \(m-1\) 阶导数选取候选，保持重数的闭条件及 Rolle 定理保证无多余根。对根的有序组用可数坐标和紧穷竭，再用 Baire。沿跟踪角记 \(l=\theta-\theta_j\)。普通极小处 \(H=l^2A\)，持续退化处 \(H=l^4A\)。故坐标行列式的最后一行 \(dH\) 分别被 \(l,l^3\) 整除，包括对标签求导的分量。若四阶项还在开片为零，五阶项亦零，迫使五重根。由此得第 1 节计数。三触几何本身确能出现，见[已构造的局部对照](round-eighteen-geometry.md)。

若 \(D_0\) 恒零，则 \(v,v\cdot X\) 固定。活动角上 \((e+i v)\cdot Z_u=a_u\sin\theta-\tau_u\) 为实数，这里 \(Z_u\) 是总导数。此量不能为零，因为 \(Z_r\) 与总 \(Z_u\) 复共线且距离偏导严格负。由总 \(u\) 距离导数为零，知 \(\nu=\pm v\)。\(Y_u,Y_\theta\) 张成实平面，邻近实圆扫过一个不进 \(I\) 的平面邻域。[下一篇](round-nineteen-extension.md)利用的是整个复零面的解析性，没有把该平面误认为真实壁片。
