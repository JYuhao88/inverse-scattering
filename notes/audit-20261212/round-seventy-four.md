# 第七十四轮　严格同测迫使薄屏传递远处的法向数据

[研究审计](README.md) · [上一轮](round-seventy-three.md) · [依赖图](index.html#a8e7f372d84c645e) · [正定二择及独立审查](round-forty-one.md)

**本轮排除了一类允许精确重谱、允许任意大真实激发的薄屏。一般唯一性仍未解决。** 题目保持任意固定 \(k>0\)、任意实单位 \(d\)、三维非空有界连通光滑声软域且外域各自连通。比较同一束 \(e^{ikd\cdot x}\)，零总场迹和 Sommerfeld 出射修正下的全观测方向复散射远场。下文对几何列的结论另有明确的适用条件。

## 1　从第 41 轮的零成本解到路径的严格下界

[定理、几何条件和证明](round-seventy-four-travel.md) · [有限片相位](../../experiments/danus/signed-runs/round74-switch/e1d6f76e51999668.md) · [路径下界](../../experiments/danus/signed-runs/round74-paths/a8e7f372d84c645e.md)

设两体的壁都在光滑参考面 \(\Gamma=\partial D\) 的 \(\delta\) 邻域，公共外域无界分支 \(E\) 不进深度超过 \(\delta\) 的核心。参考体及其外域都连通。记 \(r\) 为外正距离，\(Q_i=\mathbb R^3\setminus(\bar E\cup\bar X_i)\) 为室，\(P_i=\partial E\setminus\bar X_i\) 为开口。用 \((-\Delta+1)w=1\) 在 \(E\) 上的零边解，无穷远趋一，给各开口赋予权重 \(dM=\partial_\nu w\,dS\)，法向指入 \(E\)。

给定任意有限频带 \(0<k\le K\)。对固定 \(D,K\) 除去有限多个方向，在其余方向的任一紧子集上一致成立以下结论。若 \(\delta\) 足够小、两体不同且同测，则至少一侧同时满足

* 所有实相的室内振幅都很大，\(\inf_{|z|=1}\|\Re(zU_i)\|_{L^2(Q_i)}\ge e^{c/\delta}\)。
* 该侧开口中有 \(M\) 质量至少 \(c\) 的点集。在其中任一点，对每个半径至多 \(\delta\) 的室内切球，从球心到 \(r=-2\delta\) 的每条室内路径均满足
\[
                 \int_\gamma\frac{ds}{\operatorname{dist}(x,\partial Q_i)}
                      \ge c/\delta .
\]

若两侧除去趋零的权重都能以 \(o(1/\delta)\) 的路径代价抵达核心，上述条件就排除了严格同测。**球形参考面没有例外方向**。在这一全方向情形，符合[第 41 轮拼接前提](round-forty-one-cross.md)的候选只要有非空有限维空间，就由二择得到严格正定证书存在。没有给出一致正定余量或逐块构造。对一般参考面仅排除指定的非例外方向时，不能推出全方向证书。

关键是两边都使用真实压力。外压除以静态法导后按 \(M\) 在 \(L^1\) 收敛。内侧以正测度 \(T_y\) 将核心边缘的数据送到开口法导，传递固定远处的数据有指数代价。若只传近处，极限外压与室模态必须在相应壁片相位对齐。两侧可选不同模态，甚至从高重谱选不同平面。切换点上的全部切向导数把两组系数的大小比联系起来，排除了用不同相位关系拼满整壁的可能，至多留下有限个实方向。此处不要求参考壁解析。要控制**每一个**正质量小片，另有[准解析壁的加强](round-seventy-four-quasi.md)，包括没有任何解析开片的实例。

## 2　几何不靠近薄屏时仍能使用的检验

| 方向与证明 | 新的排除 | 边界 |
|---|---|---|
| A · [整室谱代价与口袋法导](round-seventy-four-work.md) | 所有低谱位移相加仍由同一个屏蔽能量控制。窗内仅有两根且在共振值上方时，开口法导过于相关会排除室的二重共振 | 精确口袋极点不适用该小窗结论。高重数时不能逐对要求法导近正交 |
| A · [重谱严格余量](round-seventy-four-sharp.md) | 将坐标乘 \(k\) 后，每个室分支的 \(\mathcal T(G)=\int_G(-\Delta_G+1)^{-1}1\) 至少为 \(2\mathcal T(B_\pi)+4\pi^2(\pi/\sinh\pi)^2/90000\)，约 89.7361。单侧屏蔽能量下界在没有公共有界口袋时由此提高 | 有口袋须扣除其 \(\mathcal T\) 值。该余量不声称最优 |
| B · [共同屏蔽测度的弱极限](round-seventy-four-joint.md) | 一般极限至少要有一个未加附加势的实模态。若隐藏区连通光滑且体势有界，则基准算子必须有重根。第二特征值处两侧整个预解算子都收敛到同一极限，不要求两侧增益可比 | 更高谱仍有序号计数条件。谱投影一致不确定复相位 |

## 3　让两个精确核同时受到真实双相激发

[构造全过程](round-seventy-four-excite.md) · [最终几何](../../experiments/danus/signed-runs/round74-excite-transverse/a23dbd63f9a8f858.md)

第 73 轮四孔模型的实际投影因对称性为零。本轮对任意指定实方向，先选合适的照明相对位置，再打破全部刚体对称，保留两边的精确 \(\lambda_2=\lambda_3=k^2<\lambda_4\)。两体互不包含，所有交线横交，锐角可取 \(\pi/m_n,\pi/l_n\)，允许趋零。对含指定方向的一个固定方向帽，在两室各自的精确核上，真实投影的两个实奇异值均可超过任给增长列，条件数有界。减去投影与外包络总场，绝对 \(H^1\) 误差趋零。所有入射和观测方向上的复远幅差可做到 \(C^n\) 范数小于 \(1/n\)。

但每个入射方向的完整远幅差仍严格非零。这击破了以精确室谱、真实双相同时发散、幅度平衡和近似外场匹配为矛盾的路线。上节的路径下界用到法导精确相等。近似例没有证明该等式，也没有证明路径必要条件足够。

## 4　复核和资源口径

* [依赖图](index.html#9eb70cb4326a025e)有 2,525 个接受节点、8,960 条直接边。本轮原生 Danus 签收 16 项。[一次退回](../../experiments/danus/signed-runs/round74-excite-screen/original/verification.json)指出轴上平均入射应当是模长一，已用[明确的轴向相位](../../experiments/danus/signed-runs/round74-excite-screen/f2335d3d4dbbfc9c.md)修复。[双侧预解](../../experiments/danus/signed-runs/round74-joint-both/gateway-error/receipt.json)和[周边几何检验](../../experiments/danus/signed-runs/round74-frame/receipt.json)各出现一次网关错误，前者重审后入图，后者留作书面补充。多代理交叉复算了薄层传递、切换点、重谱代价与共同极限。上述均为 AI 审查。
* [Lean 模块](../../InverseScattering/CollarPressure.lean)在 [DevCloud 全量构建](../../experiments/devcloud/20261213T221331Z-7bfba769/run.log)的 4,183 个任务中通过，保留旧模块导入警告。[三项公理记录](../../experiments/devcloud/20261213T221331Z-7bfba769/lean-target-axioms.log)覆盖独立归一后的行列式扰动、远处质量和弱相代价。椭圆极限、相位定理、几何构造及原问题仍未内核验证。
* [用量快照](round-seventy-four-usage.json)记录 Goal 累计 44,598,799 tokens，较第 73 轮快照增加 706,075。原生验证 CLI 本轮 996,455，第 4 至 74 轮累计 66,036,387。这两种计数可能重叠，均不能直接当作非缓存计费量。
* 本轮检索复核了 [Shoal 的公开审计分支](https://shoal.club/JYuhao88/single-wave-inverse-obstacle-scattering/tree/qzweng-single-wave-scope)和 [Clopen 的题面](https://clopen.solutions/OP-00559/)。[Wang 与 Liu 的 12 月预印本](https://arxiv.org/abs/2612.07683)研究二维等效介质定位和数值重建。此次检索未发现能覆盖原题量词的外部完整解。

## 5　下一轮的判定标准

本轮新增实际几何排除，去掉了有限片检验的解析性要求，也有独立反模型。没有触发连续三轮无收益的重审条件。下一步应检验真正长通道的两相传递。设 \(T_y\) 为第 1 节证明中的正测度。若同一片上的归一测度 \(T_y/T_y(1)\) 在长通道出口只能产生一个实方向的响应，就要比较其横向衰减率与两相奇异值比，防止大增益掩盖第二模态。还需处理多个远处入口并联、符号抵消以及方向例外。最终缺口仍是对任意真实双壁和指定 \(d\) 排除第 41 轮的精确零成本分解，或实现它。
