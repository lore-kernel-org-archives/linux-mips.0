Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732590;
	b=rrl6Vt67uhadXoRA+FcPguBXMFUIS0w5rxp6Wp/6bqjCRTIy8TDdlfw+mJHuYLky+/6x
	 aFTJgk3L/7SzkRKOIngWnlOqaxsqyzkqwpokWXO75ralrwtp3SZtXsDbX51eDRxLUvFjO
	 UopOjpfeqVao4n0iZChP3sxBOlDbL5PGG+dTfjG6OR1gRthIMZtYXBbCewIFY3aqQ6gX9
	 jqVkjgYmisM59Hw/4ExhfUfyHC89pzSIqKd944FpGRl/bTJF64605mDInWKl3qQ2AxmA5
	 OmJvjQ0qxx4sEh4zCRhlLD+NcdfKQQN8u9pjmsHnacTNO/vdHExT45ajQrBKkTW6Z5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732590;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AM7CkgF4trLpg2DSYxUzwV5xbto5zvOq57RDCM1siDE=;
	b=CwoB+kL5HlZTFc/1GFO4rioEi5ugNPZBIH2OEAkOfjxlFN53oGqx4ik2mzmrVTIJdJE6
	 VAnGDt1U7n4gPZpTrgmK6o+BijLyZGWK/18JbAs/UOXkkaZOUDYcibYIRdxyxPSs4sjQX
	 w9KITZmBeSvICn00RPUB8HT4MdP9kA5jgm1NPAN0Rd7+YtMZETaxRyYFP6mFwj2EYKQjs
	 wlvU5bBWYc2lCEhe/apVotVYiEadUuGZZ5WOkEZxMHraajNG4psJWTaavLfCRTHzDfyhG
	 IH20BhGQVvC+qpJ+59PpblWzoGmN0Uhh/6U5HPLtRHzBC3M6th9Cco6ZrBWUsvoT4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=aau9qmBB;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5932E606A683;
	Thu, 31 Dec 2026 15:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5932E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=aau9qmBB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798732580; bh=t5cBws4StbVQQ8ey/opPpxFi+R0QtqL7CVRXYfYiQ3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aau9qmBBDKoVjEGofi9nsp+M7V9XKLp0yJ/mw0mzaANxUi5jQwD+menXi+ddlbXe2
	 dGTmMh/9jOGD6gh7VXp76auRek9WwD9F9A0v2o26buZc5/5cDKkeNMWGgJg31WGPR7
	 e1z59dtgbz0MuCiUBp9kwL+J/FZoZ25ij4m0m2l8VoTK+LXM3BC5NIfoxc1C2S598d
	 6XikOZXAysVvQfXaBKjgDQ8KeJjNu0LOcFhHLqrMc2NLggRDzPolHSi8HKxdCy2FTE
	 2bjmVzQ6cNYuoq5896FucKz+m/vg6h7ycHlbXWjFSUUdbtGaGlaNnfwV+z1Sp/HcVB
	 U8LQIuOyNn5lA==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id CC7AB1201AA; Thu, 31 Dec 2026 16:56:20 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 1AE2F500217; Thu, 31 Dec 2026 16:56:18 +0100 (CET)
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
Subject: [PATCH 2/3] gpio: octeon: add CN73xx, CN78xx and CNF75xx support
Date: Thu, 31 Dec 2026 16:56:16 +0100
Message-ID: <20261231155618.2201289-3-f@zz.de>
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

The controller of these chips is described as cavium,octeon-7890-gpio,
which no driver matches. Devices which depend on a GPIO never probe,
for example the eMMC of a LiquidIO II NIC225E:

  octeon_mmc 1180000002000.mmc: Invalid power GPIO

The configuration registers are one contiguous block at offset 0x100,
instead of being split after the 16th line. CN73xx and CNF75xx have 32
lines, CN78xx has 20.

GPIO interrupts are not supported.

Tested on CN73xx only, where the eMMC now probes.

Signed-off-by: Florian Lohoff <f@zz.de>
---
 drivers/gpio/gpio-octeon.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-octeon.c b/drivers/gpio/gpio-octeon.c
index f8fede47d943..04e656bc2139 100644
--- a/drivers/gpio/gpio-octeon.c
+++ b/drivers/gpio/gpio-octeon.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/gpio/driver.h>
@@ -18,12 +19,25 @@
 #define RX_DAT 0x80
 #define TX_SET 0x88
 #define TX_CLEAR 0x90
+/* CN73xx, CN78xx and CNF75xx: one contiguous block */
+#define CN7XXX_BIT_CFG 0x100
+
+struct octeon_gpio {
+	struct gpio_chip chip;
+	u64 register_base;
+	bool contiguous;
+};
+
 /*
  * The address offset of the GPIO configuration register for a given
  * line.
  */
-static unsigned int bit_cfg_reg(unsigned int offset)
+static unsigned int bit_cfg_reg(const struct octeon_gpio *gpio,
+				unsigned int offset)
 {
+	if (gpio->contiguous)
+		return CN7XXX_BIT_CFG + 8 * offset;
+
 	/*
 	 * The register stride is 8, with a discontinuity after the
 	 * first 16.
@@ -34,16 +48,11 @@ static unsigned int bit_cfg_reg(unsigned int offset)
 		return 8 * (offset - 16) + 0x100;
 }
 
-struct octeon_gpio {
-	struct gpio_chip chip;
-	u64 register_base;
-};
-
 static int octeon_gpio_dir_in(struct gpio_chip *chip, unsigned offset)
 {
 	struct octeon_gpio *gpio = gpiochip_get_data(chip);
 
-	cvmx_write_csr(gpio->register_base + bit_cfg_reg(offset), 0);
+	cvmx_write_csr(gpio->register_base + bit_cfg_reg(gpio, offset), 0);
 	return 0;
 }
 
@@ -69,7 +78,8 @@ static int octeon_gpio_dir_out(struct gpio_chip *chip, unsigned offset,
 	cfgx.u64 = 0;
 	cfgx.s.tx_oe = 1;
 
-	cvmx_write_csr(gpio->register_base + bit_cfg_reg(offset), cfgx.u64);
+	cvmx_write_csr(gpio->register_base + bit_cfg_reg(gpio, offset),
+		       cfgx.u64);
 	return 0;
 }
 
@@ -98,6 +108,8 @@ static int octeon_gpio_probe(struct platform_device *pdev)
 		return PTR_ERR(reg_base);
 
 	gpio->register_base = (u64)reg_base;
+	gpio->contiguous = device_is_compatible(&pdev->dev,
+						"cavium,octeon-7890-gpio");
 	pdev->dev.platform_data = chip;
 	chip->label = "octeon-gpio";
 	chip->parent = &pdev->dev;
@@ -107,6 +119,9 @@ static int octeon_gpio_probe(struct platform_device *pdev)
 	if (OCTEON_IS_MODEL(OCTEON_CN30XX) || OCTEON_IS_MODEL(OCTEON_CN31XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN50XX))
 		chip->ngpio = 24;
+	else if (OCTEON_IS_MODEL(OCTEON_CN73XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CNF75XX))
+		chip->ngpio = 32;
 	else
 		chip->ngpio = 20;
 	chip->direction_input = octeon_gpio_dir_in;
@@ -125,6 +140,9 @@ static const struct of_device_id octeon_gpio_match[] = {
 	{
 		.compatible = "cavium,octeon-3860-gpio",
 	},
+	{
+		.compatible = "cavium,octeon-7890-gpio",
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, octeon_gpio_match);
-- 
2.47.3

