Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961218;
	b=sZnBBMVvL0v5lwhdHnlFmnAs3hkBV0C+H4fae1QtyLqaCpxfkL2tq/2FBXO/ol0liIsn
	 x/+yThWyZdGsFy+wR5wknvDa2PBhGVg9+t9o1wyzAqa9CVgt7fLxrEv+R0m95VLfv0DLZ
	 l+HewWOE674MTiuwrDyP+ym9WXvrtomHeMopgTxX7lC/TgJv6FripYh3Vmo/089/ZbmYg
	 apXUnLvySIB69zcjhw+0mAnBa6MP144vXz26pSAd0GyrLW8mTCHGAcwOmZ/mXkjl/KPEj
	 +3Hs0KhRuRQYEAiai47j8mLIScvgXZLljtE0IS565k4IAKOnHue/9kCFHDUOS8FNXFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961218;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xLKE7LBRaPURB4pB1pE6WjSDub4tQPWTRjw1JPI9gA8=;
	b=J6Io8SMvBDB1YRPkTlipZSxH1nMcdKRUxBCT/IPLqrLYA3jDusbXX3xsk7y8G28NOIRo
	 M6UXAjeEvWWtufsl+qreCzFV09o3swX4Jm7kH3kgjGEaJ0uIk1SSa2B8qYPBeg3Mm3Ma6
	 dgsZZ9mPAJ7Ji36BISBX78N8LtUaw/StgnJsZr7hAAH/F+UfCVAfxCFVcOv5Yaii3sta1
	 ++cLVP6Usy/tmMOIPIGt4U+qxlf4MEaNpD0WKz5rin44nERwcM7d+zjdnQRqPqim0S31a
	 FmhwjxYpoyEeEYar4W8rEaMf7xyHLco6TR/MLZdA8KzjkABoFdLFwATAbHriCAM8bkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R6H/T0SH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EF9606A33C;
	Fri, 11 Dec 2026 03:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6H/T0SH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961217;
	b=oQujc9je+jUZzw9+OvudnpDpbnxXbWlmCCl0SylRs44HpKNdXi+c7MPr52cHQ12kLjNW
	 Yew8ufYRyUyPrWYO9H9tqW7VDqTFpEZEHE/RuHWqp5+OmZEMNrQR1DeL9oOFJNFj51q4u
	 WcIWWnOmncY72T5zHtpMqc3cEAFMHGYwAYxiXhEfZopGnr+Io52jJyMe4ag8WeEvHel8V
	 I2pWR8bhke00EhyW71YHmPeH35mg8YlRYjPF+9f2OnR8IyMbXL9q3qpAQeKD+t8Tgp5kx
	 NvNtpc8+Gw1qsNmI+u7ow/IjOkccZmr7MZISizyXtsmPoPguDryC3haSQSQaggNAUog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961217;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xLKE7LBRaPURB4pB1pE6WjSDub4tQPWTRjw1JPI9gA8=;
	b=d4/gdgh5xGRmr7ejrOH8i30+VMZss+9PEH4H3EKrbtSzPG4Q28TMHoTo32RaMhw7Y29H
	 2fzVm04X7bgyZSlWynfoafxh3TNJJPGy2Qy7A6AChE3YrLJOOuh5NbjnyXpX16q3Y+JF/
	 DifBSbB6eWUpx81Qn1f5W+g0FHVg7557WTXWw/Y2MGpIFfPmYAh2uToujKI6MvvUh55OM
	 LDs17dRVWbRaXUZlnU8MDcUUCtWrMmC1BG9dM/4FZ/O5ppAUPUYmZ9wJopwqx/TCjHc6i
	 L5HJwNRa7W7m7ssKcO8B6WmAzrJL9k7TkFz3Lc8VtLIn4VylxitdctT8tTKfu4MrBnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1AF81F00A11;
	Fri, 11 Dec 2026 03:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961217;
	bh=xLKE7LBRaPURB4pB1pE6WjSDub4tQPWTRjw1JPI9gA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R6H/T0SHwH+QkTRP10DrpTLGsObWZCO1PxSqGX2svGvehYVT/VQt0iBa4Dvehg/b0
	 vEoUZx9fGubbywfWiz8qZ3dvuHs8HQ7JeN0uWM4v6m+ntUnGQVK7RcKptz2VUiGY7c
	 bLxGnceFWucKFCgwZWAgBLuNlSi5mrSZkn5FlEwdRDw+8O53QTzqhmXFof7U90dFw5
	 F/QFJT+k/VII2ub3zPUD9MRSSuCcnstMuuos1CCb9FoQEJqoC2rXAy0C4HyQ2kESU6
	 y4+o7Q+t0CEr2uvTb9CCmQsz4wQY7saZGpDO1O5silVGrQ/nawwxo2ZWTh/6TFi2oW
	 24tD2pxf1pmdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22835524B9;
	Fri, 11 Dec 2026 03:53:35 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Thu, 10 Dec 2026 22:53:35 -0500
Subject: [PATCH v7 6/6] reset: Add Siflower SF19A2890 peripheral reset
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
Message-Id: <20261210-sf19a2890-sysm-v7-6-5a360dda8091@telaak.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961213; l=9687;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=OKsKsDatsTuqyMhli7OeqeWWQASAMUH8rf9gRtqSWEc=;
 b=eMsRUbQAUWX8ydqiKV+6ejiZ3D4AxR3N5H53WJGfG+Dh2uma+CNSLQdKiapzTXsQcAvKel+FG
 YWt699g360lDlXVa84blhjqmwpbdVoQ9hMJwHVK2wHv+q5bmTvg7JHO
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
Reply-To: joseph@telaak.dev
Content-Transfer-Encoding: 7bit

From: Joseph Telaak <joseph@telaak.dev>

Add a driver for the resets of the Siflower SF19A2890 peripheral clock
and reset managers. It binds to the auxiliary device that their clock
driver creates and uses the registers that driver has mapped. Where an
IP has a reset line for each of its clock domains, as the PL011 UARTs
and the PL022 SPI controller do, one reset drives all of them, since
they have to be asserted together.

Based on the reset part of the driver in Chuanhong Guo's SF19A2890
branch.

Link: https://github.com/981213/linux/commit/37c81bebaf54
Co-developed-by: Chuanhong Guo <gch981213@gmail.com>
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 MAINTAINERS                               |   1 +
 drivers/reset/Kconfig                     |  13 ++
 drivers/reset/Makefile                    |   1 +
 drivers/reset/reset-sf19a2890-periphcrm.c | 191 ++++++++++++++++++++++++++++++
 4 files changed, 206 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b48723db1451..0b8ec8b87fdb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25826,6 +25826,7 @@ F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
 F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-periph-crm.yaml
 F:	drivers/clk/siflower/clk-sf19a2890-periphcrm.c
 F:	drivers/clk/siflower/clk-sf19a2890.c
+F:	drivers/reset/reset-sf19a2890-periphcrm.c
 F:	include/dt-bindings/clock/siflower,sf19a2890-clk.h
 F:	include/dt-bindings/clock/siflower,sf19a2890-periph-crm.h
 
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..672fa4a934b8 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -295,6 +295,19 @@ config RESET_SCMI
 	  This driver uses SCMI Message Protocol to interact with the
 	  firmware controlling all the reset signals.
 
+config RESET_SF19A2890_PERIPHCRM
+	tristate "Siflower SF19A2890 peripheral reset controller"
+	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
+	depends on OF
+	select AUXILIARY_BUS
+	select REGMAP
+	default CLK_SF19A2890_PERIPHCRM
+	help
+	  Supports the resets of the peripheral clock and reset managers of
+	  the Siflower SF19A2890, one manager for each peripheral block.
+	  The driver binds to the auxiliary device that their clock driver
+	  creates, so it needs CLK_SF19A2890_PERIPHCRM to do anything.
+
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
 	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 489fafd6bbe3..d4b707505c3d 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_RESET_RASPBERRYPI) += reset-raspberrypi.o
 obj-$(CONFIG_RESET_RZG2L_USBPHY_CTRL) += reset-rzg2l-usbphy-ctrl.o
 obj-$(CONFIG_RESET_RZV2H_USB2PHY) += reset-rzv2h-usb2phy.o
 obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
+obj-$(CONFIG_RESET_SF19A2890_PERIPHCRM) += reset-sf19a2890-periphcrm.o
 obj-$(CONFIG_RESET_SIMPLE) += reset-simple.o
 obj-$(CONFIG_RESET_SKY1) += reset-sky1.o
 obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
diff --git a/drivers/reset/reset-sf19a2890-periphcrm.c b/drivers/reset/reset-sf19a2890-periphcrm.c
new file mode 100644
index 000000000000..db6b5bef30a6
--- /dev/null
+++ b/drivers/reset/reset-sf19a2890-periphcrm.c
@@ -0,0 +1,191 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Siflower SF19A2890 peripheral reset driver
+ *
+ * The peripheral clock and reset managers keep their resets in the first
+ * register of the block. Their clock driver creates an auxiliary device for
+ * them, and this driver uses the clock driver's regmap.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regmap.h>
+#include <linux/reset-controller.h>
+
+#include <dt-bindings/clock/siflower,sf19a2890-periph-crm.h>
+
+#define REG_RESET	0x0
+
+struct sf19a2890_periphrst_data {
+	/*
+	 * A reset mask that covers several bits drives the reset lines of all
+	 * the clock domains of one IP, which have to be asserted together.
+	 */
+	const u32 *masks;
+	unsigned int num_resets;
+};
+
+struct sf19a2890_periphrst {
+	struct reset_controller_dev rcdev;
+	struct regmap *regmap;
+	const u32 *masks;
+};
+
+static inline struct sf19a2890_periphrst *
+rcdev_to_periphrst(struct reset_controller_dev *rcdev)
+{
+	return container_of(rcdev, struct sf19a2890_periphrst, rcdev);
+}
+
+static int sf19a2890_periphrst_update(struct reset_controller_dev *rcdev,
+				      unsigned long id, bool assert)
+{
+	struct sf19a2890_periphrst *rst = rcdev_to_periphrst(rcdev);
+	u32 mask = rst->masks[id];
+
+	return regmap_update_bits(rst->regmap, REG_RESET, mask,
+				  assert ? mask : 0);
+}
+
+static int sf19a2890_periphrst_assert(struct reset_controller_dev *rcdev,
+				      unsigned long id)
+{
+	return sf19a2890_periphrst_update(rcdev, id, true);
+}
+
+static int sf19a2890_periphrst_deassert(struct reset_controller_dev *rcdev,
+					unsigned long id)
+{
+	return sf19a2890_periphrst_update(rcdev, id, false);
+}
+
+static int sf19a2890_periphrst_status(struct reset_controller_dev *rcdev,
+				      unsigned long id)
+{
+	struct sf19a2890_periphrst *rst = rcdev_to_periphrst(rcdev);
+	u32 reg;
+	int ret;
+
+	ret = regmap_read(rst->regmap, REG_RESET, &reg);
+	if (ret)
+		return ret;
+
+	return !!(reg & rst->masks[id]);
+}
+
+static const struct reset_control_ops sf19a2890_periphrst_ops = {
+	.assert = sf19a2890_periphrst_assert,
+	.deassert = sf19a2890_periphrst_deassert,
+	.status = sf19a2890_periphrst_status,
+};
+
+#define RST_DATA(_name)							\
+	static const struct sf19a2890_periphrst_data sf19a2890_##_name##_rst = { \
+		.masks = sf19a2890_##_name##_masks,			\
+		.num_resets = ARRAY_SIZE(sf19a2890_##_name##_masks),	\
+	}
+
+static const u32 sf19a2890_single_masks[] = { BIT(0) };
+
+RST_DATA(single);
+
+/* The two sides of an asynchronous AXI bridge */
+static const u32 sf19a2890_gmac_masks[] = { [RST_GMAC] = GENMASK(1, 0) };
+
+RST_DATA(gmac);
+
+/* The AXI slave, AXI master and platform domains */
+static const u32 sf19a2890_wlan_masks[] = { GENMASK(2, 0) };
+
+RST_DATA(wlan);
+
+/* The DWC2 controller's clock domains, then the PHY's */
+static const u32 sf19a2890_usb_masks[] = {
+	[RST_USB] = GENMASK(2, 0),
+	[RST_USB_PHY_POR] = BIT(3),
+	[RST_USB_PHY] = BIT(4),
+};
+
+RST_DATA(usb);
+
+/* The PL022's PRESETn and nSSPRST */
+static const u32 sf19a2890_spi_masks[] = { [RST_SPI] = GENMASK(5, 4) };
+
+RST_DATA(spi);
+
+/* Each PL011's PRESETn and nUARTRST */
+static const u32 sf19a2890_uart_masks[] = {
+	[RST_UART0] = BIT(0) | BIT(4),
+	[RST_UART1] = BIT(1) | BIT(5),
+	[RST_UART2] = BIT(2) | BIT(6),
+};
+
+RST_DATA(uart);
+
+static const struct of_device_id sf19a2890_periphrst_ids[] = {
+	{ .compatible = "siflower,sf19a2890-gmac-crm", .data = &sf19a2890_gmac_rst },
+	{ .compatible = "siflower,sf19a2890-gpio-crm", .data = &sf19a2890_single_rst },
+	{ .compatible = "siflower,sf19a2890-i2c-crm", .data = &sf19a2890_single_rst },
+	{ .compatible = "siflower,sf19a2890-pwm-crm", .data = &sf19a2890_single_rst },
+	{ .compatible = "siflower,sf19a2890-rf-crm", .data = &sf19a2890_wlan_rst },
+	{ .compatible = "siflower,sf19a2890-spi-crm", .data = &sf19a2890_spi_rst },
+	{ .compatible = "siflower,sf19a2890-timer-crm", .data = &sf19a2890_single_rst },
+	{ .compatible = "siflower,sf19a2890-uart-crm", .data = &sf19a2890_uart_rst },
+	{ .compatible = "siflower,sf19a2890-usb-crm", .data = &sf19a2890_usb_rst },
+	{ .compatible = "siflower,sf19a2890-wdt-crm", .data = &sf19a2890_single_rst },
+	{ .compatible = "siflower,sf19a2890-wlan24-crm", .data = &sf19a2890_wlan_rst },
+	{ .compatible = "siflower,sf19a2890-wlan5-crm", .data = &sf19a2890_wlan_rst },
+	{ /* sentinel */ }
+};
+
+static int sf19a2890_periphrst_probe(struct auxiliary_device *adev,
+				     const struct auxiliary_device_id *id)
+{
+	const struct sf19a2890_periphrst_data *data;
+	const struct of_device_id *match;
+	struct sf19a2890_periphrst *rst;
+	struct device *dev = &adev->dev;
+
+	/* The OF node is the parent's, so device_get_match_data() cannot be used */
+	match = of_match_node(sf19a2890_periphrst_ids, dev->of_node);
+	if (!match)
+		return -ENODEV;
+	data = match->data;
+
+	rst = devm_kzalloc_obj(dev, *rst);
+	if (!rst)
+		return -ENOMEM;
+
+	rst->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!rst->regmap)
+		return -ENODEV;
+
+	rst->masks = data->masks;
+	rst->rcdev.owner = THIS_MODULE;
+	rst->rcdev.nr_resets = data->num_resets;
+	rst->rcdev.ops = &sf19a2890_periphrst_ops;
+	rst->rcdev.of_node = dev->of_node;
+	rst->rcdev.dev = dev;
+
+	return devm_reset_controller_register(dev, &rst->rcdev);
+}
+
+static const struct auxiliary_device_id sf19a2890_periphrst_aux_ids[] = {
+	{ .name = "clk_sf19a2890_periphcrm.reset" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(auxiliary, sf19a2890_periphrst_aux_ids);
+
+static struct auxiliary_driver sf19a2890_periphrst_driver = {
+	.probe = sf19a2890_periphrst_probe,
+	.id_table = sf19a2890_periphrst_aux_ids,
+};
+module_auxiliary_driver(sf19a2890_periphrst_driver);
+
+MODULE_AUTHOR("Chuanhong Guo <gch981213@gmail.com>");
+MODULE_AUTHOR("Joseph Telaak <joseph@telaak.dev>");
+MODULE_DESCRIPTION("Siflower SF19A2890 peripheral reset driver");
+MODULE_LICENSE("GPL");

-- 
Git-155)


