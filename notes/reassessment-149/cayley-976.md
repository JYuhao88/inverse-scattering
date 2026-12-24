# 第 976 轮　固定真嵌套对的外算子有限秩改动与唯一单束

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [446 缺项](false-446.md) · [511 角算子](channel-511.md) · [513 像障碍](range-513.md) · [757 近频谱](arc-757.md) · [975 逆审](review-975.md)

## 一　反查的结论

固定任意原题光滑 \(I\Subset O\)。本项算子反查假设 \(t=k^2>0\) 不是 \(I,O\) 各自的内 Dirichlet 本征值，且在 \(\Omega=O\setminus\bar I\) 上的 Dirichlet 重数 \(m\ge2\)。取任意 \(d\in S^2\)。令
\[
 S_D=1+\frac{ik}{2\pi}F_D,\qquad Cg(\omega)=\overline{g(-\omega)} ,
\]
面积元不归一。保留真实 \(S_I\)，存在修改的外算子 \(\widetilde S_O\) 具有下列性质。

1. 它幺正、\(C\widetilde S_O C=\widetilde S_O^*\)，与 \(S_O\) 之差为光滑核，秩至多 \(2m\)。记相应远幅为 \(\widetilde F_O\)，则
   \[
      \operatorname{Ran}|\widetilde F_O|^{1/2}
       =\operatorname{Ran}|F_O|^{1/2}
       =\operatorname{Ran}G_O ,
   \]
   其中 \(G_O\) 是外壁 \(H^{1/2}\) Dirichlet 值到远幅的真实映射。均为集合相等，无闭包。
2. 相对 Cayley 差在外壁空间上的自伴中间因子只作实可逆合同，正负指标和核维数均保留，其原核恰由真夹层法导给出。
3. 在球面一切分布上
   \[
      \ker(\widetilde S_O-S_I)
          =\operatorname{span}_{\mathbb C}\{\delta_d,\ C S_I\delta_d\}.
   \]
   其中没有非零 \(L^2\) 元，只有 \(d\) 这一条纯平面波方向。共同远幅正是真内件的完整非零复列。

这里保留了两件的完整辐射像和真内件的物理解。合同会改变真夹层数据在外壁空间中的位置。若原对在该方向不同测，修改后的列必定过不了真实外壁零迹。这一反查不能提供原题的严格反例。

## 二　共同选择实基本解

令 \(H_Dg=\gamma_D\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,d\omega\)，其中 \(\gamma_D\) 表示取壁迹。记 \(H=H_O,\ B=H^{1/2}(\partial O)\)，用 \(L^2\) 对偶，内积第一变量线性。由内域非本征，\(H\) 在分布上单射，因迹为零推出整解为零，再用 Fourier 变换。\(H(L^2)\) 在 \(B\) 稠密，因为 \(H^*p=0\) 给出零远幅出射单层，内外解遂全零，跳跃给 \(p=0\)。同理适用于 \(I\)。

令 \(\mathcal V_D\) 为核 \((\cos kr+\tau\sin kr)/(4\pi r)\) 的单层，\(V_D=\gamma_D\mathcal V_D\)，两件取同一实 \(\tau\)。可取两者同时可逆。事实上实余弦层与 Laplace 层之差紧，正弦层光滑，标准单层 Gårding 估计给指标零（见[单层估计，页 46](https://ndl.ethernet.edu.et/bitstream/123456789/62029/1/22.pdf#page=57)）。复参数 \(\tau=i\) 时由出射唯一性、内域非本征及跳跃得可逆，故解析 Fredholm 在每件只排除离散参数。以下只用选定的实参数。

写 \(c=k/(16\pi^2),\ q=\tau-i\)。出射层迹是 \(V_D-qcH_DH_D^*\)。令
\[
 K_D=-cH_D^*V_D^{-1}H_D,\qquad S_D=(1+\bar q K_D)(1+qK_D)^{-1}.
\]
第二式由出射单层求解得到。确实密度为 \(V_D^{-1}H_D(1+qK_D)^{-1}g\)，散射远幅为该密度作用 \(-H_D^*/(4\pi)\) 的结果。\(K_D\) 自伴且与 \(C\) 交换。\(1+qK_D\) 可逆，因为 \(q\) 非实，其逆减恒等为光滑核，故这些运算也作用于分布。

令 \(A:B\to H^{1/2}(\partial I)\) 取 \(O\) 的内 Dirichlet 解在内壁的迹。它光滑化，且 \(AH=H_I\)，故像稠密。它单射由 \(I\) 内域非本征及唯一延拓。置
\[
  N=A^*V_I^{-1}A,\quad M=V_O^{-1}-N,\quad
  K_I=-cH^*NH,\quad K_I-K_O=cH^*MH .
\]
\(N:B\to B^*\) 紧、自伴、单射。\(V_O^{-1}\) 为强正算子加紧算子，由与 Laplace 逆层比较即得。\(M\) 亦如此。

## 三　真夹层核

由互易性 \(AV_O=\gamma_I\mathcal V_O\) 给出 \(\gamma_O\mathcal V_I=V_O A^*\)。对 \(f\in B\) 令
\[
    p=V_O^{-1}f,\quad b=V_I^{-1}Af,\quad
    w=\mathcal V_O p-\mathcal V_I b .
\]
在 \(I\) 内有 \(w=0\)，外壁迹为 \(V_O M f\)。故 \(\ker M\) 给出夹层零模。该对应单射，因为壳内若也为零，则内壁跳跃给 \(b=0\)，从而 \(Af=0\)。反向将任一壳模零延拓，用 Green 公式知它正是上述两单层之差，\(p,b\) 为分别沿两实体外法向的壳侧法导。取 \(f=V_O p\) 即得。于是 \(\ker M\) 有光滑实基，记其列阵为 \(Z:\mathbb R^m\to B_{\mathbb R}\)。

## 四　实合同和修改后的单件可逆性

置 \(x=(1+qK_I)^{-1}\delta_d\)。它等于 \(\delta_d\) 加光滑函数，故 \(x,Cx\) 复独立。取 \(Hx\) 的实、虚部为 \(X\) 的前两列，因 \(HC=\overline H\)（即 \(H(Cg)=\overline{Hg}\)）及单射，二列实独立。将它们用光滑实列补至 \(m\) 列，使复化后
\[
     \operatorname{Ran}X\ \cap\ H(\mathcal D')=
                 \operatorname{span}_{\mathbb C}\{Hx,H Cx\}.
\]
确实 \(H(\mathcal D')\) 是可数个紧集之并，逐个取球面负整数 Sobolev 空间的有界闭球，光滑化把弱紧球映至 \(C^\infty\) 紧集。加入有限维实列空间后仍为可数个紧集之并，故用 Baire 可逐列在实光滑空间内避开。共轭稳定允许复化。

取由实光滑积分泛函组成的 \(\Phi:B\to\mathbb C^m\)，使
\[
    \Phi X=1,\qquad \Phi Z,\ \Phi V_O N X\quad\text{均可逆}.
\]
三组列各自独立。在三组的实线性包上，各行可由光滑泛函任意插值。三个行列式是非零多项式，先同时避零，再左乘 \((\Phi X)^{-1}\)。令
\[
      T=1+(Z-X)\Phi,\qquad M'=T^*MT,\qquad L=N+M'.
\]
\(T\) 在 \(\ker\Phi\) 上恒等，送 \(X\) 到 \(Z\)，故可逆。特别 \(\ker M'=\operatorname{Ran}X\)。要核验 \(L\) 可逆，不能只凭合同断言。

若 \(h\in\ker L\) 且 \(X^*MTh=0\)，由 \(MZ=0\) 知 \(T^*MTh=MTh\)，所以 \(V_O^{-1}h=MX\Phi h\)。左乘 \(\Phi V_O\) 即 \(\Phi V_O N X\Phi h=0\)，推出 \(h=0\)。又 \(\ker L\cap\operatorname{Ran}X=0\)，因为 \(N\) 单射。故可选实光滑积分泛函阵 \(\dot\Phi\)，令
\[
      \dot\Phi X=0,\qquad \dot\Phi h=-X^*MTh\quad(h\in\ker L).
\]
这里 \(\ker L\) 有限维，由强正加紧知之。作 \(\Phi+\epsilon\dot\Phi\) 时，\(\dot L[h,h]=2\|X^*MTh\|^2\) 在该核上严格正。以 Riesz 同构识别对偶，在核的正交补上消元，核块的 Schur 补为 \(\epsilon\dot L|_{\ker L}+O(\epsilon^2)\)。因此取充分小非零实 \(\epsilon\) 即使 \(L\) 可逆，前面的行列式条件也保留。以下用调整后的参数。

## 五　辐射像与唯一方向

令 \(\widetilde K_O=-cH^*LH\)，按第二节同一分式定义 \(\widetilde S_O\)。实自伴性给幺正和互易。展开 \(M'-M=(T^*-1)MT+M(T-1)\)，秩至多 \(2m\)，分式差左右乘可逆因子，故保持秩界。角核光滑。

核实像等式。设 \(J=H^*LH\)。\(J\) 单射，负谱有限。翻号得 \(|J|=H^*(L+R)H\)，其中 \(R\) 有限秩且 \(\operatorname{Ran}R\subset L\operatorname{Ran}H\)。具体地对每个负本征单位向量 \(e\)，本征值 \(\alpha\)，加强项取 \(LHe\) 与自身的秩一型乘 \(-2/\alpha\)，对负谱正交基求和。稠密性给 \(L+R\ge0\)，其核由 \(L\) 可逆包含于 \(\operatorname{Ran}H\)，再由 \(J\) 单射知核为零。强正加紧遂给强正。于是 \(|J|\) 与 \(H^*H\) 双向常数控制，由极分解或 Douglas 像定理得 \(\operatorname{Ran}|J|^{1/2}=\operatorname{Ran}H^*\)。分式的分母双向有界，故改用 \(\widetilde F_O\) 一样。对 \(V_O^{-1}\) 重复即得真外件式，而 \(\operatorname{Ran}G_O=\operatorname{Ran}H^*\) 由出射单层可逆成立。

分式差恒等式给出
\[
 \widetilde S_O-S_I
     =-2ic(1+q\widetilde K_O)^{-1}H^*M'H(1+qK_I)^{-1}.
\]
故分布核为 \((1+qK_I)\operatorname{span}\{x,Cx\}\)，即第一节所列两列。第二列是 \(\delta_{-d}\) 加非零光滑项，非零由 \(H_I\) 在分布上单射、\(H_I^*\) 单射和第二节真件公式推出。点原子的独立性遂给唯一方向。

## 六　可实现参数和缺失的边界条件

例如 \(O\) 单位球、\(I\) 同心小球，取首个球谐阶 \(1\) 的壳根。对半径 \(a\downarrow0\) 它严格从上趋于单位球的首阶 \(1\) 根。可由径向 Sturm–Liouville 变分、严格域单调性及在原点附近截断球模得出。单位球该簇三重孤立，因 \(j_0\) 的前两根为 \(\pi,2\pi\)，\(j_1\) 的首根在其间，更高阶首根由离心势严格增大。小洞时固定序号的本征值由同一截断和 min-max 收敛，故该壳簇仍恰三重。取 \(a\) 充分小，两实体内部均非本征。沿轴向入射，真内件总场轴对称。若壳上有外壁零迹，它只能在该簇的轴对称一维复子空间，因而为常相位乘实解。唯一延拓到无穷远与纯平面波矛盾。这里修改确实改变了真外件。

与 [511](channel-511.md) 的区别在于内件、两件辐射像、真壳自伴因子的合同类全由给定几何提供，且没有额外普通共同输入。与 [975](degree-975.md) 的区别在于这里连完整角列也能接上，代价是改变了外件。对真外件还必须有 \(MHx=0\)，模型只给 \(MTHx=0\)。真实法导由 \(V_O^{-1}THx\) 产生而真配准要用 \(V_O^{-1}Hx\)。前者是壳模法导，不能借辐射像相等把两者替换。模型没有取得 [766](measure-766.md) 和 [768](index-768.md) 对同一真壳模的全部物理通量条件。

本项为 AI 纸笔推导，未作 Lean 核验或外部同行审查。
