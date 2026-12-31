Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750547;
	b=GRNc/LFYKAelHdvCtLA3QlMKF0xezvhHOTTvkfFP0zmA+5xp6HWCA0vAVLx3pQ+HLjQI
	 n2OvPkxdbIFJ2D/5/id8sglUlNf9M8TmGZEukbKgcl9/fFKI8KNB0BKkVeagDa8LkaZ48
	 xlnhgbsUbByA/uEwQje0o8sv6AwxLDZFbyvEjXRFA5dlxOZk7fIj2mXZo0vHzDwFPpyee
	 KSFPtpXypjg8Hxe4uRQFY0PnrsYi+ezCqJPRSbVGlGOHpzkuszCHcrir1T/ot6IPpoXTC
	 Abegs9hiQbNrC4MaUYnBoVDVWh+p4OM61WssNMk+iSgUwm7OYS4Z9DXCF37dRX5B8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
	b=XWRucAwPv6adotUvzMJErwwYhPiPMdzge9mxXvoJ6B8pSzpAx6K0eScYljUAkj4kUZgZ
	 9FWdxTa8CZIUo/67D6QrQiZ5DIW+vP9e1/NfqV4sPrItqqnbz8MSUZF1vRBCm3zoYjTR9
	 skNoYWXBlAEe3vznryo+pGfqBnKIJ15iz7QasQkgxooLHBVyaxQnvcYvMpjOfrPT5PEsH
	 ohL7VhzXOGNb5taARhM7k9QimIhSSJShalxPXRvRGaTqBOT1jWwzEYPb0xgN2VDpOMTwj
	 Xei9mmHbTo9aPUlaainfmL+f9rdyEfF5DNWF1Z2E2C4FaPvlYhpxMfrCOOFcq0SZ9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB89160A3813
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB89160A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d1f92f073so4879337eec.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750546; x=1799355346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=O50P32WyV7uQce//zNGfwLRHOHsugnfRY1NgfoDrReFOzUal35kna0Y0Tb9IweptQO
         vN2YEP9JekBZPILqUs8y/5OZVNiYLPWJPegnu35Uga3ltAVo+X7SYy8ilP4kkU9pNodg
         0nbyTkWrwjurizeHXGKMFq2mppWdwfqVyYOL3aj1fnOtMO+K+LVjwVlIlXzDDUxh8jOu
         H2DMBoUhCHIvcycs2NTGxi1loGGucxxcYhxLZ6+QAolCiqjQxoeGnbdk3Snc/i/Tnugv
         V6Hsqkw1mV9YQGAAkBY0TBzvfEFpIo8bRNE/LOB2IF3IP9o743YLiPrlnkmIRgezvusy
         gL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750546; x=1799355346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=A2xwRWqo6qSWv5FbH4vtp+9m1Q3IGbX30p8T46IRiQZDEXW4fpa0s0P8NkJ8npItca
         JeU2ulL3tRZWjU372Svrb/4omkT8y+Z23lN9sXVtZL76ZFB9ReJBsmdj7r8putDKrCR+
         p3JmeV9Hn5E6oZpNIvccqC+9JMyWvqJSY4n4zU2TgiuFhu0fujGBUq2KjO5GQYWK3kSk
         +2QdwNIycxXd5Vw3akU7toeQ3xA2OeZ6XR+miS4aP6n14UB+ldyX2u6f6lcZXMW0+MNO
         tCyPN4hbYGsaHf4ICtbHB3iTV7yfVL1K1TEFkeuuSXm9y/rnr8HWXFmS5YIiJP4uDSNs
         DNng==
X-Forwarded-Encrypted: i=1; AL+hErGxfCSZ4g0r+41EuieUCGLH3AQzasuw2QG7nLsdA8I4Yit8Rsid126jJRWinBL+trwTqg+0fV9bCqqC@vger.kernel.org
X-Gm-Message-State: AB4q+uGGV1LrqsW7u5jurPhWXZJ5yAR2prOZnBzGt1ANo5GkOuDOlmIb
	7EMsWUWLQTwPrOLlKPJOmYlBJJgJ0UXbCT6QlZnyJSGP+XN7lhuKLN2M
X-Gm-Gg: AZFdTZdzjiDu72sVyLyDQ7v89Cz7959z3C4qv+iVMP0gKhRjO+1jZ1UbzIiwWDbK0wW
	wsJH30IOYikk2jfRP0lZN05A+2ISQu4AyQhQv2YSx5ZJr3CUHWDZZHG/udYSrflPcZhDOeWlSkd
	AtcaLt6l+nsGjNSncq+bp6OJTVdFiqUKYRPZcQyMBTyLrv8MnoTDUUpTFB96QkbqYu/9RvrikSS
	zMgw89iVtLuZLNi8lr+7fHU6yuv5cV4FsYU4HgiGhsKhu/WxW6U/l83dv37rWKDXoizvEu+/ycT
	qdysCi9QIQzaviGwe+VPLwqfwjUgcbbNSv+BwV/Wa2VMWJklU39DmLTVmfS9graK0YFL9rmSQU6
	1uXlo3CV+LYSsVIgUCY575y4r+/GZX36QrVG+FhkJaDcbYv1/kWj0AAtQaxqws/JjsSLLE/qmPf
	iNb1tYj4H+SZfXaSbiR7v5lLVmjdPMSqvXHUz8kn0TrWyYI6qTw6Et8oHQ4OoawGFv/RO31IEpS
	1TboYIJQbdDTiVQL0LTZlcYDEgZ4mBil3ZYvF1/UH/mOplPFIcxdeJMUMmMirejEEb4fMHbKrP3
	LULJj3w9vTbkZrBdnNCUjoY6Jzvy7jS23l35xR8J//bT+lKD7rV4
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr32479079eec.5.1798750545845;
        Thu, 31 Dec 2026 12:55:45 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:44 -0800 (PST)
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
Subject: [PATCH net v9 07/15] net: au1000: restore receive filtering before enabling RX
Date: Thu, 31 Dec 2026 12:55:11 -0800
Message-ID: <20261231205519.1376908-8-f.fainelli@gmail.com>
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

MAC initialization overwrites the receive mode, dropping promiscuous and
multicast settings after a watchdog reset without notifying the network
stack. Restore the requested filtering before the control write that
enables RX, avoiding a window with the wrong filter.

Factor receive-mode programming into a helper shared by initialization
and the receive-mode callback. Hold the address-list lock before the
device lock through initialization so the filter snapshot stays current.
Protect callback control-register updates with the device lock as well.

The core can still call the receive-mode callback while IFF_UP is
set on close, after the driver has gated the MAC clock. Check
mac_enabled under the same lock before accessing the control or hash
registers. The next open restores the filter from the address list.

Keep the all-multicast message at debug level. Both initialization
and the subsequent receive-mode callback program the filter on open,
and watchdog recovery also replays it.

Sashiko AI review identified the close race and repeated messages.
A host test reproduced both with simulated registers. OpenAI Codex
assisted with these changes and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 28 ++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 286be05220f2..f72b4af3aaf3 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -692,6 +692,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
+
 /* MDIO may already have enabled the MAC. Force a reset on every start. */
 static void au1000_init(struct net_device *dev, bool restart)
 {
@@ -742,6 +744,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 		control |= MAC_FULL_DUPLEX;
 	}
 
+	control = au1000_rx_mode(dev, control);
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -1049,20 +1053,19 @@ static void au1000_work(struct net_device *dev, unsigned long events)
 	enable_irq(dev->irq);
 }
 
-static void au1000_multicast_list(struct net_device *dev)
+/* Caller holds the address-list lock and aup->lock. */
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg)
 {
 	struct au1000_private *aup = netdev_priv(dev);
-	u32 reg;
 
 	netif_dbg(aup, drv, dev, "%s: flags=%x\n", __func__, dev->flags);
-	reg = readl(&aup->mac->control);
 	if (dev->flags & IFF_PROMISC) {			/* Set promiscuous. */
 		reg |= MAC_PROMISCUOUS;
 	} else if ((dev->flags & IFF_ALLMULTI)  ||
 			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
 		reg |= MAC_PASS_ALL_MULTI;
 		reg &= ~MAC_PROMISCUOUS;
-		netdev_info(dev, "Pass all multicast\n");
+		netif_dbg(aup, drv, dev, "Pass all multicast\n");
 	} else {
 		struct netdev_hw_addr *ha;
 		u32 mc_filter[2];	/* Multicast hash filter */
@@ -1076,7 +1079,22 @@ static void au1000_multicast_list(struct net_device *dev)
 		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
-	writel(reg, &aup->mac->control);
+	return reg;
+}
+
+static void au1000_multicast_list(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	u32 reg;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	/* IFF_UP can outlive the MAC clock during close. */
+	if (aup->mac_enabled) {
+		reg = au1000_rx_mode(dev, readl(&aup->mac->control));
+		writel(reg, &aup->mac->control);
+	}
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 static const struct net_device_ops au1000_netdev_ops = {
-- 
2.53.0

