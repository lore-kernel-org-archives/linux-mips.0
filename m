Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616951;
	b=rUO8cx9XMC1yqTwwc2eWi5UuDVBPjjO7w/H7+nuZ8y7QiPFJq0ncENfaA9QtUVQv0OUy
	 0lK5p5FaqOPa10V33A+aeOk2fQxBQdawt4DSGdXFlBuqO61j7AXKTMOMD+E8AVgSdY6nf
	 6Jap84Wu15nDgDeVFDeauEClR41sMJPrQK7ENKytfak8gk3ofZ8Ieg6qvyRCkBNSKdB0m
	 EjCgpCkor/J5EOHZxQqhPMpwhMqC9vMyhk0QVnKam8BEohRJ/bxT6YDlnaUyaN+rANcHz
	 2nHOMwD8fRYvOSdgz4gAOR9upKkrfMoJ/hwzprihxJw4GHLG+qg/kkNnkIwqbQfciAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JIsnfqk1X0+kWje+ggSXLuDkm1shshub4XO+ZNbNY68=;
	b=MdnuMk6WBQ7GMGFILDtEBlXcWDzsqCe/O/Fgz/Z0IonyKRaUHD4PLHnRQotfAEy3WARn
	 /dF2EVoxDubB3sF5EsBwgAadqnHYKURo3ptnrAzUmC4Glk7lmpxUYOwL+qpLlC/ifXFwK
	 Uwr8n+cJDqSe+gL1yiBccvtBw+eevbkIBkeYy2rqypzhC2XPRRM5VtaB4pQWJapjOfgLU
	 mBbYUVJiX/LrCaPgIoNhBFgcstuD+RFnZvZJMArPicdzNOLUBirAXeKdD9f5xp7YbjgaQ
	 JFilt4xDwylbXtlQNtj4HZ4CFOqPH0jOfmIEeLV/FdFyKbTb2EfhN7rR+sJlWYEcOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGAtM41U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71828606A32D;
	Fri, 18 Dec 2026 18:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGAtM41U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29DC1F000DD;
	Fri, 18 Dec 2026 18:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616951;
	bh=JIsnfqk1X0+kWje+ggSXLuDkm1shshub4XO+ZNbNY68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AGAtM41UISnX1CxSDNN2EcuM2e4zSDMOx6gPQ94evlqYyWoe0Pobim06Ukn/qxTRa
	 gKP9RVUFCCxcO0a6A6Fl8zllXgaIHGSP/G7VE+e0CSKCDv4sBH0UnkS8PWueM52Isu
	 ZA2ZNAn12Gv+RD1Rze7qZTibgpcV2o0rTH9kneuDVnfTd93Z+JXwwZbvEScVJw5Zdr
	 yvXz06ofEdkbQqoKdH/Fy1qIJGe8WaLFRh9rp6KKzaDtJWwYOSA/UuFtZ9Cdn/oj6S
	 WiXf7yZGUEwoV/jlSiVfLGQeffE0X2gK8D14BclUHJWRyCHtw9rY4nI5DqA+TxnyUh
	 6XDmoJ2n2Sa9g==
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
Subject: [PATCH net-next v4 13/14] net: sgi: ioc3-eth: set ETCSR in ioc3_start
Date: Fri, 18 Dec 2026 19:01:46 +0100
Message-ID: <20261218180147.6721-14-kaloz@kernel.org>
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

Only the link timer writes ETCSR, which EMCR_RST resets, so after
ioc3_open() and error resets the MAC uses reset inter-packet gap
timings until the timer runs.

Set it in ioc3_start() and hold ioc3_lock across the timer update.

Discovered by an AI code review agent. Tested on an SGI Fuel with a
kernel modified to inject an error reset and read ETCSR back: it read 0
after open without this change, the programmed value with it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index f0aeeaee548c..97edd40890af 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -576,8 +576,6 @@ static inline void ioc3_setup_duplex(struct ioc3_private *ip)
 {
 	struct ioc3_ethregs *regs = ip->regs;
 
-	spin_lock_irq(&ip->ioc3_lock);
-
 	if (ip->mii.full_duplex) {
 		writel(ETCSR_FD, &regs->etcsr);
 		ip->emcr |= EMCR_DUPLEX;
@@ -585,9 +583,6 @@ static inline void ioc3_setup_duplex(struct ioc3_private *ip)
 		writel(ETCSR_HD, &regs->etcsr);
 		ip->emcr &= ~EMCR_DUPLEX;
 	}
-	writel(ip->emcr, &regs->emcr);
-
-	spin_unlock_irq(&ip->ioc3_lock);
 }
 
 static void ioc3_timer(struct timer_list *t)
@@ -597,8 +592,9 @@ static void ioc3_timer(struct timer_list *t)
 	/* Print the link status if it has changed */
 	spin_lock_irq(&ip->ioc3_lock);
 	mii_check_media(&ip->mii, 1, 0);
-	spin_unlock_irq(&ip->ioc3_lock);
 	ioc3_setup_duplex(ip);
+	writel(ip->emcr, &ip->regs->emcr);
+	spin_unlock_irq(&ip->ioc3_lock);
 
 	ip->ioc3_timer.expires = jiffies + ((12 * HZ) / 10); /* 1.2s */
 	add_timer(&ip->ioc3_timer);
@@ -787,6 +783,7 @@ static void ioc3_start(struct ioc3_private *ip)
 	writel(ip->tx_ci << 7, &regs->etcir);
 	readl(&regs->etcir);				/* Flush */
 
+	ioc3_setup_duplex(ip);
 	ip->emcr |= ((RX_OFFSET / 2) << EMCR_RXOFF_SHIFT) | EMCR_TXDMAEN |
 		    EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN | EMCR_PADEN;
 	writel(ip->emcr, &regs->emcr);
-- 
2.47.3

