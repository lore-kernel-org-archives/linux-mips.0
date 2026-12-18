Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616927;
	b=fx2zzuZwPM9luW+USP6tk6JwCId19I09oolhFnfGMYrPNNc9CFptsPrMHCJd69CJC6h6
	 J2WMUx0xUdHxs3b31wWPz2dOGyY3JXV/9yN+TOS0Rgmq2arTYUI748tCqpFI875ivCUeI
	 bgjkaF8L06TEuCBLFlKOuDMlc3j66VXYOY2Y4hZWqE2JGe5JdEw74D90uHKEqaeNPYgEh
	 JloM9fSm2sgv7+tsTmYEP1T9pu0070oNaPLBP2361B23e0bsQuWY5WTo/OCoKMFljmow2
	 IZEcgYbzLUV/cQZJv5MN9BwtkCWngLRQrmaEUvlqMDazOu6QjXaFK5nDEd08xFWDnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kIHTINFoBaSxPtRSRvbwAHN3s7muOtGcPQqexi1sLm4=;
	b=iOWgHk90L9AgRQ3ek4WLFsOIA2xFpLyXNJSnYeSXcftIJ8Q+9QNmRCqI0LaAmi4fWdHr
	 M4ar/EpRJHRnCb/Qn/fKWNlrAc5lBO9DuoNfqeco1jnfjJAJmXDrsQytPfhwBJjlBJh+W
	 o7q6Rt2yKCW8i/OGg2EZPD6M+ijRsYIis7KPd/UEhjeLQt919e2/+O3aw2Q+PXMmmh78w
	 HWBCO4CN049++68PM+VmnjuOCGrUlkjA2FC9gV2UW67tuKgoRMKJcIblZQdf7uUkxVpE1
	 7aK5ZaBCjPrJY2jTCkpZDEj0y2ISMVHoGJ6sNnJBBTJWrjd6ITUDMFP5gt0bnhzOm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq97i8ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE145606A32D;
	Fri, 18 Dec 2026 18:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq97i8ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CC31F000D9;
	Fri, 18 Dec 2026 18:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616927;
	bh=kIHTINFoBaSxPtRSRvbwAHN3s7muOtGcPQqexi1sLm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eq97i8keIGw14+8KOKlu38uny+APnIuNSH3hAsncx4S7DgRZeUahjrkd4phHYX6S5
	 jagh7A+wmiPofvmX7R72OKf6zTCCfUPvPN3K/vykxK7/rSJXiJP0WAqI5+SnLYjMoo
	 EAv7+LR4sDOVfOmzurz11UJD+mSfuv553DGmNAKVMvX8Uacv1zdNbV8FTEF3dVT0eJ
	 ML3QeZwrZVYiIkPjDXedKrQPKGIDNWaVFkwF+EZhyJSndINH2HZLD6E5SXA35FgIf/
	 zoRgN1rRnb41owsqOPKPmkITgRWee+rdXQ1EqsLurp/76k8R3gyqO2ipAtNotMS9KQ
	 wtrSSc5sqcaCQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v4 05/14] net: sgi: ioc3-eth: finish PHY setup before registering the netdev
Date: Fri, 18 Dec 2026 19:01:38 +0100
Message-ID: <20261218180147.6721-6-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218180147.6721-1-kaloz@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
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

ioc3eth_probe() arms the link timer before its last MDIO reads, and its
link setup after register_netdev() races the timer and ioc3_open().

Arm the timer only in ioc3_open(), and turn the carrier off there so
the timer's first run with the link up sets up the duplex on every open.
ioc3eth_remove() then no longer needs the timer_delete_sync() that
commit 18a28f3e107e ("net: sgi: ioc3-eth: unregister netdev before
freeing DMA rings") kept for an interface that is down.

Discovered by an AI code review agent; the races were not triggered.
A reopen keeping a stale duplex was reproduced on an SGI Fuel, with a
kernel modification that set the PHY to 100 Mb/s half duplex
while down: the MAC stayed in full duplex before this change and
followed the PHY after it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index fe2233c3f990..05d027a00c5e 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -815,6 +815,8 @@ static int ioc3_open(struct net_device *dev)
 		ioc3_free_rx_bufs(ip);
 		return err;
 	}
+	/* Off until the link timer's first run sets up the duplex */
+	netif_carrier_off(dev);
 	ioc3_start(ip);
 	ioc3_mii_start(ip);
 
@@ -853,7 +855,7 @@ static const struct net_device_ops ioc3_netdev_ops = {
 
 static int ioc3eth_probe(struct platform_device *pdev)
 {
-	u32 sw_physid1, sw_physid2, vendor, model, rev;
+	u32 sw_physid1, sw_physid2, vendor, model, rev, ssram;
 	struct ioc3_private *ip;
 	struct net_device *dev;
 	struct resource *regs;
@@ -938,7 +940,6 @@ static int ioc3eth_probe(struct platform_device *pdev)
 		goto out_stop;
 	}
 
-	ioc3_mii_start(ip);
 	ioc3_ssram_disc(ip);
 	eth_hw_addr_set(dev, mac_addr);
 
@@ -951,26 +952,22 @@ static int ioc3eth_probe(struct platform_device *pdev)
 
 	sw_physid1 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID1);
 	sw_physid2 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID2);
+	ssram = ip->emcr & EMCR_BUFSIZ ? 128 : 64;
 
 	err = register_netdev(dev);
 	if (err)
 		goto out_stop;
 
-	mii_check_media(&ip->mii, 1, 1);
-	ioc3_setup_duplex(ip);
-
 	vendor = (sw_physid1 << 12) | (sw_physid2 >> 4);
 	model  = (sw_physid2 >> 4) & 0x3f;
 	rev    = sw_physid2 & 0xf;
 	netdev_info(dev, "Using PHY %d, vendor 0x%x, model %d, rev %d.\n",
 		    ip->mii.phy_id, vendor, model, rev);
-	netdev_info(dev, "IOC3 SSRAM has %d kbyte.\n",
-		    ip->emcr & EMCR_BUFSIZ ? 128 : 64);
+	netdev_info(dev, "IOC3 SSRAM has %u kbyte.\n", ssram);
 
 	return 0;
 
 out_stop:
-	timer_delete_sync(&ip->ioc3_timer);
 	if (ip->rxr)
 		dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr,
 				  ip->rxr_dma);
@@ -988,7 +985,6 @@ static void ioc3eth_remove(struct platform_device *pdev)
 	struct ioc3_private *ip = netdev_priv(dev);
 
 	unregister_netdev(dev);
-	timer_delete_sync(&ip->ioc3_timer);
 
 	dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr, ip->rxr_dma);
 	dma_free_coherent(ip->dma_dev, TX_RING_SIZE + SZ_16K - 1, ip->tx_ring, ip->txr_dma);
-- 
2.47.3

