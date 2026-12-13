# 第四十三轮　局部零迹夹层不能过窄

[总报告](round-forty-three.md) · [第七轮频带内的分离](round-seven-local.md) · [第二十四轮近壁倍增](round-twenty-four-log.md) · [局部管状反例](round-forty-three-tube.md)

[局部定理 233ff2de4d698f4f](../../experiments/danus/signed-runs/round43-barrier/233ff2de4d698f4f.md) · [重审 63f7b2d7a23133bd](../../experiments/danus/signed-runs/round43-barrier/verification.json) · [首次网关失败](../../experiments/danus/signed-runs/round43-barrier/gateway-error/receipt.json)

**直接排除。** 固定任意光滑内体 \(I\)。若严格包含它的 \(O\) 与它在同一束实平面波下同测，则任意实单位向量 \(n\) 都满足
\[
             H_O(n)-H_I(n)\ge c_I(1+k)^{-2},\qquad
             H_D(n)=\max_{x\in\bar D}n\cdot x .
\]
\(k>0\) 任意。常数与入射方向、比较体、谱重数无关，未给可计算数值。在平坦支撑片上可改进到 \(c_{I,p}(1+k)^{-1}\)。若 \(O\) 凸，最近壁距也至少为 \(c_I(1+k)^{-2}\)。一般非凸体的最小距离还取决于最近点处能放下多大的外切球。

## 1　固定参考体与可见边界

设 \(I,O\) 为不同的三维有界、非空、连通、光滑声软域，各自外域连通。在同一 \(k>0\)、同一实单位 \(d\) 下，总场满足零 Dirichlet 迹，散射修正出射，完整复远场相等。记 \(S=\partial I,\ X=\mathbb R^3\setminus\bar I\)，\(G\) 为公共外域的无界分支，\(U=e^{ikd\cdot x}+U^s\) 为 \(I\) 的物理总场。由 Rellich 和唯一延拓，两总场只在 \(G\) 上已知相同。因此 \(U=0\) 在 \(\partial G\cap X\) 上成立。下文用
\[
       Y=(X\setminus\bar G)\cap B_r(p)
\]
时必须保留不能从无穷远到达的公共口袋。不能一律把 \(Y\) 换成 \(O\setminus\bar I\)。

## 2　局部衰减上界

令 \(B=1+k+\log(1+\|\partial_\nu U\|_{L^2(S)})\)。把 \(p\) 限在任意固定有界范围，取 \(H=B_r(p)\)，\(r\) 小于一个只依赖参考体和该范围的正常数。允许两种切面 \(\Sigma\)。

1. \(p\in S\)，\(\Sigma=H\cap S\)，两侧为 \(H\cap X,H\cap I\)。
2. \(\bar H\subset X\)，\(\Sigma\) 是 \(H\) 内某开集的光滑相对边界，局部将该开集与开补集分开，且 \(U|_\Sigma=0\)。例如可取 \(G\cap H\) 的相对边界。

令 \(\mu>0\) 为这两侧在 \(B_{r/256}(p)\) 内所占体积分数的较小者。第一种情形有统一正常数下界。取非空开集 \(Y\subset X\cap H\)，其在 \(H\) 内的相对边界上 \(U=0\)，且在 \(\Sigma\) 每点附近它恰占一侧。若 \(S\cap H\) 避开 \(\bar G\)，第 1 节的选择就满足条件。令
\[
     Y_4=(Y\times\mathbb R)\cap B_r^4(p,0).
\]
对在四维 \(3r/4\) 球外为零的任意实 Lipschitz 函数 \(\phi\)，若
\[
   \int_{Y_4} |\nabla\phi|^2|v|^2\le \int_{Y_4}|\nabla v|^2
                   \qquad(v\in H^1_0(Y_4)),
\]
则
\[
 \boxed{\quad \inf_{Y_4\cap B^4_{r/2}(p,0)}\phi
                     \le C B\log(2/\mu)\le C'(1+k)\log(2/\mu).\quad}       \tag{1}
\]
取 \(\phi=\sqrt{\lambda_1(Y)}(3r/4-|(x-p,s)|)_+\)，逐个 \(s\) 切片可验假设，因此
\[
                    r\sqrt{\lambda_1(Y)}\le C'(1+k)\log(2/\mu).           \tag{2}
\]
这是一条局部上界。即使 \(Y\) 能从球外延伸到很大区域，仍在截断口施加 Dirichlet 条件计算 \(\lambda_1(Y)\)。

### 2.1　调和提升与吸收

令 \(L(x,s)=e^{ks}U(x)\)，在第一种情形向实体内补零。[第二十四轮第 2 步](../../experiments/danus/signed-runs/round24-log/8678da2c47acad7b.md)给
\[
            \|L\|_{L^2(B_r^4)}\le e^{CB}\|L\|_{L^2(B_{r/512}^4)}.
\]
这里两实分量一起取频率商。近壁图中 Kelvin 变换把流体侧局部凸化，球心可以取在壁上或图内，径向散度公式中壁项具有有利符号。具体地，令 \(J(a)\) 为切球内变换后质量，\(H_0=J'\)，\(E\) 为梯度平方积分。则 \(aE/H_0\) 非减，且 \(H_0'=3H_0/a+2E\)。固定图尺度的质量上下界由[实解析传播](../../experiments/danus/signed-runs/round24-area/68dace06f0320663.md)给出，迫使小尺度频率商至多 \(CB\)。对固定半径比积分并换回坐标即得上述倍增式。远离参考壁直接使用内球。[同轮总预算第 1 步](../../experiments/danus/signed-runs/round24-budget/c60379cf6e6bc180.md)还给 \(B\le C_I(1+k)\)，含俘获几何。

平移缩放到单位四球，令大球质量为一。补零后 \(|L|^2\) 次调和，故内侧 \(3/4\) 球有一致上界。令 \(W\) 是 \(L\) 在 \(Y_4\) 的限制向外补零。对紧支 Lipschitz 乘子 \(f\) 有
\[
                      \int|\nabla(fW)|^2=\int|\nabla f|^2|W|^2 .
\]
因为在 \(Y_4\) 内调和、侧壁零值，可先用 \((|U|-\delta)_+ U/|U|\) 局部截断，再在内部磨光逼近，无需其余边界正则。取四维截断 \(\chi\)，在半径 \(3/4\) 内为一，\(7/8\) 外为零。用 \(f=\chi e^{\phi/2}\) 得
\[
  \int|\nabla(fW)|^2\le C+\tfrac14\int|\nabla(fW)|^2 .
\]
故以 \(m\) 表示 (1) 左端，\(\|W\|_{L^2(B^4_{1/2})}\le Ce^{-m/2}\)。四维截断不可随意换成三维截断，后者还会出现频率平方项。

### 2.2　小量穿过切面

\(|W|\) 与任一内球上取相同边值的调和函数比较，在非零集用最大值原理，其余点为零。因此 \(\Delta|W|\) 为正测度。用 \(1/3\) 球内为一、\(1/2\) 球内紧支的截断测试，得前一球内测度质量至多 \(Ce^{-m/2}\)。它在切面柱面上的限制恰为 \(|\partial_\nu L|\,dS\)。事实上取占用侧法距 \(t\)，有 \(|W|=t|\partial_\nu L|+O(t^2)\)，另一侧为零。沿法线压缩测试函数，二次法导项给所写密度，低阶项消失。这个极限只需对每个固定光滑片成立，最终上界不含比较壁面积或曲率。

保留 \(1/512\) 球内质量较大的那侧的 \(L\)，另一侧补零，记为 \(Z\)。近参考壁时保留流体侧。由切面零迹，\(\Delta Z\) 在 \(1/3\) 球内是总变差至多 \(Ce^{-m/2}\) 的测度。四维 Newton 核局部可积，于是 \(Z=h+v\)，其中 \(h\) 调和，\(\|v\|_1\le Ce^{-m/2}\)。设 \(m\ge0\)，则 \(h\) 在 \(1/4\) 球内一致有界。若 \(m\le C_1B\) 已得结论。否则由倍增式、保留质量、内侧一致上界，\(1/512\) 球中存在 \(x\) 使 \(|h(x)|\ge e^{-C_2 B}\)。而在舍弃侧 \(Z=0\)，故 \(1/128\) 球内四维体积至少 \(c\mu\) 的集合上 \(|h|\le Ce^{-m/2}/\mu\)。

由以 \(x\) 为心的极坐标积分，某条射线在 \([0,1/96]\) 内至少有 \(c'\mu\) 的长度满足此界。以 \(x\) 为心的 \(1/6\) 球 Poisson 公式给该方向复参数半径 \(1/12\) 的一致全纯界。在上述小值集中取 \(n\) 个间隔至少 \(c''\mu/n\) 的点插值，原点各 Lagrange 系数绝对值之和至多 \((C/\mu)^n\)，圆周余项至多 \(C7^{-n}\)。取 \(n=\lceil C_3 B\rceil\) 吸收余项，得
\[
 e^{-C_2B}/2\le(C/\mu)^n C e^{-m/2}/\mu .
\]
这证明 (1)。[局部显式反例](round-forty-three-tube.md)表明，若只保留调和提升和倍增上界，一般不能删掉对数损失。

## 3　从屏障到几何分离

[分离命题 ade17b0397f3ba55](../../experiments/danus/signed-runs/round43-sep/ade17b0397f3ba55.md) · [核验 246b6f7281449d48](../../experiments/danus/signed-runs/round43-sep/verification.json)

设 \(p\in S\setminus\bar G\)，令
\[
        a=\min\{r_0,\operatorname{dist}(p,S\cap\bar G)\},\qquad L_0=1+k .
\]
到空集的距离取无穷大。对 \(0<r\le a/2\)，取第 1 节的 \(Y\)，并用参考壁的管坐标 \(x=y+t\nu(y)\)。有 \(|y-p|\le2r\)。沿法线作 Dirichlet Poincaré 估计，用固定参考壁 Jacobian 的双边界，(2) 给出
\[
                      \sup_{x\in Y}t\ge c_0 r/L_0 .                    \tag{3}
\]
该估计仅要求这一个参考壁片被遮住。其他地方允许比较壁横交、远离或有口袋。

若 \(G\) 含半径 \(R\)、中心 \(p+(R+h)\nu(p)\) 的开球，\(h\ge0\)，则
\[
          h\ge c\min\{a/L_0,\ \min(R,r_0)/L_0^2\}.                     \tag{4}
\]
令 \(b=\min(R,r_0)\)，沿轴缩球保留下极点。可设 \(h\le b/8\)。当 \(r\le\min(a/2,b/8)\) 时，\(x\) 在球外且在下部，故
\((x-p)\cdot\nu(p)\le h+r^2/b\)。参考壁光滑给 \((y-p)\cdot\nu(p)\ge-C_Ir^2\) 以及 \(\nu(y)\cdot\nu(p)\ge1/2\)。合并 (3) 得 \(c_0r/L_0\le 2h+C_1r^2/b\)。取 \(r=\min(a/2,\eta b/L_0)\)，固定充分小的 \(\eta>0\)，即得 (4)。

若 \(p\) 是方向 \(n\) 上的支撑点，则 \(\nu(p)=n\)，\(h=H_O(n)-H_I(n)>0\)，否则从外侧半空间可接近 \(p\)。记
\[
   m_p(s)=\sup_{y\in S,\ |y-p|\le s} n\cdot(p-y).
\]
由 \(x\) 不在 \(G\) 内可知 \(n\cdot(x-p)\le h\)，因而
\[
                  h+m_p(2r)\ge c_0 r/(2L_0) .                          \tag{5}
\]
严格外包时 \(a=r_0\)，由支撑半空间及 (4) 得开头的全方向结论。若 \(m_p(s)\le A s^\beta\)，\(\beta>1\)，取 \(r=\eta' L_0^{-1/(\beta-1)}\)，得 \(h\ge c' L_0^{-\beta/(\beta-1)}\)。平坦支撑片取固定小半径。最近壁距的结论来自最短连线沿两实体的外法向，以及外体在最近点的外切球。凸外体可任取大外切球。

**边界。** 这里固定的是参考体。全方向支撑差下界并不等于任意非凸外体的最小壁距下界。对于两个未知的、相隔充分远的候选，这一估计仍可能通过。
