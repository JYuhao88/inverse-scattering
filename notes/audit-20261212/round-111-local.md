# 第 111 轮　用局部负集控制全室梯度与薄格求和

[主稿 §2–5](round-111.md) · [第 110 轮临界权 §3](round-110-model.md) · [出射二择 §6](round-110-uniform.md) · [第 71 轮薄层](round-seventy-one-amplify.md)

## 1　结论

保留主稿的室内记号和缩放 \(k=1\)，\(\|u\|_2=1,\ F=\|u\|_1,\ V=|\Omega|,\ a+ib=e^{-i\beta-id\cdot x}u=R e^{i\phi}\)。置
\[
 E=\{a<0\},\qquad E_*=\{a<-\tau,\ a\le-t|b|\},\qquad
 \epsilon=\sup_X|B_1(X)\cap E_*|.
\]
先允许 \(t=\tau=0\)。对 \(0<e\ll1\)，只要
\[
   \epsilon\le e^3,\qquad 0\le t\le C_0 e^{3/2},\qquad
                 0\le\tau\sqrt V\le C_0 e^3 ,
                                                                  \tag{1}
\]
就有
\[
 B=\int_E|\nabla b|^2\le C\sqrt e,\qquad
 \int_{E_*}|b_d|\le C\sqrt{\epsilon V}\,e^{1/4}\log(2/e).
                                                                  \tag{2}
\]
常数只依赖固定的 \(C_0\)。第二个估计在 \(e=\epsilon^{1/3}\) 时给 \(\epsilon^{7/12}\log(2/\epsilon)\sqrt V\) 量级。相比主稿的 \(\sqrt\epsilon F\)，这里额外用到了 \(\sqrt V\)，当 \(F\ll\sqrt V\) 时保留两个上界较好。

主稿的物理结论中，保持同一幅度阈值 \(c\eta D^{-85/6}\)、同一半宽 \(cD^{-4}\) 的相位余量，可把一球内的体积下界提高到
\[
        \boxed{\quad c D^{-48/7}\big(\log(2D)\big)^{-12/7}.\quad} \tag{3}
\]
这里 \(D=L+\log(1/\eta)\)，参考壁绝对源份额 \(\eta>0\)，体积仍乘原波数的三次方。特别地可取 \(c'D^{-7}\)。这一步使用第 110 轮临界权。主稿的 \(D^{-8}\) 结论不依赖此权。

## 2　用局部体积替代全室负集体积

记
\[
 A=\int_E|\nabla a|^2,\quad W=\int_E R^2,\quad M=B+e^2,\quad
 p=\Im(\nabla u/u),\quad T=\int R^2|p|^2 .
\]
加权量在零点上取零。先用 \(j=(a_- -t|b|-\tau)_+\in H^1_0(\Omega)\)。每个单位格 \(J\) 含于一个单位球。在 \(J\) 上 Hölder 及有界立方体的 Sobolev 不等式给
\[
 \int_J j^2\le e^2\|j\|_{L^6(J)}^2\le C e^2\int_J(|\nabla j|^2+j^2).
\]
求和吸收，\(\|j\|_2\le Ce\|\nabla j\|_2\)。以 \(j\) 测 \(\Delta a=2b_d\)，由在正集上的梯度关系得
\[
 \|\nabla j\|_2^2
       \le 2\|j\|_2\sqrt B+t\sqrt B\,\|\nabla j\|_2,
 \qquad \|j\|_2\le C e^2\sqrt B .
\]
以 \(a_-\) 测同一方程，并用 \(a_-\le j+t|b|+\tau\) 于 \(E\)，得
\[
                   A\le C(e^2 M+t\sqrt{WB}).                    \tag{4}
\]
此处保留 \(W\)，仅用 \(\|b\|_2\le1\) 会在后续吸收时损失幂次。

将负半圈分为离两个端点角距不足 \(e\) 的两条边弧和其余中段。中段上 \(a_-\ge R\sin e\)，且 \(t\le\sin(e)/2\) 对小 \(e\) 成立，故 \(a_-\le 2(j+\tau)\)。由此
\[
                W_{\rm mid}=\int_{\rm 中段}R^2\le C e^2 M.
\]
对负半圈内离一端角距为 \(e\) 至 \(2e\) 的长 \(e\) 弧 \(J_0\)，由
\(R(p-d)=\cos\phi\,\nabla b-\sin\phi\,\nabla a\)，有
\[
 \int_{J_0}R^2|p-d|^2\le C(e^2 B+A).
\]
用[相对角守恒式](round-109.md)和 \(J_0\) 在中段，
\[
  \frac{eT}{2\pi}=\int_{J_0}R^2 p\cdot(p-d)
       \le C(e^2 M+A),\qquad T\le C(eM+t\sqrt{WB}/e).            \tag{5}
\]

再取周期 Lipschitz 函数 \(g\)，在正半圈为零，在两条负侧边弧上 \(g'=1\)，负侧中段上 \(g'=-2e/(\pi-2e)\)。于是 \(|g|\le e\)。由同一守恒式和沿 \(d\) 的分部，
\[
      \int g'(\phi)R^2(1-|p|^2)=2\int g(\phi)R\,\partial_dR .
\]
可用 \(R^2g=R[Rg]\in W^{1,1}_0\) 分部。四个分界角无质量，因为固定相位投影在每个非零分支内实解析且不恒零，恒零与两实梯度恒等式矛盾。因 \(g\) 仅在 \(E\) 中非零，且 \(\int_E|\partial_dR|^2\le A+B\)，
\[
 W\le C\big(W_{\rm mid}+T+e\sqrt{W(A+B)}\big)
   \le C\big(eM+(t/e)\sqrt{WB}\big).
\]
第二步用 Young 吸收左端的固定小份额，再代入 (4)–(5)。重用 Young，\(t^2/e^2\le C_0^2 e\) 给
\[
                         W+T\le C e M .                         \tag{6}
\]

[第 110 轮三叶稿 §3](round-110-model.md) 的 (4) 及其下一行给
\( B\le C(\delta+(T+W)/\delta^2)\)。该处配方只用了角权、零迹方程和归一化，尚未用 \(E\) 的全体积，故可直接引用。代 (6) 后取 \(\delta=K\sqrt e\)，先定 \(K\) 足够大再取小 \(e\)，吸收得到 \(B\le C\sqrt e\)。这是 (2) 的第一式。

## 3　薄格求和

若直接对所有碰到室的单位格计数，其数目不受 \(V\) 控制。以下说明为什么体积很小的格子只需付出对数因子。记
\[
 v_J=|\Omega\cap 3J|,\qquad f_J=\int_{5J}|u|,\qquad
 B_J=\int_{E\cap J}|\nabla b|^2.
\]
当 \(v_J\) 充分小时，
\[
           \sqrt{B_J}\le C\exp(-c/\sqrt{v_J}) f_J .             \tag{7}
\]
零体积时左边为零。证明与第 71 轮薄层估计类似。在 \(J\) 与 \(3J\) 间作 \(n\) 个同心立方层，厚度 \(w=1/n\)，取 \(n=\lfloor c_1/\sqrt{v_J}\rfloor\)，绝对数 \(c_1>0\) 足够小。每层可用边长 \(w\) 的小立方体分割。至多 \(2v_J/w^3\le n/2\) 层与 \(\Omega\) 的交集体积大于 \(w^3/2\)。

设 \(C_j\) 是第 \(j\) 个立方体，\(C_0=J,\ C_n=3J\)。取截断 \(\chi\) 在 \(C_j\) 上一，在 \(C_{j+1}\) 外零，梯度至多 \(C/w\)。由实部测试
\[
 \int|\nabla(\chi u)|^2=\int \chi^2 |u|^2+\int|\nabla\chi|^2|u|^2 .
\]
第一项由全空间 Sobolev 及 \(Cv_J^{2/3}\) 因子吸收。若该层与室交体积不超过 \(w^3/2\)，每个小立方体都有至少一半体积上 \(u=0\)，故 Poincaré 控制该层 \(\int|u|^2\le C w^2\int|\nabla u|^2\)。于是记 \(D_j=\int_{C_j}(|\nabla u|^2+|u|^2)\)，好层有 \(D_j\le C(D_{j+1}-D_j)\)，其余层用单调性。迭代并用 \(D_n\le C f_J^2\) 即得 (7)。最后的局部估计只需在 \(4J\) 内用主稿 §2 的球均值和一次截断测试，所需质量仍在 \(5J\) 内。

按 \(v_J\ge c_2/\log^2(2/e)\) 与否分两类。第一类不超过 \(CV\log^2(2/e)\) 个，用 \(\sum B_J=B\) 和 Cauchy。第二类取 \(c_2>0\) 足够小，使 (7) 右边至多 \(Ce f_J\)，再用 \(\sum f_J\le CF,\ F\le\sqrt V\)。因 \(E_*\subset E\)，
\[
 \int_{E_*}|b_d|\le \sqrt\epsilon\sum_J\sqrt{B_J}
     \le C\sqrt{\epsilon V}\big(\log(2/e)\sqrt B+e\big).
\]
代入第一式得到 (2)。

## 4　恢复主稿的幅度与角度

取主稿 §3 的 \(t=\alpha F^{-2}\)，\(\tau=\alpha^2/(VF^5)\)，保留已选取的小绝对数 \(\alpha\)。主稿 §3–4 的投影证明给**同一** \(E_*\) 上 \(\epsilon\ge c F^{-4}\)。故 \(e=\epsilon^{1/3}\) 满足 (1)，因为
\[
 t\le C\sqrt{\epsilon},\qquad \tau\sqrt V\le C F^{-6}
                       \le C\epsilon^{3/2}.
\]
只需讨论小 \(\epsilon\)。主稿 (6) 及下一节的下界，在使用格子估计前实际给
\[
             1\le C F\int_{E_*}|b_d| .
\]
确实 \(\sqrt{hFV}+tF\) 乘上 \(F\) 后为 \(O(\sqrt\alpha)\)，已可吸收。由 (2)
\[
        1\le C F\sqrt V\,\epsilon^{7/12}\log(2/\epsilon).        \tag{8}
\]

对原题物理室用 [第 110 轮二择](round-110-uniform.md)。若 \(\log(2+Q)\le A_0 D\)，则 \(V\le CD^4,\ F\le CD^2\)，(8) 给
\(\epsilon\ge cD^{-48/7}(\log(2D))^{-12/7}\)。可直接将这一右端代回递增的小量 \(x^{7/12}\log(2/x)\)，取绝对常数 \(c\) 足够小。若 \(\log(2+Q)> A_0D\)，原二择第二支已给 \(F\le CD^{3/2}\)，故主稿原下界给 \(\epsilon\ge cD^{-6}\)，更强。再用主稿的物理振幅换算及同一球内转角估计即得 (3)。

以上只提高一球内的体积下界，未增大阈值余量。对纯室内的 \(\tau=t=0\) 情形，所得局部导数上界含有 \(\sqrt V\)，还没有证明可以用同一幂次乘上 \(F\) 代替它。未证明对所有原题体都矛盾。纸笔推导，未作 Lean 核验。
