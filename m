Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728006;
	b=KBo/vFdHtBXVBaNUssUfMvNY4pbnOVe+J5hOYjcZsqxPG2lTnwYfSOJo2xULjNPfaV3Q
	 tyY1QyKA8KbpLBVLL5A405HULjiyDj5H7Bpxt4xNsHQLpOWjz1aBTjEW1WjYKs41G5Hd8
	 oewH8k5CY0bjuy1Bopqc6Vb8MR4qgs+gXRYqwrXamTqQ6B6/3yiDcBBwXuzVsKLR5252K
	 LZXS1LKX/Mbg1CR5WFLqETqNqw98gqt5RO7oYKBK7WaLOU3NzQbP9fXeu/CCmTBf5IZ89
	 1mo4zxJXTq/VsytYbkqcQ4GtVh2XCpqT8M6teIdpxHSMra1EuvwASyoxGa9toq6MxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728006;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NmEiB6X6qBd/esyBfr5UiSH2P5cR7vYB+WWrBuwnKyU=;
	b=xXO8w6YwQxlVzf5KyFKEW0qsVxhnswLngy4ghBR4Avcn125RXlHPvEgEAnitbFtE8M4Q
	 ClCU3u6JJSHOGlau2ysOdThpwUR4ZjOpuL4HmttA4VaYnd1dOqSqpIuG1gDsj9OstUca+
	 b1fAkECQmlSBesKv4bxbH/mBKzL60QCcvEKrumKcin5Nv9Wkoagw8DB83WIzL0NF0rQpw
	 YYZ/hACmVIXs1p7wGnrRls6Iy9048KSEymAbV+ze/iOdX/bmwbTyJU3q7J8icW0YeFwV8
	 GkYNJeDpcQzLXfyklkMncs+bSRsfNSMtWWon4/vric9ymrK24MEOwexiFCXs20DDmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrcNpi7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843D4606A337;
	Sun, 20 Dec 2026 00:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrcNpi7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6C41F000DE;
	Sun, 20 Dec 2026 00:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728006;
	bh=NmEiB6X6qBd/esyBfr5UiSH2P5cR7vYB+WWrBuwnKyU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SrcNpi7w0WxKJTEE94pfejQy9RBW7RuFhfE11hsm8VCreiEgJQZ3EoZPtm1sGVqD3
	 uPTA97FGw2W1vAyvonW4JbM8CQum3OQUGyx2L1rJx4vdtfCTbiH213fMFnlj041S+H
	 H1Qx/8o5u+XSMM/5gUxoc7OX8Rq/A1IdEHJieZzFRX6Vk1slExePBqWvrX28USsNih
	 iwdObLtP3FmSBLk8R5vRgLuA8pg1TYCRj8TEMtr/+6csUnbyTUhujFCUh0MAI7UZhT
	 BjjYeGttZrCPf01d6teCu8OY82hmqrFLv9B1A1Bs6ooyI1laR3/ALqAW3uKnnBin7a
	 jnw+IvDYui31A==
Subject: Re: [PATCH net-next v4 09/14] net: sgi: ioc3-eth: stop the queue when
 an error reset fails
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:25 +0000
Message-ID: <179772800548.3147.10756692302158215623@kernel.org>
In-Reply-To: <20261218180147.6721-10-kaloz@kernel.org>
References: <20261218180147.6721-10-kaloz@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Medium] When ioc3_timeout()'s RX-buffer allocation fails (lines
  1144-1148), it unlocks and returns without netif_stop_queue().

--

net: sgi: ioc3-eth: stop the queue when an error reset fails

This patch stops the TX queue in ioc3_error() when the RX buffer refill
fails after a reset, so the watchdog will retry the reset. It also moves
netif_wake_queue() under ioc3_lock in ioc3_timeout().

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 0ce224a3020d2..d4c64070b85fe 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -525,6 +525,7 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
>  	ioc3_init(dev);
>  	if (ioc3_alloc_rx_bufs(dev)) {
>  		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
> +		netif_stop_queue(dev);
>  		spin_unlock(&ip->ioc3_lock);
>  		return;
>  	}

[Severity: High]

Can ioc3_open() undo this netif_stop_queue()?

ioc3_open() turns on the error interrupts in ioc3_start(). It calls
netif_start_queue() afterwards, without holding ioc3_lock:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_open() {
    ...
	netif_carrier_off(dev);
	ioc3_start(ip);
	ioc3_mii_start(ip);

	netif_start_queue(dev);
	return 0;
}

__dev_open() sets __LINK_STATE_START before it calls ndo_open, so the
netif_running() check in ioc3_error() passes during this window.

Suppose one of the EISR error bits fires between ioc3_start() and
netif_start_queue(), and the GFP_ATOMIC refill in ioc3_alloc_rx_bufs()
fails:

ioc3_open()
  ioc3_start()                  /* EIER enabled */
                                ioc3_interrupt()
                                  ioc3_error()
                                    ioc3_stop()   /* emcr = 0, eier = 0 */
                                    ioc3_alloc_rx_bufs() fails
                                    netif_stop_queue()
  netif_start_queue()           /* clears __QUEUE_STATE_DRV_XOFF */

The link timer then brings the carrier up through mii_check_media(). The
qdisc is activated and the stack transmits into the stopped chip.

ioc3_start() had reset txqlen to 0. The queue only stops again after 127
packets, and only then can dev_watchdog() fire.

Isn't this the state the commit message says it fixes? It reads: "the
queue keeps running on the stopped chip until the TX ring fills and the
watchdog fires".

The ioc3_timeout() change moves netif_wake_queue() under ioc3_lock, which
closes this kind of late-wake race. ioc3_open() keeps the same ordering.
Would calling netif_start_queue() before ioc3_start() in ioc3_open(), or
under ioc3_lock, close the race there too?

The commit message also doesn't say why the wake in ioc3_timeout() was
moved, and it doesn't mention the open path. Could both be described?

> @@ -1148,9 +1149,9 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
>  	ioc3_start(ip);
>  	ioc3_mii_init(ip);
>  
> -	spin_unlock_irq(&ip->ioc3_lock);
> -
>  	netif_wake_queue(dev);
> +
> +	spin_unlock_irq(&ip->ioc3_lock);
>  }

[Severity: Medium]

Should the failure branch in ioc3_timeout() also call netif_stop_queue(),
like the new branch in ioc3_error()?

That branch is just above this hunk. It still returns without stopping
the queue:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_timeout() {
    ...
	ioc3_init(dev);
	if (ioc3_alloc_rx_bufs(dev)) {
		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
		spin_unlock_irq(&ip->ioc3_lock);
		return;
	}
    ...
}

This assumes the queue is still stopped, because dev_watchdog() only
calls ndo_tx_timeout for stopped queues. However, dev_watchdog() checks
netif_xmit_stopped() holding only tx_global_lock. IRQs are enabled and
ioc3_lock is not held.

Before ioc3_timeout() takes ioc3_lock, ioc3_interrupt()->ioc3_tx() can
complete a late descriptor and wake the queue:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_tx() {
    ...
	if (netif_queue_stopped(dev) && ip->txqlen < TX_RING_ENTRIES)
		netif_wake_queue(dev);
    ...
}

The queue stops at TX_RING_ENTRIES - 1, so one completion is enough to
wake it.

ioc3_timeout() then stops the chip (emcr = 0, eier = 0). If the refill
fails, it returns with the queue awake. After netif_unfreeze_queues(), the
stack transmits into the stopped chip.

ioc3_start() is never reached on this path, so txqlen is not reset. The
queue keeps running until txqlen climbs back to the stop threshold, and
only then can the watchdog retry.

Isn't this the same "queue running on a stopped chip after a failed
reset" state that the patch fixes in ioc3_error(), only in the other
reset path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
