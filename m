Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616931;
	b=Z/qfoa/DS41KYkB3Z6SEp0XcgXjjtB+YHNbGhFP3hf2TWtsEgSYbgK2x6t75TeVh98fO
	 0wt0MnqWFllWndBtMWaMMcSyEHgLfxRzyf8f/BETAzpLmG8g+5FRZ+NG8eLJTBBBHzcMz
	 JyNaI+aYAugo8AyUFPnSArJ0bwNGMBXbghqOxKXOa3akZjVUTWWNZhsVnZ62hkCH6xlYK
	 c0MaevdndJRXyWr57rJsZQNjFJM8Xk5zdDYuNZSix/4D21eP5cqX5mq72yF4bS/cUj6qd
	 41VfdZ3gYgTMnWkSxn38tXLEuW76UQpyh7VB/+iIXqUQBLqohhFjs1LIcQl0lUAh8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EagcTFfM9cA9PldTEMnzk4m9Z16MmzndTpqiu43RImg=;
	b=WgqgoDILcBO6Wz8GR26BY3fr/2nF3ZUCXHyJAHaZ9gzHzkwuol3foQqMnhNShLA+DEyt
	 ExMzwJwIdiSlHEWwCrwz51X6cioegyByHg7rZ5CumfpkC3u8oVi7QV/UQSi2+x9Ykk9vx
	 RR+q6ug9anI7GsK6njMybijsYEZaMshD+vnbkE2uOAgL73TExP4Nmw12sxGsaeQnmgSur
	 WCYuIn1xUQPkiHokJBQWN8xrnD88z9GOwz8oZj+fSkPpWtimVWJKmznJJzGNvytsSPZ5e
	 cUS8X6PPLlwFm0F7fNaOA46TmyffLsW1INt7YGfamAWXlk9aTVz0/l3MO9X1RzJb01Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqq4IIJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A11606A32D;
	Fri, 18 Dec 2026 18:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqq4IIJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434301F000DA;
	Fri, 18 Dec 2026 18:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616930;
	bh=EagcTFfM9cA9PldTEMnzk4m9Z16MmzndTpqiu43RImg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lqq4IIJ9TmKjTLGdsDNf3rJgH52g4SSnlwufWEzjmCJ5P8cGOWA6XFT0w7ieDY50w
	 msf0cHuQ2cT1E1vC3iGuGdYRm3FZlvVVil5ox8TbBKtjcLUhqxpy7VPRbv349dBWiA
	 1UxuJlcQDdFg2SG47jNaYCZ4hQLJK0OUuUyCoqDhd8FpkAtLtLldELLEYql4O6jWjI
	 GaF3a3+QhM6olWL9yr8mNPAzUK4SwsURjU+mSdiaUbZynhux2W+z9+muAL+RohkTB9
	 8iIqYAg0JoxCDiMmmDC0bnJn0xb5q3AJxYIzIMV17R96033s2Vf9sjgR11dxiZd5RR
	 xOjmGkjMzrYAg==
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
Subject: [PATCH net-next v4 06/14] net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init
Date: Fri, 18 Dec 2026 19:01:39 +0100
Message-ID: <20261218180147.6721-7-kaloz@kernel.org>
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

ioc3_init() waits for the link timer with timer_delete_sync(), but runs
from ioc3_error() in hardirq context with ioc3_lock held, and from
ioc3_timeout() under spin_lock_irq(). A callback interrupted on this CPU
never finishes, and one on another CPU spins on ioc3_lock, which the
waiter holds. ioc3_error() never re-arms the timer, so an error reset
ends link monitoring.

Leave the timer running across resets, and clear ip->emcr's RX and TX
enables in ioc3_stop(), which the timer writes back.

Without this change, an injected error interrupt makes
timer_delete_sync() warn from hardirq context. Tested on an SGI Fuel
with that injection, also with a failed RX allocation; DMA stays off.

Fixes: cfadbd298e8b ("[PATCH] Fix timer race")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 05d027a00c5e..9a22a2899724 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -735,8 +735,6 @@ static void ioc3_init(struct net_device *dev)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
-
 	writel(EMCR_RST, &regs->emcr);		/* Reset, clears EISR	*/
 	readl(&regs->emcr);			/* Flush WB		*/
 	udelay(4);				/* Give it time ...	*/
@@ -790,6 +788,8 @@ static inline void ioc3_stop(struct ioc3_private *ip)
 {
 	struct ioc3_ethregs *regs = ip->regs;
 
+	/* Keep later writes of ip->emcr from re-enabling DMA */
+	ip->emcr &= ~(EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN);
 	writel(0, &regs->emcr);			/* Shutup */
 	writel(0, &regs->eier);			/* Disable interrupts */
 	readl(&regs->eier);			/* Flush */
@@ -1142,7 +1142,6 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
 	}
 	ioc3_start(ip);
 	ioc3_mii_init(ip);
-	ioc3_mii_start(ip);
 
 	spin_unlock_irq(&ip->ioc3_lock);
 
-- 
2.47.3

