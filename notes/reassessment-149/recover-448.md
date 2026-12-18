# 第 448 轮　整个夹层只缺一条辐射维数时的盲方向恢复

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [第 39 轮指定二维平面](../audit-20261212/round-thirty-nine-physical.md) · [第 338 轮全频定性唯一](sheets-338.md) · [第 443 轮压力](balance-443.md)

## 1　输入是几何，无需指定方向、实模平面、外测远场或单位振幅

固定任一 \(I\Subset O\)，按 \(kx\) 缩放至 \(k=1\)。记 \(E\) 为夹层实 Dirichlet 临界模的全体外壁法导，取实体外向。用 \(G b=\hat b/(4\pi)\) 记球面限制，\(K=E\cap\ker G,\ B=GE\)，在 \(B\) 用球概率面积实内积 \(\langle z,y\rangle=\mathbb E\bar z y\)，因反足共轭对称该数为实。\(G^+=C+iJ\) 表示出射单层。假设
\[
                        \dim K=1,\qquad \dim B\ge1.
\]
不限制辐射模数。只筛选实际两相辐射秩为一的同测。若 \(\dim B=1\)，这已覆盖所有可能的同测。若 \(\dim B>1\)，非比例支仍须另查。

取 \(K\) 任一固定非零生成元 \(a\)。则 \(h_0=Ca\) 在 \(O\) 内为零壁迹实解，法导为 \(a\)。反足比例匹配必可用一个非零复常数旋转并缩放总场，使外壁真实法导为 \(a+i b\)，其中 \(b\in E\)，\(y=Gb\ne0\)。这是因为所选实相的荷不辐射，而若该实相的法导也恒零，就会由零 Cauchy 数据延至无穷远并违反入射渐近。记 \(f+i s=c e^{id\cdot x},\ c\ne0\)。在 \(O\) 内必有
\[
                   h_0=f+H_y,\qquad Cb=s ,              \tag{1}
\]
这里第一式的修正是 \(Jb=H_y=\mathbb E\,y(\theta)e^{i\theta\cdot x}\)。这由实部、虚部的整单层内值直接得到。用 \(h_0=f+H_y\) 只在 \(O\) 内求导，未预设任意 \(Ca\) 可以整延拓。

## 2　一个向量值二次型

对 \(v\in\mathbb R^3,\ z\in B\) 任取 \(Gb_z=z,\ b_z\in E\)，定义 \(r(v)\in B\) 和实对称算子 \(A(v)\) 为
\[
 \langle z,r(v)\rangle=(4\pi)^{-1}\int_{\partial O} b_z\,\partial_{vv}h_0,
 \qquad
 \langle z,A(v)y\rangle=\mathbb E[\bar z(\theta)(v\cdot\theta)^2 y(\theta)].
\]
第一式不依赖提升，因为 \(a\) 与 \(\partial_{vv}h_0\) 的配对由内域 Green 恒等式为零。各 \(v\ne0\) 时 \(A(v)>0\)，因赤道面积零。对单位 \(v\) 还有 \(A(v)\le I,\ \alpha=\min_v\lambda_{\min}(A(v))>0\)。全壁 \(f=-H_y\)，\(\partial_{vv}f=-(v\cdot d)^2 f\)，故
\[
             \boxed{\quad r(v)+A(v)y=(v\cdot d)^2 y.\quad}             \tag{2}
\]
这只用真实单束实相和全壁零迹。

**唯一性和误差。** 任两组非零解取同时垂直于两方向的单位 \(v\) 即得 \(y_1=y_2\)，继而 \(P=dd^\top\) 一致。更一般地，固定 \(A\) 时两组右模型对应的 \(r\) 差为 \(\varepsilon=\sup_{|v|=1}\|r_1(v)-r_2(v)\|\)，则
\[
 \|y_1-y_2\|\le\varepsilon/\alpha,\qquad
 \max_i\|y_i\|\ \|P_1-P_2\|_{\rm op}
                 \le(1+1/\alpha)\varepsilon .
\]
第二项用 \(\|(v\cdot d)^2 I-A(v)\|\le1\)。允许把两份拟合残差之和代入。没有对未知几何族假设统一的 \(\alpha\)。

**有限恢复。** 任选两个固定正交单位向量，在 \(v=e_1+t e_2\) 上计算有理向量 \(Y(t)=-A(v)^{-1}r(v)\)，包括 \(t=\infty\) 以 \(e_2\) 代入。若恒定，则此值是唯一候选，因为平面中总有垂向。否则选任一非常分量，列其导数分子的实根和无穷点。真垂向必在列中，因为
\(Y(t)=y-(v\cdot d)^2 A(v)^{-1}y\)。若 \(b_0=\dim B\)，分子分母次数至多 \(2b_0\)，导数分子次数至多 \(4b_0-2\)。每个候选 \(y\ne0\) 对六组极化系数计算
\[
        P_{ij}=\langle y,r_{ij}+A_{ij}y\rangle/\|y\|^2 .
\]
要求 \(P\) 是实秩一正交投影并逐组验证向量等式 \(r_{ij}+A_{ij}y=P_{ij}y\)。有限指已知精确矩后的一元代数运算，未声称任意光滑壁的这些积分可自动精确求出。

## 3　消去最后的内核参数并定向

取 \(Gb_0'=y\) 的实提升，记
\[
 L=(4\pi)^{-1}\int b_0' Cb_0',\quad
 D=(4\pi)^{-1}\int\nu b_0'a,\quad
 P_0=(8\pi)^{-1}\int\nu (b_0')^2 .
\]
前两项不依赖提升，因 \(Ca=0\) 于壁且 \(\int\nu a^2=0\)。真 \(b=b_0'+t a\) 必有
\[
              D=-Ld,\qquad P_0+tD=-\|y\|^2 d .                      \tag{3}
\]
确实 \(\nabla f=-ds,\ \nabla s=df\)，\(\int b\nabla Jb=0\)，
\(\int b f=-\int b H_y=-4\pi\|y\|^2\)。第一式对 \(h_0\) 求导，第二式用 [443 §1](balance-443.md) 的内侧半跳。若 \(L\ne0\)，用第一式定向，若 \(L=0\) 则 \(D=0\)，第二式仍定向。

若不愿在 \(L\) 接近零时相除，定义 \(f=h_0-H_y\)，在任一内球取
\(\ell=-\int h_0\nabla f/\int h_0^2,\ t_0=\int h_0 Cb_0'/\int h_0^2\)。由 \(s=-d\cdot\nabla f\) 可得 \(t=\ell\cdot d-t_0\)。堆叠
\[
                Ld=-D,\quad (\|y\|^2I+D\ell^\top)d=-P_0+t_0D .
\]
在任何真实解处必满列秩，所以可作局部稳定的最小二乘定向。最后由 (1) 在内球核验顺向平面波及其振幅，仍不可把有限必要矩当充分条件。

与 [39](../audit-20261212/round-thirty-nine-physical.md) 不同，这里未预选真实模态二平面。与 [338](sheets-338.md) 不同，新增的是几何输入的一元有限恢复和误差界，未改善每件全频至多一次的定性结论。独立 AI 核对了符号、严格正性、一元恢复与稳定定向。

[Lean 4 模块](../../InverseScattering/RadiationLine.lean) 给定共同垂向、严格正性以及压力恒等式后，核验同向量、轴上二选一及有向分量相等三项有限消元。[定向](../../experiments/devcloud/20261217T023152Z-21302a29/run.log) 1688 项、[全量](../../experiments/devcloud/20261217T023243Z-45ab8e0c/run.log) 4266 项通过，[公理](../../experiments/devcloud/20261217T023243Z-45ab8e0c/lean-axioms.log) 仅标准三项。没有形式化 Helmholtz 问题、边界跳跃及一元恢复算法。
