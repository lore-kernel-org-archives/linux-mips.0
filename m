Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750543;
	b=ta5ZvjrhU3JOj8+Tk+375WaYaZqkRijL1SkCYZgIPxpMM0a+IGUWJPRdpbp+dPeWwICL
	 L8kzg5NZEh2C2yV3eYBUW1XBMxFzSeHZCDu6hraTmdWVxKHkndgX7woteaRsuKmhXLQO6
	 9T1ePvaeD2zoLL4viSx8ZQF6QXWtAK0uYjwB7sj2TzEymVkAKq6EeU8GwnqWyVfaeKFuD
	 JrtHQ2Hux+EiW82AeN/YK3Q1MwzQp4d4zmV4F0kQmvs5wtTafL1ofbHnvTtxhol0B03oQ
	 gvSTf01nQ2u9c26csgXyKGhpVtHXlSAazVl37IZrhjFT9LyLdnvqlhd6XEotKaoY1xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
	b=2cRngHRzACXxYPpBANoEP3DSAxP+eElQMWnbVl8RtaytDR0iJwkBl5Of4PahlWvP1Plv
	 JAF3uClA6F+CvuJLaS+U0gg8cO0hzOIeKUVbkAb2xtlk8KghouK6bq2AXXiCkPdb+HK/Q
	 7S1a9jieQX1fPS7mEBr/RtLW6En36SUWEGIWt7RdfllNXUcd4tNOjZn67qYeeRlmvTF6Z
	 HeTzvCYEbgvnbOV4XviEZZGQqZqmhy9cXZxE6I4+3l/OCqBBQQEgWo7XM7q/KEIUQcKIk
	 6Tx7Dvz0qNDpNqD+DpmfGWgz7bW0H3o1LoVzsuA+XGisrlMClA9PBvbMMXpSsA08kjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDBC606A6BD
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDBC606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so13257776eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750542; x=1799355342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=mj1sU+PgmRCogHMMCte4LmDNzn7HO7pT1WF7pJq1QRQL5JF6Ywf9ExjTF+ae8o3GZs
         0jLef6Wth37vX98bfdoPX7PX0os0iUqdB8Ewhbg3UefloZwmSAdPLwEc9TudXRfIMS7h
         G6TqOBw0uHhTPgf2XL+GgaNGZ4A0XZirdaQtvi3pRNefzt9vH1oMBHjFMCTgGV3h/TMl
         dcSIrDn8byQu5OxQ2Lf+Zk0KZPe93Dtu+bWJBOJGxn1mRKgH7tomB+/5LssGG7uZgeVw
         f6Pkgv8oCgdu0BXXRuh3nh9Cog/Te23uZ52kHBLuBKntGvC1LYCivNUx4Vuif80PmKBn
         HRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750542; x=1799355342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=corxT2tgEvSxkF8Tea0vaasMlAhXjKGrqB3u7Wp9NaFAw7OnN9g0hvZs4Wm1z6FO1t
         wnMDN0hhhMmdWEpGapAGLP2Bs3ARLjndZvthlbQA0A2+2ylgnM2hxOnqy4ttKNs+/JP+
         wmoXNpIg6TbVmh2LHQt8vmtUpv4hR9cZiUq028ssySgirvKTPYEG8CeWg5VOOOfR8gHn
         xsouToI9XjKbxJ2lFndNSa/3PCNPs6la3jrcWOncJnvGwxTeg9enmnnYECQbhA2NgFtR
         n5qlSEeHL0FngTFkngSTDP7CQGErqXwJnbdvPCgll691uBCsRqIk2QD0HsAFx6aKN20U
         HRwA==
X-Forwarded-Encrypted: i=1; AL+hErGRLN7gtaZ4ilGi8gVNquP3UMIaZQqF3vCMFINk5GXn3/ufS6BtiyZY6Acy606HYnGiYy98uUH/t/v2@vger.kernel.org
X-Gm-Message-State: AB4q+uHpsqI49AfZjU3rt4oMccWZj9MenetVgj03OXgLdKsXWLqGuhLi
	bvPKlq1bw6lwfy/z63Uhsi01oHBGxbWdse+D5vJooR4Q0df5QrXI45i1
X-Gm-Gg: AZFdTZdXi8+jXWed+U7uEHOrUhy9mr8kiEaH4v3Dbeoeck9DqQ0ejk2En6RzlCnaxN8
	N0j/zxxQQoz6efY9Z0Jkcp9nI2gHOWH2KlovfHR+BcLXG/BakOgwsh9ksRenU3yKg4Q1c2Qu93o
	RUjSMS+b6l7n8/F6IEqsMzbV3kC7BM2sBjbJ9oD12CUkE90r4ktAotyE/KCLCZLVMACFVk+d16S
	ihEQYLEj11rpA1/7j1ExHwKYm/V4UHs1doAM8QrKvJVjrVnR+2YB9VAjdXfBcyucD8yyBuIYh+u
	nkMVVoDyEuLES0hVbiFxIeINjIKmilWBIROzCYfvklOom24egRNO60ni1e/4zT77+TqunE9ZwFG
	ORc8df2m3nkxqygunwDj7tPwqx2MmBgPddNsZHA/UqVFKSQVraiu9c5Kg0wG6D1bB7FR0Foykig
	a+dZb05Dd59Ez1g37BDSPv+UIhfXXvUXBJWAti8bml97VOE733GwkJ86YVFceBOOsRGAFyACNEb
	gNKgPMb6mPNacLZeyAYxomTsPv3Tu3F9d+1q1ga9IJQTynoWZLNkUHcUHNtxP9/FAjWj9MoFJ40
	PhlWDWl2Gk4/5CwSDI1dycCS39zo9NYlaRZf0VmYLju/LeGPhx4=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr43475416eec.17.1798750541708;
        Thu, 31 Dec 2026 12:55:41 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:40 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 05/15] net: au1000: report MDIO transaction timeouts
Date: Thu, 31 Dec 2026 12:55:09 -0800
Message-ID: <20261231205519.1376908-6-f.fainelli@gmail.com>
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

The MDIO write callback reports success even if the controller stays
busy and no write is issued. Propagate timeout errors and wait for write
completion so failure of the final transaction is reported to phylib as
well. Return ETIMEDOUT for read timeouts too.

Use readl_poll_timeout() for write completion with a 20 microsecond sleep
interval and a 20 millisecond timeout. The MDIO callback runs in sleepable
context, so avoid adding millisecond busy-waits for completion.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 245cec63bbfc..85aea837c5ce 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -42,6 +42,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -285,7 +286,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -299,26 +300,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_read busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 	return readl(mii_data_reg);
 }
 
-static void au1000_mdio_write(struct net_device *dev, int phy_addr,
-			      int reg, u16 value)
+static int au1000_mdio_write(struct net_device *dev, int phy_addr,
+			     int reg, u16 value)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 *const mii_control_reg = &aup->mac->mii_control;
 	u32 *const mii_data_reg = &aup->mac->mii_data;
 	u32 timedout = 20;
 	u32 mii_control;
+	int ret;
 
 	while (readl(mii_control_reg) & MAC_MII_BUSY) {
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_write busy timeout!!\n");
-			return;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -327,6 +329,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
 	writel(value, mii_data_reg);
 	writel(mii_control, mii_control_reg);
+
+	ret = readl_poll_timeout(mii_control_reg, mii_control,
+				 !(mii_control & MAC_MII_BUSY), 20, 20000);
+	if (ret)
+		netdev_err(dev, "mdio_write completion timeout\n");
+
+	return ret;
 }
 
 static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
@@ -351,8 +360,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

