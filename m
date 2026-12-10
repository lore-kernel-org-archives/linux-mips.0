Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903605;
	b=iMV1IuE0H0oMqe3Yt/CIpxOlL/XPUmx00SLp6uTrE1aTvqBh4vDOCAVrvoHg6Mwxk5xp
	 iyAxmor+q5NnOa8jG7rF4Cdo6d22/gHx0QBAECFBIZR/dE33iqTty5sp3S4VBAIHX5gz0
	 F6MHgzmN4eDqUqemyVCxPgFgTWSAtbWqqr2ID/S6iZ4wbw6wVytCQv6r8E0VrwA0+HfYP
	 F2sH+JNx+zKq6QL78+4yPO4dmPukrGtpwhS4yG/tyTo3nKHM3E5q4vipM9UXOwUTxMEwo
	 CPlFLl+hMWFj5FA0Mwx/sfYRHRZXYvgsBpsnwBgMP2Fz8q3sM12O7gYQ3UqpZM0OYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903605;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kJxkMiVUzQ1x4BMHHXBH6MC+25DyORPtw+QHOZIB0RQ=;
	b=mKNtgOAogfG26G7tyeSEl95JqoSgwSUzIjpqSs2qo7Xbn14j7y44W5eilB23OPcZ9B5a
	 ZykXePk+9x3ZKnXiOSei4hGRaInK9CVd7HrMd0oG01K5kWYru2B5qFpbZSkBF4GutjQeI
	 0pT7XDjGc6OhgYwiNu8rv3M/Pqs6ZdPup8l+sOPRGftg8j7yLPO/OTPnRVWSHJUc23vLQ
	 wNOIkPlFPaKF0XWGfCcfi6ja2WgLvjAE3LxVkiyHbdF7xFqz2PMWuTxzWMhXTPVTD4O53
	 F5Jq17Hdn04NZpd4JasNulszDujZMh5IGGZzSv/9SHK/nxOXOj2TnVAp1ngYpxT6hzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXmGs3p8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14027606A687;
	Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXmGs3p8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B2E1F0092B;
	Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903604;
	bh=kJxkMiVUzQ1x4BMHHXBH6MC+25DyORPtw+QHOZIB0RQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LXmGs3p8DeGgRAsHXoiinb1ip9NeLC8GaYk+XEQyv7i6N8g+zqeKYUBdN5ki4wz4y
	 UA38Y0bbC7qyWDTKYFzv91XiDFK5EEGLa4003nSm+9j8opF36JkMDcgDsk1tf/Id1Q
	 whqricOoLcGYQLeWr7VSv3vaxgXkTixg3Ziihn08YDi/ZMd26MRHbU5pcW9Ly6jb6m
	 QBRt4J69IwxrjL6cWvXc37xU0RcAyorxxOEjRFNUs1FAvkOM4HjX4CS23s4h+fD4Eb
	 I2FpFCfxt+dwUy51vhnSb4t5hZ29K9K8CF/E+Afl6X8JGN2N3GYMASsPP25HPIa5eD
	 0Ihgnm4t2nurw==
Subject: Re: [PATCH net-next v3 03/13] net: sgi: ioc3-eth: request the IRQ in
 open, not probe
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:23 +0000
Message-ID: <179690360367.3148.3372702977250068681@kernel.org>
In-Reply-To: <20261207115005.32526-4-kaloz@kernel.org>
References: <20261207115005.32526-4-kaloz@kernel.org>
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

- [Medium] ioc3_close() in drivers/net/ethernet/sgi/ioc3-eth.c now calls
  free_irq(dev->irq, dev) (line 823) before ioc3_stop(ip) (line 827).

--

net: sgi: ioc3-eth: request the IRQ in open, not probe

This patch moves the shared IRQ request for ioc3-eth out of probe, where
it used devm, and into ndo_open. The IRQ is then freed in ndo_stop. The
free happens before ioc3_stop() because ioc3_error() always restarts the
chip.

Closes: https://lore.kernel.org/all/179473760071.2199510.16065103101920438822@kernel.org/
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index b5a137371ff24..15bd2abb6e97c 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c

[ ... ]

> @@ -798,6 +799,13 @@ static int ioc3_open(struct net_device *dev)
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
>  	ioc3_start(ip);
>  	ioc3_mii_start(ip);
>  
> @@ -811,6 +819,9 @@ static int ioc3_close(struct net_device *dev)
>  
>  	timer_delete_sync(&ip->ioc3_timer);
>  
> +	/* ioc3_error() restarts the chip, so free the IRQ before stopping it */
> +	free_irq(dev->irq, dev);
> +
>  	netif_stop_queue(dev);
>  
>  	ioc3_stop(ip);

[Severity: Medium]
With this ordering, can the IOC3 still raise interrupts after its
handler has been removed?

ioc3_stop() is the only code that writes zero to EIER and EMCR, and it
now runs after free_irq(). In the gap between the two calls, RX/TX DMA
keeps running and ERTR is 0 (interrupt immediately). Every source that
ioc3_start() enabled is also still set:

ioc3_start() {
    ...
	writel(EISR_RXTIMERINT | EISR_RXOFLO | EISR_RXBUFOFLO |
	       EISR_RXMEMERR | EISR_RXPARERR | EISR_TXBUFUFLO |
	       EISR_TXEXPLICIT | EISR_TXMEMERR, &regs->eier);
    ...
}

An RX frame or TX completion in that window asserts the line, and no
ioc3-eth handler is left to ack EISR.

ioc3_eth_setup() in drivers/mfd/ioc3.c gives the child the raw
ipd->pdev->irq, and the driver requests it with IRQF_SHARED. If the line
has a co-sharer, it stays unmasked after __free_irq(). The
level-triggered assertion would then repeat until ioc3_stop() runs.

Could that end with the line being disabled for the co-sharer through
"nobody cared"? On UP, could it livelock the close path if the co-sharer
is another IOC3, since ioc3_interrupt() always returns IRQ_HANDLED?

With CONFIG_DEBUG_SHIRQ there is a second path. __free_irq() calls the
handler one more time after the action has been unlinked:

kernel/irq/manage.c:__free_irq() {
    ...
	if (action->flags & IRQF_SHARED) {
		local_irq_save(flags);
		action->handler(irq, dev_id);
		local_irq_restore(flags);
    ...
}

If EISR holds an error bit at that point, ioc3_error() calls
ioc3_start(). That turns EIER and DMA back on with no handler
registered, and they stay on until the following ioc3_stop().

The window also seems to leave state behind for the next open. Events
from the window stay latched in EISR, because ioc3_stop() only clears
EMCR and EIER. ioc3_clean_tx_ring() resets tx_ci and tx_pi to 0 and
NULLs tx_skbs[], but it doesn't touch ETCIR.

In ioc3_open(), request_irq() now runs before ioc3_start() reprograms
ETCIR. If a co-sharer fires in between, ioc3_interrupt() does not mask
EISR with EIER, so it can act on a stale EISR_TXEXPLICIT. ioc3_tx() then
walks from tx_ci = 0 toward the stale ETCIR index:

ioc3_tx() {
    ...
	while (o_entry != tx_entry) {
		packets++;
		skb = ip->tx_skbs[o_entry];
		bytes += skb->len;
    ...
}

Can skb be NULL here? The earlier commit in this series, "net: sgi:
ioc3-eth: stop handling events after an error reset", shows that ETCIR
keeps a stale value across the EMCR_RST in ioc3_init(). Whether EMCR_RST
clears EISR hasn't been verified.

The request-time DEBUG_SHIRQ fake call is only built under
CONFIG_DEBUG_SHIRQ_FIXME, so the open-side case needs a real interrupt
from a co-sharer.

The close ordering also appears unchanged at the end of the series.
ioc3_stop() is later wrapped in spin_lock_irq(), but it still comes
after free_irq().

__dev_close_many() clears __LINK_STATE_START before it calls ndo_stop,
so netif_running() is already false inside ioc3_close(). Would it work
for ioc3_error() to check !netif_running() under ioc3_lock and skip the
restart? ioc3_close() could then quiesce the chip with ioc3_stop() under
the lock before free_irq(), or call ioc3_stop() again after it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
