Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616934;
	b=t3GqhdpgYQdEkhzDXk7ZDB/94Qb00AadAlxfOBr5uujkam/H6hPFGvP1KSD6kZaK4rxi
	 0ZH/INFgUSrK5MtDOfTQUpZTvsj/8hkheQRJfK7QI0ecCwDbkczeqf9glWL/5/06Xp4lr
	 e1fWKbnOARh0QPmIeC1CEcAmftc4gqN2KdH3GrBqhcBgiSPV+Skl4nkqmg4pxUOsPNXdQ
	 NgpSzF4UJ4Ay7owVgaiW3PGn1bT7SdOs2B3ShlnLrEm9tW+EiHXZdTsgG4lelfZNBrRME
	 CWZPZdjULdBdUyoZdEM9S7nGtCDryWxCCCVcT3gFf4bhxY8Hy5aPjrXccfsObzA0d0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zeHeGRuyo5eKUjzT5Adind/HX0fa+eJW25AlrIVotus=;
	b=e8heUgIa2foRp1hOZWPLSHdObfMFP6Zd5dWG7Q82aphRCr/UNEAgr0jKVHrhEbhrKRiA
	 g/UxkCwFSb26fDOAh5spF4FPihYP0uJgS7Ct+dRMkqlgM5rdvTpvqFLqTRwFAxaorQSTo
	 G8uFnXpIlNDusw6iykY6JbDgLzxW2h4egjZs0AppkKIH+5EUH1q81XbQ31GB2JFxk8yws
	 cpvZvcbd65XGWWqFTkxkWwzU+Qz7UBOoyAd82jOvSuaNpzMvp4mVDPWu4Rl8g0OxxZzyO
	 ObvtEjqCnx3ogPvCFhMd9SMKMfB9p0CuJfPXicQ0RzsImJhvq3IQRLgMcodm+yIzJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okPiPijh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365CA606A32D;
	Fri, 18 Dec 2026 18:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okPiPijh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8451F000DA;
	Fri, 18 Dec 2026 18:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616933;
	bh=zeHeGRuyo5eKUjzT5Adind/HX0fa+eJW25AlrIVotus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=okPiPijhMzdTk2tNQ3kCUuFpO4PDV8tYRaEMkyJO+ClajGSDirzTJH2nfDB4SHNcr
	 cblrbYjp+ixG7LcPux24dBGSA2YjZzvfyze7DJ78/ekSO42NrfR206Syi4xN56G5Cj
	 /uweFMVlpIhrCVTcx4N/5c4UVpj6U1b/Wl+n5KIy0L7A0/+X/ge5vDkpNIQA++3E6t
	 tHDuzc9sNGdr19JU261XI6qhib6BUx3KumgZphkb7BqRmMfEHAHgVNDSTQ96omzIqO
	 6dWdKk8lzuxISZKFhhcDrtoYWofQZ9Nkjq1EIyhEJwDirthj3sJXY53aWkZDy/w+53
	 pO9tmcCrXpa0g==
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
Subject: [PATCH net-next v4 07/14] net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close
Date: Fri, 18 Dec 2026 19:01:40 +0100
Message-ID: <20261218180147.6721-8-kaloz@kernel.org>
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

ioc3_close() calls ioc3_stop() unlocked, while ndo_set_rx_mode can run
on another CPU (IFF_UP is cleared after ndo_stop, and dev_mc_add() needs
no RTNL) and write ip->emcr's RX and TX enables back.

Take ioc3_lock around ioc3_stop().

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 9a22a2899724..e5459ecefaf7 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -832,7 +832,9 @@ static int ioc3_close(struct net_device *dev)
 
 	netif_stop_queue(dev);
 
+	spin_lock_irq(&ip->ioc3_lock);
 	ioc3_stop(ip);
+	spin_unlock_irq(&ip->ioc3_lock);
 	free_irq(dev->irq, dev);
 
 	ioc3_free_rx_bufs(ip);
-- 
2.47.3

