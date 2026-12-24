# 第 1532 轮　允许覆盖势的拉普拉斯有符号

[630 出射恒等式](convex-630.md) · [1528 的实际调和权](trace-1528.md) · [超过覆盖阈值的真件](beyond-1532.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　对实际壁的充分条件

固定光滑 \(I\Subset O\)，\(W=O\setminus\bar I\)。取在闭环上光滑的 q，外零内一，法向偏导在两壁向外（各自从材料到流体）均负。补一至内芯、补零至外域。记
\[
 d\beta_i=-\partial_{\nu_i}q\,dS,\qquad B_i=\int_{\partial i}d\beta_i
        \quad(i=I,O),\qquad \Delta q\ \text{只取 W 中的普通函数}.
\]
设 q 是正曲率光滑开凸体指示函数的概率平均，\(\bar I\subset C\subset O\) 几乎处处。令 \(\Lambda\) 为下列正测度
\[
      \int g\,d\Lambda=\mathbb E\int_{\partial C}
                         \frac{4\kappa_1\kappa_2}{\kappa_1+\kappa_2}\,g\,dS.
\]
假定可测且总质量有限。由 [630](convex-630.md)，任一 I 外光滑至壁的出射 Helmholtz 场 V，记 \(g=|V|^2\)，均有
\[
 \boxed{\displaystyle
   \int_{\partial I} g\,d\beta_I-\int_{\partial O}g\,d\beta_O
                    \ \ge\ \int_{\bar W}g\,d\Lambda
                                          +\int_W g\Delta q\,dX .} \tag{1}
\]
确实补 g 为 \(C^2\) 后，
\[
 \int g\,d\Lambda\le -\mathbb E\int_{\partial C}\partial_n g
       =-\int_O q\Delta g
       =\int_W \nabla q\cdot\nabla g
       =\int_{\partial I} g\,d\beta_I-\int_{\partial O} g\,d\beta_O
            -\int_W g\Delta q .
\]
第一式只用每个凸体严格包住 I，可在两者间任意截断产生紧内源。所有其余项直接按体积分换序，\(q=0\) 在外壁，\(q=1\) 在内芯，最后一步环的内法向指向内件。特别
\[
                        B_I-B_O=\int_W\Delta q\,dX.                 \tag{2}
\]
只要
\[
       \Lambda+(\Delta q)dX\ge0,\qquad \int_W\Delta q\,dX<0 ,       \tag{3}
\]
即给出归一化两壁权下的严格出射收缩，平方范数比至多 \(B_I/B_O<1\)，所有实波数同时成立。真实散射场不可能在两壁等模一。第一项允许 \(\Delta q\) 自身有负部。第二项不能省略，特别是控制 \(|\Delta q|\) 还不足以比较两端质量。若只在第二式取等号，则还需要第一式给出严格的正积分，例如密度在流体开片有正下界且 V 非平凡。

## 二　计算 \(\Lambda\) 的一种方式

在关于原点的径向图中令 \(r(\theta,t)=1/P(\theta,t)\)，\(r_t<0\)，\(q(r(\theta,t)\theta)=t\)。取随机样本 \(T(\theta)\in[0,1)\)，对每个固定 \(\theta\) 服从均匀分布。以 \(r(\theta,T(\theta))\) 取体，径向比较即得 q。若每个样本在各自曲面上均有 \(4\kappa_1\kappa_2/(\kappa_1+\kappa_2)\ge b_0>0\)，则
\[
                d\Lambda\ge b_0\,|r_t(\theta,q(X))|^{-1}\,dX.       \tag{4}
\]
因为样本图的面积元至少为其半径平方乘球面积元。对固定 \(\theta\) 先取样本平均，再沿 t 换元，半径平方在体积元中完全抵消。不应直接把随机图的法线当成 q 的梯度方向。
