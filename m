Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795881116;
	b=Zc+NAIPeAsa0KVrCbjI5I092yI+XhvUb1qoShY3JeOijOwdx5QnEKlibSumFme7znh9u
	 DX3wQg8WeIqJWWftJCu5nzG8ESh8+hK/OrQ/HeoH2PrvMKzfX6rGGD3oqLxcPBfj4pG1u
	 CgddVjZUe4+154/nUNgah41aVb7+4XVoCOLLGOXhn46gsM7elFrojTYotFLSqzCxP5+1l
	 N7Dg0XGiszMfitFYYR2acgbf6S/p5gyrHzfwHFsKKYe2R3bqh3dC1inBh1H1q6v4rdqd2
	 D+hekYGYFbii/Y4AOau6op1N1HRmc0W5L3EVMjGjojRD/njbVczppcAqf8t15uYL4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795881116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tkbwSyU+lpCxfq68+eM7Z8lXaTTslfP02OUcnKmZ9sg=;
	b=sGglRcrPYdFO1VhHL6M9enib1iuF64t6ZPbLzLrrFblRKVv/UblIz6DzhQxEu/BLjmfC
	 rSr5TiQuyO/6xDd0kv+eCJF5YNKMLgrru8XyzZ2YgF9gpNS8FIsqPxtjWTBOwEjoRaUuG
	 orr+gfCmL5ZWPdZx6V9r+XlUSNv3Z0Az5AVi35Fq/gyybKUMT5sLl53dr0/LvI0DDJQVm
	 M07PlwyNWe28Yg26q/IGHOZJS4NBziS7ynFZghx1ZdN/qCw9aDk0kBzeBPLnJoSMWHSND
	 XEkjf4FRF3YOkWQ02foqQerXwSBBPmMQNCjVI4ruMsuqi6hvx2Yy9CY7wb2YZNo2iXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi9bJB2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357A0606A31C;
	Sat, 28 Nov 2026 15:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi9bJB2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4461F000C1;
	Sat, 28 Nov 2026 15:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795881115;
	bh=tkbwSyU+lpCxfq68+eM7Z8lXaTTslfP02OUcnKmZ9sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mi9bJB2uvPExHOGkccG5BJ8JrOyuZq5sB4XjPk3PgmWxqkOLIIpSai3eh+0HVxFCM
	 m7hGiJMl64bDmy0AOEXfmCCSCSDJB9rz4YXQ6/Jb1XRdRXmpMb3W9GGunXv3AOQ+fE
	 nwyf2vHE6FX1iuBd6g5ii+6UEwRLmCdXDKz86q5pq4oWMbUNsEQveZWoxicWsSaeZF
	 S49PO8wXnXvA+2XlATYyMfKxKO2xXtLfnS9JC7rS/hsa0Wglfhg4pHMwdg/HFm9TmP
	 bdVVOg9QP56B6AfWonufjbuJYY4nRFnzF+4xuq7ePu2M3CHY9qBICBLjqpTv5CvLYK
	 TRbe9e+xuusqg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v3 2/2] net: sgi: ioc3-eth: take the MAC address from a device property
Date: Sat, 28 Nov 2026 16:51:46 +0100
Message-ID: <20261128155146.2836-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128155146.2836-1-kaloz@kernel.org>
References: <20261128155146.2836-1-kaloz@kernel.org>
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

The system-board IOC3 of the SGI Fuel has no MAC PROM on its 1-wire
bus, so an ioc3-eth probe there would defer forever. The Fuel and the
Origin 300 take the address from the L1 controller. Take it from a
device property, for platforms that describe the address that way.

Read the property first, so a board with both does not depend on when
the 1-wire bus is enumerated.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/179508377126.3136.8138823841306639675@kernel.org/
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 8ea6a54d6da3..a3e6f511d43d 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -857,8 +857,9 @@ static int ioc3eth_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "Invalid resource\n");
 		return -EINVAL;
 	}
-	/* get mac addr from one wire prom */
-	if (ioc3eth_get_mac_addr(regs, mac_addr))
+	/* get mac addr from a device property, or from one wire prom */
+	if (device_get_mac_address(&pdev->dev, mac_addr) &&
+	    ioc3eth_get_mac_addr(regs, mac_addr))
 		return -EPROBE_DEFER; /* not available yet */
 
 	dev = alloc_etherdev(sizeof(struct ioc3_private));
-- 
2.47.3

