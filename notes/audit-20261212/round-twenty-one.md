# 第二十一轮　单方半径界、双模严格下界和双触刚性

[研究总目录](README.md) · [第二十轮](round-twenty.md) · [证明依赖图](index.html) · [用量与回执清单](round-twenty-one-usage.json)

**一般唯一性仍未解决。** 保持任意固定 \(k>0\)、实单位方向 \(d\)、单束 \(e^{ikd\cdot x}\)，两非空有界连通光滑三维障碍物，各自外域连通，零总场 Dirichlet 迹、Sommerfeld 出射和全观测方向的复散射远场相同。没有找到满足这些条件的不同障碍物对。

## 一　哪一部分得到实质排除

**单方包围球定理（计算机辅助）。** 若其中任一障碍物包含在某个半径 \(R\) 的闭球中且
\[
                            kR\le \tfrac52,
\]
则两体相同。比较体的位置和大小任意，允许横交、夹层共振及任意谱重数。相对[第十二轮](round-twelve-double.md)的同口径半径 2，扩大了 25%。[第十三轮的另一尺度](round-thirteen-envelope.md)另需球面片条件，本结论不需要。这里没有声称文献最优性。

[完整证明和可复算证书](round-twenty-one-double.md)的关键是在同一份实际出射系数上合用三条约束。归一化 \(k=1\)，移到小体包围球心。若比较体最远点在 \(r\ge4.49\)，其零迹和支撑球迫使小体总场的 \(H=r e^{-ir}U\) 在那里满足
\[
 H=\nabla_{S^2} H=0,\qquad H_{rr}+(2i+\eta)H_r=0,\qquad
 \eta=\kappa_1+\kappa_2-2/r\ge0 .
\]
先扣除抵消值和切向导数所需的最小加权范数平方。再把曲率行投到公共正交补，只需排除一个关于 \(\eta\) 的半轴二次不等式。外区和球谐尾项有显式界。对剩余闭矩形 \([4.49,12]\times[-1,1]\)，两种区间程序分别覆盖 6,007 和 3,238 个闭盒。最后两体均限于半径 4.49 的球内。若不同，差域中两实相延零给出二维试验空间，违反该球的第二 Dirichlet 特征值严格大于一。这一步不要求差域边界光滑，也没有假设比较体呈星形。

**回到指定的四维问题。** 严格嵌套 \(\bar I\subset O\)，夹层连通，采用全部实模态和[原校准](round-three-gap.md)，取 \(m=2,r=1\)。仅内体满足上面的尺度条件便有
\[
             G_*=\max_{\|B\|=1}\mathfrak g(B),\qquad
             \boxed{G_*/|\tau|>2\cdot10^{-20}} .
\]
这给出 \(\mathfrak g\not\equiv0\) 和 \(\mathcal J\not\equiv0\)。秩一的型仍有三维核。这里没有要求校准矩阵条件数有界。

[定量证明](round-twenty-one-gap.md)将实方向检验扩张到双线性单位方向 \(z=X+iY,\ |Y|\le10^{-5}\)。增大中心误差及三行的容许量，另在半径 12 的整球面和一条不衰减射线上控制公共外域，避免对指数衰减方向误用远区下界。由[真实双壁的稳定线拼接](round-three-transfer.md)，稳定方向必须满足 \(t=|Y|>10^{-5}\)，再用[第七轮下界](round-seven-gap.md) \(G_*/|\tau|\ge2t^4\)。复方向只检验由同一对夹层模态导出的辅助场，不增加测量。本轮绕开了通量正性与方差论证，任意尺度下直接从两壁完整 Cauchy 数据推出非零仍是缺口。

## 二　任意尺度时，接触几何能强迫什么

* 在[第十四轮的非脐普通三维双触片](round-fourteen-contact.md)上，[角向方程](round-twenty-one-angular.md)迫使[同一个实特殊四次式](round-twenty-one-pencil.md)
  \[
  \mathcal D(Z)=a(Z\cdot Z)^2+(\ell\cdot Z)(Z\cdot Z)+D_2(Z),\qquad
  \deg D_2\le2,\qquad \mathcal D\not\equiv0 .
  \]
  两个低端实壁和高端两场在开稠密子片上均可解析延拓。保留从真实外壁共同零片出发的解析分支，严格嵌套匹配必须满足如下二择一。整个外壁包含在这样的实曲面中，或能取得普通三维单触片，低端 \(q\ne0\) 且高端比值 \(R\ne\bar q/q\) 在开稠密子片成立。两项可重叠。横交仅对满足起始条件的暴露片传播，不能越过隐藏壁。第二十轮报告已订正三维片的低端投影范围。
* [逆二次型和实几何对照](round-twenty-one-lorentz.md)得到相容关系，并构造严格包围、可从实外壁沿安全路径到达的非脐双触。它推翻了单靠这组几何条件排除双触的设想。该模型缺少指定入射下共同为零的真实 Helmholtz 场，不能作为反例。
* [单参数解析延拓](round-twenty-one-strip.md)容许有限个接触和退化，只要求每处有一个与指定切向不正交的解析参数。[局部旋转壁](round-twenty-one-rotate.md)另排除给定路径和正则条件下的一种母线接触，仍要求法导非零、母线无解析开弧。任意光滑壁都具备解析参数的假设没有依据。

## 三　验证范围、错误和收益

| 证据 | 已检查 | 仍需区分 |
|---|---|---|
| [实方向运行](../../experiments/devcloud/20261212T153933Z-0723c6c5/run.log)和[逐盒表](../../experiments/devcloud/20261212T153933Z-0723c6c5/radius.csv) | Arb 和定点整数分别验证，整数表重建分盒逐项重放。独立代理复核有理界、覆盖、余量符号和差域步骤 | 两份程序共用数学推导。重放沿用整数实现 |
| [辅助复方向运行](../../experiments/devcloud/20261212T155003Z-cec89052/run.log)和[逐盒表](../../experiments/devcloud/20261212T155003Z-cec89052/gap.csv) | 3,292 个闭盒，独立代理复核相位、射线、误差及校准传递 | 复方向只执行了整数区间实现 |
| [WallJetBudget](../../InverseScattering/WallJetBudget.lean) 与 [ContactPencil](../../InverseScattering/ContactPencil.lean) | [三项](../../experiments/devcloud/20261212T153729Z-e3b89171/lean-target-axioms.log)和[四项](../../experiments/devcloud/20261212T153913Z-dd714339/lean-target-axioms.log)仅依赖 propext、Classical.choice、Quot.sound。[全库构建](../../experiments/devcloud/20261212T153942Z-132d9b0f/run.log)通过 4,099 项，保留既有导入警告 | Lean 覆盖投影范数、半轴正性和四次式代数。未覆盖整条 PDE、延拓和区间执行 |
| [Danus 图](index.html) | 本轮 9 项入图、3 项退回、1 次网关错误。累计 1,816 个事实、7,264 条依赖边 | 半径与复方向的审稿只验证给定有限检验通过后的推导，具体执行另查上两行。几何对照的补充标签算例未单独送审 |

[半径初稿](../../experiments/danus/signed-runs/round21-radius/original/verification.json)因文本审稿不能依据计数确认有限算术被退回，现已拆开条件推导和执行证书。[四次式初稿](../../experiments/danus/signed-runs/round21-cyclide/original/verification.json)漏掉的二次项已恢复。[旋转壁初稿](../../experiments/danus/signed-runs/round21-rotate/original/verification.json)误送未完稿，完整稿重新送审。[角向网关故障](../../experiments/danus/signed-runs/round21-angular/gateway-error/receipt.json)后原提案重试成功。均保留原记录。

[阶段用量](round-twenty-one-usage.json)为目标累计 11,931,340 token，较上次快照增加 487,218。13 个原生审稿进程 CLI 共记录 820,607，第四至二十一轮累计 16,050,123。二者可能重叠，不相加，不代表非缓存计费量。实际收益是排除了更大范围内的任意比较体，取得同尺度校准正下界，并压缩了任意尺度下的双触几何。故本轮有实质排除，未触发连续两轮仅等价改写的换线条件。

## 四　下一步可证伪的命题

1. 在由真实外壁出发的普通单触三维片上，能否由 \(q\ne0,\ R\ne\bar q/q\) 及同一物理场的两个零迹，强迫高端两场同时可去，且无需内壁的解析参数？局部可去后还须控制继续延拓的奇性，才可能给出全局排除。
2. 对实特殊四次式载体，真实单平面波的零迹与出射性是否排除其复化分支必需的另一张共同零壁？几何对照说明不能只用包围和接触圆。优先检查从实支沿复曲面向远处延拓的实际路径和根值。
3. 对没有非脐暴露种子的横交和高重数情形，继续从[第十九轮任意匹配对的二维片](round-nineteen-exit.md)研究，不能将三维开稠密结论限制到该片。一般 \(kR\) 下的双模全称非零和更一般的单波唯一性均未证明。
