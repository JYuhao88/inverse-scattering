# 第 1300 轮补充　何时自动通过面积比较

[三阶矩阵通量](flux-1300.md) · [779 的径向条件](lipschitz-779.md)

沿用通量稿 (1)、(2)，保留严格内端和 \(Y\cdot\nu_I>-t\)。记 \(h=|Y|,\ n=Y/h,\ a=n^\top S n\)，各壁上 \(\gamma=n\cdot\nu,\ \sigma=\sqrt{1-\gamma^2}\)。由 (2) 得两端 \(\gamma>0\)。在外壁始终选
\[
                p_O=Y\cdot\nu_O-\sqrt{t^2-h^2\sigma^2}>0 .
\]

## 一　一个无需算面积的条件

设存在 \(\alpha\ge0\) 使
\[
 \operatorname{tr}S\ge(2+\alpha)a \quad\text{于 } t<0\text{ 的壳内},
 \qquad (1+\sigma)^\alpha(1-\sigma^2)\ge1\quad\text{在内壁}.        \tag{1}
\]
则任意全频单位模双壁不可能。特别地，若 \(S=\lambda(x)1_3\)，则可取 \(\alpha=1\)，内壁只需 \(\sigma\le(\sqrt5-1)/2\)。若可取 \(\alpha=2\)，内壁角度条件自动成立，由 (2) 已有 \(\sigma<1/\sqrt2\)，在该区间 \((1+s)^3(1-s)\ge1\)。

证明。比较向量场取
\[
              H=(1+s)^\alpha Y/h^2,\qquad s=(-t/h)_+ .
\]
在 \(t<0\) 有
\[
 Y\cdot\nabla s=-n\cdot g-sa\ge-(1+s)a,\qquad
 h^2\operatorname{div}(Y/h^2)=\operatorname{tr}S-2a .
\]
故 (1) 保证 \(\operatorname{div} H\ge0\)。在 \(t\ge0\) 几乎处处由通量稿 (1) 直接成立，H 是局部 Lipschitz。外端 \(1/p_O\ge H\cdot\nu_O\)。内端 \(s>\sigma\)，取 \(p_I=Y\cdot\nu_I+\epsilon\)，\(\epsilon>0\) 统一充分小，仍满足严格内端约束。由 (1)
\[
           H\cdot\nu_I=(1+s)^\alpha\gamma/h
                        \ge 1/(h\gamma)>1/p_I.
\]
散度定理给严格面积差，与通量稿 (3) 矛盾。无需 (1) 的矩阵在任何一点正定。

## 二　只要求矩阵正定及两个端点条件则不足以自动比较

下面给一个面积反查，连两端 p 都可以最优化。取 \(Y=x,\ r=|x|,\ t=0.999(r-1.690)\)，外球半径 \(b=1.695\)。在所用闭带 \(\mathcal B=1_3+0.999i[x/r]_\times\) 严格正定。内壁用余纬 \(\theta\) 的光滑径向图
\[
  1\le f\le1.00001,\quad |f'|\le0.95,\qquad
   |f'|=0.95\text{ 的方向占单位球面积至少 }98\%.
\]
例如在 \([0,\pi]\) 内去掉极短极帽，中间用整周期三角波，周期小于 \(10^{-5}\)，端点为谷底，外延常数一。用非负单位质量、支撑远小于周期的光滑核卷积，极区仍恒定，斜率恰保持的方向满足占比要求。

有 \(\gamma=f/\sqrt{f^2+f'^2},\ \sigma=|f'|/\sqrt{f^2+f'^2}\)。全内壁 \(\sigma<0.689,\ 0.6892<-t/f<0.6894,\ \gamma>0.724\)。故两端条件均可满足。即便允许内端取极限最大值 \(p_I=f(\gamma+\sqrt{(t/f)^2-\sigma^2})\)，内端积分按单位球面积的密度在满斜率处仍满足
\[
 \frac{f}{\gamma(\gamma+\sqrt{(t/f)^2-\sigma^2})}
      >\frac{1}{0.726(0.726+0.036)}>1.80 .
\]
这里满斜率处 \(\sigma>0.6886\)。外端最大可能密度为 \(b^2/(b-t(b))<1.71\)。因 \(0.98\cdot1.80>1.71\)，面积比较方向严格相反。该例只反驳对给定 Y、t 自动比较的推断。外壁为球，绝非原题反例。
