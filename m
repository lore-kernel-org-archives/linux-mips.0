Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750560;
	b=skCx/raSYsNPh6Vh3OOuT1u8ZQLIBJ1miY5C6wv1msA9Xd24gYHpqTPBt2/lqMVCSG1W
	 Dm/0n3W7iRTkUiPJGVLVJEGkcJ6WPoTXYE5uK3AUSwc/PoQOIxfECuEZz+qXD0JI3NF4J
	 PmGsSfBRsf0zJWwr6qnkLeTwY2oiQWGC44P9GQzVbOF6I5m3TUrPzxwYRjBm5bweKM6As
	 +dUsy06JfSbKa9k68LlJqQo1Q/ZLArGJYfM5x7fDpl2wuNWHQXWi3Rg40Irg2XmPQc199
	 84Uc2OUqBEWbkJ0HsVbY7lgVveumxWJX3iqBb/Z1AFLu3Qooj1kUvRd9bfA/wgVZKWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
	b=MIoO3Ei9J1GmgzEfA9ofsBgjT2gRzetqvt94xiliWBn34B5HrOj9JiXQrDV2LKAP6/T+
	 yx/kFEPc6dsuWkHIuEgakiH4NkUlkWnML6gRDqKCTI9CQ6G9C9kiUxSj3s5QRoAWgQ6Fo
	 CAl8fGWyLQM66BLrK88EZOvdkC2vudF5dcjK4xkrZwAvznlISgVcAwJxUMiIbFGQQ+fVl
	 7+D9oKvXjC5kLPZcsnBLQpxbaReOydSjiuynbTLAG8SYWxJld5YYGSnWR4j2mOJ3WtoGG
	 gCULUSY8nW49ta9rT6NOnuZyZUch67j1CAe8rvjP65L6r7uc2ZccAUimcbS8pON1Zjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89C9606A699
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89C9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9167251eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750559; x=1799355359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=S+nSkd7mcnVzBmrqmU/eqD6+XrZ3Av8Wl08UT6sxa5g+xFHy2JMRGEs7vshUngAX/2
         BhQwAGy0C4VGIKNDnTM7ZU1WqtlkxHIftt61471SvVAtX77p1BVJRkmHvttZ9slTmDrc
         0WmFwU7APiO1Is2OwytOk8gkpKEod0yAm62His7hrTL27IsNAKv1co5SOuz71GK/mpz7
         6R1ZVWTdIqkotHdYo7KHPjCFpvtl+76gIPfajoPT8DT/H3HiIgqtA5t9SFZabcsvYd9W
         LLbxq17TE9PDAWYX767jDTzif2V3f4nUL0rZ195IYGlzY4hK0Uq14dLhaRZQYZzjqUhM
         CAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750559; x=1799355359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=z66c1OZNQC/heU1K7fie51XLvYRW+h4qR69peVsTo3Jjrul2GgETBXpLtmhz30ldZo
         myfNWtyNiZ4KuuXNwTr6ays1lfBsMKqjo+BHFh+p3czbKmtIwYSLO65FO2/ptyfzUqCA
         8f5R3w5ZkbTP0y3j1WExrS/n+YTFVCRgQxMzy0SXBx+I5BlfUmca/uOmgR9kbxhTxKNm
         8zQhmh0b2qT2tDVCLdfOY44BVJc4VWCihC2S22M3jBmH6y9QthTMgQH+sUzTtZc6jQzx
         O54IA/oA8vor2hdV9rzszmHh7Je6YLyOq9tLfZ/E6BtrOAsy52CtsijJAYQpwpVmMDTw
         fxWw==
X-Forwarded-Encrypted: i=1; AL+hErE0tyeQ1MbsEQ49INhPw+LAi5fRRbh5pEmKJ88ZXQa7w3opLbso0vGeojhlSj3T4TCfmhYF4YucTbWV@vger.kernel.org
X-Gm-Message-State: AB4q+uG12L93UShQcNMoSuajLj7tuf7fQkH4UVct4Z2+gNKaruLkZhjh
	L8hheKSFSql3SayNO+0aRYRfoOdP2QUUSqG0HpgtSMQwiTNyC77UMqXZ06SHQg==
X-Gm-Gg: AZFdTZf0zAVbnjyh2MDheG6Y6WprkPnKQ5TcU86Z8hwH1eOv79xsCDFRHzq5vI4USZF
	bAnIULTCaxo2akvRB+xC2rXf777/72YoQWI9dTKKA3hhb7clpymzk90iRvPST8t2wTj3NzOKvVk
	jsl/3w9xbeoBNTcILZ/sqI1+hnR+OFZtZXkgTNZHi1lC5Y3uR0zRJnV+vDafWM7CsGMSaD/sStn
	kePK4gCrGevdYC8LmX/51NheMMv7am3bsrTJnKxpJ+iWyrwCWb5OwnGqdrknjbBYDjTGwStB1wr
	ldJRK06etEgiGZN5ZxwOHVMvy0+crb4lULxEtA6eOhAMLmMcz3HFKozDhbcFzGz7pDi9JO9Gl+t
	H47Rq7fN48yHct8qopADuZFZqVbImh8mpIgtE0rsKl9x9VQQI9kNBhw2FLg9GC6w6mix2+H6yVH
	PcrR3vIp643LeawzEKwZJJg/shIBNxxtl/rf1SPSmRVHX49k4sIi52seOGab2/kWuzJNcfwPbGy
	njSstVKxfMY9s9ygBNXJLGtcRyqqgYRAv6iswUWYUVZE/Tfn5BCENlWIq0kV+0GIIq8uMoBchal
	JIJgYW/L2xby2U6MXi8yoQn9r+WkY9LtJbvXGUL61Y5e4WoV9iw=
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr45718364eec.7.1798750558753;
        Thu, 31 Dec 2026 12:55:58 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:55 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 10/15] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Thu, 31 Dec 2026 12:55:14 -0800
Message-ID: <20261231205519.1376908-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The LAN83C183 uses the generic PHY driver, which returns immediately
after clearing BMCR_PDOWN. Section 1.11 of the datasheet allows 500 ms
before normal operation is restored. Starting the Au1000 MAC before the
MII clocks recover can hang the MTX-1 when reopening its interface.

Add a LAN83C183 driver entry and resume callback. Wait for recovery
when clearing BMCR_PDOWN or resuming a suspended PHY. A timed-out
MDIO write can reach the PHY. Try to restore power-down on a failed
resume and return the original error. If that also fails, a retry
must still wait even if BMCR_PDOWN already reads as clear.

A failed suspend write can likewise leave BMCR_PDOWN set without
phylib recording a successful suspend. Check for that case during
initialization when phylib considers the PHY awake. Leave suspended
PHYs alone until resume.

The companion patch, "net: au1000: keep the MAC stopped until the PHY
link is ready", resumes the PHY synchronously before MAC initialization
and stops the MAC before PHY suspend. Both changes are needed to
address the MTX-1 reopen hang.

The specific PHY driver must be bound before the MAC attaches the PHY.
For a built-in au1000 MAC used during early boot, enable CONFIG_SMSC_PHY=y.
Module configurations must arrange for smsc.ko to be loaded before PHY
attachment. If attachment falls back to genphy, loading smsc.ko later
does not replace that binding and the recovery delay will not run.
MTX-1 validation used CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y.
The boot logs confirmed attachment to the SMSC LAN83C183 driver.

The LAN83C183 and LSI L80227 document the same LSI/SEEQ OUI and model 4,
so this ID match also binds the L80227 and applies the same conservative
500 ms delay when clearing power-down. The entry otherwise uses generic
PHY helpers and does not program SMSC-specific registers. Hardware
validation is limited to the LAN83C183.

Sashiko AI review identified the dependency, binding prerequisite and
shared PHY ID. A host test simulated late writes and an immediate
retry. OpenAI Codex assisted with the review, changes and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/Kconfig |  2 +-
 drivers/net/phy/smsc.c  | 47 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..10466b2574eb 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -421,7 +421,7 @@ config SMSC_PHY
 	tristate "SMSC PHYs"
 	select CRC16
 	help
-	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
+	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
 
 config STE10XP
 	tristate "STMicroelectronics STe10Xp PHYs"
diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
index 48487149c225..06ae2ea022c7 100644
--- a/drivers/net/phy/smsc.c
+++ b/drivers/net/phy/smsc.c
@@ -13,6 +13,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mii.h>
@@ -684,8 +685,53 @@ int smsc_phy_probe(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(smsc_phy_probe);
 
+static int lan83c183_resume(struct phy_device *phydev)
+{
+	int ret, err;
+
+	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret < 0) {
+		/* A timed-out write may still have cleared BMCR_PDOWN. */
+		if (phydev->suspended) {
+			err = genphy_suspend(phydev);
+			if (err)
+				phydev_warn(phydev, "failed to restore power-down: %d\n",
+					    err);
+		}
+		return ret;
+	}
+
+	/* Recovery takes up to 500 ms, even after a timed-out write. */
+	if (ret || phydev->suspended)
+		msleep(500);
+
+	return 0;
+}
+
+static int lan83c183_config_init(struct phy_device *phydev)
+{
+	/* Leave suspended PHYs to the resume callback. Otherwise, check
+	 * for a late power-down write after a suspend timeout.
+	 */
+	if (phydev->suspended)
+		return 0;
+
+	return lan83c183_resume(phydev);
+}
+
 static struct phy_driver smsc_phy_driver[] = {
 {
+	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
+	.phy_id		= 0x0016f840,
+	.phy_id_mask	= 0xfffffff0,
+	.name		= "SMSC LAN83C183",
+
+	.config_init	= lan83c183_config_init,
+	.get_features	= genphy_read_abilities,
+	.suspend	= genphy_suspend,
+	.resume		= lan83c183_resume,
+	.set_loopback	= genphy_loopback,
+}, {
 	.phy_id		= 0x0007c0a0, /* OUI=0x00800f, Model#=0x0a */
 	.phy_id_mask	= 0xfffffff0,
 	.name		= "SMSC LAN83C185",
@@ -887,6 +933,7 @@ MODULE_AUTHOR("Herbert Valerio Riedel");
 MODULE_LICENSE("GPL");
 
 static const struct mdio_device_id __maybe_unused smsc_tbl[] = {
+	{ 0x0016f840, 0xfffffff0 },
 	{ 0x0007c0a0, 0xfffffff0 },
 	{ 0x0007c0b0, 0xfffffff0 },
 	{ 0x0007c0c0, 0xfffffff0 },
-- 
2.53.0

