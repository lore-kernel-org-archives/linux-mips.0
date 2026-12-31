Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750539;
	b=jzFjSmQwSN5Dazp3LIl03BPG2+WdhrTsUXh0pg02h4GW/3ONhlidv51Cc/Vq3ul/7d8T
	 80zpdB6JwAADUrNROSMbN4Trh+dw2zLYQdVM2o15lrATafHKLA1Yk2YGKoS3ghn2dYKLS
	 7p9GmOf4lqbVfJD33TAMjt+ETpP3YTIe1rziWdj5DlCohAIOEDiMpnUTb72w7fIgWTONS
	 ja8T0b0aOC7c1fZOTYHKZWiPwzenZW/HEylxdeiMQY0Br7LqO1oPZikppGPCevUAqS+ws
	 5cetcaukhCBNkQ2LxDfClAMMYoeuBBqU/doKbXkihQRqdE15Zlk29Ytt02impw9n3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
	b=kCIM2+MI3moEglB3l7zWvNCgnfO7yrgNxbIO32mAIjyivUl63QcbdD+lfMUcWDq8o4YP
	 iXHNDG9SuI4abSYOcQXz7yoXO1nyOqsBKWpe1frurFM5/CRtqcTBJB6aNVnnSLapzeIH6
	 y4dr0GouIhLUzK2fMis6s1Qrw+TdnrHOj9kAlYgKXtBWAGB2/rkahdzxbPxs48bSr0GIW
	 ekakyH/0dE5D/knbuM8ghMsCFrOayo5Hp+0+zFeWPv4izB9KVSuJnJFRGoHp6dwXk7LK+
	 8uaSvI5TsMMAeKHDFAc+Q3+aV5SMUQ3eRKxQ6jripWYCe6Jda7iNZY+FJR3Yil91JdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C239606A6BB
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C239606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15662794eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750538; x=1799355338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=DIvJrXsQGN03o69D3hzOPcphMICpll1IRchFRRXT7wZ97z7vNVt8tw9ttffOPo3YHT
         /LuXqV6nJWTCtC37HhSqy8mR3nsKJqu4tknefQK0wkZ+9Lb7Lhx6+qxlUN8GYo7MmT1v
         9KYpOWVn49UqRxSgZzgSPzhImZwybSncVYqzdOJrFDJbgL83yjweDZ4S6ZHjjfORlGtT
         /0iXbMMgyAEeadOdSPiYbYToh8fXJJyWxDKCZ8qGKSyckrrRmL6HFNLxiqVIjihwgJQR
         LtlppbKqCHINPiA8gChHMy/vZeAzCc+BYukF6Gre0tmloWBkm84UCYgr1uW+RxRXhdsM
         kb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750538; x=1799355338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=kryNdX8i/DqbHxymsWHCnPLZeIs5krZc/qJ9KcgI1ixu/w/CMTOAg3Y2rqPKvAd5NK
         UOATZkFC11NtoFLxmfI8i9TSYj7YnOqGPK+AOyR7X/oiQGD+1cpsr7pjrowq9R7Wr8ia
         ABk2mZ51Am1DaFo5T3dM3HWKPHl8BOat26ngCLqVWiKDKsbNtLYLVxFOZPD3+aT/E84s
         vmlRQmMaaX6Yd6rsfVEYn0D+Sx3Y2BoWPCV3vWkcDS9wlqNQbpTI1goSvAhC3h0m3VXW
         Nklj34e8rHm2Ogaov0nWSfFuRay2bFenXXkVWzK5ygRxmKdfzn2oxcw8FLYWO7UcNjUS
         geiQ==
X-Forwarded-Encrypted: i=1; AL+hErFEqN0XGTQsWc7w4FqDrIysHtrB1JlkB+tFdfeIoUuChTX4MayDVAVqOzQ7Z8U0PmKaDxMOMCvL7hNJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHkYvrh9pfIj0TUsmo35LH2TbVCWH79SJVQ9Sxi3kjb2F1qhYH5
	XPBi61COrS+Fn7hxvE14agThpRPAdO7qeFyO/kc07CMg3YPe6gskTIDW
X-Gm-Gg: AZFdTZd2pk9v7I6RGWkIQVpHjvCc/unIjUPYYfk9bLAfhLAUW2MSHP92wqNtsO1KXBQ
	X60B13ZxZ59E9me6vb12qXrCrEtw5Cps+iS4iC90ZYSLN3Vu9u4fjFNcvTk7bt4gCdtvE7oBHyi
	AkD4LGKVRCo//e6NQIc3hDmIeAQTSLC9ZzDtN8JTt2MQ0qm01z3rZCJBV5hVgdCkWHz58Wsemxo
	i8W5xaQjNB5Wkxny751QdFcxWfbnNZb+lVBB7xiTPMSvGQ1TGMfQTW2Iy9jmxtJUarnNBQchP2f
	Vbz6l5/MnUam5cStq/H2aaptPs4/YaIJY4vqinDmR3J4QFvdP2acZnBv2ndgmJvLZr6H0ha4ny7
	U3Omgl9SWkuYsHQ+XJql5vItCWHoqRHVLDi2DuuqqrqlO7zmPDaAjvhGyitxWgLhZIxRjHYxnlA
	1OAJXAdbbrBToV/r55hvx8/4Ewd9lyK/4eCzjfYrHrAGDO8l/0WB8s6wdP6iUTEo7A2Gzoxx+4v
	1ZSbC6QzKb1DNb9uL+bzBuEevajJEnBpcGbsAlwLKV3AXHOx9yXso+1Jez0hxOyyjluhAUhHekU
	m78riqq11jlduMUZ/K3Xfk6OQs36kQ==
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id 5a478bee46e88-38b278f580cmr48097689eec.25.1798750538436;
        Thu, 31 Dec 2026 12:55:38 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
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
Subject: [PATCH net v9 03/15] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Thu, 31 Dec 2026 12:55:07 -0800
Message-ID: <20261231205519.1376908-4-f.fainelli@gmail.com>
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

Balance phy_connect() on probe failure and removal. Otherwise device
and module references taken during PHY attachment leak, and the PHY
retains an attached_dev pointer to the freed netdev. The attachment path
uses PHY polling, so there is no PHY interrupt to release. Disconnect
before unregistering the bus while its MDIO callbacks and MAC registers
remain usable.

PHY teardown can re-enable the MAC for MDIO even if the interface was
never opened. Reset the MAC after PHY and MDIO bus teardown, before
releasing descriptors and register mappings. Skip MAC control accesses
when mac_enabled is clear, since stopping an already clock-gated MAC
hangs MTX-1. This guard also covers the existing probe failure path:
au1000_probe() resets and gates the MAC before register_netdev(), and
registration failure reaches another reset in err_out. If no intervening
MDIO access has re-enabled the MAC, that second reset must not touch its
control register. Always clear the DMA descriptor control bits and TX
state.

The teardown corrections were identified by Sashiko AI review and
hardware testing, with OpenAI Codex assisting implementation, validation
and commit-message consolidation. Previously validated on MTX-1 with
opened and never-opened removal, rebind and traffic; both removal cases
left the MAC enable register at zero. MIPS build and extracted-function
ASan/UBSan checks passed before this series was consolidated.

Sashiko AI review identified the polling-only attachment path and the
additional probe-unwind case; OpenAI Codex assisted call-path analysis
and commit-message revision. The registration-failure path was reviewed
in source but was not fault-injection tested.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 58bc8e1b539d..7063f9e5bc7c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -584,14 +584,17 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 	struct au1000_private *const aup = netdev_priv(dev);
 	int i;
 
-	au1000_hard_stop(dev);
+	if (aup->mac_enabled) {
+		au1000_hard_stop(dev);
 
-	writel(MAC_EN_CLOCK_ENABLE, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
-	writel(0, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
+		writel(MAC_EN_CLOCK_ENABLE, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		writel(0, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		aup->mac_enabled = 0;
+	}
 
 	aup->tx_full = 0;
 	for (i = 0; i < NUM_RX_DMA; i++) {
@@ -603,8 +606,6 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 		aup->tx_dma_ring[i]->buff_stat &= ~0xf;
 	}
 
-	aup->mac_enabled = 0;
-
 }
 
 static void au1000_reset_mac(struct net_device *dev)
@@ -1287,6 +1288,8 @@ static int au1000_probe(struct platform_device *pdev)
 	return 0;
 
 err_out:
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	if (aup->mii_bus)
 		mdiobus_unregister(aup->mii_bus);
 
@@ -1334,9 +1337,14 @@ static void au1000_remove(struct platform_device *pdev)
 	struct resource *base, *macen;
 
 	unregister_netdev(dev);
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	mdiobus_unregister(aup->mii_bus);
 	mdiobus_free(aup->mii_bus);
 
+	/* PHY teardown may have re-enabled the MAC for MDIO accesses. */
+	au1000_reset_mac(dev);
+
 	for (i = 0; i < NUM_RX_DMA; i++)
 		if (aup->rx_db_inuse[i])
 			au1000_ReleaseDB(aup, aup->rx_db_inuse[i]);
-- 
2.53.0

