Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581471;
	b=MsHqCda6J+/QktFzoW2NwLJral35aH0PXmT0N2Bvqxhuu02Ij9zoItzfkTFVl8pLyQCy
	 AVDCx5q84P2BOPDZshJUVNBFi1gWVMCThWwjVID4TP8OndYPDHOYo1MLrbhu9daGmWbbs
	 hFbYq+HjSrGjb83QoYYIV/mM3FjE5mI490rkiWmL7rsFuQQwrbqiTAnSNtIqlB7ykaCHp
	 tTWXgtGtsBp6yh4HTTv835efUMbS57Oise2ywVyCI+5d1eTzqEwZGgcvYKJrkl5npmjJ5
	 /gBz5kFkyf9zYdlnQN0VRnMOYuSgXLy1I7l63Gpe0IK6ED2FN5VNsUO4wvUAn3qcoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tkbwSyU+lpCxfq68+eM7Z8lXaTTslfP02OUcnKmZ9sg=;
	b=koh2eTHmpEkESIYzDWobgbEw63KbE8ZtnIke6ZNAvCAoi+V8THt+hs/CIPa6OpG6uv9s
	 l1G9XOmaBdsHnSkyIbfpfT8Dn4FnJUxE1x2EHk+mcovwr30/Yw5ItmJjJI55/wWxAXZuQ
	 Hj6+40nNuZQ92fEb3CuwTsES/sHdEFL98fSgzqjvjf01JmMgOdfF0J7vkNEj9DTb+abEv
	 8vSfwo8Bg/FVW8tmBczfgSzF4kDs/AAw1t/PXluYowmglh3uLko2O9EeeLvrnDGfyr8tX
	 zewt3tB5wKJFrJwZevWrV5TaDZi9sfdTH5ZlrDDlqIsB6GX1ApOsJ16cS7/czeEUpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4kHZABc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF914606A32D;
	Fri, 18 Dec 2026 08:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4kHZABc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10BE91F000DA;
	Fri, 18 Dec 2026 08:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581471;
	bh=tkbwSyU+lpCxfq68+eM7Z8lXaTTslfP02OUcnKmZ9sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y4kHZABc9mbR7aQl3ikBq/uMsHBpMTmQrgxV2docg6QAqmSmXxmmp3H1HhTC+rag0
	 96RoaYNQi+RKcodUcmnxzmDH7DNFiDWusyxG1xLVLYXAOu3iH72p+YvILgK3tsimer
	 HbMGkTH2y+Ra0X3+pZDcLtgoeOWrNOe7MxS2DM0jLksXF72l0TWTGNcuS5J9BjyrGi
	 /+1nDBvRdtfOhHYl+kAxaDl11H6Zv4wGzCOl2ch3pKbgY9B3lrBSvsiSybWWka6/bh
	 ys7sLu78HUggIc79N5+cRl7kAkFmyiR/zOE+tC5fmxhZKgxrCF7Wvv6HUk39+hoVtX
	 bYkTSDG8/6dEg==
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
Subject: [PATCH net-next v3 RESEND 2/2] net: sgi: ioc3-eth: take the MAC address from a device property
Date: Fri, 18 Dec 2026 09:10:59 +0100
Message-ID: <20261218081059.25332-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218081059.25332-1-kaloz@kernel.org>
References: <20261218081059.25332-1-kaloz@kernel.org>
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

