Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616922;
	b=z6PdPyENzE5IXJ+hootDxOI9xuOoc99FeFhouV7f3fprNdmxzrZshXSKdsJWSO6NpdrZ
	 HUMW8OgYJgzbVHP0o2sv6j3jsmwJsIQBNzpVyxlTCVxgBMfIARUs7Q7R8+Ms4OuVqZb9o
	 LjGjHzl5AIzH45lU+/j+m/ZVxZ/ZPAwGl8n+1h3CemmQ7ufNKQrA63q1EVkRYAxI/QU2i
	 Q9dUYItOyYledqHlvdRBU1LAit8bwkWWZe4ZB63OX5iN5+/aqtDMbP/NBD0+Pad+6pZv7
	 U5xwTS9tS3Pl944fYLW9VoFPPI/6kj04eWSDD09t6XygFws9jvcXvn1TdgPvaLxwXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JfxyuEH0SyjPb9fBr3b8uQWqabpaA4wvp261bqexlsE=;
	b=Y1U1HvxfeJQQDf8+Nq8p6SyAGsE8HRmHIMuxPlMqtgrSsmUKePvxbP16NJt4db+twSm8
	 vcOWhVSx1ytC2lA0ZSxdx70Q7RiUkqkI6L3sK3qreS38ex07zE+y7yE9AwtFlFRBZDz8a
	 Xs3y8Ap7rV9ZjE08LUF6O+pdTTJHgD2KGBIYVvxgFhIC+WXrgKxKgvjo0aHnfmNNREACp
	 ajy2YfZSo+vgGpZaQljpEd6fai6on3jrbECKZLfP8JyMkWjFDAvApoKFpIcmTuCs4Tvoz
	 1sIDLqsodGxuP94TmA6ZPJpGx/oHQf0uV+DwzqVXtkDMECDU7vXvoq/0YDhTkD+CtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgyk3tvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3E9606A32E;
	Fri, 18 Dec 2026 18:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgyk3tvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1C21F000DB;
	Fri, 18 Dec 2026 18:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616921;
	bh=JfxyuEH0SyjPb9fBr3b8uQWqabpaA4wvp261bqexlsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jgyk3tviiCz32ONQDHDiXSw9P9yD25x7vBIx7qPBHAbmG9w+iXvoU353D+/FtsYY0
	 xTvwDHEvyQJZhtLTII9FZOse7saRibuqt75wAq61lHm0hoVIDgzH1eCJYK4sj9Fboa
	 Q9fdRww1czpTMAr9Rnrk8f04rrpuFqPUD40G+dDXk02lcixOxVJuLjF0n7er8KFtTd
	 6XvTn/NuzXyRzjDmGLezkj2gTW2aaA2QSLoBRdLTp+NEnj+3H7b01vyoxsraGHnXVZ
	 xJffnwys/ZTojHd4OCW1nqzW6K1kPBHFxPwO/NLbKlMyLoA0N2CeObBsEJVpYre7qZ
	 ZbjudS/61vABg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v4 03/14] net: sgi: ioc3-eth: request the IRQ in open, not probe
Date: Fri, 18 Dec 2026 19:01:36 +0100
Message-ID: <20261218180147.6721-4-kaloz@kernel.org>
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

The shared IRQ is requested in probe before the rings, lock and timer
its handler uses exist, and under devm it outlives free_netdev() on the
error paths and in remove.

Request it in ndo_open once the RX buffers exist, and free it in
ndo_stop after stopping the chip; ioc3_error() leaves the chip stopped
while the interface goes down.

Found by review; with DEBUG_SHIRQ, unbinding the driver without this
change faults on freed memory. Tested on an SGI Fuel with DEBUG_SHIRQ
and SLUB_DEBUG_ON: link down/up and driver unbind/rebind.

Fixes: 0ce5ebd24d25 ("mfd: ioc3: Add driver for SGI IOC3 chip")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/179473760071.2199510.16065103101920438822@kernel.org/
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 99c537baa53b..bac848cf2eb2 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -509,6 +509,13 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 		net_err_ratelimited("%s: TX PCI error.\n", dev->name);
 
 	ioc3_stop(ip);
+
+	/* ioc3_close() frees the rings once no handler can run */
+	if (!netif_running(dev)) {
+		spin_unlock(&ip->ioc3_lock);
+		return;
+	}
+
 	ioc3_free_rx_bufs(ip);
 	ioc3_clean_tx_ring(ip);
 
@@ -789,6 +796,7 @@ static inline void ioc3_stop(struct ioc3_private *ip)
 static int ioc3_open(struct net_device *dev)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
+	int err;
 
 	ip->ehar_h = 0;
 	ip->ehar_l = 0;
@@ -798,6 +806,13 @@ static int ioc3_open(struct net_device *dev)
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
 		return -ENOMEM;
 	}
+	err = request_irq(dev->irq, ioc3_interrupt, IRQF_SHARED, "ioc3-eth",
+			  dev);
+	if (err) {
+		netdev_err(dev, "Can't get irq %d\n", dev->irq);
+		ioc3_free_rx_bufs(ip);
+		return err;
+	}
 	ioc3_start(ip);
 	ioc3_mii_start(ip);
 
@@ -814,6 +829,7 @@ static int ioc3_close(struct net_device *dev)
 	netif_stop_queue(dev);
 
 	ioc3_stop(ip);
+	free_irq(dev->irq, dev);
 
 	ioc3_free_rx_bufs(ip);
 	ioc3_clean_tx_ring(ip);
@@ -878,13 +894,6 @@ static int ioc3eth_probe(struct platform_device *pdev)
 		goto out_free;
 	}
 
-	if (devm_request_irq(&pdev->dev, dev->irq, ioc3_interrupt,
-			     IRQF_SHARED, "ioc3-eth", dev)) {
-		dev_err(&pdev->dev, "Can't get irq %d\n", dev->irq);
-		err = -ENODEV;
-		goto out_free;
-	}
-
 	spin_lock_init(&ip->ioc3_lock);
 	timer_setup(&ip->ioc3_timer, ioc3_timer, 0);
 
-- 
2.47.3

