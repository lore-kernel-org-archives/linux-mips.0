Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741540;
	b=dARKVIDsskhvjhs4LhKXugaU1rSH0i+ig43sa2YFwAQJWu8q/CKXXWBhCCpIw8vD+UwC
	 z8eCXqJ6qakl9QPLMPya/Ix5yjOhPjuYgSiZKlToEbi20dm3UsbR9zRmBS+ffCM3QXpSg
	 uPosRW5xTg4r0EGQ5aNURmXEHxwCI7+DL9Rrnu+4Jv2OZ4gBUowIabgoUOyi+TwXcakr0
	 imYP63ksuXTpVlubntTlCZAhr1iJ8bh/s0d9IF7qG61n0xwa4GuFvc7pxBUfw95LygE6E
	 505zZWmaSHgAD7HlP42K2t7H6JlqI9QNOEmGYHkl76cND1Srzv4hToYQMiUUlOd2iUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bT+uYgaNgi5WXUO4Ouu2F5+YxrOsaf0csVuXoCV8JZA=;
	b=oDN3eb2FwKblmV6eVifw3Me1XFPQZob3RgainMAzPa8UAMEsxSdX8LMT5BKlrzKzN0Lq
	 6Zv6SSI513EwGL0whXBxWH/OF3VQHnj10zuhzsp1ae5ItbWY2d03CKYtrUou4HjdrqFGJ
	 M18qFPTeHiJToSYrPU07DzwBJ2cyaZdHRUXhyafzMNHEaZEyiJQqYLosxFwpnrBOmFaw3
	 EdqE8Zvbw3efaKbVHWq76wE//qWrxCZR2qgHrbfkCigqNsu9EMmcAUXbyl1ScygwwSqcQ
	 UB+iQRccEvyHvAmtqfj+L0xZHgNheG8MNwYUonloEP/0o3ApdYozB8NoOb69/Mgr0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVfGnYyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3554606A31D;
	Tue,  8 Dec 2026 14:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVfGnYyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FAE1F00A04;
	Tue,  8 Dec 2026 14:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741540;
	bh=bT+uYgaNgi5WXUO4Ouu2F5+YxrOsaf0csVuXoCV8JZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVfGnYyQ+CzFsPWHBYOl3IlgOy6ZkiuNPSFHSqjjd8TZwdEaPebWZm2KrQUQIPbvw
	 pJJB0dUrb+fI71Exw86pFgQ/g2EeYScxe6Ac52lOeU9BjOup4OIXFLmu4jIRmKZWpY
	 89xQR1TX7K/zssQJCtt2UN9S5Gd+M5c9gUVrS+S82VdpDkFvRpM1fOt3DZcw811SH8
	 Fn2aZ8QU3Q4Hmd+4cOBT+W4KrjU0zv1E/6TzKSuqSwryq7VtlmxZfNuPIFQ2LUfEYu
	 meKr2wJIxceAerWsEyv+AzbcUZnreU1Jadzqb+ep+pO1fWaKYrOnSSREfXgabvi1xy
	 Bhaosxyf/3XsA==
From: Simon Horman <horms@kernel.org>
To: kaloz@kernel.org
Cc: Simon Horman <horms@kernel.org>,
	tsbogend@alpha.franken.de,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-mips@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/2] net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
Date: Tue,  8 Dec 2026 14:52:06 +0000
Message-ID: <20261208145207.540119-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128155146.2836-2-kaloz@kernel.org>
References: <20261128155146.2836-2-kaloz@kernel.org>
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

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128155146.2836-3-kaloz@kernel.org?part=1
---
net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses

With this patch, ioc3_map() returns Bridge 32-bit direct window DMA
addresses unchanged. Attributes are only OR-ed into 64-bit direct
addresses that carry a target widget. The ERBAR_VAL macro is replaced
by ioc3_erbar(), which writes 0 to ERBAR when the RX ring is reached
through the window.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index ee284a4f75ff2..8ea6a54d6da3b 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -152,19 +152,37 @@ static inline int ioc3_alloc_skb(struct ioc3_private *ip, struct sk_buff **skb,
>  }
>  
>  #ifdef CONFIG_PCI_XTALK_BRIDGE
> +/* A Bridge 64-bit direct-mapped DMA address carries the target widget in
> + * bits 63:60 and the DMA attributes below it.  An address in the 32-bit
> + * direct window carries neither, so attributes OR-ed onto one form a
> + * 64-bit address aimed at widget 0.
> + */
>  static inline unsigned long ioc3_map(dma_addr_t addr, unsigned long attr)
>  {
> +	if (!(addr & PCI64_ATTR_TARG_MASK))
> +		return addr;
> +
>  	return (addr & ~PCI64_ATTR_BAR) | attr;
>  }

[Severity: Low]
This isn't a bug introduced by this patch, but the TX completion path
seems to unmap with a handle that dma_map_single() never returned.

ioc3_start_xmit() stores the modified address in the descriptor:

    desc->p1     = cpu_to_be64(ioc3_map(d, PCI64_ATTR_PREF));

On IP27/IP30 the handle from dma_map_single() includes PCI64_ATTR_BAR.
ioc3_map() clears that bit and sets PCI64_ATTR_PREF instead.
ioc3_tx_unmap() then passes the modified value back:

    dma_unmap_single(ip->dma_dev, be64_to_cpu(desc->p1),
                     len, DMA_TO_DEVICE);

The physical unmap still works, but only because dma_to_phys() in
arch/mips/pci/pci-xtalk-bridge.c masks off bits 63:56:

    return dma_addr & ~(0xffUL << 56);

With CONFIG_DMA_API_DEBUG enabled, won't every TX unmap be reported as
freeing unmapped memory, and the debug entry for the real mapping be
leaked? Would it make sense to keep the original dma_addr_t for the
unmap?

>  
> -#define ERBAR_VAL	(ERBAR_BARRIER_BIT << ERBAR_RXBARR_SHIFT)
> +/* The RX barrier's upper address bits follow the same form. */
> +static inline u32 ioc3_erbar(dma_addr_t addr)
> +{
> +	if (!(addr & PCI64_ATTR_TARG_MASK))
> +		return 0;
> +
> +	return ERBAR_BARRIER_BIT << ERBAR_RXBARR_SHIFT;
> +}

[Severity: Medium]
For a 32-bit direct window address, does this leave the RX path with no
source of the Bridge barrier attribute at all?

ioc3_map() now returns window addresses unchanged. This has two
effects:

- The RX buffer pointers set in ioc3_rx() and ioc3_alloc_rx_bufs() no
  longer carry PCI64_ATTR_BAR.
- The ring bases set in ioc3_init() no longer carry PCI64_ATTR_PREC.

    rxr[n_entry] = cpu_to_be64(ioc3_map(d, PCI64_ATTR_BAR));
    ...
    ring = ioc3_map(ip->rxr_dma, PCI64_ATTR_PREC);

ioc3_erbar() also returns 0 here, so the last RX store (w0 with
ERXBUF_V) has no barrier either.

The commit message says window DMA then takes its attributes only from
the slot's Device(x) register. In arch/mips/pci/pci-xtalk-bridge.c,
bridge_probe() only sets BRIDGE_DEV_SWAP_DIR in b_device[slot]:

    for (slot = 0; slot < 8; slot++) {
        bridge_set(bc, b_device[slot].reg, BRIDGE_DEV_SWAP_DIR);

The IOC3 fixup bridge_disable_swapping() only clears it:

    bridge_clr(bc, b_device[slot].reg, BRIDGE_DEV_SWAP_DIR);

Nothing sets BRIDGE_DEV_BARRIER or BRIDGE_DEV_PRECISE.

ioc3_rx() trusts ERXBUF_V and reads the frame right away:

    w0 = be32_to_cpu(rxb->w0);

    while (w0 & ERXBUF_V) {
        err = be32_to_cpu(rxb->err);

On a platform that hands out window addresses (IP35, per the commit
message), could the valid word become visible before the payload? If
so, a frame with stale buffer contents would be passed up the stack.

This can't happen in-tree today, because IP27/IP30 always set the
target bits. Should this patch or the IP35 support set BRIDGE_DEV_BARRIER
and BRIDGE_DEV_PRECISE in Device(x) for the IOC3 slot before window
addresses are used?

[ ... ]

> @@ -727,7 +745,7 @@ static void ioc3_init(struct net_device *dev)
>  	readl(&regs->emcr);
>  
>  	/* Misc registers  */
> -	writel(ERBAR_VAL, &regs->erbar);
> +	writel(ioc3_erbar(ip->rxr_dma), &regs->erbar);

[Severity: High]
This is a pre-existing issue, but since this patch touches ioc3_init():
can the timer_delete_sync() at the top of ioc3_init() deadlock?

    timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/

Two paths call ioc3_init() with ioc3_lock held:

    ioc3_interrupt()                      (hardirq)
      ioc3_error()
        spin_lock(&ip->ioc3_lock);
        ioc3_init()
          timer_delete_sync(&ip->ioc3_timer);

    ioc3_timeout()                        (dev_watchdog timer)
      spin_lock_irq(&ip->ioc3_lock);
      ioc3_init()
        timer_delete_sync(&ip->ioc3_timer);

The timer callback takes the same lock:

    ioc3_timer()
      mii_check_media()
      ioc3_setup_duplex()
        spin_lock_irq(&ip->ioc3_lock);

Suppose ioc3_timer() is running on another CPU and is about to take
ioc3_lock. The CPU in ioc3_init() holds the lock and waits for the
callback to finish, while the callback spins on that same lock.

Now suppose the IOC3 interrupt arrives on the same CPU while
ioc3_timer() is in mii_check_media() with interrupts enabled.
ioc3_error() takes the lock, and timer_delete_sync() then spins in
hardirq waiting for a callback that can never resume.

The timer is also set up without TIMER_IRQSAFE:

    timer_setup(&ip->ioc3_timer, ioc3_timer, 0);

Wouldn't the hardirq path also hit the WARN_ON(in_hardirq() &&
!(timer->flags & TIMER_IRQSAFE)) in __timer_delete_sync()?

A packet flood can trigger the RX overflow and RX buffer overflow error
interrupts, and the timer rearms every 1.2s.
