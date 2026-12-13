# 第四十三轮　共轭响应最大降秩时的实体傅里叶零线

[上一轮秩界](round-forty-two-return.md) · [相反原子的投影限制](../opposed-atomic-projection.md) · [两壁差的全谱](round-thirty-two-joint.md) · [一阶半正定原理](round-forty-one-cross.md)

第 1 至 5 节经 Danus 独立 AI 文字审查通过，[事实 21348e94a11d927f](../../experiments/danus/signed-runs/round43-return/21348e94a11d927f.md) · [核验 e1b6eb55083a6160](../../experiments/danus/signed-runs/round43-return/verification.json) · [原始回执](../../experiments/danus/signed-runs/round43-return/receipt.json)。第 6 节未单独送审。全文未经 Lean 内核验证。

**问题定位。** 对于一张真实声软壁，入射平面波、共轭通道及后三个一阶响应合计五列。上轮证明至少还剩三维。本轮在恰剩三维时导出一个可检查的二择。一支要求实体体积的傅里叶变换沿指定频率的一条复仿射直线恒零，另一支要求一个整场的梯度在整壁平行同一方向。两者都含角向一阶动量，没有代数壁片假设。

**距离原题。** 若真实同测发生在严格嵌套、完整夹层重数二时，两壁的共轭响应之差其实必有三维，见第 6 节。本稿没有强制单壁五列降秩。特别不能拿条件性二择直接排除 \(m=2,r=1\) 的实轴。

## 1　量词与结论

固定三维有界非空连通光滑实体 \(D\)，外域连通，\(\Gamma=\partial D\)，\(\nu\) 指向外域。给 \(k>0\)，实单位 \(d\)，写
\[
 z=ikd,\quad p=e^{z\cdot x},\quad U=p+s,\quad q=\partial_\nu U.
\]
总场 \(U\) 为 Helmholtz 解，壁上取零，散射修正 \(s\) 满足 Sommerfeld 出射条件，按 \(e^{ik|x|}/|x|\) 的归一化记远幅 \(A\)。假定 \(A\) 与 \(W(\omega)=\overline{A(-\omega)}\) 在复数上独立。点积双线性，球面用面积元。定义
\[
 \begin{aligned}
 T&=\int_{S^2}|A|^2,\qquad
 v=T^{-1}\int_{S^2}\omega |A|^2,\qquad
 \sigma=\int_{S^2}A(\omega)A(-\omega),\\
 f&=\bar p-\frac{ik}{2\pi}\int_{S^2} e^{ik\omega\cdot x}W(\omega)\,dS_\omega,\\
 V_D&=\{Y=a p+(b+c\cdot\nabla)f:\ a,b\in\mathbb C,\ c\in\mathbb C^3,\ Y|_\Gamma=0\}.
 \end{aligned}                                                    \tag{1}
\]
\(T>0\)，而 \(|v|<1\)，因为非零的平滑角密度不集中于单点。设 \(n_D\) 是实体在 \(k^2\) 的 Dirichlet 重数。由[事实 1b9347a07421fb7f](../../experiments/danus/signed-runs/round42-return/1b9347a07421fb7f.md)，
\[
 s_D:=\dim_{\mathbb C} V_D
 =5-\dim_{\mathbb C}\operatorname{span}
 \{A,W,T_{D,1}\bar q,T_{D,2}\bar q,T_{D,3}\bar q\}\le 2 .
\]
其中 \(T_{D,j}\bar q=\omega_j W-G_D(\nu_j\bar q)/(ik)\)，\(G_D\) 以出射外部 Dirichlet 边值为输入，输出远幅。

**最大降秩定理。** 假设 \(s_D=2\)。存在复平面 \(P=C^\perp\subset\mathbb C^3\) 和模一复常数 \(t\)，使全部 \(Y\in V_D\) 由 \(c\in P\) 唯一参数化，且
\[
                b=ik c\cdot v,\qquad u=c\cdot z,\qquad a=t(b-u).
                                                                    \tag{2}
\]
恰有以下两种情形之一。

* **第一支，\(b\) 非恒零。** 线性形式 \(b,u\) 在 \(P\) 上独立，\(\sigma=0\)，\(\Re C,\Im C\) 独立，且
\[
             \int_D \exp(ik(d+v)\cdot x+\lambda C\cdot x)\,dx=0
                     \qquad(\lambda\in\mathbb C).                   \tag{3}
\]
   若实单位 \(e\) 垂直 \(\Re C,\Im C\)，则
\[
 k|e\cdot(d+v)|\big(\sup_D e\cdot x-\inf_D e\cdot x\big)>\pi .
                                                                    \tag{4}
\]
   令 \(\Pi\) 为 \(L^2(D)\) 到 Dirichlet 本征空间的正交投影。选 \(b=0,u=1\) 对应的唯一 \(c_2\in P\)，则
\[
                    c_2\cdot\nabla f=t(p-2\Pi p)\quad\text{于 }D.
                                                                    \tag{5}
\]
* **第二支，\(b\) 恒零。** \(v\in\mathbb C C\)，令 \(h=f-tp\)，有
\[
                    \nabla h\in\mathbb C C\quad\text{于 }\Gamma .     \tag{6}
\]
   如果 \(u\) 非恒零，则 \((C\times x)\cdot\nabla h\) 是独立于 \(V_D\) 的第三个整场零迹模态。如果 \(u\) 恒零，则 \(C\parallel d\)，全部成员都没有原子，且 \(n_D\ge4\)。

例如 \(v\ne0\) 且平行 \(d\) 时，三维读数要求 \(n_D\ge4\)。若 \(v\ne0\)，且 \(\sigma\) 或 (3) 中 \(\lambda=0\) 的体积分至少一个非零，则三维读数只能来自第二支，(6) 的方向已经由 \(v\) 确定。同一实方向和完整复远幅相同的两实体可分别使用这些结论。若两壁叠后也只剩三维，则两壁的 \(V_D\) 相同，相应的 \(P,t\) 可取共同值，第一支必须在两实体有同一条零线。

## 2　两原子固定一个相位

上轮已证 \(p,f,\partial_j f\) 五个整场独立，且 \(p,f\) 的值迹也独立，因为 \(-G_D\) 把它们送到 \(A,W\)。故取参数 \(c\) 是从 \(V_D\) 到 \(\mathbb C^3\) 的单射，记二维像为 \(P=C^\perp\)。这里不要求 \(C\cdot C\ne0\)。

\(Y\) 的两个原子系数是 \(a,b-u\)。它们必须等模。否则用 \(Y,\bar Y\) 线性组合能留下单个非零原子和一份光滑 Herglotz 修正，在整个壁上消失。回顾[投影证明](../opposed-atomic-projection.md)。取过实体内点 \(x_0\) 的实平面 \(x=x_0+r e'+s d\)，\(e'\perp d\) 为实单位向量。将修正旅行波及其 Schwarz 共轭复化到 \((r,s)\in\mathbb C^2\)。在 \(|\Im r|\le B\) 内，它们的共同零点必须满足 \(|\Im s|\) 有界。若不然，取原子增长的那一项除以 \(e^{k|\Im s|}\)，修正在球面积分中除一个极点外均衰减，由控制收敛趋零。两虚部有界时，两实坐标走向无穷使两修正一致趋零。可将角密度投影到平面，得到紧的 \(L^1\) 密度族，应用 Riemann–Lebesgue 引理。

故共同零集在上述每个条带中紧，投影到 \(r\) 为 proper 映射，每个纤维有限。投影像在复平面上为解析集。局部可在有限个根处对 \(s\) 作 Weierstrass 预备再取结果式，条带紧性排除突然从远处来的额外根。两个函数在每条纤维上均非恒零，仍由增长原子验证。实壁经过每条穿过一个小内球的轴向直线，使投影像含实区间，只能为全复平面，这和整个实轴上方紧性矛盾。

因此在 \(V_D\) 上有 \(|a|=|b-u|\)。两线性形式同核，给 \(a=t(b-u)\)，其中 \(|t|=1\)。若两者恒零，可任选 \(t\)。

## 3　先用 Dirichlet 投影，再用辐射配对

任取两列基 \(Y_j\) 及其参数 \(a_j,b_j,c_j,u_j\)。令
\[
 R=(c_2\cdot x)Y_1-(c_1\cdot x)Y_2 .
\]
它在壁上为零。交换常系数偏导并代入原子系数关系，
\[
 \begin{aligned}
 (\Delta+k^2)R/2
 &=c_2\cdot\nabla Y_1-c_1\cdot\nabla Y_2\\
 &= b_1Y_2-b_2Y_1+2t(b_1u_2-b_2u_1)p.                         \tag{7}
 \end{aligned}
\]
由 Green 公式，左边与实体 Dirichlet 核正交。若 \(b,u\) 相关，右侧全在该核中，只能为零，故 \(b_1=b_2=0\)。若独立，规范化两列使
\[
                    (b_1,u_1)=(1,0),\qquad(b_2,u_2)=(0,1).
\]
投影得 \(Y_2=-2t\Pi p\)，即 (5)。

若光滑球面密度 \(g\) 的 Herglotz 波在壁上取零，则
\[
                    \int g\bar A=0,\qquad\int g\bar W=0.          \tag{8}
\]
确实，\(A,W\) 是 \(q,\bar q\) 的负单层远幅，直接交换壁面积分与角积分即可。先取 \(b=u\) 的关系，此时两原子都消失，去掉公共系数 \(-ik/(2\pi)\)，密度为 \((b+ik c\cdot\omega)W\)。式 (8) 变成
\[
                 b\bar\sigma=0,\qquad T(b-ik c\cdot v)=0.
\]
这里 \(\omega W\bar A\) 为奇函数，且 \(\int\omega|W|^2=-Tv\)。第一支可取 \(b=u=1\)，从而 \(\sigma=0\)。

若 \(b-u\) 不是零泛函，取 \(b-u=1\) 的列。其 \(Y-t\bar Y\) 没有原子，去掉同一公共系数后的密度为
\[
           (b+ik c\cdot\omega)W+t(\bar b+ik\bar c\cdot\omega)A .
\]
加号来自共轭将 \(-i\) 变为 \(+i\)，频率反转保证仿射项的符号。用 (8) 的第二式，后一项贡献 \(t\bar b\sigma\)，因为 \(\omega A\bar W\) 是奇函数。两支中该贡献均为零。故这列也有 \(b=ik c\cdot v\)，线性推广即得 (2)。

## 4　第一支的体积零线

若 \(C\) 是实向量的复倍数，沿该实向量取实体支撑点，(7) 的中间两项全为切导，故均为零，右边却为 \(2tp\ne0\)。这就证明 \(\Re C,\Im C\) 独立。此外 \(C\) 与 \(c_1\times c_2\) 成比例，故 \(b,u\) 的独立性给出
\[
                        C\cdot(v\times d)\ne0.
\]
将 (2) 放回零值迹，对所有 \(c\in P\) 同时成立，从而存在光滑复标量 \(\ell\) 使
\[
                \nabla f+ikvf=ik t(d-v)p+C\ell\quad\text{于 }\Gamma .
\]
以 \(\mathrm d\) 表示外微分。在拉回壁面的微分形式上有
\[
 \mathrm d(e^{ikv\cdot x}f)\wedge \mathrm d(C\cdot x)
 =ik t\,e^{ik(d+v)\cdot x}\mathrm d((d-v)\cdot x)\wedge\mathrm d(C\cdot x).
\]
两边乘以 \(e^{\lambda C\cdot x}\)。左边是
\(e^{ikv\cdot x+\lambda C\cdot x} f\,\mathrm d(C\cdot x)\)
的外微分，故在闭壁上的积分为零。右边用 Stokes 公式改作体积积分，恰得
\[
  (ik)^2 t\det(d+v,d-v,C)\int_D e^{ik(d+v)\cdot x+\lambda C\cdot x}\,dx=0 .
\]
行列式非零，故 (3) 成立。

\(e^\perp\) 由 \(\Re C,\Im C\) 张满，调节复数 \(\lambda\) 即可使总指数的虚部线性形式只剩 \(k(e\cdot(d+v))(e\cdot x)\)。若 (4) 不满足，旋转一个常相位后，被积函数为正实权乘以右半圆上的复数。在每个内点实部严格正，体积分不可能为零。此处未假设实体凸或截面连通。

## 5　第二支及旋转列

若 \(b=0\) 在 \(P\) 恒成立，式 (2) 给 \(v\in\mathbb C C\)，整个 \(V_D\) 由 \(c\cdot\nabla h,\ c\in P\) 给出，其中 \(h=f-tp\)。壁上的梯度必平行 \(C\)。于是
\[
                         R_C h=(C\times x)\cdot\nabla h
\]
也在整壁消失，且旋转算子与 Laplacian 交换。

若 \(u\) 非恒零，则 \(C\times d\ne0\)。选一实单位向量 \(w\)，使 \(w\cdot d\ne0\)，\((C\times w)\cdot d\ne0\)。在射线 \(x=r w\) 上，\(R_C(\bar p-tp)\) 等于 \(r\) 乘一个非平凡的反向双频振荡，故沿某一子列大小至少为 \(c_0 r\)。余下的 Herglotz 修正经 \(R_C\) 后为 \(o(r)\)，由角积分的一阶导沿射线衰减可知。原 \(V_D\) 每个成员在实空间有界，所以 \(R_C h\) 贡献新的维数。

若 \(u\) 恒零，则 \(C\parallel d\)。此时没有实非零 \(Y\)。否则按[上一轮第 3 至 5 节](round-forty-two-return.md)的比较，\(\Re c,\Im c\) 独立，且
\[
    (c\cdot(\omega+d)) W(\omega)+(\bar c\cdot(\omega-d)) A(\omega)=0.
\]
在 \(\omega=d\) 取球面切导，利用 \(c\cdot d=0\)，得
\(cW(d)+\bar c A(d)=0\)，与光学定理 \(A(d)\ne0\) 矛盾。因此 \(V_D\) 与其共轭的交为零，四个整场线性独立。限制到实体内仍独立，故 \(n_D\ge4\)。

两壁同测时 (1) 的整场及其系数空间相同。若共同 \(V\) 已有二维，因两壁的 \(s_D\le2\)，两壁的 \(V_D\) 必相等，所以上述证明使用相同 \(P,t\) 在各壁成立。

## 6　适用边界与补充推导

下列为书面推论，未单独送审。

### 6.1　为什么双壁联合读数反而不能降秩

假设 \(\bar I\subset O\)，夹层连通且其 \(k^2\) Dirichlet 完整重数二。若两实体在原问题下真实同测，记 \(U\) 为内体总场，它在夹层的 \(U,\bar U\) 两列独立。记 \(F_D\) 为以球面密度作 Herglotz 入射、输出该体散射远幅的算子。则 \(F_I-F_O\) 在 \(L^2(S^2)\) 单射。若某密度给出相同散射幅，内体相应总场在夹层属于这两列的张成，故在连通内体外域也成立。左端沿实射线衰减，右端沿 \(d\) 射线含反向振荡，两个原子系数只好同时为零。入射整波因而出射，只能恒零，密度也为零。

用 \(\tau=ik/(2\pi)\)，按[第三十二轮公式 (1)](round-thirty-two-joint.md) 或对 (1) 中的 \(f\) 直接求导，得到
\[
 (T_{I,j}\bar q_I)-(T_{O,j}\bar q_O)
             =-\tau(F_I-F_O)\big[(\omega_j+d_j)W\big] .
\]
这里符号来自 \(-G_D(\gamma f)=W\) 以及
\((\partial_j/(ik)+d_j)f=-\tau H_{(\omega_j+d_j)W}\)，且
\(-G_D(\gamma H_g)=F_Dg\)。右边三列必独立，因为任何非平凡 \(c\cdot(\omega+d)\) 乘非零解析函数 \(W\) 都不恒零。若 \(A,W\) 独立，叠后五列必满秩。这也说明为何不能仅凭两壁的共同远幅和同一稳定线，强制共轭方向返回原辐射平面。

### 6.2　第二支的维数再加一

当第二支的 \(v\ne0\)，取 \(C\) 实。若 \(Y\in V_D\) 为非零实解，比较连续谱得
\[
                      (c\cdot\omega)W+(\bar c\cdot\omega)A=0.
\]
在实球面除去一个零测集后取模可知 \(|A(\omega)|=|A(-\omega)|\)，与 \(v\ne0\) 矛盾。故 \(V_D+\overline{V_D}\) 已有四维，且全为实空间有界的整场。若 \(v\) 还与 \(d\) 不平行，则 \(u\) 非恒零，第 5 节的旋转列在实空间无界，再贡献一维。因此 \(n_D\ge5\)。

### 6.3　没有原子的单个实返回还需要秩二角零点

此项只要求 \(V_D\) 有非零实成员 \(Y\) 且其两原子都为零。由上一轮 \(a=0,\ b=ikc\cdot d\)，\(\Re c,\Im c\) 独立。此时
\[
 g(\omega)=(\bar c\cdot(\omega-d)) A(\omega)
            =-(c\cdot(\omega+d))W(\omega)
\]
给出的 Herglotz 波是 \(Y\) 的非零倍数。由 (8) 有 \(c\cdot(v-d)=0\)。而 \((v-d)\cdot d<0\)，故 \(\Re c,\Im c\) 到 \(d^\perp\) 的投影独立。因 \(A(d)\ne0\)，在 \(d\) 处的角导
\[
                  w\longmapsto(\bar c\cdot w)A(d)
                    \qquad(w\in d^\perp)
\]
实秩二。用第二种表示式得 \(-d\) 处同样实秩二。相应的 \(A(-d)\) 也必须为实秩二零点，因为上一轮已证明 \(c\cdot d\ne0\)。

若实体关于某中心反演对称，且其零迹 Herglotz 整场在此频率只含一种宇称，这就矛盾。例如零迹 Herglotz 空间至多一维时，反演在其上只能取同一个符号。把中心平移至原点只给密度乘处处非零的光滑相位，在零点不改变微分实秩。实值整场的密度反足共轭不变，再有单一宇称时只能处处实或处处纯虚，无法有实秩二的角零点。若另有代数壁片或[第 41 轮纵切条件](round-forty-one-phase.md)，实返回的非零原子已被排除，故这时任意 \(s_D\) 都满足 \(2s_D\le n_D\)。
