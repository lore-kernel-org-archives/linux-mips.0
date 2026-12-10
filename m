Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903603;
	b=mnv7ucdjAiernOB9FGlPjbnhcsN4xqNtHexrxJDeUYE2jjQFk3H8vIk6eHhvCFqTdW1Y
	 SI3RxHMo067aL0O8b02u+XcO6utRhgiz8Z+ZJ4etY6XWEm2NccbMQ1qmT2rQ5M/xkps/k
	 i1iIt2+3jeza1yMtSq/5QCK77ATjop/fA5nqS453Kn18nRUsRPIzseHj33+CJdvQztQuW
	 H92Ac+2uc+q8hi4Bi/gT7ngIuJ9bPdtZIGVf44HDRZpXiUjDetFz3CI20yFMgcA+crBGI
	 Uc4phssHq56GpfPFrrDshV+mUt6ecd7OOVWWvzZJWKuFraRsnfKoTGCmhKB0CwSx/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=494E/O0Yp8VYHKkW3CUiRsi0icGWoQRLUO8iyqLylmQ=;
	b=ncymMPHxRkykHaOWZ/hrF++oRtgbGDbW9/dOpfiplTjR9GDJpO9JZbsg+dcNC74jCZCj
	 OAW58TBDRxWmJSFF6qkmIIqRPkXL/X65+1dJXn/afoUbppduVoR39VWGZKzqOVOzAxNYA
	 gROun4e3qxl3TgVfDm+0gftdoAT10H0htKmUKv9715aUi9GFHGh3EAsBwbt8HRfQSvom6
	 tT3mlRI6MsyHWUM9RLyKUM7omBIuRu/QVZ/ljYKdAGaC6toDaSzlWl5jQbVJEZscvcpEj
	 W58nFvv141aAjecMK0wtwEYE3YZLAuN3RVpWMNwqH6FUS9sGajelgGrhEnV8t8rxl4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpgVf5ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A44606A335;
	Thu, 10 Dec 2026 11:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpgVf5ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052D21F0092B;
	Thu, 10 Dec 2026 11:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903603;
	bh=494E/O0Yp8VYHKkW3CUiRsi0icGWoQRLUO8iyqLylmQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kpgVf5eex0AoJ0UZHsHqaAcTFtgz4ZCJbn2Jb5XHASCF/VZ70upB+NJgcfsd+dkVd
	 lDVCfR9ao2gYzV6fb5zEyfx8ZVQkkXJQAtlbJGDIfMnu2+YMFzbZj6trxnMDLxVhjb
	 4RP2plOSxBGdJsxlGycHG8X+BYEQ9QbvsKpyxYrDT0qF7NzYZlD5lRTuSuqUuL4dJ/
	 8hTHhNmsZZmZxzXM+lP8PnIQexs1myQ7/kyKNLxU6Zjjbrczk6UCfITXX9/4j48EUf
	 B/E4Gh7LXYqzdLtATE6BgNv4hoPCbNq78AtESLvRW5LmrY1nw56udiLNHs7QIRiep9
	 j+WUZsi7G6DMQ==
Subject: Re: [PATCH net-next v3 02/13] net: sgi: ioc3-eth: free a partial RX
 ring when allocation fails
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:22 +0000
Message-ID: <179690360256.3148.17408252430609280993@kernel.org>
In-Reply-To: <20261207115005.32526-3-kaloz@kernel.org>
References: <20261207115005.32526-3-kaloz@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch says it leaves a freed RX ring empty, but the ring
  is only empty by its indices.

--

net: sgi: ioc3-eth: free a partial RX ring when allocation fails

If ioc3_alloc_rx_bufs() fails partway through, this patch frees the RX
skbs it already allocated. It also updates ioc3_free_rx_bufs() to set
rx_ci = rx_pi so that a freed ring is left empty. This avoids the double
free and leak in ioc3_close() that happened after a failed reset.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 0199b10bdf1e4..b5a137371ff24 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -666,6 +666,7 @@ static void ioc3_free_rx_bufs(struct ioc3_private *ip)
>  		}
>  		n_entry = (n_entry + 1) & RX_RING_MASK;
>  	}
> +	ip->rx_ci = rx_entry;
>  }
>  
>  static int ioc3_alloc_rx_bufs(struct net_device *dev)
> @@ -680,8 +681,12 @@ static int ioc3_alloc_rx_bufs(struct net_device *dev)
>  	 * this for performance and memory later.
>  	 */
>  	for (i = 0; i < RX_BUFFS; i++) {
> -		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d))
> +		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d)) {
> +			ip->rx_ci = 0;
> +			ip->rx_pi = i;
> +			ioc3_free_rx_bufs(ip);
>  			return -ENOMEM;
> +		}

[Severity: Medium]
Is the ring actually empty after this, or only empty by its indices?

The loop in ioc3_free_rx_bufs() frees and unmaps each skb, but it never
sets ip->rx_skbs[n_entry] to NULL. So after this error path, slots
0..i-1 still hold pointers to freed skbs, and rx_ci == rx_pi == i.

Slot i is not written either, because ioc3_alloc_skb() does not store
*skb when it fails. It still holds whatever it held before the reset.
That is either an skb that the earlier ioc3_free_rx_bufs() call in
ioc3_timeout()/ioc3_error() just freed, or NULL.

ioc3_rx() never checks for rx_ci == rx_pi or a NULL slot. It
dereferences the slot unconditionally:

ioc3_rx() {
    ...
	rx_entry = ip->rx_ci;
	n_entry = ip->rx_pi;

	skb = ip->rx_skbs[rx_entry];
	rxb = (struct ioc3_erxbuf *)(skb->data - RX_OFFSET);
	w0 = be32_to_cpu(rxb->w0);

	while (w0 & ERXBUF_V) {
    ...
}

After a failed reset, ioc3_timeout() and ioc3_error() just drop the lock
and return. The interface stays up and the IRQ stays requested:

ioc3_timeout() {
    ...
	if (ioc3_alloc_rx_bufs(dev)) {
		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
		spin_unlock_irq(&ip->ioc3_lock);
		return;
	}
    ...
}

Any later ioc3_interrupt() that sees EISR_RXTIMERINT then calls
ioc3_rx():

ioc3_interrupt()
    ioc3_rx()
        skb = ip->rx_skbs[ip->rx_ci];   /* freed skb or NULL */
        skb->data ...

That later interrupt could be any of these:

- An RX interrupt raised before ioc3_stop() that was waiting on
  ioc3_lock on another CPU.
- An interrupt from another device on the shared line.
- The DEBUG_SHIRQ call that free_irq() makes from ioc3_close().

Does this lead to a use-after-free read, or a NULL dereference, in
hardirq context? If the stale bytes happen to have ERXBUF_V set, the
loop would go on to skb_put(), eth_type_trans() and netif_rx() on the
freed skb.

Before this patch, when the old rx_ci was below i, rx_skbs[rx_ci] was a
newly allocated skb with w0 = 0, so ioc3_rx() exited without touching
freed memory. After this patch, rx_skbs[rx_ci] is never a live skb in
this state.

This depends on EISR keeping RXTIMERINT latched across ioc3_stop() and
the EMCR_RST in ioc3_init(). None of ioc3_stop(), ioc3_init() or
ioc3_start() writes EISR, and ioc3_setup() in drivers/mfd/ioc3.c clears
EISR explicitly after setting eier = 0. That suggests the status bits
latch independently of eier. The reset's effect on EISR could not be
confirmed from the code, though.

The later commit "net: sgi: ioc3-eth: take ioc3_lock in the interrupt
handler" serializes the handler with the reset. It does not seem to
stop the handler from walking the dangling slot once the lock is
dropped.

Would it make sense to NULL the rx_skbs[] entries as they are freed in
ioc3_free_rx_bufs()? ioc3_rx() could then return early when
rx_ci == rx_pi or the slot is NULL.

>  
>  		rxb->w0 = 0;	/* Clear valid flag */
>  		ip->rxr[i] = cpu_to_be64(ioc3_map(d, PCI64_ATTR_BAR));

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
