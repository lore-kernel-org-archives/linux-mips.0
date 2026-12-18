Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616937;
	b=xH5O5MqtovwkbAXZJBlkLPgKFnl6hcij0k4eOiOoAdtrd8N6P/tTJ20fh01tyMnzgm93
	 uXe7GN6iRb1AydOnvdGXX3paeBtMrzXPTJV3fTNMZJBHzgI6406R6nk4KAqR1fVC9ex7i
	 qVQtBda9WcD74mwu5v014tiH17itqF8HmJb2VtKRFNtZGIhHl7hK7KkWyxXGwwpHbylVc
	 oWm5tRgWq0gWolhkdZBwCgimHeyzUQE4B38czoEDEuLXAtzR3OeDV65RtBZbJXgbn3VKT
	 UXYeTjacHSZRGFy/ApAhmdW0HCnYbIeOXnV39lAnnMOVdcy9nNx0q56xX4J46ER4oSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=but7y2k9Q/Qlfmsi/aJG2ZRQygvGredPTHitxV6b670=;
	b=rM2V8XxBL8ST5KMRB8ztMhli+DgoPSN4YkS+KUMafaCfd9a3kP0YzX4iqwr1L3+G9Yed
	 JtWlrI66FzClgKjerkNLEKepFErgRXUDzg0noNsB1vLK8GxoX9xsrBHugx1usPvbKT7cT
	 WntGDBpLcmBXmDX6o98kf/63S+B7fWWhWphE9MxBguyexu/bF5Kfd0Gvzr2sF1Di4ug84
	 EDEXiuPecwhEHvmcx+um+Z6lurPVuisMx/bGw/M747cKom27OIDqAEs64o0nc0OWzBkUJ
	 pvLGCgLQxxPFqz47YEim1qFP2+PC1DrbczwW1OejSVFVwLoVp4oDNWZE8AAflRdz2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn70Owpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02C3606A32D;
	Fri, 18 Dec 2026 18:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn70Owpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D45E1F000DB;
	Fri, 18 Dec 2026 18:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616936;
	bh=but7y2k9Q/Qlfmsi/aJG2ZRQygvGredPTHitxV6b670=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dn70OwpoIqtKZ100iXp2vbT+/sz+tdb3in7T7PIRtfIG2gAIJGBEQz0UkBaVlo1uM
	 3Cr8iuzDd0DeOzavqEHDaHEY/LjFkfO6j6l0gEhgzXDkfj+zTu96HaIkC8Th4ttnaC
	 nncgW7AC9AmqSWj1R9HfzXJF0WlFdvbNncPAoZ9gqm09aG5CMvD5ZSDlJWVj0MRSJR
	 fLIErnioDROPAfrphlJBbMw9lXxkMIcU30PzH+IKGqxJdMT/VkoU0PpMI1GfHuA4iC
	 3YDdk8CIncCbYx5g4fGDi7PfDBZ+ciVpIGWDPJS6bzcOKEnj35PSraMX2Y4ezLkaki
	 NFSbZe43bFAbg==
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
Subject: [PATCH net-next v4 08/14] net: sgi: ioc3-eth: allocate the RX refill before consuming the skb
Date: Fri, 18 Dec 2026 19:01:41 +0100
Message-ID: <20261218180147.6721-9-kaloz@kernel.org>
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

ioc3_rx() calls skb_put() and eth_type_trans() before allocating the
refill, so on failure the skb is recycled with skb->data moved and its
descriptor read from frame data.

Allocate first; check the byte count before skb_put().

Discovered by an AI code review agent. With refill failures injected by
a modified kernel, an SGI Fuel's RX stalls until an overflow reset
without this change and keeps receiving with it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index e5459ecefaf7..0ce224a3020d 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -382,11 +382,9 @@ static inline void ioc3_rx(struct net_device *dev)
 
 	while (w0 & ERXBUF_V) {
 		err = be32_to_cpu(rxb->err);		/* It's valid ...  */
-		if (err & ERXBUF_GOODPKT) {
-			len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
-			skb_put(skb, len);
-			skb->protocol = eth_type_trans(skb, dev);
-
+		len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
+		if ((err & ERXBUF_GOODPKT) && len >= ETH_HLEN &&
+		    len <= RX_BUF_SIZE - RX_OFFSET - 4) {
 			if (ioc3_alloc_skb(ip, &new_skb, &rxb, &d)) {
 				/* Ouch, drop packet and just recycle packet
 				 * to keep the ring filled.
@@ -397,6 +395,9 @@ static inline void ioc3_rx(struct net_device *dev)
 				goto next;
 			}
 
+			skb_put(skb, len);
+			skb->protocol = eth_type_trans(skb, dev);
+
 			if (likely(dev->features & NETIF_F_RXCSUM))
 				ioc3_tcpudp_checksum(skb,
 						     w0 & ERXBUF_IPCKSUM_MASK,
@@ -419,6 +420,8 @@ static inline void ioc3_rx(struct net_device *dev)
 			new_skb = skb;
 			d = rxr[rx_entry];
 			dev->stats.rx_errors++;
+			if (err & ERXBUF_GOODPKT)
+				dev->stats.rx_length_errors++;
 		}
 		if (err & ERXBUF_CRCERR)	/* Statistics */
 			dev->stats.rx_crc_errors++;
-- 
2.47.3

