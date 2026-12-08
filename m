Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761998;
	b=wr00R+GL7A1hE9O9okrxtz1sMDJnHHtrI/+amsFfAboqB3LyCo3+No20pJSed5mhuk+D
	 MjWRKiKApv3D0nPbM3inlI161LpvbRz1IRG6eXKQBnTifQ66HVtTOWwiWeYOiRx6ytGPD
	 vx2INKN4gDiadEkAA6SygS5P/6Ha7jlMuh8Lo+rTqMWwA0i+Xk/SZo812WnBio7q3q6z6
	 Jmd6cm9T9PKMRZt12dMdCjzPDgZl0uLrQFINrPKFQrjpHhI1F/VA6DjkrE1PsVP/QELTB
	 lfPpw6Fq42crlfWkjSbnG5EMqJ/i9hUsZ8TaZkJtMcx+jiwnAxwXoI6IZ3dRtyVilwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761998;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tk+mql93vo09YO4OPgovgkYpG0tje8/E0nsFaArsjMY=;
	b=NSuvz7KJkuXhM9sOAhSbjQawms0CThwrpuakxUievTemWFzJyVwA558x6aIg0MnX3qxp
	 IfPJzMK9dcbX/K15AI0uW+21Q8xznYeXuz09vruST/hMbziaismA8wqINE/bpWtNN5c21
	 ZrdxYx73B+HTf0HS1jhPZQnB6kCaDCDSUJ2sLl6A67kbzJffRTO3F+9D8ZkMAuetq8IpC
	 4eSL7qSG2AP6F+rtgdKYy0r0igphiK2qMpj2ffENdODPcHyc3zo1ESOFYZPyim/hdoKsu
	 D47enhlRi2YJLQMxPCrm8kea0wib0OowoTAgTzIPpXt77WQvEx9gLRmQ38GVNqn42/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnJKa9wt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340D4606A333;
	Tue,  8 Dec 2026 20:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnJKa9wt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761998;
	b=eFFVPBtreyPm3RQRxjMkgLj5BoA/LrV/gUGeNtsOzKFuIX7lluvNQPrCXbTMiXrIR0Dm
	 Dp6Hy90AW0LHy3H49eO1TJDs0cqF3kxulpji0AucFc1kPwWokGmSDHVa3gC+JtH/kW24a
	 1AMXR9LcL/1T2foLAn1DDvnFsAeIKz+tsXxsouWTxAaIp70rrmB4ZHSbuybfSyAG/GH5u
	 3hDBfKEC6XlFD2NiFggCvEqxv/dunV54wJTi5KG+z6Dl+pfyr3P6QiSJBLYzkcEzcOBPd
	 XmL7tVEASCpBOe7kIEHfEZmpGTPqEjFhQNjqW4HEWGE2hVaLA3DtsRn0QE53IMOg/wQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761998;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tk+mql93vo09YO4OPgovgkYpG0tje8/E0nsFaArsjMY=;
	b=Ls7350Cq4PO7u2CwPQHuo7homHkk7vbU/6VPO1967Bpr6X8tJI54YI1JwWjQP0H6s5Lj
	 951qiUx/gPoQoWvluCRPMqUnJ6apgvlQWDTYIRBFJzF9+IHPcbGu2gIOR8PyLTDpsH9tq
	 6mDK+wPrCWkwrm2XkKY3KQKNiUcbFLiuu5mRlU4zVblyXT8zQb1T52Gybdr/q3GX5/IS9
	 UiRTQK2m2sHHg+qx5DW13bX0GWV3M8M+v9ZIr5rbCZajKTyxi8vzmFDodwhMiHJGPlNWd
	 wlWyZOfyCSAjle9VNdL8bzDGnCL8XdtfZEJAZactpW633liZgSk2rIcs+ZtdHcHbtcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45F081F00A04;
	Tue,  8 Dec 2026 20:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761998;
	bh=tk+mql93vo09YO4OPgovgkYpG0tje8/E0nsFaArsjMY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RnJKa9wtdOzrC1/42o+0MPAhDqOug5ni9b8yG+6zBX+x/4RhdDqUDP+HlyQFKFzWE
	 nfbDGbAgxUCj3RrfvQpY84INHkIremodx5/Wl3LzlBrMzTS/cyXKXb95GkOPTHab0q
	 fI8/cOxt/IB2Ku4BvG5Ijce06Gwg3l2tD/yGILlnKlkBGUN4sx1UGcxjgMhf9H6qrJ
	 7xj8B8sIl4GUfJtkYoelwtqwSnmbEIz3Uue1OqUWzcaUOHjgGf3/4MFV0aRl0g+nE7
	 IFzJxFJyHUiW0pTxNWm/MPpHXu014M8Te9cTEsoSI7icVxyCYxGXgti5Orom6WZrfL
	 7ZhoGzJEsXdIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8A3451554;
	Tue,  8 Dec 2026 20:33:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:14 +0000
Subject: [PATCH RFC] soc: mediatek: add MT7620 SoC information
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
Message-Id: <20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OQQrCMBBFr1Jm7WA6YK1uBQ/gVlykycREMClJr
 ELp3W1a6PL/+bw3IySOjhOcqxEiDy654OdQ7ypQVvono9NzBhLU1CRafOdjQwJTUM6bgNEo3G7
 6II2QRK0+McyEPrJxv4V+h9v1Ao+1TJ/uxSoXbpl1MjF2UXplS7Ua9pwtR895UQyE5Tv+bjKYp
 j+shcgrvQAAAA==
X-Change-ID: 20261208-mt7620-socinfo-rfc-20261208-d5af0a228d9e
To: John Crispin <john@phrozen.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>, Lee Jones <lee@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761996; l=7574;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=kyUizjP1ofq00LEzoXhR3WzJ+0MwP94LSQrpwmy6YEM=;
 b=/fljnRpAX1y4J70IKXjBmwYcV64KqBBWA2toIUfitMmIL6VcULXGOBB80IOYBapWQdRD8otH3
 7stvuPFcg+fD7uhF0IDW4qtAovG+epUCHOLcXcAe5LAB7EN74LzJiRd
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

MT7620 peripheral drivers need the package (MT7620A in BGA, MT7620N in
DRQFN) and the silicon revision to select hardware settings: the
embedded PHYs are tuned per package, and the frame engine supports TX
offloads only from ECO 5 on. Having each driver read the system
controller through its own phandle is not a good abstraction.

Register that identity on the SoC bus from drivers/soc/mediatek, keeping
the "Ralink" family and the mt7620a/mt7620n IDs the architecture code
already reports, and expose the revision as decimal "version.eco" for
soc_device_match() users.

The clock and reset driver owns the system controller platform device,
so this is a built-in initcall that shares the existing syscon regmap
instead of a competing platform driver. It runs at subsys level so the
information is there before device drivers probe.

Select the provider with SOC_MT7620 and skip the architecture's own
registration for MT7620A/N only; MT7628/MT7688 keep it. Document the
revision format and add the file to the Ralink entry in MAINTAINERS.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
The MT7620 embedded PHY driver uses soc_device_match() to select
package-specific tuning. The Ethernet driver and switch RFCs can be
reviewed separately. The link below identifies the tested provider
on top of the Ethernet RFC v2.

On a WE826-T2 the SoC bus reported soc_id mt7620a and revision 2.6.
The architecture also identified MT7620A version 2 ECO 6.

OpenAI Codex assisted with the driver integration and verification.

Link: https://github.com/dormancygrace/net-next/commit/0a85062dcca731a2dbf5ce2e5e8452cce152f3ae
---
 Documentation/ABI/testing/sysfs-devices-soc |  3 ++
 MAINTAINERS                                 |  1 +
 arch/mips/ralink/Kconfig                    |  1 +
 arch/mips/ralink/mt7620.c                   |  4 ++
 drivers/soc/mediatek/Kconfig                | 11 ++++
 drivers/soc/mediatek/Makefile               |  1 +
 drivers/soc/mediatek/mt7620-socinfo.c       | 79 +++++++++++++++++++++++++++++
 7 files changed, 100 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-devices-soc b/Documentation/ABI/testing/sysfs-devices-soc
index cb6776a4afe0..a527eba73506 100644
--- a/Documentation/ABI/testing/sysfs-devices-soc
+++ b/Documentation/ABI/testing/sysfs-devices-soc
@@ -77,6 +77,9 @@ Description:
 		Read-only attribute supported by most SoCs. Contains the SoC's
 		manufacturing revision number.
 
+		On MediaTek MT7620, the format is "version.eco", with both
+		fields in decimal (for example, "2.6" for version 2, ECO 6).
+
 What:		/sys/devices/socX/process
 Date:		January 2012
 contact:	Lee Jones <lee@kernel.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..b6331b007ae7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23415,6 +23415,7 @@ M:	Sergio Paracuellos <sergio.paracuellos@gmail.com>
 L:	linux-mips@vger.kernel.org
 S:	Maintained
 F:	arch/mips/ralink
+F:	drivers/soc/mediatek/mt7620-socinfo.c
 
 RALINK MT7621 MIPS ARCHITECTURE
 M:	Chester A. Unal <chester.a.unal@arinc9.com>
diff --git a/arch/mips/ralink/Kconfig b/arch/mips/ralink/Kconfig
index 910d059ec70b..8d7b3d40d3c1 100644
--- a/arch/mips/ralink/Kconfig
+++ b/arch/mips/ralink/Kconfig
@@ -37,6 +37,7 @@ choice
 		bool "MT7620/8"
 		select CPU_MIPSR2_IRQ_VI
 		select HAVE_PCI
+		select MT7620_SOCINFO
 		select SOC_BUS
 
 	config SOC_MT7621
diff --git a/arch/mips/ralink/mt7620.c b/arch/mips/ralink/mt7620.c
index c5f1ebce006f..9fe987dec4c8 100644
--- a/arch/mips/ralink/mt7620.c
+++ b/arch/mips/ralink/mt7620.c
@@ -198,6 +198,10 @@ static int __init mt7620_soc_dev_init(void)
 	struct soc_device *soc_dev;
 	struct soc_device_attribute *soc_dev_attr;
 
+	/* MT7620A/N identification is registered by mt7620-socinfo. */
+	if (!is_mt76x8())
+		return 0;
+
 	soc_dev_attr = kzalloc_obj(*soc_dev_attr);
 	if (!soc_dev_attr)
 		return -ENOMEM;
diff --git a/drivers/soc/mediatek/Kconfig b/drivers/soc/mediatek/Kconfig
index d7293977f06e..699c6127d5da 100644
--- a/drivers/soc/mediatek/Kconfig
+++ b/drivers/soc/mediatek/Kconfig
@@ -2,6 +2,17 @@
 #
 # MediaTek SoC drivers
 #
+config MT7620_SOCINFO
+	bool "MediaTek MT7620 SoC information" if COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	select MFD_SYSCON
+	select SOC_BUS
+	help
+	  Register the MT7620 model and silicon revision on the SoC bus.
+	  Drivers can use soc_device_match() to select package-specific
+	  settings and revision-dependent features. This is built in so
+	  the information is available before device drivers are probed.
+
 menu "MediaTek SoC drivers"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
 
diff --git a/drivers/soc/mediatek/Makefile b/drivers/soc/mediatek/Makefile
index 0665573e3c4b..e7aed673d88f 100644
--- a/drivers/soc/mediatek/Makefile
+++ b/drivers/soc/mediatek/Makefile
@@ -8,4 +8,5 @@ obj-$(CONFIG_MTK_REGULATOR_COUPLER) += mtk-regulator-coupler.o
 obj-$(CONFIG_MTK_MMSYS) += mtk-mmsys.o
 obj-$(CONFIG_MTK_MMSYS) += mtk-mutex.o
 obj-$(CONFIG_MTK_SVS) += mtk-svs.o
+obj-$(CONFIG_MT7620_SOCINFO) += mt7620-socinfo.o
 obj-$(CONFIG_MTK_SOCINFO) += mtk-socinfo.o
diff --git a/drivers/soc/mediatek/mt7620-socinfo.c b/drivers/soc/mediatek/mt7620-socinfo.c
new file mode 100644
index 000000000000..5b32273ba8c0
--- /dev/null
+++ b/drivers/soc/mediatek/mt7620-socinfo.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* MediaTek MT7620 SoC identification. */
+
+#define pr_fmt(fmt) "mt7620-socinfo: " fmt
+
+#include <linux/bitfield.h>
+#include <linux/init.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/printk.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+#include <linux/sys_soc.h>
+
+#define MT7620_CHIP_REV		0x0c
+#define MT7620_CHIP_REV_PKG	BIT(16)
+#define MT7620_CHIP_REV_VER	GENMASK(11, 8)
+#define MT7620_CHIP_REV_ECO	GENMASK(3, 0)
+
+static int __init mt7620_socinfo_init(void)
+{
+	struct soc_device_attribute *attr;
+	struct soc_device *soc_dev;
+	struct device_node *np;
+	struct regmap *sysc;
+	u32 rev;
+	int ret;
+
+	np = of_find_compatible_node(NULL, NULL, "ralink,mt7620-sysc");
+	if (!np)
+		return 0;
+
+	/* The clock/reset driver owns the syscon platform device. */
+	sysc = syscon_node_to_regmap(np);
+	of_node_put(np);
+	if (IS_ERR(sysc)) {
+		ret = PTR_ERR(sysc);
+		goto err;
+	}
+
+	ret = regmap_read(sysc, MT7620_CHIP_REV, &rev);
+	if (ret)
+		goto err;
+
+	attr = kzalloc_obj(*attr);
+	if (!attr) {
+		ret = -ENOMEM;
+		goto err;
+	}
+
+	attr->family = "Ralink";
+	attr->soc_id = rev & MT7620_CHIP_REV_PKG ? "mt7620a" : "mt7620n";
+	/* Decimal silicon version and ECO, as in the early boot banner. */
+	attr->revision = kasprintf(GFP_KERNEL, "%lu.%lu",
+				   FIELD_GET(MT7620_CHIP_REV_VER, rev),
+				   FIELD_GET(MT7620_CHIP_REV_ECO, rev));
+	if (!attr->revision) {
+		ret = -ENOMEM;
+		goto free_attr;
+	}
+
+	soc_dev = soc_device_register(attr);
+	if (IS_ERR(soc_dev)) {
+		ret = PTR_ERR(soc_dev);
+		kfree(attr->revision);
+		goto free_attr;
+	}
+
+	return 0;
+
+free_attr:
+	kfree(attr);
+err:
+	pr_err("failed to register SoC information: %d\n", ret);
+	return ret;
+}
+
+/* Supply identity before device_initcall consumers, including built-in PHYs. */
+subsys_initcall(mt7620_socinfo_init);

---
base-commit: 6a17acad11a468989c28ac09c0fcf9c39ee50827
change-id: 20261208-mt7620-socinfo-rfc-20261208-d5af0a228d9e

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


