Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728091;
	b=G3YiuU4RoQgOXniizqvsjzq+AFcBBXNeHEWGMtOW7n+OokSHJSoo1Mb/tkZLT2PWOqSB
	 Jze4j1axnJIjUyppsvJeihWiU7yAZAC6mDjnvI1OZQQsno8sT0uhVguQodsbfgjuHHa+c
	 IbB8fJlvZ/mjdYFEOh10jPm/AauRgFPQ1/2EXBMp/ny+ox2scgnQtoA9AP6PwWiJ/L5c6
	 zrU2jsuOyULapf/fGxHAalH5CV19gcImovaAFotlZkIU04+VB3Zhi+FW9mDDn9NNyBSdk
	 7AxMXvb5cNNh/hFjX4h7Vosjn69hfb45OfIaJ707iQgbGlSOTYU/ySWXogbUNxJnI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728091;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b+kFcujLCyUwSeYfTIU5PSyPwy3OTprrj6yPzt44IgE=;
	b=0G95QMNtHWbAulVq2Gdcy1bVzb3oc2beJxShzW3dCYOv3B6f8NftdG4mhJZB0fbO8EpD
	 aRFCt8WPpb3y99CybbSbfqZnVc8vT8KSM1wolnE9LdjsBx5FPE7ohBSLuLsOD89+Xw9QN
	 D+og9blIu1rSd2OJy74LUMpT7XyN2xilxpvbksKfOtgOWRTlzoQuID4PKGhm8NhADVqxJ
	 415BlbccCE5Av4vDwOxDuxPclWw6S1UltD9Tkr3eeN3zOytZP29HzvjNaC96rg+Gkbf0L
	 n8nI91O/ObMI3UaS+TmJ9OZ/micr6R/1FVowQ9UyzWquyPzh+77SjCGygWmWwM4X00g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQjZHoFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEF3606A682;
	Sun, 20 Dec 2026 00:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQjZHoFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9048F1F000D9;
	Sun, 20 Dec 2026 00:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728091;
	bh=b+kFcujLCyUwSeYfTIU5PSyPwy3OTprrj6yPzt44IgE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UQjZHoFraErFONGzufjTUFRwOZ5/xcf9e4YvxjOb3Amz36C89KQ83nflBa6jNhzXp
	 9CehyIbI8SEClsO8POo/CyMtPZG0dYLFbJNjwKTcubTuU9G2PSd/gi9rR4YRX+Yef2
	 h1ezGdgBJ1fwKD5TfOeYYIM5bUjK1wyKuDFP+tlGUI3zX27ljtXhIdBjZWNO24tvvM
	 vcLJiTKVYYEfsza6nE09o8VnsjOJzw+AbffrE3WUY05BS0LqCaR9yQ+zG6cz1RZJeZ
	 40s7Y1oSiLNk4CV02isoMzYFBIPw7bJAyOHQLfL/5XeRZaWjeObCc64P5ri4IHTOWm
	 rnGenSQqppE3g==
Subject: Re: [PATCH net-next v3 RESEND 1/2] net: sgi: ioc3-eth: apply the DMA
 attributes only to 64-bit addresses
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org, sashiko-bot@kernel.org
Date: Sun, 20 Dec 2026 00:54:50 +0000
Message-ID: <179772809014.3147.15021851429578104509@kernel.org>
In-Reply-To: <20261218081059.25332-2-kaloz@kernel.org>
References: <20261218081059.25332-2-kaloz@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the IOC3 is given a Bridge 32-bit direct-window DMA
  address (bits 63:60 are zero), the patch drops every ordering and…
- [Medium] `ioc3_init()` sets the device-wide ERBAR register with
  `ioc3_erbar(ip->rxr_dma)`, i.e. from the address form of the RX…
- [Low] Both new early returns in `ioc3_map()` and `ioc3_erbar()` are
  dead code in the current tree.

Pre-existing issues:
- [High] This problem was not introduced by this patch, but it remains in
  the `ioc3_init()` path the patch edits.

--

net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses

This patch changes ioc3_map() so that Bridge 32-bit direct window DMA
addresses come back unchanged, with no DMA attributes OR-ed onto them. It
also replaces ERBAR_VAL with ioc3_erbar(), which writes 0 to ERBAR when
the RX ring address is a window address. The aim is to prepare for IP35,
which will hand the IOC3 window addresses.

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

[Severity: Medium]
For a window address, this early return drops every attribute the driver
relies on:

  - PCI64_ATTR_BAR on the RX buffer pointers set in ioc3_alloc_rx_bufs()
    and ioc3_rx()
  - PCI64_ATTR_PREC on the ring bases set in ioc3_start()
  - PCI64_ATTR_PREF on the TX buffer pointers set in ioc3_start_xmit()

ioc3_erbar() also returns 0 in this case. That turns off the barrier on
the final RX store, which is the w0 valid flag write.

What replaces these attributes on the window path? The commit message
says window DMA takes them only from the slot's Device(x) register. The
only in-tree writes to Device(x) set or clear SWAP_DIR:

arch/mips/pci/pci-xtalk-bridge.c:bridge_probe() {
    ...
	for (slot = 0; slot < 8; slot++) {
		bridge_set(bc, b_device[slot].reg, BRIDGE_DEV_SWAP_DIR);
    ...
}

The other one is the matching bridge_clr() in bridge_disable_swapping().
Nothing sets BRIDGE_DEV_BARRIER, BRIDGE_DEV_PREF, BRIDGE_DEV_PRECISE or
BRIDGE_DEV_COH. BRIDGE_DEV_D32_BITS in arch/mips/include/asm/pci/bridge.h
is defined but never used.

ioc3_rx() takes ERXBUF_V in w0 to mean that err, the byte count and the
payload have all landed:

	while (w0 & ERXBUF_V) {
		err = be32_to_cpu(rxb->err);		/* It's valid ...  */
		if (err & ERXBUF_GOODPKT) {
			len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
			skb_put(skb, len);

Without the barrier, can the valid flag become visible before the earlier
payload writes? If so, stale frame data would reach netif_rx().

Should the window path program Device(x), or should the driver refuse
window mode until something does?

>  	return (addr & ~PCI64_ATTR_BAR) | attr;
>  }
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

[Severity: Low]
Can the new early returns in ioc3_map() and ioc3_erbar() be reached in
the current tree? bridge_probe() sets:

	bc->baddr = (u64)bd->masterwid << 60 | PCI64_ATTR_BAR;

phys_to_dma() then returns bc->baddr + paddr. Every in-tree masterwid is
non-zero:

  - IP27: 0xa, or a Hub port in 0x8..0xf
  - IP30: IP30_WIDGET_HEART, which is 0x8

So bits 63:60 are never zero, and this patch changes nothing on current
kernels.

IP35 shows up in only a few headers under arch/mips and has no platform
code. Would this patch fit better in the series that adds IP35 support?
The window path could then be reviewed and tested with the Device(x)
setup it depends on.

>  #else

[ ... ]

> @@ -727,7 +745,7 @@ static void ioc3_init(struct net_device *dev)
>  	readl(&regs->emcr);
>  
>  	/* Misc registers  */
> -	writel(ERBAR_VAL, &regs->erbar);
> +	writel(ioc3_erbar(ip->rxr_dma), &regs->erbar);

[Severity: Medium]
The ERBAR value is picked from the form of the RX descriptor ring
address, ip->rxr_dma from dma_alloc_coherent(). But the IOC3 applies
ERBAR's upper bits to the final store into each RX buffer, not to the
ring.

Each RX buffer gets its own dma_map_single() address from
ioc3_alloc_skb(), and ioc3_map() checks each one separately:

	rxr[n_entry] = cpu_to_be64(ioc3_map(d, PCI64_ATTR_BAR));

What guarantees that the ring and every RX buffer use the same address
form? Suppose a platform hands out window addresses for some memory and
64-bit direct addresses for the rest.

With a 64-bit ring and a window buffer, ERBAR would be 0x01000000. The
valid flag store would then become a 64-bit address aimed at widget 0,
which is the misrouting this patch is meant to prevent.

With a window ring and 64-bit buffers, ERBAR would be 0, and the last
store into each buffer would carry no barrier.

[Severity: High]
This isn't a bug introduced by this patch, but it is in the ioc3_init()
path being edited here. ioc3_init() starts with:

	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/

Two callers hold ip->ioc3_lock when they call ioc3_init():

  - ioc3_timeout(), via spin_lock_irq()
  - ioc3_error(), via spin_lock(), in hardirq context from
    ioc3_interrupt()

The timer callback takes the same lock:

ioc3_timer()
  mii_check_media()
  ioc3_setup_duplex()
    spin_lock_irq(&ip->ioc3_lock);

Can this deadlock on SMP? CPU1 holds ioc3_lock and waits in
timer_delete_sync() for the running callback, while CPU0 is inside that
callback spinning on ioc3_lock.

On a single CPU, the error interrupt can arrive while ioc3_timer() is in
mii_check_media() with IRQs enabled. ioc3_interrupt()->ioc3_error()->
ioc3_init() would then wait forever for a callback that cannot resume.

The timer is also set up without TIMER_IRQSAFE:

	timer_setup(&ip->ioc3_timer, ioc3_timer, 0);

So every recovery through ioc3_error() would hit this check in
__timer_delete_sync():

	WARN_ON(in_hardirq() && !(timer->flags & TIMER_IRQSAFE));

>  	readl(&regs->etcdc);			/* Clear on read */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218081059.25332-1-kaloz%40kernel.org
