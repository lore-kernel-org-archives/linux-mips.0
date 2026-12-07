Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644253;
	b=MWCawM9dIl35+Sj1c7j9/1WqFWP7BvPOxBxIlxZ/sUXUEKuXNUUhDiDcS/3ONPZYsYLY
	 E72ry86H48mQyOl1K6W8kLeB/dZLRlHjKU5SnToaKGNsyu1m58lZMVEO6fb/y6rqwRPRi
	 ZlRs9TitsEO5bPuD3Mj1awCLyNeQecvHcDqjYJdZJsrr0Jba38SRdf+AN2bQbfMopPwMm
	 g642chVqoh+k6qV6RcxqFu0PwJvtcaJSVLBf4QHNuUWabeVB+vPb0CwbdheLC69hhfe4S
	 YszDj06pPhZzLkaxPiq70rSItXXG8Z1ANFaG6L5T4sgVX427iTizZCDEn7f3xshn0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kpcWFdLlSX/ZiQoZCl+ZMIOH2w7heBgcXxpzEQH7PJk=;
	b=gMyGJUI869VrEzT8HLM3nTfisB5gaoWS9zCo33CVzxQjVvgZyE9uGLo8F0RNBamr/MmR
	 Y+cmqnRfKD0bft6Z9jfGJlYZCU0Dge56KJliLZ5fFn/ZLPOC83o2pRecA5QHd1caG7PV1
	 TvxlQ0rhSHoIVRZnhRzNFUHoN6+csaM0EXLoqioyoNSSesjeolNavM35x7zmtK8yJu/ow
	 5JiJJaptXPF0Ylx6LMPkx12EHnN7CxyCeVaehvonPpfDDJeS/Nc5SguK9bvhGlXjF1Grm
	 Kmt4fD6Ze726PBOavw5n70zFZI3pbg/Yv3vcfP0lHI1TRy80UFxm86NFp+dRjwA/1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcTO5qQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942DD606A321;
	Mon,  7 Dec 2026 11:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcTO5qQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B9D1F00A13;
	Mon,  7 Dec 2026 11:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644253;
	bh=kpcWFdLlSX/ZiQoZCl+ZMIOH2w7heBgcXxpzEQH7PJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcTO5qQ4QWEWoh+D6rsBJa/bllr67D/WF5/n5i/7tsHRpPou+yKkNT3rxNSjPWRn5
	 V7Gg0nWQE0eyZspNHyFm5mnX4Zyqaf0qxB7ntH+wQZC189TT9ECc17EJRzG0u1vWW5
	 fqO9F3HfbaFdiMnL3PPkF4QA4QGSOXF075JktUxj2Ukc3beJBQP4O9o4IVZfNA0A1q
	 BPY42/0pqfTvjc7x1IisI1wBOdx+BX8lEs9iJSifZxhVx9cgtl76k7Lfu+qK5tRUQr
	 HuPAX0ULuRFPMrcedRSac8q/zHHXv8aAE8kz31waRAFMbWnOQkmmdzSy1L0Xl+1MjP
	 Ov0k5F9SrNitA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v3 13/13] net: sgi: ioc3-eth: set ETCSR in ioc3_start
Date: Mon,  7 Dec 2026 12:50:05 +0100
Message-ID: <20261207115005.32526-14-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207115005.32526-1-kaloz@kernel.org>
References: <20261207115005.32526-1-kaloz@kernel.org>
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

Only the link timer writes ETCSR, which EMCR_RST resets, so after
ioc3_open() and error resets the MAC uses reset inter-packet gap
timings until the timer runs.

Set it in ioc3_start() and hold ioc3_lock across the timer update.

Discovered by an AI code review agent; tested on an SGI Fuel by reading
ETCSR back after a reset.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index d1774399b62f..d0331c903af4 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -569,8 +569,6 @@ static inline void ioc3_setup_duplex(struct ioc3_private *ip)
 {
 	struct ioc3_ethregs *regs = ip->regs;
 
-	spin_lock_irq(&ip->ioc3_lock);
-
 	if (ip->mii.full_duplex) {
 		writel(ETCSR_FD, &regs->etcsr);
 		ip->emcr |= EMCR_DUPLEX;
@@ -578,9 +576,6 @@ static inline void ioc3_setup_duplex(struct ioc3_private *ip)
 		writel(ETCSR_HD, &regs->etcsr);
 		ip->emcr &= ~EMCR_DUPLEX;
 	}
-	writel(ip->emcr, &regs->emcr);
-
-	spin_unlock_irq(&ip->ioc3_lock);
 }
 
 static void ioc3_timer(struct timer_list *t)
@@ -590,8 +585,9 @@ static void ioc3_timer(struct timer_list *t)
 	/* Print the link status if it has changed */
 	spin_lock_irq(&ip->ioc3_lock);
 	mii_check_media(&ip->mii, 1, 0);
-	spin_unlock_irq(&ip->ioc3_lock);
 	ioc3_setup_duplex(ip);
+	writel(ip->emcr, &ip->regs->emcr);
+	spin_unlock_irq(&ip->ioc3_lock);
 
 	ip->ioc3_timer.expires = jiffies + ((12 * HZ) / 10); /* 1.2s */
 	add_timer(&ip->ioc3_timer);
@@ -780,6 +776,7 @@ static void ioc3_start(struct ioc3_private *ip)
 	writel(ip->tx_ci << 7, &regs->etcir);
 	readl(&regs->etcir);				/* Flush */
 
+	ioc3_setup_duplex(ip);
 	ip->emcr |= ((RX_OFFSET / 2) << EMCR_RXOFF_SHIFT) | EMCR_TXDMAEN |
 		    EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN | EMCR_PADEN;
 	writel(ip->emcr, &regs->emcr);
-- 
2.47.3

