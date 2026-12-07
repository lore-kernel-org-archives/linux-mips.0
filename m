Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643631;
	b=CZCJhsh3dj/WIEE59G/kkdLSZkVxRX2oS78ZrcKyzdv0kgF++PiK1BDwL/bMafWesOfT
	 TfKv77vV5z7AUW2LNEG3wRIlmFXfO2oTBqkkPind2NSyPEtTpzhtRswbf5kM9YcxaiqSL
	 K0L5rVk3uNDrJLXJGGc1kTM1da/AflOAM4D4Q92AZorFIdGOXExeGCHMiwDKzyn0ge+h6
	 8BQ3fvnanQI6BMjwXHTkZOsHFEYa3LfCofSrg44Gy2seZf5gfEieDBq5wvbmzk2pdb16c
	 +GZgMz52soUUFb9lHUl/cU5Dq0VUlUIiOulVjj8Q8R94xP9QIOYhhgDcqVtXcMM9JcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G6Dwl4R1LkkEcQ+ycrXW2symQ+/VRmvfN4DrWoj6/ss=;
	b=oXpp+uPLvTNpxJg0F10LGM8J9qDRrrOQDEfF2P9d282aLH5BuUAt1oTJ6suSA5/pX3fi
	 WrCCiX4VUyz5LYAo9CfxMD1nACV9QXf6SrClLw7FMoeWnejmm9xu1n+fIA2uBscN+nCuz
	 Pw++PotPawyatfLL7bTnZDqLPjroX8kPH7Oh+40N/tGyDDwmSW85GxPntwkDos3GMve/I
	 7pUlGIh4Bdo+olrNk71SXxuI61oV4nQygyXw3K2tOdC9fauxdBJ+8tVdnXnC1izYrobt+
	 g+YLKuA66UV0sWwxgtTj9wsptdD6XXOHxdu8MsuQ6vPBsemaqbPt/B59u/MKNX78CLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwAeJMct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C4F606A333;
	Mon,  7 Dec 2026 11:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwAeJMct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CC81F00A1B;
	Mon,  7 Dec 2026 11:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643631;
	bh=G6Dwl4R1LkkEcQ+ycrXW2symQ+/VRmvfN4DrWoj6/ss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WwAeJMctXMieRm4u5PMV9iZRFYBMxzApi1/1jOlRIIQ5f5qqiPGH4GQ+1KAMQK0gc
	 Hx8RwWLQ0u9X0rSUMPoRFvXJCUUUoU1aaztgeWvEACBgUPt5MtS5zTT2YtylFAo42l
	 xYNey5vB6fa7CCP06vFnG9nzQ7zgpAjHSUk/cJk0sYIGD8QPGl5ijf2uZKUsYSpl8F
	 sQUKqoI2xfmpruiNhYQUanNgKluo/sdnTPc7nL88VlIHeIFlS5/t56GlIUsem7ZM6I
	 +iq5kn13k5yjMwjwoBLmzMZehD4KyCS3uB46Z1b3Z2XlOe/5PM7VAuT/jGJyiM7JcV
	 A8d397UPEO4rw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 21/30] MIPS: PCI: xtalk-bridge: take the board part number from the L1
Date: Mon,  7 Dec 2026 12:39:35 +0100
Message-ID: <d0b08cc11a8463bf04ff8cd61cf0821056190ae7.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An XBridge answers nothing on the b_nic 1-wire pin, so
bridge_get_partnum() finds no PROM and the probe defers forever. Stop
waiting on XBridge and PIC widgets and match the part numbers listed in
the platform data instead. On Bedrock hubs ip27-xtalk.c lists every
board the L1 knows, as which one carries the widget is undocumented.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/sn/l1.h              |  1 +
 arch/mips/pci/pci-xtalk-bridge.c           | 32 ++++++++-
 arch/mips/sgi-ip27/ip27-l1.c               | 83 ++++++++++++++++++++++
 arch/mips/sgi-ip27/ip27-xtalk.c            |  4 ++
 include/linux/platform_data/xtalk-bridge.h |  2 +
 5 files changed, 120 insertions(+), 2 deletions(-)

diff --git a/arch/mips/include/asm/sn/l1.h b/arch/mips/include/asm/sn/l1.h
index e61935e2fac8..96c9f48ca0d7 100644
--- a/arch/mips/include/asm/sn/l1.h
+++ b/arch/mips/include/asm/sn/l1.h
@@ -10,5 +10,6 @@
 #include <linux/types.h>
 
 int l1_exec_command(const char *cmd);
+const char * const *l1_read_board_partnums(void);
 
 #endif /* __ASM_SN_L1_H */
diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index 3db0952788b5..4682fa0d2eaf 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -685,6 +685,26 @@ static const struct {
 	BRIDGE_BOARD_SETUP("030-1707-", bridge_setup_ip34_fuel_sysboard),
 };
 
+/*
+ * The platform may know the part numbers of every board in the chassis but
+ * not which board carries this widget; take the first one the table above
+ * knows.
+ */
+static int bridge_pdata_partnum(const char * const *partnums, char *partnum,
+				size_t len)
+{
+	int i;
+
+	for (; partnums && *partnums; partnums++)
+		for (i = 0; i < ARRAY_SIZE(bridge_ioc3_devid); i++)
+			if (!strncmp(*partnums, bridge_ioc3_devid[i].match,
+				     strlen(bridge_ioc3_devid[i].match)))
+				return strscpy(partnum, *partnums, len) < 0 ?
+				       -E2BIG : 0;
+
+	return -ENODEV;
+}
+
 static void bridge_setup_board(struct bridge_controller *bc, char *partnum)
 {
 	int i;
@@ -1008,8 +1028,16 @@ static int bridge_probe(struct platform_device *pdev)
 	int err;
 
 	/* get part number from one wire prom */
-	if (bridge_get_partnum(virt_to_phys((void *)bd->bridge_addr), partnum))
-		return -EPROBE_DEFER; /* not available yet */
+	if (bridge_get_partnum(virt_to_phys((void *)bd->bridge_addr),
+			       partnum)) {
+		/* Only a classic Bridge waits for its 1-wire PROM. */
+		if (!bd->is_xbridge && !bd->is_pic)
+			return -EPROBE_DEFER; /* not available yet */
+
+		if (bridge_pdata_partnum(bd->partnums, partnum,
+					 sizeof(partnum)))
+			partnum[0] = '\0';
+	}
 
 	parent = irq_get_default_domain();
 	if (!parent)
diff --git a/arch/mips/sgi-ip27/ip27-l1.c b/arch/mips/sgi-ip27/ip27-l1.c
index f445331c853c..78778fcbef63 100644
--- a/arch/mips/sgi-ip27/ip27-l1.c
+++ b/arch/mips/sgi-ip27/ip27-l1.c
@@ -664,6 +664,89 @@ static int l1_get_brick_ethernet_address(nasid_t nasid, u8 *enaddr)
 	return is_valid_ether_addr(enaddr) ? 0 : -EINVAL;
 }
 
+/*
+ * The L1 stores SGI assembly numbers with underscores where the printed
+ * form has dashes: "030_1707_003" for "030-1707-003".
+ */
+static int l1_get_board_partnum(nasid_t nasid, unsigned int component,
+				char *buf, size_t len)
+{
+	size_t iapos, ialen, fieldlen, i;
+	u8 *ia;
+	int rc;
+
+	rc = l1_read_board_ia(nasid, L1_TYPE_L1, component, &ia, &ialen);
+	if (rc)
+		return rc;
+
+	if (ia[1] < 2 || ia[1] * 8UL > ialen)
+		return -EINVAL;
+
+	/* skip the fixed part, then mfg, product, serial */
+	iapos = 6;
+	iapos = ia_skip(ia, iapos, ialen);
+	iapos = ia_skip(ia, iapos, ialen);
+	iapos = ia_skip(ia, iapos, ialen);
+
+	if (iapos >= ialen || (ia[iapos] >> IA_TYPE_SHIFT) != IA_TYPE_ASCII)
+		return -EINVAL;
+
+	fieldlen = ia[iapos] & IA_LENGTH_MASK;
+	if (fieldlen == 0 || iapos + 1 + fieldlen > ialen || fieldlen >= len)
+		return -EINVAL;
+
+	iapos++;
+	for (i = 0; i < fieldlen; i++)
+		buf[i] = ia[iapos + i] == '_' ? '-' : ia[iapos + i];
+	buf[fieldlen] = '\0';
+
+	return 0;
+}
+
+/*
+ * Which L1 EEPROM component id carries which board is undocumented and
+ * differs from machine to machine, so every id is read. Part numbers
+ * cannot change at runtime, so that happens once.
+ */
+#define L1_BOARD_COMPONENT_MAX	8
+#define L1_PARTNUM_SIZE		24
+static char l1_partnum[L1_BOARD_COMPONENT_MAX][L1_PARTNUM_SIZE];
+static const char *l1_partnums[L1_BOARD_COMPONENT_MAX + 1];
+static bool l1_partnums_read;
+
+/* Returns the part numbers the L1 knows, NULL-terminated. */
+const char * const *l1_read_board_partnums(void)
+{
+	unsigned int component, n = 0;
+	int rc;
+
+	mutex_lock(&l1_ia_mutex);
+
+	if (l1_partnums_read)
+		goto out;
+
+	for (component = 0; component < L1_BOARD_COMPONENT_MAX; component++) {
+		rc = l1_get_board_partnum(get_nasid(), component,
+					  l1_partnum[n], L1_PARTNUM_SIZE);
+		if (rc) {
+			pr_debug("l1: component %u: no part number (%d)\n",
+				 component, rc);
+			continue;
+		}
+
+		pr_debug("l1: component %u: part number %s\n",
+			 component, l1_partnum[n]);
+		l1_partnums[n] = l1_partnum[n];
+		n++;
+	}
+	l1_partnums_read = true;
+
+out:
+	mutex_unlock(&l1_ia_mutex);
+
+	return l1_partnums;
+}
+
 static u8 ip27_l1_mac_addr[ETH_ALEN];
 static bool ip27_l1_mac_addr_valid;
 static bool ip27_l1_mac_addr_tried;
diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 672308a08aef..e956183d1a3e 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -15,6 +15,7 @@
 #include <asm/sn/addrs.h>
 #include <asm/sn/types.h>
 #include <asm/sn/klconfig.h>
+#include <asm/sn/l1.h>
 #include <asm/pci/bridge.h>
 #include <asm/xtalk/xtalk.h>
 
@@ -106,6 +107,9 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 	bd->masterwid	= masterwid;
 	bd->is_xbridge	= type == XTALK_XBRIDGE;
 	bd->is_pic	= type == XTALK_PIC_BUS0 || type == XTALK_PIC_BUS1;
+	/* On a Bedrock hub, an XBridge or PIC takes its board from the L1. */
+	if (system_is_ip35 && type != XTALK_BRIDGE)
+		bd->partnums = l1_read_board_partnums();
 
 	/* Split a PIC's window at bus 1 or its resource request fails. */
 	bd->mem.name	= "Bridge PCI MEM";
diff --git a/include/linux/platform_data/xtalk-bridge.h b/include/linux/platform_data/xtalk-bridge.h
index 185e11be0cc3..d5c74492fe67 100644
--- a/include/linux/platform_data/xtalk-bridge.h
+++ b/include/linux/platform_data/xtalk-bridge.h
@@ -23,6 +23,8 @@ struct xtalk_bridge_platform_data {
 	int	masterwid;
 	bool	is_xbridge;
 	bool	is_pic;
+	/* NULL-terminated board part numbers, for a widget with no 1-wire PROM */
+	const char * const *partnums;
 };
 
 #endif /* PLATFORM_DATA_XTALK_BRIDGE_H */
-- 
2.47.3

