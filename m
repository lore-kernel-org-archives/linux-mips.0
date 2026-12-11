Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961218;
	b=Awpq7Cxyiy+A8FdENEt0kHsYP+fJVcw7JZlJrGJJ8xgtxsZl4Iv686Ptn81CxbLHDoes
	 Ql2cM5XivEz6S6U1o5xI3YbZ07iYpgF4gLLJhNnCpdkSqc/JdoUozTJNI4SjY343GArAd
	 vugrxK3zOF3NnZX3/VEt+9PBFKQwCbJotrIcnpwTZIaj3Rs+JGhzRkt53vQK12Qbz87jD
	 dJttb1SElSAbjij9waRm+X44x9s/NAx0qqV77QF9CVhhw/lRWRADKFvpQ6nSEj4I6pivF
	 +ARWGKtZ1hzjym5HlTrVJeeW0NarHAiTh5DJa/sFealANkVIiFwHhJANHXRB3InvvcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961218;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=21Z3jv6cO8YYIgPkrGl4B9g50xfrpNn9XW0go/K+7O4=;
	b=PVW/xb/uZjoV/48rbpYPP2c2doD19xTNLMPB4oq+QUm76e4vPOLNPrqWBtP8uPxwGuUB
	 IieSgD+1lh9AtMkxZEYuPgCPB0T8wU9WS0vU6dIJrjG/vag+JpQfYj/8cX42TDvcBWKCZ
	 TRWZSYrY6W1siFVrqFPv3ZyqM73jLhOZ6KCGlQFXVB2+2nyckftPhBMIHVqdQuUvX96om
	 UNG098FypQimguJzJPkIDpWj6GPV5PeCixQf2Rt2o2Qa0bV9A6zXEe162r055H9gnonFr
	 umWswhM97QReZCmLpm2I1iPx5bPWGpub1d34WnLE7LJ/IsBPAAXsuRNEyzxlW0zDz0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK5UVVEi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10E1606A6AE;
	Fri, 11 Dec 2026 03:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK5UVVEi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961218;
	b=ioQ4FOnUvDL2Oa4h4OHWAVp+F2LzKbtPYn+HaxH9uZ4keQw2WxA4ul8V7CgudRSVJDLX
	 txACbnzI/gPSldpCLI9X9I9F4QIL1Qm6hssnn03TuWEb2q70nTNEtt3s1vWktt9NAUEgh
	 CNQLgiY8Jt2qQXDzeAptdluomMUjuz5f2FYRh8ENyHBpdcQEeKGgSZ4PJ2O6GmrXF0CCU
	 hG+7+J3Nx4fOGynVtYArIrMZUC2eWxQ6lriSIuD/oISG+2IuTu+UDyNh/7PMuqFDmXGKi
	 mOfkXexFlqwBLvc/J9J70yvZX23rli9ws5sEWbQrQYeHvSITPyey0prU7ay4W2pmQ9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961218;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=21Z3jv6cO8YYIgPkrGl4B9g50xfrpNn9XW0go/K+7O4=;
	b=Y5esWkJ3QF3larig/vcggCa1YLjL7FKhQWc0frocvSqkCm/GaqsKCefsN4L6vEcIZXXn
	 fuRo3CPI82w1za7P9CxkDjW+0KCwX7qK+6wc7LAuknsZvTWKVehpyd7LRBG/jcXjsv3Qk
	 +w30lpo3gEqfIpQc6nVIfwsEBUxMvGbvjlD4jBV0lxl/xuE2QQ32RwpgPXZZEsUNDLdyF
	 1+Y091z2e62mZ+No+Pw8SpElOTaLtXd/uZsvNVw8qBN8PztKNqa/SK4kA7l5WAwVywiVy
	 p4haSHriP0mJRcx1GhfUxu9NUOefpTOlkdMo4jD1vnhSwRgqn/l5+8gNdyLzYnmiIXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F02031F00A06;
	Fri, 11 Dec 2026 03:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961218;
	bh=21Z3jv6cO8YYIgPkrGl4B9g50xfrpNn9XW0go/K+7O4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CK5UVVEilu11/xPscWadQqxPm4wAgsAU1SWadcHy3qeYMVJhEouJjpXTBm7twdoLY
	 SrLyONua/MkoIwsQV4xMp1GZzA5qZ9p6ynMWc8TvQC0xxgx+BmgH55kR/OSmzgFbJS
	 YrE0F6jLLhsrF3cVjlLhwFP/foaI0PP8ecTRnnyVPE9ggePiZFR3Fmq7KxfaaHWmBw
	 N0zMEdyyiJmdKe7k8rLSp1qrs/RiNmIy3ihFbmXAuyoiNQoz6mQ8BcFCQFZPGsxC1T
	 VBnF+42pjjiEQH9I5Jn+odemxd0907AB5n+kjOD3dAae8n0m8fqrbxQJ/bhlguIReZ
	 J630B8SFn8z6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E80E1524B5;
	Fri, 11 Dec 2026 03:53:34 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Thu, 10 Dec 2026 22:53:34 -0500
Subject: [PATCH v7 5/6] clk: siflower: Add SF19A2890 peripheral clock
 driver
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
Message-Id: <20261210-sf19a2890-sysm-v7-5-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
In-Reply-To: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Chuanhong Guo <gch981213@gmail.com>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961213; l=13602;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=KklA/L2eT4lxX0tH8XKLRCdtfpjDNbUT7peYxh6I6y8=;
 b=30w79TEgY2VxMQIkA2F2lzVz6Mf3EiklLSnqk/24iESfw3X1Pn97Y1ZGQu9T/+HeqmwMPbbPD
 +96m4aNjOvBAEVq1lI3oQeeRoW2OaaqGMC48w0ZgGjBsH6arrUt1C4A
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
Reply-To: joseph@telaak.dev
Content-Transfer-Encoding: 7bit

From: Joseph Telaak <joseph@telaak.dev>

Each peripheral block of the Siflower SF19A2890 has a clock and reset
manager with the block's clock gates, its resets and a bus output enable
that the block needs to answer bus requests. Add a driver for the clock
gates. It turns the bus output on with the first gate and off with the
last, and leaves the resets to a reset driver, through an auxiliary
device.

Based on the driver in Chuanhong Guo's SF19A2890 branch, which handled
the resets too and described each block's bits with properties.

Link: https://github.com/981213/linux/commit/37c81bebaf54
Co-developed-by: Chuanhong Guo <gch981213@gmail.com>
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 MAINTAINERS                                    |   1 +
 drivers/clk/siflower/Kconfig                   |  13 +
 drivers/clk/siflower/Makefile                  |   1 +
 drivers/clk/siflower/clk-sf19a2890-periphcrm.c | 321 +++++++++++++++++++++++++
 4 files changed, 336 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 47cfc9316ae0..b48723db1451 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25824,6 +25824,7 @@ L:	linux-clk@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
 F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-periph-crm.yaml
+F:	drivers/clk/siflower/clk-sf19a2890-periphcrm.c
 F:	drivers/clk/siflower/clk-sf19a2890.c
 F:	include/dt-bindings/clock/siflower,sf19a2890-clk.h
 F:	include/dt-bindings/clock/siflower,sf19a2890-periph-crm.h
diff --git a/drivers/clk/siflower/Kconfig b/drivers/clk/siflower/Kconfig
index ad1b04b4bb9b..590f266ca68d 100644
--- a/drivers/clk/siflower/Kconfig
+++ b/drivers/clk/siflower/Kconfig
@@ -9,3 +9,16 @@ config CLK_SF19A2890
 	  and the muxes and dividers that feed the CPU, the buses and the
 	  peripherals. The GIC timer runs from the CPU clock, so a kernel
 	  for this SoC needs it built in.
+
+config CLK_SF19A2890_PERIPHCRM
+	bool "Clock driver for Siflower SF19A2890 peripherals"
+	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
+	default MACH_SIFLOWER_MIPS
+	select AUXILIARY_BUS
+	select REGMAP_MMIO
+	select RESET_CONTROLLER
+	help
+	  Supports the clocks of the peripheral clock and reset managers of
+	  the Siflower SF19A2890. Each peripheral block has one, with its
+	  clock gates, its resets and the bus output enable it needs to
+	  answer bus requests. The resets have a driver of their own.
diff --git a/drivers/clk/siflower/Makefile b/drivers/clk/siflower/Makefile
index 3f4d689f7d9b..c4f4e0b8820d 100644
--- a/drivers/clk/siflower/Makefile
+++ b/drivers/clk/siflower/Makefile
@@ -1,2 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_CLK_SF19A2890) += clk-sf19a2890.o
+obj-$(CONFIG_CLK_SF19A2890_PERIPHCRM) += clk-sf19a2890-periphcrm.o
diff --git a/drivers/clk/siflower/clk-sf19a2890-periphcrm.c b/drivers/clk/siflower/clk-sf19a2890-periphcrm.c
new file mode 100644
index 000000000000..c41d214d9621
--- /dev/null
+++ b/drivers/clk/siflower/clk-sf19a2890-periphcrm.c
@@ -0,0 +1,321 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Siflower SF19A2890 peripheral clock and reset manager driver.
+ *
+ * Each managed block has three registers:
+ *   RESET    at base + 0x0  - per-peripheral reset bitmasks
+ *   CLK_GATE at base + 0x4  - one bit per clock gate
+ *   BOE      at base + 0xc  - shared Bus Output Enable; bits [1:0] must be set
+ *                             for any APB peripheral in the block to respond
+ *
+ * The resets are left to the reset driver, through an auxiliary device that
+ * shares this driver's regmap.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/clk-provider.h>
+#include <linux/device-id/of.h>
+#include <linux/idr.h>
+#include <linux/io.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/siflower,sf19a2890-periph-crm.h>
+
+#define REG_CLK_GATE	0x4
+#define REG_BOE		0xc
+#define BOE_EN		GENMASK(1, 0)
+
+struct sf19a2890_periphcrm_gate {
+	const char *name;
+	u8 bit;
+	unsigned long flags;
+};
+
+struct sf19a2890_periphcrm_data {
+	const struct sf19a2890_periphcrm_gate *gates;
+	unsigned int num_gates;
+};
+
+struct sf19a2890_periphcrm {
+	void __iomem *base;
+	spinlock_t lock;	/* serializes gate and BOE updates */
+	u32 valid_gates;	/* the gates the block has */
+	struct clk_hw_onecell_data clk_data;
+};
+
+struct sf19a2890_periphclk {
+	struct sf19a2890_periphcrm *crm;
+	struct clk_hw hw;
+	u32 idx;
+};
+
+static inline struct sf19a2890_periphclk *hw_to_periphclk(struct clk_hw *hw)
+{
+	return container_of(hw, struct sf19a2890_periphclk, hw);
+}
+
+static int sf19a2890_periphclk_enable(struct clk_hw *hw)
+{
+	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
+	struct sf19a2890_periphcrm *crm = gate->crm;
+	u32 reg;
+
+	guard(spinlock_irqsave)(&crm->lock);
+	reg = readl(crm->base + REG_CLK_GATE);
+	writel(reg | BIT(gate->idx), crm->base + REG_CLK_GATE);
+	writel(BOE_EN, crm->base + REG_BOE);
+
+	return 0;
+}
+
+static void sf19a2890_periphclk_disable(struct clk_hw *hw)
+{
+	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
+	struct sf19a2890_periphcrm *crm = gate->crm;
+	u32 reg;
+
+	guard(spinlock_irqsave)(&crm->lock);
+	reg = readl(crm->base + REG_CLK_GATE);
+	reg &= ~BIT(gate->idx);
+	writel(reg, crm->base + REG_CLK_GATE);
+	/* The bus output goes off with the block's last gate */
+	if (!(reg & crm->valid_gates))
+		writel(0, crm->base + REG_BOE);
+}
+
+static int sf19a2890_periphclk_is_enabled(struct clk_hw *hw)
+{
+	struct sf19a2890_periphclk *gate = hw_to_periphclk(hw);
+	struct sf19a2890_periphcrm *crm = gate->crm;
+
+	return !!(readl(crm->base + REG_CLK_GATE) & BIT(gate->idx));
+}
+
+static const struct clk_ops sf19a2890_periphclk_ops = {
+	.enable = sf19a2890_periphclk_enable,
+	.disable = sf19a2890_periphclk_disable,
+	.is_enabled = sf19a2890_periphclk_is_enabled,
+};
+
+#define GATE(_name, _bit, _flags) { .name = _name, .bit = _bit, .flags = _flags }
+
+#define CRM_DATA(_g)							\
+	{								\
+		.gates = sf19a2890_##_g##_gates,			\
+		.num_gates = ARRAY_SIZE(sf19a2890_##_g##_gates),	\
+	}
+
+static const struct sf19a2890_periphcrm_gate sf19a2890_gmac_gates[] = {
+	[CLK_GMAC_BUS] = GATE("gate_gmac", 0, 0),
+	[CLK_GMAC_REG] = GATE("gate_gmac_pclk", 1, 0),
+	[CLK_GMAC_TX_REF] = GATE("gate_gmac_byp_ref", 2, 0),
+	[CLK_GMAC_TSU] = GATE("gate_ethtsu", 3, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_gmac_crm =
+	CRM_DATA(gmac);
+
+static const struct sf19a2890_periphcrm_gate sf19a2890_wlan24_gates[] = {
+	[CLK_WLAN24_AXIS] = GATE("gate_wlan24_axis", 0, 0),
+	[CLK_WLAN24_AXIM] = GATE("gate_wlan24_axim", 1, 0),
+	[CLK_WLAN24_PLF] = GATE("gate_wlan24_plf", 2, 0),
+};
+
+static const struct sf19a2890_periphcrm_gate sf19a2890_wlan5_gates[] = {
+	[CLK_WLAN5_AXIS] = GATE("gate_wlan5_axis", 0, 0),
+	[CLK_WLAN5_AXIM] = GATE("gate_wlan5_axim", 1, 0),
+	[CLK_WLAN5_PLF] = GATE("gate_wlan5_plf", 2, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_wlan24_crm =
+	CRM_DATA(wlan24);
+
+static const struct sf19a2890_periphcrm_data sf19a2890_wlan5_crm =
+	CRM_DATA(wlan5);
+
+static const struct sf19a2890_periphcrm_gate sf19a2890_rf_gates[] = {
+	[CLK_RF_TEST] = GATE("gate_rf_dft", 0, 0),
+	[CLK_RF_AXIS] = GATE("gate_rf_axis", 1, 0),
+	[CLK_RF_BOOT] = GATE("gate_rf_boot", 2, 0),
+	[CLK_RF_LP] = GATE("gate_rf_lp", 3, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_rf_crm =
+	CRM_DATA(rf);
+
+/*
+ * The dwc2 binding has no clock for the controller's AXI master port, so
+ * nothing would keep usb_axim on, and gating it while the controller is busy
+ * stalls the bus and hangs the SoC. It can stop being critical once the
+ * binding takes that clock.
+ */
+static const struct sf19a2890_periphcrm_gate sf19a2890_usb_gates[] = {
+	[CLK_USB] = GATE("gate_usb", 0, 0),
+	[CLK_USB_AXIM] = GATE("gate_usb_axim", 2, CLK_IS_CRITICAL),
+	[CLK_USB_PHY_REF] = GATE("gate_usbphy_ref", 3, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_usb_crm =
+	CRM_DATA(usb);
+
+static const struct sf19a2890_periphcrm_gate sf19a2890_spi_gates[] = {
+	[CLK_SPI_APB] = GATE("gate_spi_apb", 4, 0),
+	[CLK_SPI_SSP] = GATE("gate_spi_ssp", 5, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_spi_crm =
+	CRM_DATA(spi);
+
+/* UART0 carries the console from the bootloader on */
+static const struct sf19a2890_periphcrm_gate sf19a2890_uart_gates[] = {
+	[CLK_UART0_APB] = GATE("gate_uart0_apb", 0, CLK_IS_CRITICAL),
+	[CLK_UART1_APB] = GATE("gate_uart1_apb", 1, 0),
+	[CLK_UART2_APB] = GATE("gate_uart2_apb", 2, 0),
+	[CLK_UART0] = GATE("gate_uart0", 4, CLK_IS_CRITICAL),
+	[CLK_UART1] = GATE("gate_uart1", 5, 0),
+	[CLK_UART2] = GATE("gate_uart2", 6, 0),
+};
+
+static const struct sf19a2890_periphcrm_data sf19a2890_uart_crm =
+	CRM_DATA(uart);
+
+#define SINGLE_CRM(_name)						\
+	static const struct sf19a2890_periphcrm_gate sf19a2890_##_name##_gates[] = { \
+		GATE("gate_" #_name, 0, 0),				\
+	};								\
+	static const struct sf19a2890_periphcrm_data sf19a2890_##_name##_crm = \
+		CRM_DATA(_name)
+
+SINGLE_CRM(i2c0);
+SINGLE_CRM(pwm);
+SINGLE_CRM(timer);
+SINGLE_CRM(wdt);
+SINGLE_CRM(gpio);
+
+static const struct regmap_config sf19a2890_periphcrm_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = REG_BOE,
+};
+
+static DEFINE_IDA(sf19a2890_periphcrm_ida);
+
+static void sf19a2890_periphcrm_ida_free(void *data)
+{
+	ida_free(&sf19a2890_periphcrm_ida, (uintptr_t)data);
+}
+
+static int sf19a2890_periphcrm_probe(struct platform_device *pdev)
+{
+	const struct sf19a2890_periphcrm_data *data;
+	struct sf19a2890_periphclk *gates;
+	struct sf19a2890_periphcrm *crm;
+	struct device *dev = &pdev->dev;
+	struct auxiliary_device *adev;
+	struct regmap *regmap;
+	unsigned int i;
+	int ret, id;
+
+	data = device_get_match_data(dev);
+	if (!data)
+		return -EINVAL;
+
+	crm = devm_kzalloc_flex(dev, *crm, clk_data.hws, data->num_gates);
+	if (!crm)
+		return -ENOMEM;
+
+	crm->clk_data.num = data->num_gates;
+
+	gates = devm_kzalloc_objs(dev, *gates, data->num_gates);
+	if (!gates)
+		return -ENOMEM;
+
+	crm->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(crm->base))
+		return PTR_ERR(crm->base);
+
+	/* For the reset driver, which finds it with dev_get_regmap() */
+	regmap = devm_regmap_init_mmio(dev, crm->base,
+				       &sf19a2890_periphcrm_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	spin_lock_init(&crm->lock);
+
+	for (i = 0; i < data->num_gates; i++)
+		crm->valid_gates |= BIT(data->gates[i].bit);
+
+	for (i = 0; i < data->num_gates; i++) {
+		const struct clk_parent_data parent = { .index = i };
+		struct clk_init_data init = {
+			.name = data->gates[i].name,
+			.ops = &sf19a2890_periphclk_ops,
+			.parent_data = &parent,
+			.num_parents = 1,
+			.flags = data->gates[i].flags,
+		};
+
+		gates[i].crm = crm;
+		gates[i].idx = data->gates[i].bit;
+		gates[i].hw.init = &init;
+		crm->clk_data.hws[i] = &gates[i].hw;
+
+		ret = devm_clk_hw_register(dev, &gates[i].hw);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to register gate %u\n", i);
+	}
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
+					  &crm->clk_data);
+	if (ret)
+		return ret;
+
+	/* Each block gets a reset device of its own, so they need distinct IDs */
+	id = ida_alloc(&sf19a2890_periphcrm_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	ret = devm_add_action_or_reset(dev, sf19a2890_periphcrm_ida_free,
+				       (void *)(uintptr_t)id);
+	if (ret)
+		return ret;
+
+	adev = __devm_auxiliary_device_create(dev, KBUILD_MODNAME, "reset",
+					      NULL, id);
+	if (!adev)
+		return dev_err_probe(dev, -ENODEV, "failed to create the reset device\n");
+
+	return 0;
+}
+
+static const struct of_device_id sf19a2890_periphcrm_dt_ids[] = {
+	{ .compatible = "siflower,sf19a2890-gmac-crm", .data = &sf19a2890_gmac_crm },
+	{ .compatible = "siflower,sf19a2890-gpio-crm", .data = &sf19a2890_gpio_crm },
+	{ .compatible = "siflower,sf19a2890-i2c-crm", .data = &sf19a2890_i2c0_crm },
+	{ .compatible = "siflower,sf19a2890-pwm-crm", .data = &sf19a2890_pwm_crm },
+	{ .compatible = "siflower,sf19a2890-rf-crm", .data = &sf19a2890_rf_crm },
+	{ .compatible = "siflower,sf19a2890-spi-crm", .data = &sf19a2890_spi_crm },
+	{ .compatible = "siflower,sf19a2890-timer-crm", .data = &sf19a2890_timer_crm },
+	{ .compatible = "siflower,sf19a2890-uart-crm", .data = &sf19a2890_uart_crm },
+	{ .compatible = "siflower,sf19a2890-usb-crm", .data = &sf19a2890_usb_crm },
+	{ .compatible = "siflower,sf19a2890-wdt-crm", .data = &sf19a2890_wdt_crm },
+	{ .compatible = "siflower,sf19a2890-wlan24-crm", .data = &sf19a2890_wlan24_crm },
+	{ .compatible = "siflower,sf19a2890-wlan5-crm", .data = &sf19a2890_wlan5_crm },
+	{ /* sentinel */ }
+};
+
+static struct platform_driver sf19a2890_periphcrm_driver = {
+	.probe	= sf19a2890_periphcrm_probe,
+	.driver = {
+		.name			= "sf19a2890-periph-crm",
+		.of_match_table		= sf19a2890_periphcrm_dt_ids,
+		.suppress_bind_attrs	= true,
+	},
+};
+builtin_platform_driver(sf19a2890_periphcrm_driver);

-- 
Git-155)


