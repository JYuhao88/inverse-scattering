# 第 632 轮　几何平均曲率、独立审查与英文稿

[三维光滑凸对英文稿](../../output/pdf/convex-single-wave.pdf) · [TeX](../../papers/convex/convex-single-wave.tex) · [630](convex-630.md) · [631](pair-631.md) · [Lean 凭据](../../experiments/devcloud/README.md)

## 1　保留偶数阶矩的改进

在 630 式 (11) 取主方向 \(1,i\)。每个符号分别令 \(u_j=\int\Phi_y\zeta_y^{2j}d\mu\) 或将 \(\zeta_y\) 共轭。记 \(a=\sqrt{\kappa_1},b=\sqrt{\kappa_2}\)，则
\[
 a^2|u_j+u_{j+1}|^2+b^2|u_j-u_{j+1}|^2
 =2ab(|u_j|^2-|u_{j+1}|^2)+|(a-b)u_j+(a+b)u_{j+1}|^2 .
\]
只保留偶数阶，把权从 \(2j+1\) 降至一，先对左边整体降权，再用右端，避免给有符号差单独降权。\(u_0=V\)，其余几何衰减。故两个符号求和并按 (11) 除因子，得
\[
 -\Re\int_\Sigma\bar V\partial_n V\ge\int_\Sigma
                    \sqrt{\kappa_1\kappa_2}|V|^2 .
\]
这也给真实凸障碍物的散射波在**自己壁上**的估计。取光滑外平行壁，场在其双侧有定义，令距离降至零，左侧和权都连续趋于壁值。在真实壁上 \(|V|=1\)。原题唯一性证明只用严格内支撑的版本。

## 2　独立审查及修订

两份未参与推导的内部 AI 审查分别反查双源核与凸环、横交及相切，尚未发现推翻结论的例子。修改了三处技术说明。

* [相切](pair-631.md) 的有限频率对应 [Kenig–Zhao](https://arxiv.org/pdf/2107.06324) 的修正频率，用平移球的球面部分判定分母。极小间隙先除长度再取极限。
* [棱切锥](join-631.md) 的反向包含只用指向内部、避开两原切面的稠密方向，容许原壁有平片。
* 内截断在所用光滑测量面双侧邻域恒为一。先固定层，再取逼近。无需一致的源净空或预设交体内测度。

[Lean 模块](../../InverseScattering/ConvexRadiation.lean) 独立验证四式。曲率项把主方向转为一，写 \(\zeta=x+iy,\eta=z+it\)，直接用 630 §5 的实散度结果，对比式 (9) 的复核，两端同乘 \(|1-\zeta\bar\eta|^4\)。\(\texttt{evenMoment}\) 应于实部和虚部后相加。DevCloud 定向构建成功。单开新快照作公理查询时未带上已编译模块，已在构建成功的原快照重跑，四条只依赖标准公理。没有做全库或全证明形式化。

## 3　文献与提交边界

定向复查 [Stefanov–Uhlmann 定理 1](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=2) 的体积条件、[Liu](https://arxiv.org/abs/2408.10132) 的概率量词、[调和环定理 1.1](https://arxiv.org/pdf/1710.00280#page=1) 及 [Kenig–Zhao 定理 1.1](https://arxiv.org/pdf/2107.06324#page=1)。对一般光滑凸面、实频外 DtN 的曲率权重及互补层的初步检索未给出能直接替代本稿的文献。需继续核对散射理论、声辐射阻抗与凸环文献，未判断首创。独立英文稿共八页，经本地 Tectonic 编译和逐页渲染检查，PDF 的 SHA-256 为 `af2df6642469e32f4e11cf2b2011b0b9c58be2fd35db684a124e25d89667244d`。稿中披露 AI 研究和写作贡献。无外部同行评审，未打包投稿或外发。共轴稿原件不变。下一步反向测试非凸体，检查真实单波是否连调和平均的符号也可逆转。
