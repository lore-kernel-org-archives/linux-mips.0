Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903611;
	b=YFuH65Li6EXj5HBL/wFSxLbZl2d3C5Z6AlUM6VYmbv6O4CHo0AzfO3wsvzKtq0GEJ5Gk
	 qVyQtsSx8YJXgB+qAmxyHysVI7FXEvh0sEGEm2KFJI98RWYn538Q/X8IFmBjF09NbI96k
	 GKBRSgsjGlfynJN2CZEcmcM2QPtOydCQZFGKtx5Zf1a4XIatIs+6qyU/lzupFpAGVdFM2
	 Rdoe/83XmszJdr653BeksxDGi1omOEhnc1D3pN4vZuo7/o0Co/36XDDttzoj/xH6i5MXC
	 usjZhLxrgXtxwkT7vSLPNrcTGQrRr2P9pS5g/XidG2I1e4f+oXp18XOKhYEC4nCNkDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AlSqeEqPoDzwyu0IQ8wM41/b6iSNwslGmc7xpHp1zc0=;
	b=IPj59xrnffFluIIuG2fETrRKGVAKaSml+OXpo8BEUUJfK1TLeJRRRymIQw24dRHbtM0R
	 9KvK5WsVThyP2TrW0DfOc/f/GYr2sAts+qsans0VCjjm5XuhheKspHxvO9aaWMIbJerIA
	 AYJ8p3t72bmVY3jtJLEbkaDsG/dNN4ZGraU82I9ZZUPAMVFUuI920DeUBoLDZ9ApG95/y
	 lAWHfcWD7ejgkok9lvQvCgMVtAs4psiWNr3t6bW3kk+Hqfwx0JU6P+tcpp16WEirCv3uC
	 FMbSVgswkmpfmiKqfYEDkXuJL4GBsVmiqu7A560exDgWQIdC8M9ym70KrWmJxyrWdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo795MdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD4E606A691;
	Thu, 10 Dec 2026 11:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo795MdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32B01F00A10;
	Thu, 10 Dec 2026 11:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903611;
	bh=AlSqeEqPoDzwyu0IQ8wM41/b6iSNwslGmc7xpHp1zc0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fo795MdDBuJXwqL4UjEFNQ9UQ2uNJgy6BlCbue2mT/bxyd/RL0IC+WTdRG6+QdkBQ
	 yvf+hkRLEmC0Z7Jan8eKI1WDydj4OAiyjih/bxLGjigu2vYzrDXl+iz2FiJO74BEel
	 hqAq1lHd3ZCFRIGQ+ks5qJleVr6ZVVZuWrfmqyozrub4DAwK6+zpAQZtFAKjYplauY
	 I7EXpnYcwupFydZXaItVEthYbW8Hozjz5HSYv55o4+V3FLm4bayddRLiP16YL+5y7Q
	 lDDpX2rVVIHM+gAH0kca1KBxQvYAtuN2SSi86RJT386zBW7Aq5v5kTivdLZPNp+jfG
	 xbiJ6sQ3l5d1w==
Subject: Re: [PATCH net-next v3 10/13] net: sgi: ioc3-eth: take ioc3_lock in
 the interrupt handler
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:30 +0000
Message-ID: <179690361044.3148.3452389411679183371@kernel.org>
In-Reply-To: <20261207115005.32526-11-kaloz@kernel.org>
References: <20261207115005.32526-11-kaloz@kernel.org>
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

- [Medium] The patch stops ioc3_rx() from running at the same time as
  ioc3_timeout().

--

net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler

This commit moves ioc3_lock out of ioc3_tx() and ioc3_error() and into
ioc3_interrupt(). The lock is now taken once, around the EISR read and the
error, RX and TX paths. The aim is to stop ioc3_timeout() on another CPU
from freeing the RX ring while ioc3_rx() walks it.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index c4c2647656d2d..9135904b6ea0f 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c

[ ... ]

> @@ -537,6 +530,8 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
>  	struct ioc3_ethregs *regs = ip->regs;
>  	u32 eisr;
>  
> +	spin_lock(&ip->ioc3_lock);
> +
>  	eisr = readl(&regs->eisr);
>  	writel(eisr, &regs->eisr);
>  	readl(&regs->eisr);				/* Flush */

[Severity: Medium]
Does this fully close the race in the commit message? The concern is
ioc3_rx() walking an RX ring that ioc3_timeout() has freed.

The EISR read is now inside ioc3_lock. Say an interrupt is raised on CPU B
while CPU A is in ioc3_timeout(). CPU B spins on the lock and reads EISR only
after the reset has finished.

ioc3_timeout() never acks EISR. ioc3_stop() only writes 0 to EMCR and EIER,
and ioc3_init() only pulses EMCR_RST. If the latched bits survive the reset,
CPU B then handles RX/TX events from before the reset.

That looks harmless when the reset succeeds. The failure path in
ioc3_timeout() is different:

ioc3_timeout()
    ioc3_stop(ip);
    ioc3_free_rx_bufs(ip);
    ioc3_clean_tx_ring(ip);

    ioc3_init(dev);
    if (ioc3_alloc_rx_bufs(dev)) {
        netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
        spin_unlock_irq(&ip->ioc3_lock);
        return;
    }

Suppose ioc3_alloc_skb() fails at slot i, from a GFP_ATOMIC alloc_skb()
failure or a dma_map_single() failure:

- ioc3_alloc_rx_bufs() frees slots 0..i-1 through ioc3_free_rx_bufs(). That
  function doesn't NULL the ip->rx_skbs[] entries.
- The failure path leaves rx_ci == rx_pi == i.
- ioc3_alloc_skb() doesn't write *skb on failure, so ip->rx_skbs[i] keeps its
  value from the old ring. That is either an skb that was already freed, or
  NULL.
- ioc3_start() is never called.

When CPU B then gets the lock with EISR_RXTIMERINT set, ioc3_rx() dereferences
the entry without any empty ring check:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_rx() {
    ...
	skb = ip->rx_skbs[rx_entry];
	rxb = (struct ioc3_erxbuf *)(skb->data - RX_OFFSET);
	w0 = be32_to_cpu(rxb->w0);
    ...
}

Can this be a use-after-free of the freed sk_buff, or a NULL dereference, in
hard IRQ context?

EISR_TXEXPLICIT has a similar problem. ioc3_tx() walks from tx_ci == 0 to the
stale ETCIR index and dereferences tx_skbs[o_entry]->len on NULL entries. The
series commit "net: sgi: ioc3-eth: stop handling events after an error reset"
already confirmed this NULL dereference on hardware for the matching
ioc3_error() failure path.

The comment kept in ioc3_interrupt() says "The reset freed the buffers these
RX/TX events refer to". So handling pre-reset events after a reset is already
treated as invalid, but ioc3_timeout() has no matching guard. The later
patches in the series don't seem to change ioc3_timeout(),
ioc3_free_rx_bufs(), ioc3_rx() or ioc3_interrupt() in this respect.

Whether EMCR_RST clears EISR isn't documented in the tree, so reachability
depends on IOC3 hardware behaviour. The same stale event handling could also
happen on any later shared IRQ while the rings are torn down.

Would any of these changes help?

- Ack EISR in ioc3_timeout() before dropping ioc3_lock.
- Mask eisr with the enabled sources in ioc3_interrupt().
- NULL the rx_skbs[] entries in ioc3_free_rx_bufs().
- Have ioc3_rx() return early when rx_ci == rx_pi.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
