Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616940;
	b=MwqYG8pxYOKk+/wuJ0frGtomkzDPp/c6dEHwOOGUdRkiqmdTAckvd6n6FEJorQUHNukB
	 i3qqUqG1hVE4SmiTK9ffhQoFqhRL5IT+fpenye98dJpJ2K2zleJ9pyD7vPrWwDmbTlbJZ
	 vIH9VZ8A5KqmUCk8wX/l25l8EgM0MvmfnI6FlpWZ9NKT2LRsJt3giUHcLky48s+ltuX6I
	 g8SifdoVm7ZRCC7t0AUPfzGiUspxgEDcLZ6pAwZIS5fyHctvvBRkCb28uLjgBDJhVwPWL
	 PS/vFi5yQCqiBs6aVUD7PNAU1m9HynCC0LIGm9qtYfnweocKfOYxYVKJ56tKU9l5ndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dPXqL7kl9gbLwDCL1H3XMSvPAcldjDq553aWjQ7qAAE=;
	b=Ft2kVIIYf8aXtkjyq3v++/N1AlitxnM8lYcwgtEDnULq0DXP86+aRp6EhqpK/HjBmwtO
	 Et87Pur7ZvTNluQaqHbtDphzM2fG1NiNxQAG6B4o7xeO//FKiiTUoRsaE2Dah7+lMHWo1
	 FRk+o54kVdi8/q0uZSq6b6tWt4/QZqjhBFiO/7stPhgldyHYWtkobtxR6L3M3rW0GOvsY
	 c2KZ9P1a52TnPqC2zvwhKeuIAdQLvorgzhsl/XLS9zTARBiYNZ0ZbIxPJFb/ovfU+UxAg
	 LSrVJzmChHcQEPBvqNo4x67pwu6Ew3st1LE+u7nD9VyiGIqcnrbPEpvut6Gf/KVHUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8Novt4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BDA606A32E;
	Fri, 18 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8Novt4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4533C1F000DB;
	Fri, 18 Dec 2026 18:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616939;
	bh=dPXqL7kl9gbLwDCL1H3XMSvPAcldjDq553aWjQ7qAAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y8Novt4sqaoAFWqWsgwi8GX+Gh1ogGVUdPE5idASrvLQN5IVaxX2QBTA0o7KsUJ5A
	 nd7c72DwUaq9pwPPjpXuyuu/Fri13JjK5iKW82GfNIur8XK2yWJt9imgzoSd9mF0oW
	 cMgwtltvsybJgOAfHI0UGDkfmc1Fh6X1qJIffkciz3+jLMjZyXMaTIZsCvRyrVyeEr
	 okgNL/jpk1KwgAdvRl2n8zpLPbvGDWrW/wEKKzGco0GBypCGwxprXO+97HUHwSGzon
	 gHaoPmlXwH7IMdeVRAi+jdf3Ld+uKmaUTB0VnvSuviahwwH9jZR/DCWXClOnf/Wu8V
	 4Er0Yg5leochg==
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
Subject: [PATCH net-next v4 09/14] net: sgi: ioc3-eth: stop the queue when an error reset fails
Date: Fri, 18 Dec 2026 19:01:42 +0100
Message-ID: <20261218180147.6721-10-kaloz@kernel.org>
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

When ioc3_error() cannot allocate RX buffers, the queue keeps running on
the stopped chip until the TX ring fills and the watchdog fires.

Stop the queue so the watchdog retries the reset, and wake it under
ioc3_lock in ioc3_timeout().

Discovered by an AI code review agent; tested on an SGI Fuel by
injecting the failure. Without this change, the watchdog had not fired
20 s later and a ping failed.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 0ce224a3020d..d4c64070b85f 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -525,6 +525,7 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 	ioc3_init(dev);
 	if (ioc3_alloc_rx_bufs(dev)) {
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
+		netif_stop_queue(dev);
 		spin_unlock(&ip->ioc3_lock);
 		return;
 	}
@@ -1148,9 +1149,9 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
 	ioc3_start(ip);
 	ioc3_mii_init(ip);
 
-	spin_unlock_irq(&ip->ioc3_lock);
-
 	netif_wake_queue(dev);
+
+	spin_unlock_irq(&ip->ioc3_lock);
 }
 
 /* Given a multicast ethernet address, this routine calculates the
-- 
2.47.3

