Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728002;
	b=YoNAbJq87UXuLngITfdhBJFgWNH3wVxIErfKw3Z0g5VOht+kev173RUyT4wEB10sovbE
	 wPG3L16MlCyTZ+cyZBBShGtJiE0Q10/gVGV7kmfZZ0kGCJAdR46uToCQaZGnpfNFd6vdU
	 +eYikQk6GdAF6wlZx2TEh7ZU9rSklcsjk8YH+U1G/C0UeLO5OdQT9R+3Z6tttVeLV/VJT
	 fAc27OkbTknVQ3bQjoDWDtyRMA4dTbOQvDjuQ0NB7QX54/1rQVjxsqKEe7UktoBczOBF2
	 tPx9vdiQ5xDNHUOglr76kmOE7bELUQIncIiMyu9/FpLzx8zGWtjI/14PpZmRaX2qlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7HE61iZsNAKefLiwFONCWL7GzpAX4cj1L24y9pHyEfI=;
	b=WIMK5fkyLmFvaE7/tkOGemEwDcGS3giWB0ynRPWzz/eb2zRllLVKeEYPKxcbTg9lR311
	 yP8p0+NmZ2svcY2w7jRDiIBnVTjwCeSrCFLlmGRqdCXTm2n28VUxQK+sFQMGWgAJUrSib
	 EBuAtiPraFiypPdzH8RBs0reNgwQcLSmAN0U+HqICDeNcYTsLalzP4H5qNPk+CfwEGVsg
	 tltrkpaEkrQ/6kU+vVcdIRsUEzo+oQNU7Pk50YaQTSDiB3nDe7IHznBIxzxA+utr8aKAf
	 50PM/mlAshdfjs1CG2fU1l98ErxwKhy/yhn/55Ii2+GZLlC/IGK5p912juaiT711ymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj+WNIEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4385C606A33A;
	Sun, 20 Dec 2026 00:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj+WNIEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF481F000DA;
	Sun, 20 Dec 2026 00:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728001;
	bh=7HE61iZsNAKefLiwFONCWL7GzpAX4cj1L24y9pHyEfI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yj+WNIEukAHwHxxxXHwBRPFCu9b2zTRCkJ+qr+yyKTChHNOVz/nYtlXcV5T4A/AZf
	 qQ3SRM2nKqXg/zLwqAsMMs8VYNJ74N48yhPybb2TdJuKLaoRPH7cA/DGcZHkMQi6NA
	 v52RwuO3YeTKVH6e6EXqH6hGVpW0RFHLQtf8mXWHFQGmcgQz2TaIBdltDm3KcmIjC7
	 OC5b6k+vZ7atr2AlxaAG2BR0r+/NuVqBnGhGCRVQYcm8pHfcS5CQaVHxR/o/ImZlP7
	 jmmwOODoPJ4Mfjqx/ULgBcsxu7VQk0/dUxckuIZ7oNDCI1HkId+Acz11URinv6VryW
	 rj1HUsq5xm+oA==
Subject: Re: [PATCH net-next v4 03/14] net: sgi: ioc3-eth: request the IRQ in
 open, not probe
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:20 +0000
Message-ID: <179772800096.3147.14053519240961475321@kernel.org>
In-Reply-To: <20261218180147.6721-4-kaloz@kernel.org>
References: <20261218180147.6721-4-kaloz@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit the new `!netif_running()` check in ioc3_error()
  is read under ip->ioc3_lock, but ioc3_close() calls ioc3_stop() (line…
- [Medium] This patch moves free_irq() into ioc3_close() (line 832) while
  the RX ring is still populated.
- [Low] This patch adds a `!netif_running(dev)` early return to
  ioc3_error() (drivers/net/ethernet/sgi/ioc3-eth.c:513-517).

Pre-existing issues:
- [High] ioc3_error() runs in hardirq context holding ip->ioc3_lock and
  calls ioc3_init().
- [High] ioc3_timeout() frees and reallocates the RX buffers under
  spin_lock_irq(&ip->ioc3_lock).

--

net: sgi: ioc3-eth: request the IRQ in open, not probe

This moves the shared IRQ request out of ioc3eth_probe(), where it was devm
managed, and into ioc3_open(). The IRQ is now freed in ioc3_close() after
the chip is stopped. ioc3_error() gains an early return when the interface
is going down, which leaves the rings for ioc3_close() to free.

Closes: https://lore.kernel.org/all/179473760071.2199510.16065103101920438822@kernel.org/
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 99c537baa53b2..bac848cf2eb29 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -509,6 +509,13 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
>  		net_err_ratelimited("%s: TX PCI error.\n", dev->name);
>  
>  	ioc3_stop(ip);
> +
> +	/* ioc3_close() frees the rings once no handler can run */
> +	if (!netif_running(dev)) {
> +		spin_unlock(&ip->ioc3_lock);
> +		return;
> +	}
> +

[Severity: Low]
Does the comment in the caller still match this path? ioc3_interrupt()
skips ioc3_rx() and ioc3_tx() after ioc3_error() and gives this reason:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_interrupt() {
    ...
	if (eisr & (EISR_RXOFLO | EISR_RXBUFOFLO | EISR_RXMEMERR |
		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
		/* The reset freed the buffers these RX/TX events refer to */
		ioc3_error(dev_id, eisr);
		return IRQ_HANDLED;
	}
    ...
}

On the new !netif_running() return there is no EMCR_RST reset through
ioc3_init(). The buffers also stay allocated until ioc3_close() frees them
after free_irq().

Skipping RX/TX is still safe here, because the chip is stopped and the
interface is going down. That is a different reason from the one the
comment gives.

The comment came from the earlier commit "net: sgi: ioc3-eth: stop
handling events after an error reset" and is unchanged at the end of the
series. Could it be reworded so it covers both paths?

>  	ioc3_free_rx_bufs(ip);
>  	ioc3_clean_tx_ring(ip);
>  

[Severity: High]
This isn't a bug introduced by this patch, but the running path goes on to
call ioc3_init() from hardirq context with ip->ioc3_lock held. At this
commit, ioc3_init() starts with a synchronous timer cancel:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_init() {
	...
	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
	...
}

The timer callback takes the same lock:

ioc3_timer()
  ioc3_setup_duplex()
    spin_lock_irq(&ip->ioc3_lock);

Can timer_delete_sync() spin forever here? The callback it waits for is
itself waiting on the lock that ioc3_error() holds. timer_delete_sync()
also warns when it is called from hardirq.

ioc3_timeout() has the same pattern, because it holds
spin_lock_irq(&ip->ioc3_lock) across ioc3_init().

The later commit "net: sgi: ioc3-eth: do not wait for the link timer in
ioc3_init" in this series removes the timer_delete_sync() call, so this is
fixed by the end of the series.

[ ... ]

> @@ -798,6 +806,13 @@ static int ioc3_open(struct net_device *dev)
>  		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
>  		return -ENOMEM;
>  	}
> +	err = request_irq(dev->irq, ioc3_interrupt, IRQF_SHARED, "ioc3-eth",
> +			  dev);
> +	if (err) {
> +		netdev_err(dev, "Can't get irq %d\n", dev->irq);
> +		ioc3_free_rx_bufs(ip);
> +		return err;
> +	}

[Severity: High]
This is a pre-existing issue, but once the handler is registered, can it
walk freed skbs while ioc3_timeout() resets the rings? ioc3_timeout()
frees and reallocates the RX buffers under spin_lock_irq(&ip->ioc3_lock):

ioc3_timeout()
  spin_lock_irq(&ip->ioc3_lock);
  ioc3_stop(ip);
  ioc3_free_rx_bufs(ip);
  ...

At this commit, ioc3_rx() is called from ioc3_interrupt() without any lock
and dereferences the ring unconditionally:

	skb = ip->rx_skbs[rx_entry];
	rxb = (struct ioc3_erxbuf *)(skb->data - RX_OFFSET);

spin_lock_irq() only masks interrupts on the local CPU. A shared-line
interrupt on another CPU can therefore run ioc3_rx() at the same time.

The later commit "net: sgi: ioc3-eth: take ioc3_lock in the interrupt
handler" in this series puts the whole handler under ip->ioc3_lock, which
makes the two paths mutually exclusive.

>  	ioc3_start(ip);
>  	ioc3_mii_start(ip);
>  
> @@ -814,6 +829,7 @@ static int ioc3_close(struct net_device *dev)
>  	netif_stop_queue(dev);
>  
>  	ioc3_stop(ip);
> +	free_irq(dev->irq, dev);

[Severity: Medium]
With CONFIG_DEBUG_SHIRQ, can this free_irq() end up calling netif_rx()
with interrupts disabled? __free_irq() makes an extra call to the shared
handler from process context:

kernel/irq/manage.c:__free_irq() {
    ...
	if (action->flags & IRQF_SHARED) {
		local_irq_save(flags);
		action->handler(irq, dev_id);
		local_irq_restore(flags);
	}
    ...
}

ioc3_stop() only writes 0 to EMCR and EIER. Apart from the handler's own
write-back, EISR seems to be cleared only by the EMCR_RST in ioc3_init().
If the status bits stay latched after EIER is cleared, an EISR_RXTIMERINT
can still be pending when the fake call reads EISR. That happens if it
latched just before ioc3_stop() masked the line and no CPU has serviced
it yet.

The new netif_running() check does not cover the RX branch:

	if (eisr & EISR_RXTIMERINT)
		ioc3_rx(dev_id);

ioc3_rx() passes any valid descriptor to netif_rx(). This is neither
hardirq nor softirq context, so netif_rx() wraps the call in
local_bh_disable()/local_bh_enable(). __local_bh_enable_ip() then calls
lockdep_assert_irqs_enabled().

With CONFIG_TRACE_IRQFLAGS it also calls local_irq_enable() and may run
do_softirq(). All of this happens inside the local_irq_save() section
shown above.

netif_rx()'s kernel-doc says "The caller from process context must not
disable interrupts before invoking this function."

Nothing later in the series changes this. The final ioc3_close() still
calls ioc3_stop() and then free_irq() without clearing EISR, and the final
handler still calls ioc3_rx() whenever EISR_RXTIMERINT is set.

>  
>  	ioc3_free_rx_bufs(ip);
>  	ioc3_clean_tx_ring(ip);

[Severity: High]
Can the chip be restarted between ioc3_stop() and these frees? At this
commit, ioc3_error() makes the new !netif_running() check under
ip->ioc3_lock, but ioc3_close() calls ioc3_stop() without that lock:

CPU0 (ioc3_interrupt)             CPU1 (dev_close)
ioc3_error()
  spin_lock(&ip->ioc3_lock)
  netif_running() is true
                                  clear __LINK_STATE_START
                                  ioc3_close()
  ioc3_init()                       ioc3_stop()
  ioc3_alloc_rx_bufs()
  ioc3_start()
  spin_unlock(&ip->ioc3_lock)
                                    free_irq()
                                    ioc3_free_rx_bufs()
                                    ioc3_clean_tx_ring()

ioc3_start() turns RX/TX DMA back on after CPU1 has already stopped the
chip. free_irq() only waits for the handler to return.

Would ioc3_free_rx_bufs() and ioc3_clean_tx_ring() then free buffers that
the DMA engine still points at?

The later commits "net: sgi: ioc3-eth: stop the chip under ioc3_lock in
ioc3_close" and "net: sgi: ioc3-eth: take ioc3_lock in the interrupt
handler" in this series close this window. Within the series, the problem
only exists at this commit.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
