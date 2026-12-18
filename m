Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616916;
	b=ybVvEYJNdvNhgdgtvRsj5P5vuM6ax/o7qjB6Koba7d8EWUfScG3v3nvaMxS+A3HdzjhF
	 wCSUsLZ7arKZRcemmx2Yd7O/csTIu8u64eAX2tnWsec5LGWBKmAGLOjIfzG0dQzlYD7kP
	 PMA5FsrreEOy3ELaU0Eu8wUUs8j3S15F8y5QmLqx72cS97f5AyQe/jz0EgMVnTRb1ijk5
	 3THngdLm05OCbIctcAQidKr0txco0AO22sa0jqejjZ1RwBYrwwO5HCnzTfpNT62lkCRfu
	 xxVRnNCE9vCEFJQI8PLB348EbgNLhpgaw06vc2a12D5e3jPyuHtidDOCT4hpNetbprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rlk9LmoL+HXAMihd8DsTavWK1UFIGLXH7PJ4GvF0Wgo=;
	b=trTUVH18tKWz+6E0IZ+23IsZnVriG3fvkVMuU/MKMI6Q+3EVsu4s0dM8WRv4guze5ehT
	 1cv3TlRGJXldGTp3Vk3FRyWajl9zEqEuMbMdyD39MRKJS/IFouS7xZplo8uVnw/siamhD
	 aShZvrjL5HboiXU+6vUoiZJhII3e0SfKvYIKxlT+LZdJkDwourtTxqpHwOMBmObwjBEYS
	 q0cYzbOqKcvNCS1ZWnGLLV5zPvX8hBLJXbkFsP8+oqAF85C4PWeGoexwey6l5iffDDrtD
	 MrHF6KBk31r/Lj7qTarETbPwpGWvPbzZCsIcCLgxnvDxuNp1+xynHs1+I7C4Eg7tfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI7ip7Kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05085606A32E;
	Fri, 18 Dec 2026 18:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI7ip7Kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EC31F000DA;
	Fri, 18 Dec 2026 18:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616915;
	bh=Rlk9LmoL+HXAMihd8DsTavWK1UFIGLXH7PJ4GvF0Wgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aI7ip7KxdUpd323g2GsM9ZRAGOZl2umU33YxQkvqpD2twZRDgWlRCfYqZ/FV8PpJn
	 KgkJeUCqtjzCNrNx9+AYT+0EjMudPKeQlAFGPIP5lRIZ0JOkNpXvTatQoAZAxwqt4h
	 tw75jfl2JtqXC7Tlw3gik1qhMjutEXAbesl1WMCO57Oga7xevIMRc7RDE1MhPjJtnU
	 wiA65lWAxLL6fGsPAPQAZAgXHBUEduy29GjQqhbRLX6Q/GphZEOtl5K4xGqBOT/gpX
	 /TtrGSiyVy6etm40s2VI1FebEby/gQNpk6UgXHRi+77OHHl5e0KjxB7jU8WNFEuw59
	 G0WLT8LwuO5vQ==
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
Subject: [PATCH net-next v4 01/14] net: sgi: ioc3-eth: stop handling events after an error reset
Date: Fri, 18 Dec 2026 19:01:34 +0100
Message-ID: <20261218180147.6721-2-kaloz@kernel.org>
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

When ioc3_error() fails to allocate RX buffers, the chip is not
restarted, but ioc3_interrupt() still runs ioc3_tx(), which walks the
emptied TX ring to the stale ETCIR index and dereferences a NULL skb.

Return after ioc3_error(), which freed both rings' buffers.

Found and tested on an SGI Fuel with an injected RX overflow and
allocation failure.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index ee284a4f75ff..ad7486aa0a53 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -540,8 +540,11 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 	readl(&regs->eisr);				/* Flush */
 
 	if (eisr & (EISR_RXOFLO | EISR_RXBUFOFLO | EISR_RXMEMERR |
-		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR))
+		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
+		/* The reset freed the buffers these RX/TX events refer to */
 		ioc3_error(dev_id, eisr);
+		return IRQ_HANDLED;
+	}
 	if (eisr & EISR_RXTIMERINT)
 		ioc3_rx(dev_id);
 	if (eisr & EISR_TXEXPLICIT)
@@ -720,7 +723,7 @@ static void ioc3_init(struct net_device *dev)
 
 	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
 
-	writel(EMCR_RST, &regs->emcr);		/* Reset		*/
+	writel(EMCR_RST, &regs->emcr);		/* Reset, clears EISR	*/
 	readl(&regs->emcr);			/* Flush WB		*/
 	udelay(4);				/* Give it time ...	*/
 	writel(0, &regs->emcr);
-- 
2.47.3

