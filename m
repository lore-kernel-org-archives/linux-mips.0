Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616945;
	b=1bs2ct3hnq2F2Dz4oZjp1O8Ra5+i3+cRN/ItVrphz5BbIorYvBijbNk8GhmTqSWxpSey
	 TYQLHVrvVt6obdQ3nn/0j8gY6uQLFBOCZKXHra+lhyoQtG6T44a5PaMla3FObwDMCZR9b
	 Fb+L+q6cGBkS4Z26shlYyU/5z9PhSCG+BywM3IFLZLW7XTlHj9DcG4aXJhrbo4PRLkHQk
	 kQ2kSIqPo6/TU04E8L1UwBbj+t/0aVcvvrDpC64JmpLSuagIAXgxzDR+efdzRLn8og3t9
	 6IjPhHDJXz1e48v1nwxgjL38Pa762c5nVCE9BymPYJlMgprIelCQ0kWgk9dAJ/YuuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hsinpO0LRvBVDbZxWZ5cXIlBhQF/tG5ff33BQO+bQfc=;
	b=q9t/kWXJCXd98nzGJiVhMHsh2IVnRCIrtFpOckvqCMcS3eBfT6BVgPQpqk7oYsBwwmHl
	 NQcOSdAstc/I60sQTDja0BsL28tO7JMCY1Pc9skFo54cr9znFIZq5O6HXnPT01UlWdof4
	 7KL8e2iY7SjhbqV1Tbwt/evwYYjrDVZQxNCRlyZCTV+t+SERI5uBSBSPraI/wrR9IM67R
	 vIubEdL6fyNNPdhL+zAMzTo20kB3+75PZwJ2TSb6GcwTVNXd/Iu9snjtHH6o7UssU3htZ
	 /X9WUyWwla97QpwVcf5r/j5IiAw9sq1Or6h8ZO9DN33wDXbXO6sA471x2Qmj5tJY6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTGf8vf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC07606A32F;
	Fri, 18 Dec 2026 18:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTGf8vf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0361F000DA;
	Fri, 18 Dec 2026 18:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616945;
	bh=hsinpO0LRvBVDbZxWZ5cXIlBhQF/tG5ff33BQO+bQfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OTGf8vf6Z6RYMXAoKPkuyS+uIuF15UQFnukc1n8rTDj36r9Jt0xAj3nZa5s1zZ0SK
	 cPfuGsjFg5VOqHrevW7g8HkWqDdkKx5r0CPCJFGtvTWmhb4Y+VwX548YxisJQU0y8x
	 uQao47GmCBQ7lQkdVKkQKgHqFZRcmoyRnEns1kJwuml5Cjvramkt1syIulpx1mDeHE
	 TUag+CLUysNXXfqs/Y3Q7tBDBulNOnosHO1JQ8o3HZw32iJ05L9/LV1PUlOyIg4R5E
	 YmmcNS9lrJFSracWDRyHHlDzvAClVu5RaAZedwdpVV1yHFomP5HzoLrKi5UCc3Ka2d
	 31feJTuZHoZNQ==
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
Subject: [PATCH net-next v4 11/14] net: sgi: ioc3-eth: unmap completed TX buffers
Date: Fri, 18 Dec 2026 19:01:44 +0100
Message-ID: <20261218180147.6721-12-kaloz@kernel.org>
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

ioc3_tx() frees completed TX skbs without unmapping their buffers, and
ioc3_clean_tx_ring() unmaps the descriptor addresses, as rewritten by
ioc3_map(), instead of the DMA handles.

Keep the handles and unmap them in both paths.

Discovered by an AI code review agent. With CONFIG_DMA_API_DEBUG on an
SGI Fuel, 20 1000-byte pings leak 20 TX mappings without this change
and none with it.

Fixes: ed870f6a7aa2 ("net: sgi: ioc3-eth: use dma-direct for dma allocations")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index e70d7a451cfc..568a05efaba3 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -88,6 +88,9 @@ struct ioc3_private {
 	dma_addr_t txr_dma;
 	struct sk_buff *rx_skbs[RX_RING_ENTRIES];
 	struct sk_buff *tx_skbs[TX_RING_ENTRIES];
+	/* The descriptors hold these with ioc3_map() applied */
+	dma_addr_t tx_b1_dma[TX_RING_ENTRIES];
+	dma_addr_t tx_b2_dma[TX_RING_ENTRIES];
 	int rx_ci;			/* RX consumer index */
 	int rx_pi;			/* RX producer index */
 	int tx_ci;			/* TX consumer index */
@@ -111,6 +114,7 @@ static inline void ioc3_stop(struct ioc3_private *ip);
 static void ioc3_init(struct net_device *dev);
 static int ioc3_alloc_rx_bufs(struct net_device *dev);
 static void ioc3_free_rx_bufs(struct ioc3_private *ip);
+static void ioc3_tx_unmap(struct ioc3_private *ip, int entry);
 static inline void ioc3_clean_tx_ring(struct ioc3_private *ip);
 
 static const struct ethtool_ops ioc3_ethtool_ops;
@@ -465,6 +469,7 @@ static inline void ioc3_tx(struct net_device *dev)
 		packets++;
 		skb = ip->tx_skbs[o_entry];
 		bytes += skb->len;
+		ioc3_tx_unmap(ip, o_entry);
 		dev_consume_skb_irq(skb);
 		ip->tx_skbs[o_entry] = NULL;
 
@@ -618,7 +623,7 @@ static void ioc3_mii_start(struct ioc3_private *ip)
 	add_timer(&ip->ioc3_timer);
 }
 
-static inline void ioc3_tx_unmap(struct ioc3_private *ip, int entry)
+static void ioc3_tx_unmap(struct ioc3_private *ip, int entry)
 {
 	struct ioc3_etxd *desc;
 	u32 cmd, bufcnt, len;
@@ -628,12 +633,12 @@ static inline void ioc3_tx_unmap(struct ioc3_private *ip, int entry)
 	bufcnt = be32_to_cpu(desc->bufcnt);
 	if (cmd & ETXD_B1V) {
 		len = (bufcnt & ETXD_B1CNT_MASK) >> ETXD_B1CNT_SHIFT;
-		dma_unmap_single(ip->dma_dev, be64_to_cpu(desc->p1),
+		dma_unmap_single(ip->dma_dev, ip->tx_b1_dma[entry],
 				 len, DMA_TO_DEVICE);
 	}
 	if (cmd & ETXD_B2V) {
 		len = (bufcnt & ETXD_B2CNT_MASK) >> ETXD_B2CNT_SHIFT;
-		dma_unmap_single(ip->dma_dev, be64_to_cpu(desc->p2),
+		dma_unmap_single(ip->dma_dev, ip->tx_b2_dma[entry],
 				 len, DMA_TO_DEVICE);
 	}
 }
@@ -1086,6 +1091,8 @@ static netdev_tx_t ioc3_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		}
 		desc->p1     = cpu_to_be64(ioc3_map(d1, PCI64_ATTR_PREF));
 		desc->p2     = cpu_to_be64(ioc3_map(d2, PCI64_ATTR_PREF));
+		ip->tx_b1_dma[produce] = d1;
+		ip->tx_b2_dma[produce] = d2;
 	} else {
 		dma_addr_t d;
 
@@ -1096,6 +1103,7 @@ static netdev_tx_t ioc3_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		if (dma_mapping_error(ip->dma_dev, d))
 			goto drop_packet;
 		desc->p1     = cpu_to_be64(ioc3_map(d, PCI64_ATTR_PREF));
+		ip->tx_b1_dma[produce] = d;
 	}
 
 	mb(); /* make sure all descriptor changes are visible */
-- 
2.47.3

