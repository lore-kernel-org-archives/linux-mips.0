Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728004;
	b=BhBvzuMr2mIYq0mqhx7a5/BO/G+ozMnPnxiX/O5u+ljQh2pr/kIaUHR+8nW5V7Jxgyvz
	 qIdYMlaDrsQMz4ERFAfCGH/XFSlmH8YicfbVsV6SsFkl812nezYunwRXpTwOdlEaejM55
	 7I9A0zNBakRl4HL3/NTrdrfirmCobfA2yRUAjZgvT2+vKyAXMdRjNor1mWv+qVlaYxHFT
	 aohvTCiPrhs4Gk+MdZJjHPwWdjlJuDP47YNKGRsUX/kp0GQlITlcMlBnRWzFcjGrdQ3xK
	 nBWRgVxuLKZLG3k4gRFYUkCuUNGH1E37/2XHx7Q3k4W0ZK0E4FQhJKVwJK4s6xB10vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CV1ZiPgFwmVoRxLV8uA45T2cIjMghOOC8gZahFK+VTw=;
	b=a9UHttR+NqYMjYX3MuaK9Qhuasxhu9SLE9Aa3vF6zuPw101b5OPxldEMyFv0RBRj2xdH
	 EtDtY7H1v8tfcpzN3SDOadG9rpkasNTMMk3JoqUWGJd8P57ysFpJbHSV3hgFa9nbVlRsY
	 wk7SgJvWxoz5rlQOT8ZVxY25H+zgBZBbSK+wT8EW+nzCwQAmXqX6Uz2eGB0GY+6/cXi4q
	 OSEx1tm+poMieZPZSQGo6GXY656X47UQFWzzh+LFunLnaXfMWXLDmtbG0n5IuUQlvsIGr
	 M7I/Jxrw4Gp80t6Px8EsPSqfLGBk2MqKhf/SHdSzxNY0BUc3Q9N0iUE/89hNxsIzqOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx2LBDY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745EC606A33B;
	Sun, 20 Dec 2026 00:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx2LBDY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01E51F000DA;
	Sun, 20 Dec 2026 00:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728004;
	bh=CV1ZiPgFwmVoRxLV8uA45T2cIjMghOOC8gZahFK+VTw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cx2LBDY1BeHzaQHHd7cjhv3VhJ9qtv7jdd1i3W32gXVaWUDzxoJk3troJbY5FfLgu
	 OFSlMD0Ms94Xbcy83JZTFKjI6o06aFKxf92TfKqDlVGQdFcgiW9Q2xl5KBaji379DE
	 nq9J1Umul3QLNgynFd2Iy5qwX5bpWFSazWkveIxRZx6o5f1dr6vhoFuXxT7AH+85mw
	 ErBUuFu2SwQP4E7XKJIfBO1fYLdsSlT1hP9a6WzzOV4+lkoxrtkSYZcb4UbAsOPZFN
	 ZfNNTK1ujuSkAcST4uJ7EVbrUWBySvcOWIFgCc9/xj25K/u99yZJadv+BhBKo4pRHp
	 p0V2zKcAGbPVg==
Subject: Re: [PATCH net-next v4 06/14] net: sgi: ioc3-eth: do not wait for the
 link timer in ioc3_init
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:23 +0000
Message-ID: <179772800323.3147.10338557345291345670@kernel.org>
In-Reply-To: <20261218180147.6721-7-kaloz@kernel.org>
References: <20261218180147.6721-7-kaloz@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Undeclared dependency on the previous patch.

Pre-existing issues:
- [High] At this commit, ioc3_close() (line 827) calls ioc3_stop()
  without ioc3_lock, and this patch adds an unlocked read-modify-write…
- [Medium] At this commit, ioc3_init() pulses EMCR_RST and ioc3_start()
  re-enables the MAC with the cached EMCR_DUPLEX.

--

net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init

This patch removes timer_delete_sync() from ioc3_init(). ioc3_init() can run
in hardirq context from ioc3_error() and under ioc3_lock from ioc3_timeout(),
so the link timer is now left running across resets. To keep the timer from
writing the enables back, ioc3_stop() clears the TX/RX enable bits in
ip->emcr, and the second ioc3_mii_start() call in ioc3_timeout() is dropped.

Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 05d027a00c5ee..9a22a28997247 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -735,8 +735,6 @@ static void ioc3_init(struct net_device *dev)
>  	struct ioc3_private *ip = netdev_priv(dev);
>  	struct ioc3_ethregs *regs = ip->regs;
>  
> -	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
> -

[Severity: Low]
Does this removal depend on the previous patch in the series, "net: sgi:
ioc3-eth: finish PHY setup before registering the netdev"?

In the baseline, ioc3eth_probe() arms the link timer with ioc3_mii_start().
The timer_delete_sync() here was what removed that pending timer before
ioc3_open() armed it again:

ioc3_open()
    ioc3_init(dev);        <- used to delete the probe-armed timer
    ...
    ioc3_start(ip);
    ioc3_mii_start(ip);    <- add_timer()

Without the probe change, the first ifup would call add_timer() on a timer
that is still pending. In this tree that hits
WARN_ON_ONCE(timer_pending(timer)). In stable trees from before v6.2, such
as 6.1, 5.15 and 5.10, add_timer() still has BUG_ON(timer_pending(timer)).

With the series applied in order, the code is fine. The Fixes: tag for
cfadbd298e8b makes this a likely stable backport, though. Could the commit
message, or a stable dependency annotation, say that it relies on the probe
change?

>  	writel(EMCR_RST, &regs->emcr);		/* Reset, clears EISR	*/

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch, but is
ETCSR ever reprogrammed after this reset?

At this commit, only ioc3_setup_duplex() writes ETCSR, and only ioc3_timer()
calls it. ioc3_start() turns TX/RX back on with the cached EMCR_DUPLEX but
does not write ETCSR:

ioc3_start()
	ip->emcr |= ((RX_OFFSET / 2) << EMCR_RXOFF_SHIFT) | EMCR_TXDMAEN |
		    EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN | EMCR_PADEN;
	writel(ip->emcr, &regs->emcr);

After open, or after a reset from ioc3_error() or ioc3_timeout(), the MAC
could transmit with the reset-default inter-packet gap timing until the next
timer run, up to 1.2s later.

Because this patch keeps the timer running, the window on the ioc3_error()
path drops from forever to 1.2s. A later patch in the series, "net: sgi:
ioc3-eth: set ETCSR in ioc3_start", adds ioc3_setup_duplex() to
ioc3_start(), which fixes this.

>  	readl(&regs->emcr);			/* Flush WB		*/
>  	udelay(4);				/* Give it time ...	*/
> @@ -790,6 +788,8 @@ static inline void ioc3_stop(struct ioc3_private *ip)
>  {
>  	struct ioc3_ethregs *regs = ip->regs;
>  
> +	/* Keep later writes of ip->emcr from re-enabling DMA */
> +	ip->emcr &= ~(EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN);
>  	writel(0, &regs->emcr);			/* Shutup */

[Severity: High]
This isn't a bug introduced by this patch, but is this read-modify-write of
ip->emcr safe when ioc3_close() calls ioc3_stop()?

At this commit, ioc3_close() calls ioc3_stop() without holding ioc3_lock:

ioc3_close()
	timer_delete_sync(&ip->ioc3_timer);
	netif_stop_queue(dev);
	ioc3_stop(ip);
	free_irq(dev->irq, dev);
	ioc3_free_rx_bufs(ip);
	ioc3_clean_tx_ring(ip);

ioc3_set_multicast_list() holds ioc3_lock and writes ip->emcr to the
hardware:

	ip->emcr |= EMCR_PROMISC;
	writel(ip->emcr, &regs->emcr);

Suppose it runs at the same time on another CPU. Could it write back a stale
ip->emcr, with TXDMAEN/RXDMAEN still set, after ioc3_stop() has written 0?
That would turn DMA back on before ioc3_free_rx_bufs() and
ioc3_clean_tx_ring() free the buffers.

The unlocked ioc3_close() path and the ip->emcr write in
ioc3_set_multicast_list() both existed before this patch. The next patch in
the series, "net: sgi: ioc3-eth: stop the chip under ioc3_lock in
ioc3_close", wraps ioc3_stop() in spin_lock_irq(&ip->ioc3_lock). That
serializes it against both ioc3_set_multicast_list() and ioc3_error().

>  	writel(0, &regs->eier);			/* Disable interrupts */
>  	readl(&regs->eier);			/* Flush */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
