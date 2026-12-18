Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616954;
	b=MR7YEPmOaGiJJ1TtcnRjFq61cfBZerQ+Gt+k0k8RDUcaY5KOtxUbpwoB3/Dg5lswdERf
	 yYeYiCyKvwB0ppbBEMVj+zlgHFGpzQVQFj7aIpF/oFUtTnwNsa+52vs0JZo1xSxhmj4xR
	 KSnyRNFQSomZDJcFOrnqUayGjKFdEUdVi9K0cgAJ66WxlsXXoYBc4ONTF/oBr6jGJBXiU
	 m844dl8N/Qmrmn1j0RIcoDb6LEluxIMo8pFl9Uo0lis8YniMPm9V4Y0CJsrKZvtkECOSv
	 cDNIVOZs+dT7Hd5wRTJR/PtyfpOjd119+JX5OaPN/hb3ryRw18eVAEXvpfxThk6P7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MLcHv7Albx2OlfeV5Xqgkg/kJQFc4XgM/JpWrhqOPas=;
	b=oawiGGw3gqMdgm1gNdkXjWYTzOh+mxSIwFTdYnXEJb6Pzcf2uZdM3KT33Ysvc2jZ+/6a
	 buUqTi4ahLgCRchziyNtdJWfszY6323RhsWGXUHVVwZXN/Dpygx6rMz7mIGP++/U+dBGz
	 gRL65aGA9Vek4aY1Cl7iHrPy9nWcwJdZYouKpZxGCnaLIdyF3dzB7NX4zZVOsGSmx96Uc
	 MtUVjbBfEJi4EEyOWPqqXBYu1fxNVyaQVWm+mfPrDhrKJ/PRZiR9BzyDcjSwiIqo1ctyZ
	 SpEZUetGHj0XqFBOgrSyg994NJ7ufhF4ki+Mhp07s99ZpRyxrzJrMvW61dHBud80uKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9+ENxzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8828A606A33A;
	Fri, 18 Dec 2026 18:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9+ENxzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD031F000DA;
	Fri, 18 Dec 2026 18:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616954;
	bh=MLcHv7Albx2OlfeV5Xqgkg/kJQFc4XgM/JpWrhqOPas=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C9+ENxzoCayoDu1uH1V7xeIVTvbiiViPLBfsVf4rDEJvf53v+tETP17Mm15KvH0sd
	 B2cf8C8mGl/Kf6hVvdmgkJP4nrkje4K7YlaRbd3Jrxmpy9KAvz6G5otc7emaOSuV90
	 C7pOE0vlNi42jwXONZCmxv7HUzFy1wbKVcdDl4ArNSsAhbJfThY7vtzGq61h7jOP5B
	 gnnOgcHvWu8GW8kGEhFiTLPz9sNqjxmx9UKBrDLW5bo233dao7uW9ZkpN01b2sDGW0
	 fLJOUxIzYt4mdQkwO1lQAXBnQms2Ew38deQyzWM8654cf8gzAKmJRAZBSTjwl/+xNZ
	 yKhZjqxOzuHsw==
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
Subject: [PATCH net-next v4 14/14] net: sgi: ioc3-eth: return IRQ_NONE when no event is pending
Date: Fri, 18 Dec 2026 19:01:47 +0100
Message-ID: <20261218180147.6721-15-kaloz@kernel.org>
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

The IRQ is requested shared, but ioc3_interrupt() always returns
IRQ_HANDLED, so the core cannot detect a stuck interrupt from another
device on the line. Return IRQ_HANDLED only for EIER-enabled events.

Discovered by an AI code review agent. No reproducer exists, as nothing
else shares the line on an SGI Fuel, where the series was tested.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 97edd40890af..52539b165809 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -77,6 +77,10 @@
 #define ETCSR_FD   ((21 << ETCSR_IPGR2_SHIFT) | (21 << ETCSR_IPGR1_SHIFT) | 21)
 #define ETCSR_HD   ((17 << ETCSR_IPGR2_SHIFT) | (11 << ETCSR_IPGR1_SHIFT) | 21)
 
+#define EIER_EVENTS	(EISR_RXTIMERINT | EISR_RXOFLO | EISR_RXBUFOFLO | \
+			 EISR_RXMEMERR | EISR_RXPARERR | EISR_TXBUFUFLO | \
+			 EISR_TXEXPLICIT | EISR_TXMEMERR)
+
 /* Private per NIC data of the driver.  */
 struct ioc3_private {
 	struct ioc3_ethregs *regs;
@@ -569,7 +573,7 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 
 out:
 	spin_unlock(&ip->ioc3_lock);
-	return IRQ_HANDLED;
+	return IRQ_RETVAL(eisr & EIER_EVENTS);
 }
 
 static inline void ioc3_setup_duplex(struct ioc3_private *ip)
@@ -787,9 +791,7 @@ static void ioc3_start(struct ioc3_private *ip)
 	ip->emcr |= ((RX_OFFSET / 2) << EMCR_RXOFF_SHIFT) | EMCR_TXDMAEN |
 		    EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN | EMCR_PADEN;
 	writel(ip->emcr, &regs->emcr);
-	writel(EISR_RXTIMERINT | EISR_RXOFLO | EISR_RXBUFOFLO |
-	       EISR_RXMEMERR | EISR_RXPARERR | EISR_TXBUFUFLO |
-	       EISR_TXEXPLICIT | EISR_TXMEMERR, &regs->eier);
+	writel(EIER_EVENTS, &regs->eier);
 	readl(&regs->eier);
 }
 
-- 
2.47.3

