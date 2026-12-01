Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088039;
	b=G+uQKvJkmjLOin0JYCHtyXhOjAi8HQqbeGe/QlHkR45NNr/DqhU/FByfb1Zv6B3cjITt
	 ckQBGkwq9z0Qb3CxUNTQiPxbNne2VAk60D1Zfqh209W94rvQ5sPHieenjOMt3l3PVM8QG
	 CNfqQ2KuzYkI6aZC3YHLRbxYLZKoh4Ks8QClrnxf6u0MX4R1tA/FZ4d12K5ak+9rFB32J
	 egVcDnvRU5ayABp2BJIMMwvhy4GJg0BTfR8A68qWPE7pnAqJoKgNwLFcwr7eXxH0CHFQa
	 z/1gS9YkSVMKBUsaJ6q+7z50J23hUbmu49JGkxpU3lHBqZYFv4JHlm6aD53kWcWTwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088039;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xZ8jeti3KOhdn4Z5ELJVBO0YmFAxSXVCbCyeFOv08ec=;
	b=uckordq9nRHU5JMVJSQyKq6M08LUXnHp4riG0SeGnanj2FzcJal2lDD5p5p+KYQYtIC0
	 RKp7tgwxO1k0t42Cyj1jAGkbPnEtlj73xP4GChidr1ojizDz96z8eGKti2pSf7108fhZf
	 AtAHUgshLPNYGmNVIH7GKKBLbICHER4RoJkY71VMlowbzw7L+f+D1en2SljNPiQ45PAIZ
	 5qKxQPClMATshJI7y5H8M+cEhS+WfP+tbwyBX/UurI/gzojAI25jsdje0/87oV9OKWR0p
	 g1CQPFtmX/AaiqkNsXxIuFft9+vTjP3J26w5kmzN41WzpV4YM2559Zh88rYuHUum4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbCqnMbl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56062606A31A;
	Tue,  1 Dec 2026 01:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbCqnMbl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE551F000C1;
	Tue,  1 Dec 2026 01:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088039;
	bh=xZ8jeti3KOhdn4Z5ELJVBO0YmFAxSXVCbCyeFOv08ec=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DbCqnMblJheiJQTxPxEM1iUMZvz1WRE7Jp+23fCGeEw6QtjHbiFdad+/e5Fa2gNLh
	 ef3KOs1lffecyWw9zOP5PzFpLP302esAzMS0WDg2gNrvQv5okGgq3J+LPAwlOnGjff
	 xyvzHLb1TcMn9i1U7/wKWpq8ldUyMN30DLD9ecfawff8lhwyEGzIe3KmWdlX+bBBEc
	 A8UxezPADdezGGeELUhmO5R23HgrSzZ1LiCoRkCjwF1A3RNIW38J13ky8vVHRYdFVU
	 z4ESx9ktMchKouFqIqb2rfKZFz1l/r7xnEr+HqXIEOIvKnr+7/8tw2yWgvMvgFjhE6
	 75b8tLlbTeOzw==
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 3/6] clk: siflower: Add SF19A2890 clock manager
 driver
From: Brian Masney <masneyb@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Paul Burton <paulburton@kernel.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Chuanhong Guo <gch981213@gmail.com>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261125-sf19a2890-sysm-v6-3-181875c10682@telaak.dev>
References: <20261125-sf19a2890-sysm-v6-0-181875c10682@telaak.dev>
 <20261125-sf19a2890-sysm-v6-3-181875c10682@telaak.dev>
Date: Mon, 30 Nov 2026 20:20:22 -0500
Message-Id: <179608802261.336569.12104110712584845927.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=24897; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=WAvidHbi6NhBahhOO0xD3L9ltpQnvdK2TNgYU7TujVA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5FK4fnxP/6emXpbuZ9H0dF//XqIybGX5qtsSpRzf46
 hMNQ5xtOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjI9wcMf7iVXfK1c9pna5y7
 OsPOTItLVLvMwJLRIuv4+prKT9/vrWH4K3Zlk3nJyWNCz76rXxdySjzx+BOnyj5lf9+PT6Ym7Xo
 ymQ8A
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Joseph,

> Add a driver for the clock manager of the Siflower SF19A2890: the CPU,
> DDR and common PLLs, and the muxes with dividers that derive the bus,
> CPU and peripheral clocks from them. The GIC timer probes before the
> platform bus and needs the CPU clock, so the driver registers that clock
> and its PLLs early, from CLK_OF_DECLARE_DRIVER, and the other clocks from
> a platform driver.
> 
> Based on the driver in Chuanhong Guo's SF19A2890 branch.
> 
> Link: https://github.com/981213/linux/commit/0466d6303c25
> Co-developed-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  MAINTAINERS                          |   1 +
>  drivers/clk/Kconfig                  |   1 +
>  drivers/clk/Makefile                 |   1 +
>  drivers/clk/siflower/Kconfig         |  11 +
>  drivers/clk/siflower/Makefile        |   2 +
>  drivers/clk/siflower/clk-sf19a2890.c | 501 +++++++++++++++++++++++++++++++++++
>  6 files changed, 517 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ce8d0596939c..de087d1c255d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25703,6 +25703,7 @@ M:	Joseph Telaak <joseph@telaak.dev>
>  L:	linux-clk@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
> +F:	drivers/clk/siflower/clk-sf19a2890.c
>  F:	include/dt-bindings/clock/siflower,sf19a2890-clk.h
>  
>  SILEAD TOUCHSCREEN DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 37a8e35d4178..8e73490cb702 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -536,6 +536,7 @@ source "drivers/clk/renesas/Kconfig"
>  source "drivers/clk/rockchip/Kconfig"
>  source "drivers/clk/samsung/Kconfig"
>  source "drivers/clk/sifive/Kconfig"
> +source "drivers/clk/siflower/Kconfig"
>  source "drivers/clk/socfpga/Kconfig"
>  source "drivers/clk/sophgo/Kconfig"
>  source "drivers/clk/spacemit/Kconfig"
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 52d138d4ffc8..d2f07584783e 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -160,6 +160,7 @@ obj-y					+= renesas/
>  obj-$(CONFIG_COMMON_CLK_ROCKCHIP)	+= rockchip/
>  obj-$(CONFIG_COMMON_CLK_SAMSUNG)	+= samsung/
>  obj-$(CONFIG_CLK_SIFIVE)		+= sifive/
> +obj-y					+= siflower/
>  obj-y					+= socfpga/
>  obj-y					+= sophgo/
>  obj-y					+= spacemit/
> diff --git a/drivers/clk/siflower/Kconfig b/drivers/clk/siflower/Kconfig
> new file mode 100644
> index 000000000000..ad1b04b4bb9b
> --- /dev/null
> +++ b/drivers/clk/siflower/Kconfig
> @@ -0,0 +1,11 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config CLK_SF19A2890
> +	bool "Clock driver for Siflower SF19A2890"
> +	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
> +	default MACH_SIFLOWER_MIPS
> +	help
> +	  Supports the clock manager of the Siflower SF19A2890: its PLLs
> +	  and the muxes and dividers that feed the CPU, the buses and the
> +	  peripherals. The GIC timer runs from the CPU clock, so a kernel
> +	  for this SoC needs it built in.
> diff --git a/drivers/clk/siflower/Makefile b/drivers/clk/siflower/Makefile
> new file mode 100644
> index 000000000000..3f4d689f7d9b
> --- /dev/null
> +++ b/drivers/clk/siflower/Makefile
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_CLK_SF19A2890) += clk-sf19a2890.o
> diff --git a/drivers/clk/siflower/clk-sf19a2890.c b/drivers/clk/siflower/clk-sf19a2890.c
> new file mode 100644
> index 000000000000..181febf5b30e
> --- /dev/null
> +++ b/drivers/clk/siflower/clk-sf19a2890.c
> @@ -0,0 +1,501 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#define pr_fmt(fmt) "sf19a2890-clk: " fmt
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk-provider.h>
> +#include <linux/device-id/of.h>
> +#include <linux/io.h>
> +#include <linux/math64.h>
> +#include <linux/of_address.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +
> +#include <dt-bindings/clock/siflower,sf19a2890-clk.h>
> +
> +#define CLK_SF19A2890_NR_CLKS	(CLK_MUXDIV_NPU_PE + 1)
> +
> +#define REG_PLL_BASE		0x0
> +#define REG_PLL_PD		0x0
> +#define  PLL_PD			BIT(0)
> +#define  PLL_PD_VCO		BIT(1)
> +#define  PLL_PD_POSTDIV		BIT(2)
> +#define  PLL_PD_4PHASE		BIT(3)
> +#define  PLL_PD_DAC		BIT(4)
> +#define  PLL_PD_DSM		BIT(5)
> +
> +/*
> + * PLL_PARAM is a 48-bit value put into 6 registers, 8-bit per register:
> + * REFDIV = PLL_PARAM[47:42]
> + * POSTDIV2 = PLL_PARAM[41:39]
> + * POSTDIV1 = PLL_PARAM[38:36]
> + * FRAC = PLL_PARAM[35:12]
> + * FBDIV = PLL_PARAM[11:0]
> + */
> +
> +#define REG_PLL_PARAM(_x)	(0x4 + (_x) * 4)
> +#define  PLL_REFDIV_HI		47
> +#define  PLL_REFDIV_LO		42
> +#define  PLL_POSTDIV2_HI	41
> +#define  PLL_POSTDIV2_LO	39
> +#define  PLL_POSTDIV1_HI	38
> +#define  PLL_POSTDIV1_LO	36
> +#define  PLL_FRAC_HI		35
> +#define  PLL_FRAC_LO		12
> +#define  PLL_FRAC_BITS		(PLL_FRAC_HI - PLL_FRAC_LO + 1)
> +#define  PLL_FBDIV_HI		11
> +#define  PLL_FBDIV_LO		0
> +
> +#define REG_PLL_CFG 0x1c
> +#define  PLL_CFG_BYPASS		BIT(0)
> +#define  PLL_CFG_SRC		GENMASK(2, 1)
> +#define  PLL_CFG_OCLK_SEL	BIT(3)
> +#define  PLL_CFG_OCLK_GATE	BIT(4)
> +#define  PLL_CFG_LOAD_DIVS	BIT(5)
> +
> +#define REG_PLL_LOCK 0x20
> +
> +/*
> + * Read-only register indicating the value of the hardware clock source
> + * override pin. When the first bit of this register is set, PLL clock
> + * source is forced to the 40M oscillator regardless of PLL_CFG_SRC
> + * value.
> + */
> +#define REG_PLL_SRC_OVERRIDE 0x24
> +
> +struct sf_clk_common {
> +	void __iomem *base;
> +	struct clk_hw hw;
> +};
> +
> +struct sf19a2890_clk {
> +	struct sf_clk_common common;
> +	u32 offset;
> +};
> +
> +#define SF_CLK_COMMON(_name, _parents, _op, _flags)				\
> +	{								\
> +		.hw.init = CLK_HW_INIT_PARENTS_DATA(_name, _parents, _op,	\
> +						    _flags),		\
> +	}
> +
> +static inline struct sf_clk_common *hw_to_sf_clk_common(struct clk_hw *hw)
> +{
> +	return container_of(hw, struct sf_clk_common, hw);
> +}
> +
> +static inline struct sf19a2890_clk *cmn_to_clk(struct sf_clk_common *cmn_priv)
> +{
> +	return container_of(cmn_priv, struct sf19a2890_clk, common);
> +}
> +
> +static inline u32 sf_readl(struct sf_clk_common *priv, u32 reg)
> +{
> +	return readl(priv->base + reg);
> +}
> +
> +static inline void sf_writel(struct sf_clk_common *priv, u32 reg, u32 val)
> +{
> +	writel(val, priv->base + reg);
> +}
> +
> +static u32 sf_pll_param_get(struct sf19a2890_clk *priv, u32 hi, u32 lo)
> +{
> +	struct sf_clk_common *cmn = &priv->common;
> +	u32 ret = 0;
> +	int reg_hi = hi / 8;
> +	int reg_lo = lo / 8;
> +	u32 reg_hi_pos = hi % 8;
> +	u32 reg_lo_pos = lo % 8;
> +	int i;
> +
> +	if (reg_hi == reg_lo) {
> +		u32 mask = (BIT(reg_hi_pos - reg_lo_pos + 1)) - 1;
> +		u32 reg_val = sf_readl(cmn, priv->offset + REG_PLL_PARAM(reg_hi));
> +
> +		return (reg_val >> reg_lo_pos) & mask;
> +	}
> +
> +	ret = sf_readl(cmn, priv->offset + REG_PLL_PARAM(reg_hi)) & (BIT(reg_hi_pos + 1) - 1);
> +	for (i = reg_hi - 1; i > reg_lo; i--)
> +		ret = (ret << 8) | sf_readl(cmn, priv->offset + REG_PLL_PARAM(i));
> +	ret = (ret << (8 - reg_lo_pos)) |
> +	      (sf_readl(cmn, priv->offset + REG_PLL_PARAM(reg_lo)) >> reg_lo_pos);
> +
> +	return ret;
> +}
> +
> +static unsigned long sf19a28_pll_recalc_rate(struct clk_hw *hw,
> +					     unsigned long parent_rate)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	u32 refdiv = sf_pll_param_get(priv, PLL_REFDIV_HI, PLL_REFDIV_LO);
> +	u32 fbdiv = sf_pll_param_get(priv, PLL_FBDIV_HI, PLL_FBDIV_LO);
> +	u32 postdiv1 = sf_pll_param_get(priv, PLL_POSTDIV1_HI, PLL_POSTDIV1_LO);
> +	u32 postdiv2 = sf_pll_param_get(priv, PLL_POSTDIV2_HI, PLL_POSTDIV2_LO);
> +	u32 pll_pd = sf_readl(cmn_priv, priv->offset + REG_PLL_PD);
> +	u64 rate;
> +	u32 frac;
> +
> +	if (!refdiv || !postdiv1 || !postdiv2)
> +		return 0;
> +
> +	rate = div_u64((u64)parent_rate * fbdiv, refdiv);
> +
> +	/* With the DSM on, the VCO runs at parent / refdiv * (fbdiv + frac / 2^24) */
> +	if (!(pll_pd & PLL_PD_DSM)) {
> +		frac = sf_pll_param_get(priv, PLL_FRAC_HI, PLL_FRAC_LO);
> +		rate += div_u64((u64)parent_rate * frac, refdiv) >> PLL_FRAC_BITS;
> +	}
> +
> +	return div_u64(rate, postdiv1 * postdiv2);
> +}
> +
> +static u8 sf19a28_pll_get_parent(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	u32 cfg;
> +
> +	if (sf_readl(cmn_priv, priv->offset + REG_PLL_SRC_OVERRIDE))
> +		return 1;
> +
> +	cfg = sf_readl(cmn_priv, priv->offset + REG_PLL_CFG);
> +
> +	return (FIELD_GET(PLL_CFG_SRC, cfg) == 1);
> +}
> +
> +static const struct clk_ops sf19a28_pll_ops = {
> +	.recalc_rate = sf19a28_pll_recalc_rate,
> +	.get_parent = sf19a28_pll_get_parent,
> +};
> +
> +static const struct clk_parent_data clk_pll_parents[] = {
> +	{ .fw_name = "osc12m" },
> +	{ .fw_name = "osc40m" },
> +};
> +
> +#define SF19A28_PLL(_name, _offset, _flags)				\
> +	struct sf19a2890_clk _name = {					\
> +		.common = SF_CLK_COMMON(#_name, clk_pll_parents,	\
> +					&sf19a28_pll_ops, _flags),	\
> +		.offset = REG_PLL_BASE + (_offset),			\
> +	}
> +
> +static SF19A28_PLL(pll_cpu, 0x0, 0);
> +static SF19A28_PLL(pll_ddr, 0x40, 0);
> +static SF19A28_PLL(pll_cmn, 0x80, 0);
> +
> +#define REG_MUXDIV_BASE		0x400
> +#define REG_MUXDIV_CFG		0x0
> +#define  MUXDIV_USE_NCO		BIT(3)
> +#define  MUXDIV_SRC_SEL		GENMASK(2, 0)
> +#define REG_MUXDIV_RATIO	0x4
> +#define  MUXDIV_RATIO_MAX	0xff
> +#define REG_MUXDIV_NCO_V	0x8
> +#define REG_MUXDIV_EN		0xc
> +#define REG_MUXDIV_XN_DIV_RATIO	0x10
> +#define  MUXDIV_XN_DIV_MAX	3
> +
> +static unsigned long sf19a28_muxdiv_recalc_rate(struct clk_hw *hw,
> +						unsigned long parent_rate)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	u32 div;
> +
> +	div = sf_readl(cmn_priv, priv->offset + REG_MUXDIV_RATIO) + 1;
> +
> +	return parent_rate / div;
> +}
> +
> +static int sf19a28_muxdiv_determine_rate(struct clk_hw *hw,
> +					 struct clk_rate_request *req)
> +{
> +	unsigned int div;
> +
> +	if (!req->rate)
> +		div = MUXDIV_RATIO_MAX + 1;
> +	else
> +		div = DIV_ROUND_CLOSEST(req->best_parent_rate, req->rate);
> +
> +	if (!div)
> +		div = 1;
> +	else if (div > MUXDIV_RATIO_MAX + 1)
> +		div = MUXDIV_RATIO_MAX + 1;
> +
> +	req->rate = req->best_parent_rate / div;

So this is also a mux? Is it expected that a parent is not selected? If
so a comment would be good to include here.

Could the generic clk_mux/clk_divider with
clk_hw_register_composite_pdata() be used here?

> +
> +	return 0;
> +}
> +
> +static int sf19a28_muxdiv_set_rate(struct clk_hw *hw, unsigned long rate,
> +				   unsigned long parent_rate)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	unsigned int div;
> +
> +	if (!rate)
> +		return -EINVAL;
> +
> +	div = DIV_ROUND_CLOSEST(parent_rate, rate);
> +	if (div < 1)
> +		div = 1;
> +	else if (div > MUXDIV_RATIO_MAX + 1)
> +		div = MUXDIV_RATIO_MAX + 1;
> +	div -= 1;
> +
> +	sf_writel(cmn_priv, priv->offset + REG_MUXDIV_RATIO, div);
> +
> +	return 0;
> +}
> +
> +static int sf19a28_muxdiv_enable(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +
> +	sf_writel(cmn_priv, priv->offset + REG_MUXDIV_EN, 1);
> +
> +	return 0;
> +}
> +
> +static void sf19a28_muxdiv_disable(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +
> +	sf_writel(cmn_priv, priv->offset + REG_MUXDIV_EN, 0);
> +}
> +
> +static int sf19a28_muxdiv_is_enabled(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +
> +	return !!sf_readl(cmn_priv, priv->offset + REG_MUXDIV_EN);
> +}
> +
> +/* MUXDIV_SRC_SEL values of clk_muxdiv_parents */
> +static const u32 sf19a28_muxdiv_table[] = { 0, 1, 2, 4, 6 };
> +
> +static u8 sf19a28_muxdiv_get_parent(struct clk_hw *hw)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	u32 cfg = sf_readl(cmn_priv, priv->offset + REG_MUXDIV_CFG);
> +
> +	return clk_mux_val_to_index(hw, sf19a28_muxdiv_table, 0, FIELD_GET(MUXDIV_SRC_SEL, cfg));
> +}
> +
> +static int sf19a28_muxdiv_set_parent(struct clk_hw *hw, u8 index)
> +{
> +	struct sf_clk_common *cmn_priv = hw_to_sf_clk_common(hw);
> +	struct sf19a2890_clk *priv = cmn_to_clk(cmn_priv);
> +	u32 cfg = sf_readl(cmn_priv, priv->offset + REG_MUXDIV_CFG);
> +
> +	/* Keep MUXDIV_USE_NCO */

Please expand further about why to keep MUXDIV_USE_NCO.

> +	cfg &= ~MUXDIV_SRC_SEL;
> +	cfg |= FIELD_PREP(MUXDIV_SRC_SEL, clk_mux_index_to_val(sf19a28_muxdiv_table, 0, index));
> +	sf_writel(cmn_priv, priv->offset + REG_MUXDIV_CFG, cfg);
> +
> +	return 0;
> +}
> +
> +static const struct clk_parent_data clk_muxdiv_parents[] = {
> +	{ .hw = &pll_cpu.common.hw },
> +	{ .hw = &pll_ddr.common.hw },
> +	{ .hw = &pll_cmn.common.hw },
> +	{ .fw_name = "osc12m" },
> +	{ .fw_name = "osc40m" },
> +};
> +
> +static const struct clk_ops sf19a28_muxdiv_ops = {
> +	.recalc_rate = sf19a28_muxdiv_recalc_rate,
> +	.determine_rate = sf19a28_muxdiv_determine_rate,
> +	.set_rate = sf19a28_muxdiv_set_rate,
> +	.enable = sf19a28_muxdiv_enable,
> +	.disable = sf19a28_muxdiv_disable,
> +	.is_enabled = sf19a28_muxdiv_is_enabled,
> +	.get_parent = sf19a28_muxdiv_get_parent,
> +	.set_parent = sf19a28_muxdiv_set_parent,
> +};
> +
> +#define SF19A28_MUXDIV(_name, _offset, _flags)				\
> +	struct sf19a2890_clk _name = {					\
> +		.common = SF_CLK_COMMON(#_name, clk_muxdiv_parents,	\
> +					&sf19a28_muxdiv_ops, _flags),	\
> +		.offset = REG_MUXDIV_BASE + (_offset),			\
> +	}
> +
> +static SF19A28_MUXDIV(muxdiv_bus1, 0x0, CLK_IS_CRITICAL);
> +static SF19A28_MUXDIV(muxdiv_bus2, 0x20, CLK_IS_CRITICAL);
> +static SF19A28_MUXDIV(muxdiv_bus3, 0x40, CLK_IS_CRITICAL);

Add a short comment about why CLK_IS_CRITICAL is needed here, and below.

> +static SF19A28_MUXDIV(muxdiv_cpu, 0x100, CLK_SET_RATE_NO_REPARENT);

The current determine_rate does no reparenting so this flag is not used.
It's fine, but I'm just calling it out.

> +static SF19A28_MUXDIV(muxdiv_pbus, 0x120, CLK_IS_CRITICAL);
> +static SF19A28_MUXDIV(muxdiv_mem_phy, 0x140, CLK_IS_CRITICAL);
> +static SF19A28_MUXDIV(muxdiv_uart, 0x180, 0);
> +static SF19A28_MUXDIV(muxdiv_eth_ref, 0x200, 0);
> +static SF19A28_MUXDIV(muxdiv_eth_byp_ref, 0x220, 0);
> +static SF19A28_MUXDIV(muxdiv_eth_tsu, 0x240, 0);
> +static SF19A28_MUXDIV(muxdiv_gmac_byp_ref, 0x260, 0);
> +static SF19A28_MUXDIV(muxdiv_m6250_0, 0x280, 0);
> +static SF19A28_MUXDIV(muxdiv_m6250_1, 0x2a0, 0);
> +static SF19A28_MUXDIV(muxdiv_wlan24_plf, 0x2c0, 0);
> +static SF19A28_MUXDIV(muxdiv_wlan5_plf, 0x2e0, 0);
> +static SF19A28_MUXDIV(muxdiv_usbphy_ref, 0x300, 0);
> +static SF19A28_MUXDIV(muxdiv_tclk, 0x320, 0);
> +static SF19A28_MUXDIV(muxdiv_npu_pe, 0x340, 0);
> +
> +static struct clk_hw *const sf19a2890_hws[CLK_SF19A2890_NR_CLKS] = {
> +	[CLK_PLL_CPU] = &pll_cpu.common.hw,
> +	[CLK_PLL_DDR] = &pll_ddr.common.hw,
> +	[CLK_PLL_CMN] = &pll_cmn.common.hw,
> +	[CLK_MUXDIV_BUS1] = &muxdiv_bus1.common.hw,
> +	[CLK_MUXDIV_BUS2] = &muxdiv_bus2.common.hw,
> +	[CLK_MUXDIV_BUS3] = &muxdiv_bus3.common.hw,
> +	[CLK_MUXDIV_CPU] = &muxdiv_cpu.common.hw,
> +	[CLK_MUXDIV_PBUS] = &muxdiv_pbus.common.hw,
> +	[CLK_MUXDIV_MEM_PHY] = &muxdiv_mem_phy.common.hw,
> +	[CLK_MUXDIV_UART] = &muxdiv_uart.common.hw,
> +	[CLK_MUXDIV_ETH_REF] = &muxdiv_eth_ref.common.hw,
> +	[CLK_MUXDIV_ETH_BYP_REF] = &muxdiv_eth_byp_ref.common.hw,
> +	[CLK_MUXDIV_ETH_TSU] = &muxdiv_eth_tsu.common.hw,
> +	[CLK_MUXDIV_GMAC_BYP_REF] = &muxdiv_gmac_byp_ref.common.hw,
> +	[CLK_MUXDIV_M6250_0] = &muxdiv_m6250_0.common.hw,
> +	[CLK_MUXDIV_M6250_1] = &muxdiv_m6250_1.common.hw,
> +	[CLK_MUXDIV_WLAN24_PLF] = &muxdiv_wlan24_plf.common.hw,
> +	[CLK_MUXDIV_WLAN5_PLF] = &muxdiv_wlan5_plf.common.hw,
> +	[CLK_MUXDIV_USBPHY_REF] = &muxdiv_usbphy_ref.common.hw,
> +	[CLK_MUXDIV_TCLK] = &muxdiv_tclk.common.hw,
> +	[CLK_MUXDIV_NPU_PE] = &muxdiv_npu_pe.common.hw,
> +};
> +
> +/*
> + * The MIPS GIC timer runs from the CPU clock and probes from
> + * TIMER_OF_DECLARE() in time_init(), before the platform bus. Register that
> + * clock and the PLLs it may run from early, and the others at probe.
> + */
> +static const unsigned int sf19a2890_early_clks[] __initconst = {
> +	CLK_PLL_CPU,
> +	CLK_PLL_DDR,
> +	CLK_PLL_CMN,
> +	CLK_MUXDIV_CPU,
> +};
> +
> +static struct clk_hw_onecell_data *sf19a2890_clk_data;
> +static void __iomem *sf19a2890_clk_base;
> +
> +static void __init sf19a2890_clk_early_init(struct device_node *node)
> +{
> +	struct clk_hw_onecell_data *data;
> +	void __iomem *base;
> +	unsigned int i;
> +	int ret;
> +
> +	data = kzalloc_flex(*data, hws, CLK_SF19A2890_NR_CLKS);
> +	if (!data)
> +		return;
> +
> +	data->num = CLK_SF19A2890_NR_CLKS;
> +	/* The clocks registered at probe defer until then */
> +	for (i = 0; i < data->num; i++)
> +		data->hws[i] = ERR_PTR(-EPROBE_DEFER);
> +
> +	base = of_iomap(node, 0);
> +	if (!base) {
> +		pr_err("failed to map the registers\n");
> +		goto err_free;
> +	}
> +
> +	for (i = 0; i < ARRAY_SIZE(sf19a2890_early_clks); i++) {
> +		unsigned int id = sf19a2890_early_clks[i];
> +		struct clk_hw *hw = sf19a2890_hws[id];
> +
> +		hw_to_sf_clk_common(hw)->base = base;
> +		ret = of_clk_hw_register(node, hw);
> +		if (ret) {
> +			pr_err("failed to register clock %u: %d\n", id, ret);
> +			goto err_unregister;
> +		}
> +		data->hws[id] = hw;
> +	}
> +
> +	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
> +	if (ret) {
> +		pr_err("failed to add the clock provider: %d\n", ret);
> +		goto err_unregister;
> +	}
> +
> +	sf19a2890_clk_data = data;
> +	sf19a2890_clk_base = base;
> +
> +	return;
> +
> +err_unregister:
> +	while (i--)
> +		clk_hw_unregister(data->hws[sf19a2890_early_clks[i]]);
> +	iounmap(base);
> +err_free:
> +	kfree(data);
> +}
> +
> +CLK_OF_DECLARE_DRIVER(sf19a2890_clk, "siflower,sf19a2890-clk", sf19a2890_clk_early_init);
> +
> +static void sf19a2890_clk_unpublish(void *data)
> +{
> +	struct clk_hw **hw = data;
> +
> +	*hw = ERR_PTR(-EPROBE_DEFER);
> +}
> +
> +static int sf19a2890_clk_probe(struct platform_device *pdev)
> +{
> +	struct clk_hw_onecell_data *data = sf19a2890_clk_data;
> +	struct device *dev = &pdev->dev;
> +	unsigned int i;
> +	int ret;
> +
> +	if (!data)
> +		return -ENODEV;
> +
> +	for (i = 0; i < data->num; i++) {
> +		struct clk_hw *hw = sf19a2890_hws[i];
> +
> +		/* Registered early */
> +		if (!IS_ERR(data->hws[i]))
> +			continue;
> +
> +		hw_to_sf_clk_common(hw)->base = sf19a2890_clk_base;
> +		/* Published first, so its orphans find it as it registers */
> +		data->hws[i] = hw;
> +		ret = devm_clk_hw_register(dev, hw);

There's still a small race condition here. This is completely untested,
but here's some code that will address this. First the change to this
driver:

diff --git a/drivers/clk/siflower/clk-sf19a2890.c b/drivers/clk/siflower/clk-sf19a2890.c
index 181febf5b30e..fa34a5bf5bbe 100644
--- a/drivers/clk/siflower/clk-sf19a2890.c
+++ b/drivers/clk/siflower/clk-sf19a2890.c
@@ -448,7 +448,7 @@ static void sf19a2890_clk_unpublish(void *data)
 {
 	struct clk_hw **hw = data;
 
-	*hw = ERR_PTR(-EPROBE_DEFER);
+	WRITE_ONCE(*hw, ERR_PTR(-EPROBE_DEFER));
 }
 
 static int sf19a2890_clk_probe(struct platform_device *pdev)
@@ -470,10 +470,10 @@ static int sf19a2890_clk_probe(struct platform_device *pdev)
 
 		hw_to_sf_clk_common(hw)->base = sf19a2890_clk_base;
 		/* Published first, so its orphans find it as it registers */
-		data->hws[i] = hw;
+		WRITE_ONCE(data->hws[i], hw);
 		ret = devm_clk_hw_register(dev, hw);
 		if (ret) {
-			data->hws[i] = ERR_PTR(-EPROBE_DEFER);
+			WRITE_ONCE(data->hws[i], ERR_PTR(-EPROBE_DEFER));
 			return dev_err_probe(dev, ret, "failed to register clock %u\n", i);
 		}
 
And a corresponding patch to clk.c is below.

Brian



From 916822c99c54cd72f7eb24fd9429dd6f53a869c9 Mon Sep 17 00:00:00 2001
From: Brian Masney <masneyb@kernel.org>
Date: Mon, 30 Nov 2026 19:02:27 -0500
Subject: [PATCH] clk: Allow handing out a clk_hw before registration is
 complete
Content-type: text/plain

A clk provider can register one or more clocks early using
CLK_OF_DECLARE_DRIVER() for clocks needed before the driver model is up,
add its OF provider there, and register the remaining clocks later from a
regular platform driver. Assigning those clk_hws into the already
registered provider's table (e.g. clk_hw_onecell_data) before or after
registering the clocks causes separate issues:

  - If the clk_hw is assigned before the clock is registered, a consumer
    can look it up before __clk_core_init() has set hw->core.
    clk_hw_create_clk() reads hw->core without a lock and dereferences
    core->owner, so the consumer oopses on a NULL pointer. If
    __clk_core_init() then fails, the core can be freed while a consumer
    is using it.

  - If the clk_hw is assigned after the clock is registered, the orphans
    waiting on it are not reparented until the next time that a new clk
    is registered.

Address the first issue by having clk_hw_create_clk() read hw->core
under the clk prepare lock, where it is either NULL or fully
initialized. If it's NULL, return -EPROBE_DEFER. Also move the
kref_get() inside the prepare lock so that the clk_core is not freed
prematurely.

Since such a provider writes to its table without holding of_clk_mutex,
add a READ_ONCE() to of_clk_hw_onecell_get() that providers can pair
with a WRITE_ONCE().

Providers that fill their table before adding their provider are not
affected.

Signed-off-by: Brian Masney <masneyb@kernel.org>
---
 drivers/clk/clk.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 673eac47450b..5cea1b6ad665 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4246,6 +4246,8 @@ static void free_clk(struct clk *clk)
 	kfree(clk);
 }
 
+static void __clk_release(struct kref *ref);
+
 /**
  * clk_hw_create_clk: Allocate and link a clk consumer to a clk_core given
  * a clk_hw
@@ -4258,6 +4260,10 @@ static void free_clk(struct clk *clk)
  * This is the main function used to create a clk pointer for use by clk
  * consumers. It connects a consumer to the clk_core and clk_hw structures
  * used by the framework and clk provider respectively.
+ *
+ * A provider may hand out a clk_hw before it has finished registering it, so
+ * that clocks registering at the same time can find it as their parent. Such
+ * a clk_hw has no clk_core yet, and the consumer gets -EPROBE_DEFER.
  */
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
 			      const char *dev_id, const char *con_id,
@@ -4270,10 +4276,18 @@ struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
 	if (IS_ERR_OR_NULL(hw))
 		return ERR_CAST(hw);
 
+	clk_prepare_lock();
 	core = hw->core;
+	if (!core) {
+		clk_prepare_unlock();
+		return ERR_PTR(-EPROBE_DEFER);
+	}
+	kref_get(&core->ref);
+	clk_prepare_unlock();
+
 	clk = alloc_clk(core, dev_id, con_id);
 	if (IS_ERR(clk))
-		return clk;
+		goto err_put_core;
 	clk->dev = dev;
 
 	/*
@@ -4284,12 +4298,17 @@ struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
 	clk->pinning = owner != core->owner;
 	if (clk->pinning && !try_module_get(core->owner)) {
 		free_clk(clk);
-		return ERR_PTR(-ENOENT);
+		clk = ERR_PTR(-ENOENT);
+		goto err_put_core;
 	}
 
-	kref_get(&core->ref);
 	clk_core_link_consumer(core, clk);
 
+	return clk;
+
+err_put_core:
+	kref_put(&core->ref, __clk_release);
+
 	return clk;
 }
 
@@ -5084,7 +5103,7 @@ of_clk_hw_onecell_get(struct of_phandle_args *clkspec, void *data)
 		return ERR_PTR(-EINVAL);
 	}
 
-	return hw_data->hws[idx];
+	return READ_ONCE(hw_data->hws[idx]);
 }
 EXPORT_SYMBOL_GPL(of_clk_hw_onecell_get);
 
-- 
2.56.1
