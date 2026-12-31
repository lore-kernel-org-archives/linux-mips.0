Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750545;
	b=y0bFaflE0whckwna52nbITtAtEkYsmyeJ+1+HqIZcbEKH46+s2uTq1sRJ9H3cfICZ6WD
	 VrKz9X+5IAbBmhj9YNZOqcCqIJYbAKXjW/uAuTj5IfM2oa4BPsvc3vW+kQOVZhMNeRan7
	 EWzrEzmYWeU3ls1fPG3Z7UawJIbBXeE+LHwAnbgGfYP/LjSXpznpF5Xfc01XWH3t1IKyG
	 +pz0atGLGt2iPP8mi98Xe5E70xXBdPZ/gU9eHyYgJwWspzl+b38MO/jA8UIbCu/fAYOs5
	 B7ENlQUJfafyjwmbeXTx0bk6vAOVrK6UAI6PyGacMaoT9A+KTmL2BDfT+B1QIdLrD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
	b=ju344ksDGP2ve3E+46O4Ual/MPbCZhq4XOuq7S/VX+i8ShU2yhOXUibU+YrZaMJRbDRx
	 MXD8FWA0xsKk8ZrOW/u2oclnblicdDoE+8U+OwHZ0WrHPHXMzPakZ+4VhRHAUheFZXx09
	 19ky/QQKMhA1Ape+87gwrjOw52f8imGa59UY3OHHVG4v5C1lg0HBFhs1OPaU9wEGd+onp
	 1SEaRjq4AgsbIV/GVbO4oZrasxvlZJ52TUzvXhKwUenDoi73Ql4fv5bjl6Zs+9mkJLbAZ
	 /oDr1czclVGdf8/VehHqopBe2OGI6JGLydvW8f6IDdQFY0GOnacNaBObTeMlVIhSfLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D9D60A262A
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D9D60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso15935412eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750544; x=1799355344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=ynYJG975nMCAEMlSiKydUZydQwxP59aZfGGKhzmnPLaIqtJmo2dOeFjbQBxypkFLYT
         66H4uLoWETihk6JIzTkm2i7bDC+Ggbkqp2olTrs4UCYuB23HWd8vLMko2bdcWHR7bi5H
         1vJ7IE4NrjuVLVuO6lSZWXwHgeLFCTRzC3IcyRLMdhgdI5qGQGJmwOMW5L9MlXSy57Xy
         kGIfQ4fj5br6dN+3mzXFMZo0/fv5X8SxXrsX27VBePGos4KWlpaP+MUmnUHkpGdxt2VJ
         ameeuEDgYFi/tntOpQUq1Ri3zfTfP0CqqRODCWq2BGlF3wycH3/yb85UXkDCkm5yUwJW
         6ItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750544; x=1799355344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=utNM9WHnzgziiMq9a2rBEsXc6UC7Khxn7e5/Q5AKEzGeaa56NRX7ytEUD8ZJNCB03S
         mbjjnOh4L8+A/sfBjdf6EYY+qkx3NpC0Yk9uOKB5bddeNuT3a5Yzd5JKFuaSqHQcqWvI
         MbDIeiTqH7Vz3Yn+blflYmMCx4Dpm+4dTXBSVxA0DMl4LRtNTtuDmS1zfMaXaxfR8hh5
         1ntKLBCi6TXnWSElCdoARYBu2gdbm6WNCbqa/oRc1/8Jb/GT2jAqso9Z3MNyMQzEf7Cj
         GAK9a3DRLaf3DbzI+TmNXuQ26Wj1o8Esdc4DNoh53J9mAu2EfoAwzNl/6l6ki9Q2IeZE
         USmA==
X-Forwarded-Encrypted: i=1; AL+hErGXPutvVmE5HRbUIGcVl++i/ra8L408UwEZZ10fB5B5v3S7O1rDisUxf1nmNi/L8YboaXUkvxNDLSh9@vger.kernel.org
X-Gm-Message-State: AB4q+uEet8mZBQUpJt4VFrlGfdeoOSibCXp1WKeOvpo8nfmsw3Y3zsQi
	lztLT0376aQ7YyCC8v66dr3VuxyK/+g/4P7DKAS0gfaQBnz5cBass+48
X-Gm-Gg: AZFdTZfMQlyHiUmG0KohLbaTb+dRXQxacP4DmdzndVqKYS7EwAZkI2vgcRORM0OwBPQ
	6GedDjg4SlPTv//AVFhq5ueStNBv50vA+e7t1c2vGAo4cFlxxcw9zHGWlkOjAbluPV9m2XFTOBD
	6ridZdRPEu4ye8YoJp0LQGBmqcGzJNzWR3jpuodALKhac024p6Ro0uMN/LCU7L8QqA9QybahxUs
	hQ40ZzPfblhzGHhM1k2ZjzOpkqo4fqZOU908g0ZOo0IE1JaalCBXA9Awi5woBntPV1QbtmyTdsH
	IFyTvzYe+zfin70BajEYPQgzSGEzu1dBJoWcq1lZ9o1LO2PL5jKWjNj8QbcMZcx56FBIRedDLjB
	AOBYnmXegyxWD0ciXrMlu60lEq4c5+yZmGfhQCps/e5SpSMcTyFMZGvyc2J/a6JxJXt0qTM4UJi
	7t9o+abFQgAVzKjvm9ZGBCfiw5zMkjZaB8dDd0snOhIWKP6MGmrQgfzJWqdbD4pmnCOO3BaWvqZ
	6zEwHrmoubYbm7VqhgwaRPkgEhuOGG3Kawz/W2aI3beiu2YnKctiTQgKnpcBfpzvVV2m6LTVxOr
	FMU9CyPo1BeTF23OGXpz5EKiKRZX8GU=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr42317298eec.0.1798750543843;
        Thu, 31 Dec 2026 12:55:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:42 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 06/15] net: au1000: serialize TX completion with packet submission
Date: Thu, 31 Dec 2026 12:55:10 -0800
Message-ID: <20261231205519.1376908-7-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

TX completion runs in hard IRQ context while ndo_start_xmit updates the
same descriptors and ring state without locking. An interrupt between
netif_stop_queue() and setting tx_full can miss the wakeup and leave the
queue stopped until the watchdog runs. Use the existing IRQ-safe device
lock in both paths to serialize reclamation and queue state changes.
Keep the packet copy and padding outside this lock so uncached DMA
buffer writes do not extend the IRQ-disabled critical section.

When submission reclaims a completed descriptor at tx_head, advance
tx_tail and clear TX_T_DONE before dropping the lock so the interrupt
handler cannot reclaim it twice. The TX queue lock reserves the idle
descriptor while its buffer is filled; completion stops at a descriptor
without TX_T_DONE and never accesses its payload. Reacquire the device
lock to publish the length, DMA ownership and tx_head together. Consume
the copied skb after releasing the lock with dev_consume_skb_any(),
which also handles netpoll entry with hardware interrupts disabled.

Sashiko AI review flagged packet copying under the device lock in an
earlier implementation. OpenAI Codex assisted with the lock scope and
validation.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 85aea837c5ce..286be05220f2 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -876,7 +876,9 @@ static void au1000_tx_ack(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct tx_dma *ptxd;
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_tail];
 
 	while (ptxd->buff_stat & TX_T_DONE) {
@@ -893,6 +895,8 @@ static void au1000_tx_ack(struct net_device *dev)
 			netif_wake_queue(dev);
 		}
 	}
+
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 /*
@@ -963,21 +967,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	u32 buff_stat;
 	struct db_dest *pDB;
 	int i;
+	unsigned long flags;
 
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_head];
 	buff_stat = ptxd->buff_stat;
 	if (buff_stat & TX_DMA_ENABLE) {
 		/* We've wrapped around and the transmitter is still busy */
 		netif_stop_queue(dev);
 		aup->tx_full = 1;
+		spin_unlock_irqrestore(&aup->lock, flags);
 		return NETDEV_TX_BUSY;
 	} else if (buff_stat & TX_T_DONE) {
 		au1000_update_tx_stats(dev, ptxd->status);
+		ptxd->buff_stat = buff_stat & ~TX_T_DONE;
 		ptxd->len = 0;
+		wmb(); /* drain writebuffer */
+		aup->tx_tail = (aup->tx_tail + 1) & (NUM_TX_DMA - 1);
 	}
 
 	if (aup->tx_full) {
@@ -986,22 +996,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	}
 
 	pDB = aup->tx_db_inuse[aup->tx_head];
+	/* The TX queue lock reserves this idle descriptor until submission. */
+	spin_unlock_irqrestore(&aup->lock, flags);
+
 	skb_copy_from_linear_data(skb, (void *)pDB->vaddr, skb->len);
 	if (skb->len < ETH_ZLEN) {
 		for (i = skb->len; i < ETH_ZLEN; i++)
 			((char *)pDB->vaddr)[i] = 0;
+	}
 
-		ptxd->len = ETH_ZLEN;
-	} else
-		ptxd->len = skb->len;
+	spin_lock_irqsave(&aup->lock, flags);
+	ptxd->len = max_t(unsigned int, skb->len, ETH_ZLEN);
 
 	ps->tx_packets++;
 	ps->tx_bytes += ptxd->len;
 
 	ptxd->buff_stat = lower_32_bits(pDB->dma_addr) | TX_DMA_ENABLE;
 	wmb(); /* drain writebuffer */
-	dev_kfree_skb(skb);
 	aup->tx_head = (aup->tx_head + 1) & (NUM_TX_DMA - 1);
+	spin_unlock_irqrestore(&aup->lock, flags);
+	dev_consume_skb_any(skb);
 	return NETDEV_TX_OK;
 }
 
-- 
2.53.0

