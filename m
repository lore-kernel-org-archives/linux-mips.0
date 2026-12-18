Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616943;
	b=vedk6IgwiLVR+PQxSmJYS/ryAt17gZJQ0itF6eIuHVN9rmrhhbL5QbyNrXkdYSmsXaZd
	 Bsa4aCbcMXVC6cUWhJwoGdGf3qp5l7SDk++JWIyFIp3mSci5p/sy/WKOVmf/owc0oNqTW
	 hvdYT0ptJmcF7xAz+rkFRj921Vzf5qU2twU4wc8o9ZH18CWtnR4xUqqwsXGHZ0B1Cbu8p
	 egRTZqu8fkuJ6B32qbLXTKd9YNs747Uz/TXMBdxGT+iLw1Uj6392EuwPAj62kyu1RGtrx
	 4kNzeqqJVUnFkLoLGDvyr2kyYNC3jSAAqN3Ix6h3CWXJzuELq9zCQ/xQbmEIf1jXkIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZRqrmANWTtzZ1l+TiZx6+W6UrtXwz0m9d6wEDjTNd7Q=;
	b=w47x+8gg5b8IWmWhtEMrTi/MHti6xxK3ZLuALfG3HcJctWZrLLoTtbr1rQSi9CYP7dNQ
	 rGsCITI6D1hKdHHPrtgwVqyN0VRo5jJgt50wBhIv+vrpIB1G/YtXJ4ys3GmD4i4xtoKif
	 dtxl40/J9d6VQpVNQ8DrsriJxK/7+p+kWV7+yBlqsAbg01XH9WLQgB2ACscRtHbiXN2oH
	 L6UmZir35uXDOuocXhnjYSqzlMF4UBKVQWIGDHDro+Ci/KmXEHxwEmpYdKfTecKsBJDaD
	 vvBUgDySgMWImi8NLb3ctZOJgKijGnqFERw8q4bVkIG92xH+qDQpFIte1yz+l6J0uPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY5fgpva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D78606A32D;
	Fri, 18 Dec 2026 18:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY5fgpva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DC61F000DA;
	Fri, 18 Dec 2026 18:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616942;
	bh=ZRqrmANWTtzZ1l+TiZx6+W6UrtXwz0m9d6wEDjTNd7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VY5fgpvaeFh3tMI0T7oKhfeLU2xH6iKGXG5I9NNab7TI+wJGT4uhG/sJ90/J1dBfL
	 IUMcd0TgP7Ox4Nfs404jmo5uo3NACDAkvueZFTvBT+OQ3w2pCdo7SMDIE3RtrVQrPQ
	 l0z1a7TO/0DDLVrnG+8qTkTNHWAs9qPcDj93/JAyZTL6NH+YwtJfT1N+PVTlC0tKm0
	 FINbwSJuL1AOISXZ5tTjzlJQzZEkYORLFdMsujNuYNw4fdPF0Ag1aE9cUiF0YsZMKR
	 FWwnyJ0GuxPQQcpjbYX+MfrYNMFtHWDaP0+g2YIESidbDq579zU4cm/wwkhIYWkXU6
	 yz9pIMiGnaD+Q==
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
Subject: [PATCH net-next v4 10/14] net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler
Date: Fri, 18 Dec 2026 19:01:43 +0100
Message-ID: <20261218180147.6721-11-kaloz@kernel.org>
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

ioc3_timeout() can free the RX ring on another CPU while the unlocked
ioc3_rx() walks it.

Take ioc3_lock once in ioc3_interrupt(), around the EISR read and all
three paths.

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index d4c64070b85f..e70d7a451cfc 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -454,7 +454,6 @@ static inline void ioc3_tx(struct net_device *dev)
 	struct sk_buff *skb;
 	u32 etcir;
 
-	spin_lock(&ip->ioc3_lock);
 	etcir = readl(&regs->etcir);
 
 	tx_entry = (etcir >> 7) & TX_RING_MASK;
@@ -483,7 +482,6 @@ static inline void ioc3_tx(struct net_device *dev)
 		netif_wake_queue(dev);
 
 	ip->tx_ci = o_entry;
-	spin_unlock(&ip->ioc3_lock);
 }
 
 /* Deal with fatal IOC3 errors.  This condition might be caused by a hard or
@@ -496,8 +494,6 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
 
-	spin_lock(&ip->ioc3_lock);
-
 	if (eisr & EISR_RXOFLO)
 		net_err_ratelimited("%s: RX overflow.\n", dev->name);
 	if (eisr & EISR_RXBUFOFLO)
@@ -514,10 +510,8 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 	ioc3_stop(ip);
 
 	/* ioc3_close() frees the rings once no handler can run */
-	if (!netif_running(dev)) {
-		spin_unlock(&ip->ioc3_lock);
+	if (!netif_running(dev))
 		return;
-	}
 
 	ioc3_free_rx_bufs(ip);
 	ioc3_clean_tx_ring(ip);
@@ -526,15 +520,12 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 	if (ioc3_alloc_rx_bufs(dev)) {
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
 		netif_stop_queue(dev);
-		spin_unlock(&ip->ioc3_lock);
 		return;
 	}
 	ioc3_start(ip);
 	ioc3_mii_init(ip);
 
 	netif_wake_queue(dev);
-
-	spin_unlock(&ip->ioc3_lock);
 }
 
 /* The interrupt handler does all of the Rx thread work and cleans up
@@ -546,6 +537,8 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 	struct ioc3_ethregs *regs = ip->regs;
 	u32 eisr;
 
+	spin_lock(&ip->ioc3_lock);
+
 	eisr = readl(&regs->eisr);
 	writel(eisr, &regs->eisr);
 	readl(&regs->eisr);				/* Flush */
@@ -554,13 +547,15 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
 		/* The reset freed the buffers these RX/TX events refer to */
 		ioc3_error(dev_id, eisr);
-		return IRQ_HANDLED;
+		goto out;
 	}
 	if (eisr & EISR_RXTIMERINT)
 		ioc3_rx(dev_id);
 	if (eisr & EISR_TXEXPLICIT)
 		ioc3_tx(dev_id);
 
+out:
+	spin_unlock(&ip->ioc3_lock);
 	return IRQ_HANDLED;
 }
 
-- 
2.47.3

