Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088043;
	b=u+KSdSQOBAEjmmDNIY7wb/zsyj7x9aZxqgVFJamdL3DeurnTxQpWMfbCrbevWFHCkiG+
	 conVrNCbB+mJI8hUFJPQV12FdwyZBJQ8JVJqsijAnMTYOmblYk3kDJFZb0AHLYOCN5yOO
	 vVRjA0xuAS5V9kCnqvljzZBXfbXmelxIddudV/ynnklqOAI34Wu3KOdpZdSuCHGlDwXQR
	 W57I8jDC+xjErKqEd1f6nHpcDpXETfqSdaTz9RnBEsbqh9whgMIJ2gw2ZVOk/qzYutfHI
	 nplAZjVfXTV6r1lHiZqCUYS8EVz8jnFeoeejgXMc/dTpCNgzHeQROfcYo205D1EsTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088043;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nr9x90NCRd8ZO68AdFmRGZPRcoF/jzeRE4Qx7/5DAzc=;
	b=QlItJ7DUPUryVSE+gWK2gVA+z3fGHE77o27y2pvSGJnnItSOSxFESgOZ+rRzIOkengRz
	 mJhndskquBPiMazKB4ObTIhIElW5w+RYqTosrqDWnEmxC6h0aH0zAUMUtYO0ZLhwWUfay
	 TPpfXIp1Inz+gbYzQPVHOEdTWEnR9zaOmtecl4HvltseUgniL6FqVARDG+dOkkyhfOMIh
	 L+PqQzKUMZh5JcB1wOTAAOLOSj8OFIwwX1/SQ+Vs6p0xGRnaV2goij6AhcaxlvvozlPWE
	 UnmWVYN62Acpg7HkMQQooZ+t0+zlECnXMXCG+mG6uEBt129w3OiKnRppAX3ph299EXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRi+4W4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CBE606A320;
	Tue,  1 Dec 2026 01:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRi+4W4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738E41F00893;
	Tue,  1 Dec 2026 01:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088043;
	bh=Nr9x90NCRd8ZO68AdFmRGZPRcoF/jzeRE4Qx7/5DAzc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HRi+4W4ii26MR8hdrCnmdzn2SA0dv6cTwxAeldDJLihJSLW4PQ5JBy3L12bZIwnW+
	 AUrkQJ9O6wTqAgUu6HqDhQ+E4niopXc5DWP4Q+mPBeHJMFOROW7Sw8pZ4D4CcAf+QZ
	 IdL7yeqwRc7MNso1GlFAgbFCO6UBC5b9hKrMIPev8hFSsMCHflIbr240aey+zlzFl2
	 WUTtuAsFp/D8TZ8FTOPnyg551nk2QFQxOyhy6adNSdZnPMwwGKWlDUPs0BNcvmcOn4
	 wr3dS8ZAnRwdfTopneRg0tK3M15b3q1CMV1cq31s+Au0Nw5AgEodzku0Kz5cO4dFwM
	 7pnmD9tj1o1uA==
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
Subject: Re: [PATCH v6 5/6] clk: siflower: Add SF19A2890 peripheral clock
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
In-Reply-To: <20261125-sf19a2890-sysm-v6-5-181875c10682@telaak.dev>
References: <20261125-sf19a2890-sysm-v6-0-181875c10682@telaak.dev>
 <20261125-sf19a2890-sysm-v6-5-181875c10682@telaak.dev>
Date: Mon, 30 Nov 2026 20:20:22 -0500
Message-Id: <179608802262.336569.17840455953044526743.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=12718; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=C1xmtE1yGwpMfsfne4I4SpJrkQ5MhxN6Wsj/wIetNbM=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5FO7kujbbd07PO86r47G3be95zs4zL+973z2/oOD3w
 ckqRTaHOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIl+mMDJ8kvp+SPvRVZ+e5
 j6XmVTefZPMU+zxiO3rnQ93S6CVx3XEMv1lyLtY+MAsy7eGQ/3nAI+Uzs6Wa+3PNzVbSBT+MtU7
 8YwUA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Joseph,

> Each peripheral block of the Siflower SF19A2890 has a clock and reset
> manager with the block's clock gates, its resets and a bus output enable
> that the block needs to answer bus requests. Add a driver for the clock
> gates. It turns the bus output on with the first gate and off with the
> last, and leaves the resets to a reset driver, through an auxiliary
> device.
> 
> Based on the driver in Chuanhong Guo's SF19A2890 branch, which handled
> the resets too and described each block's bits with properties.
> 
> Link: https://github.com/981213/linux/commit/37c81bebaf54
> Co-developed-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  MAINTAINERS                                    |   1 +
>  drivers/clk/siflower/Kconfig                   |  12 +
>  drivers/clk/siflower/Makefile                  |   1 +
>  drivers/clk/siflower/clk-sf19a2890-periphcrm.c | 306 +++++++++++++++++++++++++
>  4 files changed, 320 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 47a3a72a5d08..34ff7ec0b60e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25704,6 +25704,7 @@ L:	linux-clk@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
>  F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-periph-crm.yaml
> +F:	drivers/clk/siflower/clk-sf19a2890-periphcrm.c
>  F:	drivers/clk/siflower/clk-sf19a2890.c
>  F:	include/dt-bindings/clock/siflower,sf19a2890-clk.h
>  F:	include/dt-bindings/clock/siflower,sf19a2890-periph-crm.h
> diff --git a/drivers/clk/siflower/Kconfig b/drivers/clk/siflower/Kconfig
> index ad1b04b4bb9b..fa09bca275b4 100644
> --- a/drivers/clk/siflower/Kconfig
> +++ b/drivers/clk/siflower/Kconfig
> @@ -9,3 +9,15 @@ config CLK_SF19A2890
>  	  and the muxes and dividers that feed the CPU, the buses and the
>  	  peripherals. The GIC timer runs from the CPU clock, so a kernel
>  	  for this SoC needs it built in.
> +
> +config CLK_SF19A2890_PERIPHCRM
> +	bool "Clock driver for Siflower SF19A2890 peripherals"
> +	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
> +	default MACH_SIFLOWER_MIPS
> +	select AUXILIARY_BUS
> +	select RESET_CONTROLLER
> +	help
> +	  Supports the clocks of the peripheral clock and reset managers of
> +	  the Siflower SF19A2890. Each peripheral block has one, with its
> +	  clock gates, its resets and the bus output enable it needs to
> +	  answer bus requests. The resets have a driver of their own.
> diff --git a/drivers/clk/siflower/Makefile b/drivers/clk/siflower/Makefile
> index 3f4d689f7d9b..c4f4e0b8820d 100644
> --- a/drivers/clk/siflower/Makefile
> +++ b/drivers/clk/siflower/Makefile
> @@ -1,2 +1,3 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_CLK_SF19A2890) += clk-sf19a2890.o
> +obj-$(CONFIG_CLK_SF19A2890_PERIPHCRM) += clk-sf19a2890-periphcrm.o
> diff --git a/drivers/clk/siflower/clk-sf19a2890-periphcrm.c b/drivers/clk/siflower/clk-sf19a2890-periphcrm.c
> new file mode 100644
> index 000000000000..0f0dc4e0e646
> --- /dev/null
> +++ b/drivers/clk/siflower/clk-sf19a2890-periphcrm.c
> @@ -0,0 +1,306 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Siflower SF19A2890 peripheral clock and reset manager driver.
> + *
> + * Each managed block has three registers:
> + *   RESET    at base + 0x0  - per-peripheral reset bitmasks
> + *   CLK_GATE at base + 0x4  - one bit per clock gate
> + *   BOE      at base + 0xc  - shared Bus Output Enable; bits [1:0] must be set
> + *                             for any APB peripheral in the block to respond
> + *
> + * The resets are left to the reset driver, through an auxiliary device.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/clk-provider.h>
> +#include <linux/device-id/of.h>
> +#include <linux/idr.h>
> +#include <linux/io.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +#include <linux/spinlock.h>
> +
> +#include <dt-bindings/clock/siflower,sf19a2890-periph-crm.h>
> +
> +#define REG_CLK_GATE	0x4
> +#define REG_BOE		0xc
> +#define BOE_EN		GENMASK(1, 0)
> +
> +struct sf19a2890_periphcrm_gate {
> +	const char *name;
> +	u8 bit;
> +	unsigned long flags;
> +};
> +
> +struct sf19a2890_periphcrm_data {
> +	const struct sf19a2890_periphcrm_gate *gates;
> +	unsigned int num_gates;
> +};
> +
> +struct sf19a2890_periphcrm {
> +	void __iomem *base;
> +	spinlock_t lock;	/* serializes gate and BOE updates */
> +	struct clk_hw_onecell_data clk_data;
> +};
> +
> +struct sf19a2890_periphclk {
> +	struct sf19a2890_periphcrm *crm;
> +	struct clk_hw hw;
> +	u32 idx;
> +};
> +
> +static inline struct sf19a2890_periphclk *hw_to_periphclk(struct clk_hw *hw)
> +{
> +	return container_of(hw, struct sf19a2890_periphclk, hw);
> +}
> +
> +static int sf19a2890_periphclk_enable(struct clk_hw *hw)
> +{
> +	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
> +	struct sf19a2890_periphcrm *crm = gate->crm;
> +	u32 reg;
> +
> +	guard(spinlock_irqsave)(&crm->lock);
> +	reg = readl(crm->base + REG_CLK_GATE);
> +	writel(reg | BIT(gate->idx), crm->base + REG_CLK_GATE);
> +	writel(BOE_EN, crm->base + REG_BOE);
> +
> +	return 0;
> +}
> +
> +static void sf19a2890_periphclk_disable(struct clk_hw *hw)
> +{
> +	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
> +	struct sf19a2890_periphcrm *crm = gate->crm;
> +	u32 reg;
> +
> +	guard(spinlock_irqsave)(&crm->lock);
> +	reg = readl(crm->base + REG_CLK_GATE);
> +	reg &= ~BIT(gate->idx);
> +	writel(reg, crm->base + REG_CLK_GATE);
> +	if (reg == 0)
> +		writel(0, crm->base + REG_BOE);
> +}
> +
> +static int sf19a2890_periphclk_is_enabled(struct clk_hw *hw)
> +{
> +	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
> +	struct sf19a2890_periphcrm *crm = gate->crm;
> +
> +	return !!(readl(crm->base + REG_CLK_GATE) & BIT(gate->idx));
> +}
> +
> +static const struct clk_ops sf19a2890_periphclk_ops = {
> +	.enable = sf19a2890_periphclk_enable,
> +	.disable = sf19a2890_periphclk_disable,
> +	.is_enabled = sf19a2890_periphclk_is_enabled,
> +};
> +
> +#define GATE(_name, _bit, _flags) { .name = _name, .bit = _bit, .flags = _flags }
> +
> +#define CRM_DATA(_g)							\
> +	{								\
> +		.gates = sf19a2890_##_g##_gates,			\
> +		.num_gates = ARRAY_SIZE(sf19a2890_##_g##_gates),	\
> +	}
> +
> +static const struct sf19a2890_periphcrm_gate sf19a2890_gmac_gates[] = {
> +	[CLK_GMAC_BUS] = GATE("gate_gmac", 0, 0),
> +	[CLK_GMAC_REG] = GATE("gate_gmac_pclk", 1, 0),
> +	[CLK_GMAC_TX_REF] = GATE("gate_gmac_byp_ref", 2, 0),
> +	[CLK_GMAC_TSU] = GATE("gate_ethtsu", 3, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_gmac_crm =
> +	CRM_DATA(gmac);
> +
> +static const struct sf19a2890_periphcrm_gate sf19a2890_wlan24_gates[] = {
> +	[CLK_WLAN24_AXIS] = GATE("gate_wlan24_axis", 0, 0),
> +	[CLK_WLAN24_AXIM] = GATE("gate_wlan24_axim", 1, 0),
> +	[CLK_WLAN24_PLF] = GATE("gate_wlan24_plf", 2, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_gate sf19a2890_wlan5_gates[] = {
> +	[CLK_WLAN5_AXIS] = GATE("gate_wlan5_axis", 0, 0),
> +	[CLK_WLAN5_AXIM] = GATE("gate_wlan5_axim", 1, 0),
> +	[CLK_WLAN5_PLF] = GATE("gate_wlan5_plf", 2, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_wlan24_crm =
> +	CRM_DATA(wlan24);
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_wlan5_crm =
> +	CRM_DATA(wlan5);
> +
> +static const struct sf19a2890_periphcrm_gate sf19a2890_rf_gates[] = {
> +	[CLK_RF_TEST] = GATE("gate_rf_dft", 0, 0),
> +	[CLK_RF_AXIS] = GATE("gate_rf_axis", 1, 0),
> +	[CLK_RF_BOOT] = GATE("gate_rf_boot", 2, 0),
> +	[CLK_RF_LP] = GATE("gate_rf_lp", 3, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_rf_crm =
> +	CRM_DATA(rf);
> +
> +/* Nothing describes a consumer of usb_axim, and gating it is not safe */

Please give a little more detail about this issue in a comment. Can the
CLK_IS_CRITICAL go away once there is a consumer for usb_axim?

> +static const struct sf19a2890_periphcrm_gate sf19a2890_usb_gates[] = {
> +	[CLK_USB] = GATE("gate_usb", 0, 0),
> +	[CLK_USB_AXIM] = GATE("gate_usb_axim", 2, CLK_IS_CRITICAL),
> +	[CLK_USB_PHY_REF] = GATE("gate_usbphy_ref", 3, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_usb_crm =
> +	CRM_DATA(usb);
> +
> +static const struct sf19a2890_periphcrm_gate sf19a2890_spi_gates[] = {
> +	[CLK_SPI_APB] = GATE("gate_spi_apb", 4, 0),
> +	[CLK_SPI_SSP] = GATE("gate_spi_ssp", 5, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_spi_crm =
> +	CRM_DATA(spi);
> +
> +/* UART0 carries the console from the bootloader on */
> +static const struct sf19a2890_periphcrm_gate sf19a2890_uart_gates[] = {
> +	[CLK_UART0_APB] = GATE("gate_uart0_apb", 0, CLK_IS_CRITICAL),
> +	[CLK_UART1_APB] = GATE("gate_uart1_apb", 1, 0),
> +	[CLK_UART2_APB] = GATE("gate_uart2_apb", 2, 0),
> +	[CLK_UART0] = GATE("gate_uart0", 4, CLK_IS_CRITICAL),
> +	[CLK_UART1] = GATE("gate_uart1", 5, 0),
> +	[CLK_UART2] = GATE("gate_uart2", 6, 0),
> +};
> +
> +static const struct sf19a2890_periphcrm_data sf19a2890_uart_crm =
> +	CRM_DATA(uart);
> +
> +#define SINGLE_CRM(_name)						\
> +	static const struct sf19a2890_periphcrm_gate sf19a2890_##_name##_gates[] = { \
> +		GATE("gate_" #_name, 0, 0),				\
> +	};								\
> +	static const struct sf19a2890_periphcrm_data sf19a2890_##_name##_crm = \
> +		CRM_DATA(_name)
> +
> +SINGLE_CRM(i2c0);
> +SINGLE_CRM(pwm);
> +SINGLE_CRM(timer);
> +SINGLE_CRM(wdt);
> +SINGLE_CRM(gpio);
> +
> +static DEFINE_IDA(sf19a2890_periphcrm_ida);
> +
> +static void sf19a2890_periphcrm_ida_free(void *data)
> +{
> +	ida_free(&sf19a2890_periphcrm_ida, (uintptr_t)data);
> +}
> +
> +static int sf19a2890_periphcrm_probe(struct platform_device *pdev)
> +{
> +	const struct sf19a2890_periphcrm_data *data;
> +	struct sf19a2890_periphclk *gates;
> +	struct sf19a2890_periphcrm *crm;
> +	struct device *dev = &pdev->dev;
> +	struct auxiliary_device *adev;
> +	u32 valid_gates = 0;
> +	unsigned int i;
> +	int ret, id;
> +	u32 reg;
> +
> +	data = device_get_match_data(dev);
> +	if (!data)
> +		return -EINVAL;
> +
> +	crm = devm_kzalloc_flex(dev, *crm, clk_data.hws, data->num_gates);
> +	if (!crm)
> +		return -ENOMEM;
> +
> +	crm->clk_data.num = data->num_gates;
> +
> +	gates = devm_kzalloc_objs(dev, *gates, data->num_gates);
> +	if (!gates)
> +		return -ENOMEM;
> +
> +	crm->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(crm->base))
> +		return PTR_ERR(crm->base);
> +
> +	spin_lock_init(&crm->lock);
> +
> +	/*
> +	 * Clear any stale bits outside the block's gates so the BOE-disable
> +	 * check in periphclk_disable() works correctly.
> +	 */
> +	for (i = 0; i < data->num_gates; i++)
> +		valid_gates |= BIT(data->gates[i].bit);
> +	reg = readl(crm->base + REG_CLK_GATE) & valid_gates;
> +	writel(reg, crm->base + REG_CLK_GATE);

Rather than writing to these registers, could you store the valid gates,
and in periphclk_disable() and test "!(reg & crm->valid_gates)" instead?

> +
> +	for (i = 0; i < data->num_gates; i++) {
> +		const struct clk_parent_data parent = { .index = i };
> +		struct clk_init_data init = {
> +			.name = data->gates[i].name,
> +			.ops = &sf19a2890_periphclk_ops,
> +			.parent_data = &parent,
> +			.num_parents = 1,
> +			.flags = data->gates[i].flags,
> +		};
> +
> +		gates[i].crm = crm;
> +		gates[i].idx = data->gates[i].bit;
> +		gates[i].hw.init = &init;
> +		crm->clk_data.hws[i] = &gates[i].hw;
> +
> +		ret = devm_clk_hw_register(dev, &gates[i].hw);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register gate %u\n", i);
> +	}
> +
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
> +					  &crm->clk_data);
> +	if (ret)
> +		return ret;
> +
> +	/* Each block gets a reset device of its own, so they need distinct IDs */
> +	id = ida_alloc(&sf19a2890_periphcrm_ida, GFP_KERNEL);
> +	if (id < 0)
> +		return id;
> +
> +	ret = devm_add_action_or_reset(dev, sf19a2890_periphcrm_ida_free,
> +				       (void *)(uintptr_t)id);
> +	if (ret)
> +		return ret;
> +
> +	adev = __devm_auxiliary_device_create(dev, KBUILD_MODNAME, "reset",
> +					      (void __force *)crm->base, id);

Rather than passing the __iomem pointer, create the MMIO regmap here
and use dev_get_regmap() in the reset driver.

Brian

-- 
Brian Masney <masneyb@kernel.org>
