Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732590;
	b=H2yShaFrW5zyFHm5Y0PEcJgWkf2kFd6oPbwZt0n/0kbfQn3Xm9uIucJfH8xWbPQjjuJ8
	 J3VTjjMW4PY+OVqGw3S1s3RU1eI1Jd3blJ1vMYgikYaQx68BHEXWeDfn5QBOUtoE+gf2B
	 MkZWxqHsVdwAlJpAdgXgG0ngQtpRKIbUfdHxgutIK31a0iNt+g18F0UiEhTy+9kMs6DVC
	 FEpIRI4Bqt+kJS3nPO0d//N/AF0o3Z842kMOnHnRFMsA5CfAFEkqOPJ+kWDOS+gJHZk2R
	 A0IkemT6IbKW9oaa39gojxS7cPKDldHLQZ9m4s1/utIXATIrUm0ofN7+sBO4BNMXfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732590;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxBRz34p2T5ONdv1ca+0cHxOKRTStZgFEGHDtqA13kU=;
	b=uXOxl5cdDw16We0XOm9mf5sJj+Hu1XrHjWo6aLBLF2x0Ud0KSLSrfUiHSXr+GdfI5lJG
	 YL6OGyLTcOfcG/ncr4WX74/rEjivpwBDigERtIQnPxooa4/5iGNk+Xk6vHjHmknTQOjLJ
	 NFT5NIiL7moNFtj0yy35qCtIHoBRmvFFosDcsaNFTIBsXTLbSe4HeRQXg6UXwgk+W0M5n
	 CWNh0qfMgkQ6UOXYft0t8MdUN2Bg5EMKMEw11sHoa996yEKDCX/T5K4YP2uKPXfpu+PxS
	 y3CqOzWU4DZMsV2RtaXDSYs6SGVtr5KPyPlshQABd8tgcMu60UrcLytp7Qx1Bepi47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=S1gvrM15;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593E8606A684;
	Thu, 31 Dec 2026 15:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593E8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=S1gvrM15
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798732580; bh=xzbrZbtzAmGfBTACYHbQEGqlQCsO/xrJEQxRNSkr24o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S1gvrM15i/buBcNRqdpxFokysJ2ZjJJmmme1rmJwQNbuHLfN94h33tuTs7g0wQuI4
	 qYZJjXGglJcj05p1pJy+Vb83KJ4eZcFLMuxVCoCBSPyFOVQkmF6LfvoHAAHl1pzGNG
	 atKW7vWs9fBq4Xr9tbGtw23ONdC7r/DuSxDM1BgAv/EjvDyJo11y/1Cq8hPZhy5ztC
	 7tCkkAoh8f6ujEqIPS8R9cwX4SXk3FKVxxpu5N1v4SU+uEc1x+1Rkx/fqPjrC1uqGg
	 k1DsLC86K3OU7nogTPSXwl9XZ3PPiqKJMgPxSonLnzuWh661TeRnoMJOMe3b36n3W9
	 A2cvUAXXUxPVg==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id AF7CA12014F; Thu, 31 Dec 2026 16:56:20 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 1F7A2500217; Thu, 31 Dec 2026 16:56:18 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] MIPS: octeon: enable the temperature sensor on NIC225E
Date: Thu, 31 Dec 2026 16:56:17 +0100
Message-ID: <20261231155618.2201289-4-f@zz.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231155618.2201289-1-f@zz.de>
References: <20261231155618.2201289-1-f@zz.de>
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

The SA56004 of a LiquidIO II NIC225E is behind a switch, controlled by
GPIO 9, which connects it either to the SMBus of the PCIe host or to the
TWSI bus of the card. U-Boot leaves it on the host side, so the sensor
does not answer. Switch it to the card. The host then no longer reaches
the sensor and the VPD EEPROM behind the same switch.

The device tree of the firmware also gives the sensor a GPIO interrupt,
which is not supported on CN73xx, and the probe is deferred forever.
Remove it, the lm90 driver can do without.

Tested on CN2360 and CN7360.

Signed-off-by: Florian Lohoff <f@zz.de>
---
 arch/mips/cavium-octeon/setup.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/mips/cavium-octeon/setup.c b/arch/mips/cavium-octeon/setup.c
index d6f571e9143c..425e459169d5 100644
--- a/arch/mips/cavium-octeon/setup.c
+++ b/arch/mips/cavium-octeon/setup.c
@@ -1216,6 +1216,38 @@ void __init device_tree_init(void)
 	init_octeon_system_type();
 }
 
+/* GPIO 9 switches the sensor between host SMBus (0) and local TWSI (1) */
+#define NIC225E_TEMP_SWITCH_GPIO 9
+#define NIC225E_TEMP_SWITCH_CFG CVMX_ADD_IO_SEG(0x0001070000000948ull)
+
+static int __init octeon_nic225e_init(void)
+{
+	static const char * const props[] = { "interrupts", "interrupt-parent" };
+	union cvmx_gpio_bit_cfgx cfg = { .s.tx_oe = 1 };
+	struct device_node *np;
+	int i;
+
+	if (!of_machine_is_compatible("cavium,nic225e"))
+		return 0;
+
+	cvmx_write_csr(CVMX_GPIO_TX_SET, 1ull << NIC225E_TEMP_SWITCH_GPIO);
+	cvmx_write_csr(NIC225E_TEMP_SWITCH_CFG, cfg.u64);
+
+	/* No GPIO irqchip on CN73xx, so the sensor would defer forever */
+	np = of_find_compatible_node(NULL, NULL, "nxp,sa56004");
+	if (!np)
+		return 0;
+	for (i = 0; i < ARRAY_SIZE(props); i++) {
+		struct property *prop = of_find_property(np, props[i], NULL);
+
+		if (prop)
+			of_remove_property(np, prop);
+	}
+	of_node_put(np);
+	return 0;
+}
+arch_initcall(octeon_nic225e_init); /* before the platform devices */
+
 static int __initdata disable_octeon_edac_p;
 
 static int __init disable_octeon_edac(char *str)
-- 
2.47.3

