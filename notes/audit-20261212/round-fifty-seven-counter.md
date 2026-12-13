# 第五十七轮　同一窄谱窗里的两侧实模态与真实单波

[上轮窄谱窗](round-fifty-six-window.md) · [第 32 轮的收窄直管](round-thirty-two-weak.md) · [上轮紧支撑近对](round-fifty-six-counter.md)

## 1　计数不能直接相加

[上轮窄窗事实](../../experiments/danus/signed-runs/round56-window/e6e01e2a6ec1d16e.md)逐侧计数。真实匹配时若 \(Q_D,Q_O\) 均非空，两侧各须有两个独立实相。屏蔽势能量差小，可以从每侧各送两列到 \(P\) 的窄谱窗。单靠这些信息，能否把两对相加得四个近模态？

本篇构造一列两体，证明确实可能**共用两列**。入射从始至终固定为 \(p=e^{ix_1}\)，波数一。旋转、定标后可用任一预先指定的实单束平面波。记 \(X_E=\mathbb R^3\setminus\bar E\)，\(G\) 为无界公共外域，\(K=\mathbb R^3\setminus\overline G\)，\(Q_E=K\cap X_E,\ P=Q_D\cap Q_O\)。\(Y_E\) 在实体内取一，在外部解 \((-\Delta+1)Y_E=0\)，无穷远衰减。写
\[
 H_E=\sup_x\int_{B_1(x)}\big[(Y_F-Y_E)_+^2+|\nabla(Y_F-Y_E)_+|^2\big],
 \qquad \{E,F\}=\{D,O\}.
\]
所有 Dirichlet 谱均用 \(H^1_0\) 定义并计重数。物理总场 \(U_E\) 在 \(X_E\) 解 Helmholtz 方程，壁上零迹，修正 \(U_E-p\) 满足 Sommerfeld 出射条件，总场在实体中补零。\(F_E\) 是修正场的 \(e^{i|x|}/|x|\) 系数。

**几何和谱。** 对趋零的孔径参数 \(\varepsilon\)，有两体 \(D,O\) 互为 \(z\mapsto-z\) 镜像，均为有界连通光滑声软域，外域连通。\(K\) 是一个固定的光滑体 \(S\)。\(Q_D,Q_O,P\) 各自连通，三者的第一、第四本征值与一分别有一致的下、上侧间隙。并且
\[
 \lambda_2(Q_E)=\lambda_3(Q_E)=1,\qquad
 \lambda_2(P)-1\asymp\lambda_3(P)-1\asymp H_D\asymp H_O\asymp\varepsilon^3 . \tag{1}
\]
两侧精确的二重特征空间和公共内腔的近二重空间，均可取实正交规范基，补零后在 \(H^1(\mathbb R^3)\) 强收敛到同一对。因此几何谱信息既不迫出四重计数，也不允许把上轮线性窗宽统一改成 \(o(H_E)\)。

**真实物理场，书面补充，未入图。** 设 \(\alpha_1^2\) 为平面单位圆盘的第一 Dirichlet 本征值，\(\ell>0\) 为固定管长，\(\tau=e^{-\alpha_1\ell/\varepsilon}\)。可以让
\[
 \tau U_D,\ \tau U_O\longrightarrow W
            \quad\text{在每个固定球中强 }H^1,                         \tag{2}
\]
其中 \(\operatorname{Re}W,\operatorname{Im}W\) 恰好张满上述极限实双模空间。两侧从 \(\mathbb R^2\) 到 \(L^2(P)\) 的实虚两列的最小奇异值均为 \(\asymp\tau^{-1}\)。实际两列都被同一束波激发，没有另配模态幅度。还可同时得到
\[
 \begin{aligned}
  \|U_D-U_O\|_{H^1(P)}&\asymp \varepsilon^{3/2}/\tau,\qquad
  \|U_D-U_O\|_{L^2(P)}\ge c\varepsilon^{5/2}/\tau,\\
  \varepsilon^{-3}(F_D-F_O)&\longrightarrow F_*\not\equiv0
                      \quad\text{在每个固定 } C^m(S^2).              \tag{3}
 \end{aligned}
\]
故归一后共用双模与未归一化的内场强烈分离同时出现。完整远场**不精确相等**，本例不能否定利用精确匹配本身进一步推出更多模态。第 9 节给出实现和适用边界。

## 2　同一内腔，两套反向孔

取关于 \(z=0\) 对称、有平坦顶底面的光滑内腔 \(C\)，顶底面高为 \(\pm h\)，使
\[
                \lambda_1(C)<\lambda_2(C)=\lambda_3(C)=1<\lambda_4(C)
\]
且实二重空间对 \(z\) 反射为偶。具体地，从单位球第二谱簇出发。由分离变量，径向第二根为 \(2\pi\)，一次球谐首根为 \(\sin t-t\cos t=0\) 在 \((\pi,3\pi/2)\) 的根，更高角阶的首根由径向能量中的角动量项严格增大。故第二簇由三个一次球谐乘同一径向函数给出。沿外法向速度 \(-z^2\) 作小正形变，簇的一阶矩阵为正常数乘 \(\int_{S^2} z^2 x_i x_j\,dS\)。水平二重值严格低于垂直值。保旋转及赤道反射，水平二重表示由谱投影保持，因压缩矩阵实对称，二重性不分裂。在两极用截断接入水平切面，半径 \(r\) 时 \(C^1\) 改变为 \(O(r)\)，因而可保持间隙及对称性。再缩放取得上述谱。

取更大的上下对称光滑体 \(S\)，有足够宽的平顶和平底，位于 \(\pm(h+\ell)\)，严格包住腔。设 \(w_j\) 是 \(C\) 的实二重正交规范基。在上端公共水平投影小片中选两点，记对应内外端为 \(y_i=(x'_i,h),\ Y_i=(x'_i,h+\ell)\)。小片可选到连接端点的竖直线段除端点外均在材料中。要求
\[
 M_{ij}=\partial_{\nu_C} w_j(y_i),\qquad q_i=\partial_{\nu_S} U_S(Y_i),
 \qquad \det M\ne0,\quad \det(\operatorname{Re}q,\operatorname{Im}q)\ne0.     \tag{4}
\]
这里的 \(Y_i\) 是端点，\(Y_E\) 是势。两个法向取各自有界域外法向。任一小片上的两模法导值张满实平面，否则零 Cauchy 数据迫使非零模态恒零。同理物理总场法导的实虚值张满实平面，否则某一实相在 \(\partial S\) 上有零 Cauchy 数据，延拓至无穷远与单位振荡矛盾。故两项行列式非零在两点积空间中各为开稠密，可同时实现。

在上端向材料钻两条半径为 \(\varepsilon\) 的直圆柱管，连接内腔与外域，得到 \(D\)。对它上下镜映得 \(O\)。先按直角孔缘证明，再于固定孔径下削除材料，作任意细的光滑圆角。这一过程还会在远离端口处把 \(C\) 调为 \(C'\)。材料厚壳绕孔可通行，且两管把内腔接至无穷远。每体及其外域均连通。整个 \(\partial S\) 被两闭实体覆盖，故 \(G=X_S\)。\(Q_D\) 是内腔加上端两条管，最外端用 \(S\) 的平端盘作 Dirichlet 截断。\(Q_O\) 与它反射对应。两组孔在腔外不交，故 \(P=C'\)。

## 3　精确固定两侧的完整二重谱

在与端口分离的腔上半壁开片及其镜片上，按对称法图用三实参数 \(t\) 移动腔，记 \(C(t)\)。取微分同胚拉回 Dirichlet 梯度型和质量型，其系数对参数按有界形式范数光滑。对孤立簇取围道，反演梯度型减去复参数乘质量型，积分得谱投影，再投影原基并按质量规范正交。压缩二阶矩阵在种子处的微分为
\[
              -\int_{\partial C} v\,\partial_\nu w_i\,\partial_\nu w_j\,dS .
\]
这由移动零迹微分后取 Green 配对得到。上半壁任一开片上三乘积线性独立，否则法导比在更小连通片上只能取二次多项式的有限根，违反 Cauchy 唯一性。取三项独立矩速度并镜映，因二重模态为偶，矩只加倍。故三实条件对应的微分可逆。

打孔后 \(Q_D\) 的压缩矩阵仍能用同样参数调成单位阵。需先证明矩阵对 \(t\) 的 \(C^1\) 收敛。用同一组远离端口支撑的拉回，在固定大球的 \(H^1_0\) 中比较。在 \(\varepsilon\to0\) 时，未钻孔的旧空间包含于新空间，新空间任意弱极限仍在旧空间，因为新增区域缩到线段，而旧域光滑。固定孔径作圆角时也如此，圆角只增大流体，新增区缩到圆周，旧直角域 Lipschitz。这不要求最后的切口域有统一 Lipschitz 图。

用旧空间试验和新本征向量的 \(L^2\) 紧性，得前有限个谱值收敛，对任意收敛参数序列仍成立。簇外围道上由谱展开中 \(\lambda/|\lambda-\zeta|\) 一致有界，逆从形式对偶至 \(H^1_0\) 一致有界。对在环境 \(H^{-1}\) 收敛的右侧，先用旧空间试验识别弱极限，再用自身试验得能量收敛，故围道解强 \(H^1\) 收敛。参数微分方程只有右侧多了形式微分作用在原解上，故微分亦强收敛。积分、规范化即得所需 \(C^1\) 收敛，参数小闭球的紧性保证一致。

因此可先对直管取 \(t_\varepsilon\to0\) 使第二谱簇精确为一，再在固定 \(\varepsilon\) 下作足够细的圆角，将参数重调为趋近 \(t_\varepsilon\) 的值，仍然精确为一。可用初始可逆微分预乘残差后做局部压缩映射。由反射，两侧同时保谱。此论证还给各空间一同强恢复到种子实双模，以及第一和第四谱值的一致间隙。

## 4　为何谱隙和屏蔽势能量都是三次方

先在直角情形记 \(C'=C(t_\varepsilon), Q=Q_D\)，写
\[
       a(u,v)=\int(\nabla u\cdot\nabla v-uv)
\]
并补零。对 \(C'\) 的基态或第二簇中归一化实本征模态 \(p\)，本征值 \(\lambda\)，以及 \(v\in H^1_0(Q)\)，有
\[
  a(p,v)=(\lambda-1)(p,v)+\sum_i\int_{\text{下端盘 }i}\partial_\nu p\,v.
                                                                    \tag{5}
\]
端面是固定平片，腔光滑变化，模态的一切有限阶局部估计一致。由三维平面迹 \(H^1\to L^4\)，端盘项至多 \(C\varepsilon^{3/2}\|v\|_{H^1}\)。

取 \(Q\) 在本征值一处的任意实单位模态 \(w\)，投影到 \(C'\) 第二簇得 \(p\)，令 \(v=w-p\)。则
\[
                        \|v\|_{H^1}\le C\varepsilon^{3/2}.               \tag{6}
\]
否则除以其范数，沿违例子列提取弱极限，属于 \(H^1_0(C)\) 且垂直于第二簇。用 \(C\) 内光滑紧支测试，减去在 \(C'\) 第二簇的投影后为 \(H^1_0(C')\) 测试。由 (5)，归一后的残差极限在极限簇的正交补上解齐次方程，对该簇本身自动成立。故弱极限为零。再由 \(a(v,v)=-a(p,v)=O(\varepsilon^{3/2}\|v\|_{H^1})\)，除以 \(\|v\|_{H^1}^2\) 并用 \(L^2\) 紧性矛盾。这也给
\[
                      a(p,p)=a(v,v)=O(\varepsilon^3).
\]
投影在两二维空间间可逆且逆一致有界，故 \(\lambda_3(C')-1\le C\varepsilon^3\)。

反向，取 \(C'\) 的第二归一化实模态 \(p\)。由 (4)，两盘中有一个中心的法导绝对值至少为固定正数。在其半径 \(\varepsilon/2\) 的球内，取非负、盘心附近正的固定尺度缩放测试 \(\psi\)。令
\[
 v=-b_0\varepsilon\operatorname{sign}(\partial_\nu p(y_i))\psi
\]
且 \(b_0>0\) 为小固定数。它在 \(H^1_0(Q)\) 中，平方代价 \(O(b_0^2\varepsilon^3)\)。(5) 的端盘项至多 \(-c b_0\varepsilon^3\)，体积项仅 \(O(b_0\varepsilon^4)\)。所以
\[
           a(p+v,p+v)\le\lambda_2(C')-1-c'\varepsilon^3 .
\]
与补零基态的配对为 \(O(\varepsilon^3)\)，基态自身严格负且远离零。若 \(\lambda_2(C')-1<c'\varepsilon^3/2\)，这两维的 \(a\) 将负定，违反 \(\lambda_2(Q)=1\)。

屏蔽势方面，先令 \(A=\bar S\setminus C'\) 为未开孔材料。\(Y_A\) 在它内部为一，在腔中及外侧解屏蔽方程。对消失于 \(D\) 的全空间 \(H^1\) 测试，用 \(H^1\) 内积配对 \(Y_A\)，仅余管内体积分与管的上下端盘两个面项，密度在端点附近有一致界。由体 \(L^6\) 和面 \(L^4\) 分别得对偶范数 \(O(\varepsilon^{5/3}+\varepsilon^{3/2})\)。取测试 \(Y_A-Y_D\)，因 \(Y_D\) 与此项正交，得到 \(H^1\) 范数 \(O(\varepsilon^{3/2})\)。同理处理 \(O\)。

下界要注意另一侧开孔仍会改变整个外区的场。由 \(O\subset S\) 及比较原理，外区有 \(Y_O\le Y_S\)。两者在完整上帽都为一，故从外侧评价有
\[
            -\partial_{\nu_S}Y_O\ge -\partial_{\nu_S}Y_S\ge c>0
\]
于小固定上端片，末步用 Hopf 引理。在上孔口中心取半径 \(\varepsilon/2\) 的非负缩放测试，盘心附近正，\(H^1\) 范数 \(O(\sqrt\varepsilon)\)。它消失于 \(D\)，与 \(Y_O-Y_D\) 的配对为 \(O\) 材料内积分加正的面通量，至少为 \(c\varepsilon^2\)。因此在这个小球中，差的平方 \(H^1\) 能量至少为 \(c'\varepsilon^3\)。拆成正负两部后由镜映交换符号，得两侧局部上确界均为这一量级。

## 5　把真实物理场投影到双模空间

以下仍在调好谱的直管上计算。令 \(w_{j,\varepsilon}\) 为收敛到 \(w_j\) 的实正交规范二重模态，\(p_{j,\varepsilon}\) 为其在 \(C'\) 第二簇的投影。它们满足 (6)，且两个 \(p_{j,\varepsilon}\) 均为 \(z\) 偶函数。令 \(g_{ij}\) 为 \(w_{j,\varepsilon}\) 在第 \(i\) 个上端盘的向上法导。对补零的真实解作分解
\[
              U_D-U_S=\sum_j c_j w_{j,\varepsilon}+V,\qquad
                     V\perp_{L^2(Q)}\operatorname{span}\{w_{j,\varepsilon}\}.
\]
取包住 \(S\) 的固定大球。写 \(\mathcal A\) 为 \(\int(\nabla u\cdot\nabla\bar v-u\bar v)\) 减去最外球的出射 DtN 配对。按[上一轮第 2.1 节](round-fifty-six-counter.md)，球面乘子的实部非正，故
\(\operatorname{Re}\mathcal A(u,u)\ge\|\nabla u\|_2^2-\|u\|_2^2\)。
加两倍质量后强制，再用紧嵌入和辐射唯一性得固定问题可逆。

写 \(q(x)=\partial_{\nu_S}U_S(x)\)。对消失于 \(D\) 的任意 \(H^1\) 测试 \(v\) 有
\[
 \mathcal A(U_D-U_S,v)=\sum_i\int_{\text{上端盘 }i} q\,\bar v,\qquad
 \mathcal A(w_{j,\varepsilon},v)=\sum_i\int_{\text{上端盘 }i} g_{ij}\bar v .
\]
第一式正号来自外部流体法向与 \(S\) 的实体法向相反。第二式只需截出管道顶部，余下测试属于 \(H^1_0(Q)\)，上端法导由下节分离变量收敛级数给出。特别地，\(\mathcal A(V,w_{j,\varepsilon})=\mathcal A(w_{j,\varepsilon},V)=0\)，因为模态在外球没有迹。得到
\[
 \mathcal A(V,V)=\sum_i\int_{\text{上端盘 }i} q\,\bar V,\qquad
       \sum_i\int_{\text{上端盘 }i} g_{ij} V=0\quad (j=1,2).               \tag{7}
\]

这立刻给出不需要先估计 \(c\) 的余项界
\[
                          \|V\|_{H^1}\le C\varepsilon^{3/2}.             \tag{8}
\]
否则取违例子列，除以 \(V\) 的范数后提取弱极限。极限在材料中为零。在腔内，对固定紧支测试得齐次方程，且极限垂直于极限双模，故为零。在 \(S\) 外，所有消失在 \(S\) 中的测试自动在上端盘零迹，所以极限为零迹出射解，只能为零。由 \(L^2\) 紧性、(7)、端面 \(L^4\) 迹估计及 \(\mathcal A\) 的实部下界，与归一后范数一矛盾。

## 6　从下孔口到上孔口

记平面单位圆盘为 \(\Delta\)，局部放大的流体域为
\[
       \mathcal J=\{X_3<0\}\cup\{|X'|<1\}.
\]
在其中用紧支光滑测试按梯度范数完备化。等价地可取全空间 \(L^6\)、梯度在 \(L^2\)、域外为零的函数。确实，先在大球截断，额外梯度平方代价由外环带 \(L^6\) 范数平方控制，再用局部 Lipschitz 零迹刻画。连接处虽为凹角，仍然局部 Lipschitz。

对 \(f\in L^2(\Delta)\)，以 \(Tf\) 表示下式唯一有限能量解在中央盘上的迹，
\[
        \int_{\mathcal J}\nabla Z\cdot\nabla\bar\psi
                            =\int_{\Delta}f\bar\psi .
\]
由 Sobolev 和局部迹估计右侧有界。Riesz 定理给出解，\(T\) 实对称且二次型严格正，因为跨过任何盘内小片的测试均可取。记 \(\phi_n,\alpha_n^2\) 为圆盘实正交规范 Dirichlet 模态及谱，\(\phi_1>0\)。写
\[
   A_0=\langle1,T\phi_1\rangle>0,\qquad B_0=\langle\phi_1,T\phi_1\rangle>0,
   \quad m_0=\langle1,T1\rangle-A_0^2/B_0>0.
\]
用负部测试得 \(T1\ge0\)，其非零给第一项严格正。末项由 \(1,\phi_1\) 线性独立及严格 Cauchy 不等式得到。

在下端 \(y_i+\varepsilon X\) 上把 \(w_{j,\varepsilon}-p_{j,\varepsilon}\) 除以 \(\varepsilon\)。由 (6)，全空间 \(L^6\) 和梯度范数有界。流体在任意固定放大球中最终与 \(\mathcal J\) 一致。取该域中的紧支测试，缩回并将形式除以 \(\varepsilon^2\)。由 (5)，面源极限为 \(-M_{ij}\)，未缩放的体源至多 \(O(\varepsilon^3)\)，放大后质量项系数为 \(\varepsilon^2\)。唯一性和固定盘的紧迹嵌入给出
\[
 \varepsilon^{-1} w_{j,\varepsilon}(y_i+\varepsilon(X',0))
           \longrightarrow -M_{ij} T1(X')\quad\text{于 }L^2(\Delta),       \tag{9}
\]
这里 \(p_{j,\varepsilon}\) 在盘上为零。

在横向已缩放的直管，置 \(\gamma_n=(\alpha_n^2/\varepsilon^2-1)^{1/2}\)。第 \(n\) 个圆盘模态从下盘到高度 \(s\) 的乘子和上端法导乘子分别为
\[
     \frac{\sinh(\gamma_n(\ell-s))}{\sinh(\gamma_n\ell)},\qquad
                -\frac{\gamma_n}{\sinh(\gamma_n\ell)}.
\]
这是侧壁和顶盘零迹的精确分离变量公式。于是
\[
 \tau^{-1}g_{ij}(Y_i+\varepsilon(X',0))\longrightarrow
                2\alpha_1 A_0 M_{ij}\phi_1(X')\quad\text{于 }L^2(\Delta).  \tag{10}
\]
确实，\(\varepsilon\gamma_1/(\tau\sinh(\gamma_1\ell))\to2\alpha_1\)，第二阶起同类乘子的上确界趋于零。负号与 (9) 的负号抵消。对每个固定孔径，指数衰减还保证上盘微分级数收敛。

## 7　两个真实相位来自同一束波

把 \(V\) 乘固定截断，在 \(Y_i\) 处同样放大并将竖直坐标反向，使局部流体仍趋向 \(\mathcal J\)。由 (8) 控制放大后除以 \(\varepsilon\) 的场。此时面源变成
\[
     q(Y_i+\varepsilon(X',0))
             -\sum_j c_j g_{ij}(Y_i+\varepsilon(X',0)).
\]
每盘各用一个与 \(\phi_1\) 配对非零的紧支跨盘测试。放大后弱式左端一致有界，故 (10) 和 \(M\) 可逆迫 \(\tau c\) 有界。取其子列极限 \(c_*\)。放大后的 \(V/\varepsilon\) 两个盘迹同样在 \(L^2(\Delta)\) 强收敛，记极限为
\[
       f_i=T\big(q_i 1-2\alpha_1 A_0(Mc_*)_i\phi_1\big).
\]
把 (7) 第二式除以 \(\varepsilon^3\tau\)，得
\(\sum_i M_{ij}\int\phi_1 f_i=0\)。因此两盘分别满足 \(\int\phi_1 f_i=0\)，代入得到
\[
       c_*=(2\alpha_1 B_0)^{-1}M^{-1}q,\qquad
                    \int_\Delta f_i=m_0 q_i .                             \tag{11}
\]
极限唯一。结合 (4) 和 (8)，有 (2) 且 \(W=\sum_j(c_*)_j w_j\) 的实部和虚部线性独立。镜映保持入射、\(S\) 和 \(W\)，因此 \(O\) 具有相同极限。可在 \(C\) 内任何固定小球上用独立性取得最弱实相的质量下界，最终它也包含在 \(P\) 中。

未归一时，反射保持 \(p_{j,\varepsilon}\) 且镜像系数相同。故由 (6)、(8) 得
\(\|U_D-U_O\|_{H^1(P)}\le C\varepsilon^{3/2}/\tau\)。
在一个下端盘，\(U_O\) 与 \(U_S\) 均为零，而由 (9)、(11)，\(U_D\) 的迹在原坐标的盘 \(L^2\) 范数至少为 \(c\varepsilon^2/\tau\)。其中 \(V\) 的迹只占 \(O(\varepsilon^2)\)，由 (8) 及面 \(L^4\) 估计得到。反向用 \(P\) 的一致面 \(L^4\) 估计便得 \(H^1\) 下界。再对光滑法向延拓乘 \(|v|^2\) 作散度积分，得
\[
       \|\operatorname{tr}v\|_{L^2(\partial P)}^2
                     \le C\|v\|_{L^2(P)}\|v\|_{H^1(P)} .
\]
故 \(\|U_D-U_O\|_{L^2(P)}\ge c\varepsilon^{5/2}/\tau\)。这给 (3) 的两条近场比较。

## 8　全远场首项为何非零

置 \(q_{-\omega}=\partial_{\nu_S}U_{S,-\omega}\) 为固定外体对入射 \(e^{-i\omega\cdot x}\) 的法导，只作互易检验。用该总场和 \(S\) 外的 \(U_D-U_S\) 作双线性 Green 配对，大球上得到 \(-4\pi\) 倍的远场差，内面由外部流体法向反号给正的面项。故
\[
     F_D(\omega)-F_S(\omega)=\frac1{4\pi}\sum_i
                         \int_{\text{上端盘 }i} q_{-\omega}(x)V(x)\,dS .
\]
固定体逆有界以及平壁附近的椭圆正则性使此法导对端点和观测方向联合光滑。以 \(\mathcal R\) 表上下镜映，由 (11) 有
\[
 F_*(\omega)=\frac{m_0}{4\pi}\sum_i q_i
           \big[q_{-\omega}(Y_i)-q_{-\omega}(\mathcal R Y_i)\big].         \tag{12}
\]

四个端点对应的观测函数复线性独立。在任一个端点 \(y\) 构造局部场
\[
       2\partial_{\nu_y}\frac{e^{i|x-y|}}{4\pi |x-y|}
\]
乘支于平面片邻域、端点附近为一的截断。以外域零迹出射解消去远离端点的光滑体残差。所得场 \(T_y\) 在其余端点光滑，近 \(y\) 有主项 \(\cos\theta/(2\pi r^2)\)，其中 \(r=|x-y|\)，角度从外法向计。对互易总场 \(Z\) 与它配对，挖去半径 \(r\) 的小半球。半球上流体外向为 \(-\partial_r\)，故
\[
 \int_{\text{小半球}} (Z\partial_\nu T_y-T_y\partial_\nu Z)
             \longrightarrow \frac{3}{2\pi}q_{-\omega}(y)
                        \int_{S^2_+}\cos^2\theta\,d\omega=q_{-\omega}(y).
\]
因此 \(T_y\) 的远场正是 \(q_{-\omega}(y)/(4\pi)\)。若有远场线性关系，由 Rellich 和唯一延拓，该组合在整个外域为零，与各自不能被其余项抵消的奇性矛盾。故 (12) 不恒为零。

## 9　圆角、反驳范围和审稿

固定 \(\varepsilon\) 之后，在柱面与平面相交的各个圆周处，从材料侧削去任意小的圆角。可在轴截面内指定光滑单调转角，从零过渡到 \(\pi/2\)，两端平坦，再旋转成形。按第 3 节重调三项参数。由拉回后的空间包含关系、弱极限归属及屏蔽型的强制性，屏蔽势按 \(H^1(\mathbb R^3)\) 强收敛到原直角问题的解。可先减去在材料附近为一的固定截断，化为齐次空间的比较。正部在 \(H^1\) 连续，局部能量密度全局 \(L^1\) 收敛，故取单位球上确界不妨碍极限。

对物理问题，在固定大球中用同样的拉回和空间比较。若圆角趋零时解的 \(H^1\) 范数无界，除以其范数，由旧空间测试给出原直角域的齐次解，故弱极限为零。再由 \(L^2\) 紧性与型的实部下界矛盾。得到有界性后同样传极限，用原解作允许的比较函数得强 \(H^1\) 收敛。固定外部环带的 Green 表示给任意固定阶远场收敛。这里没有要求当 \(\varepsilon\to0\) 时这些逆算子的范数一致。每个孔径可以另选足够小的圆角，使 (1) 和 (3) 的上下界最多损失因子二，放大后场和远场分别在递增球及递增阶数上误差趋零。谱重数由重调保持精确。

**为什么不可能精确相等。** 除了 (12) 对本次实验的判别，还可在每个光滑实例上排除任意正波数、实单位方向。若精确同测，两体在 \(S\) 外的共同场沿整个 \(\partial S\) 为零，因而就是 \(S\) 的物理场。在平坦上帽作奇反射得到解析延拓。它与 \(D\) 场通过开口相接，故由延拓和零迹，在刚离开上平面的光滑圆角壁上也为零。局部取平面高度为 \(r=0\)，反射场可写为 \(r V(x',r)\)，\(V\) 解析。圆角高度 \(r=f(x')\) 自孔缘向开口内立即非零并在边缘平坦到任意阶。因 \(V(x',f(x'))=0\)，故 \(V(x',0)=O(|f(x')|)\)。若孔缘处首个非零 Taylor 齐次项存在，它会在所有向孔内的开锥方向上消失，不可能。因此平面法导在一片上恒零，违反边界 Cauchy 唯一性。

**适用边界。** 本例与[第 32 轮第 7 节](round-thirty-two-weak.md)中两个独立腔的实失谐不同。本例只有一个公共内腔，两侧人工截口的本征值始终精确等于同一物理频率平方，两个真实相位在同一个极限双模空间中独立。整个序列固定同一波数、同一入射方向，两个实体都随孔径改变。它们有公共外壁开片和非解析的平坦接合，未要求两壁处处横截，也没有统一的曲率或内场上界。因而这里排除的是把单侧谱计数直接相加、或者只靠近似远场和归一化两相恢复独立四列的做法。若进一步使用**精确**等场条件，仍可能通过接触几何或未归一化的场约束得到更强结论。

**与上轮固定参考体的区别。** 由第 4 节的估计和 \(C'\to C\)，两份屏蔽势的共同极限是未开孔材料 \(\bar S\setminus C\) 的屏蔽势。此材料有封闭内腔，外域不连通，不能用作[上轮固定参考体](round-fifty-six-local.md)。也不可能有另一个具连通外域的光滑参考体给同一势。由强最大值原理，屏蔽势的一水平集恰是闭实体，而这份极限的一水平集是整个闭壳。此说明是直接推论，未单独送审。

**审查记录。** 以下均为原生 Danus 独立 AI 文字复核，未做 Lean 内核验证。

- [几何与谱 2e0c302a6d49034a](../../experiments/danus/signed-runs/round57-counter/2e0c302a6d49034a.md) · [核验 1b4223bbaacc6a45](../../experiments/danus/signed-runs/round57-counter/verification.json) · [回执](../../experiments/danus/signed-runs/round57-counter/receipt.json)。[首稿 b09c54164b2c8e24](../../experiments/danus/signed-runs/round57-counter/original/verification.json)退回。原稿误把 \(O\) 上端面外侧的屏蔽势当作未开孔体的场，忽略了下孔通过外域的全局影响。第 4 节改用比较原理及统一法导下界。
- [真实单波的第 5 至 8 节及圆角传递](../../experiments/danus/signed-runs/round57-counter-physical/proposal.json)仅作书面补充，**未入图**。[第一次独立核验](../../experiments/danus/signed-runs/round57-counter-physical/gateway-error/verification.json)与[同稿重试核验](../../experiments/danus/signed-runs/round57-counter-physical/gateway-error-2/verification.json)均已落盘，文字判断均为 `correct`，但两次 CLI 收尾均报 `Invalid prompt`，原生网关均返回 HTTP 500。保留[第一次回执](../../experiments/danus/signed-runs/round57-counter-physical/gateway-error/receipt.json)和[重试回执](../../experiments/danus/signed-runs/round57-counter-physical/gateway-error-2/receipt.json)，两次的事实号与账本核验号都为空。
