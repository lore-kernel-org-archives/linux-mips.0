Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728092;
	b=DI1VynhvBdDq2ZRegP83uEWi/TvtpP58KAdNZaUKd+GCY0U7bxIsLbaLcGS7v2gLYmgu
	 61wAGH2CG5QntDZcVUOptz3d/++9OF67Sey+llKbwMdX0VE4+lO2ZdfTkMxsheYDqCQXe
	 ocNjy79ZfIq6KCObcT9bN00Kw1Wf2zf7TamiUuOBWN4upwu///WMdMFxgWdXw9oEDp9yM
	 1WhfAVDTao/2j20CGO5Bp6rgcUj/ILP4XiQby5XJH5cjIXsuu4rMJT/jbynczCe8hSPPZ
	 TQprZbze8PwEKi7NlqG22Vjm4pRPvHG5HeUboFPHXiTnFpVPjO0jrR1UKf0nf4Us+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728092;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yQanWuDIIFGWTsQgi9dlgrw+Ne4ZQflEWZcOC+Jw14k=;
	b=YgtermqMdSs2edJQcDrbi7ISlI5rl9B93SM6rPe3NMkiNmB8FAOlQ8fRPsvlCYKrPHrW
	 x2PlhRAU4sIiaXLmfF75Mp4R//Je+djbLzBBvywrGTQZscJ/7Fgj97nBwIpw3+FiPx1z/
	 B06cPmqr7uDFM4Dp78Y3R//BJeFDr3aZA/006FnsoU1kONq3mymCbQKtLrRk8yP0NM4Ot
	 yo1Q21OPrNCdn3cxdrX9lXYzrjllLs6d3XdFEC/TXlAKyyvMECVFUC0Iq+xBQfBLgV+8K
	 aHLe48U2N7E42cRBIL72Z2QsuflXAmpgLZ61m5gsE4Ze65mtqO+1QOdFAidh9B8nuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2ehgzn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4B6606A6AF;
	Sun, 20 Dec 2026 00:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2ehgzn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E181F000E4;
	Sun, 20 Dec 2026 00:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728092;
	bh=yQanWuDIIFGWTsQgi9dlgrw+Ne4ZQflEWZcOC+Jw14k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a2ehgzn7dmEXSc8kM2F5xOpQgRIOAGeOXYeigIRNtWH+BKG4hT+ABS3xAT0FmueUg
	 EN9LP2Oi11/uZcgbBK7PvJzYpYUB9zD8+QjkycEXCxrznLLKljEMHL81NcH5Va+HaV
	 OJJ/dtuOuwR3Pho1+wH90dp4QdSC+ZPJyYWKUkfguBUgvqLpumZ6zjlWocVeiLy7WU
	 NQqd6Psnz2VAIOxCiQzo0djqmp4LW5FgOuKSJ++YBRidoiMLScE0ilr1MN+D9nyxL6
	 c9vpPG5SWOWAjDlyhTz2jenLGqx/zJrr/0OK7sNMb+FjktpScRY/enQvih3MjgMDNv
	 fMV/q5zrJYUlw==
Subject: Re: [PATCH net-next v3 RESEND 2/2] net: sgi: ioc3-eth: take the MAC
 address from a device property
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org, sashiko-bot@kernel.org
Date: Sun, 20 Dec 2026 00:54:51 +0000
Message-ID: <179772809128.3147.722362869144739469@kernel.org>
In-Reply-To: <20261218081059.25332-3-kaloz@kernel.org>
References: <20261218081059.25332-3-kaloz@kernel.org>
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

- [Low] The commit message carries 'Reported-by: Sashiko <sashiko-
  bot@kernel.org>' and a 'Closes:' link.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free.

--

net: sgi: ioc3-eth: take the MAC address from a device property

This patch makes ioc3eth_probe() try device_get_mac_address() first. It
falls back to the 1-wire PROM via ioc3eth_get_mac_addr() only when no
property is present. The motivation is the SGI Fuel system-board IOC3,
which has no MAC PROM and gets its address from the L1 controller.

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/179508377126.3136.8138823841306639675@kernel.org/

[Severity: Low]
Are these trailers a good fit for this change?

Reported-by and Closes: present the commit as a fix for a reported bug.
The failure the message describes, an ioc3-eth probe on the Fuel deferring
forever, doesn't seem to be reachable in-tree today:

arch/mips/Kconfig defines only SGI_IP27, SGI_IP30 and SGI_IP32. There is no
SGI_IP35 symbol, only stale CONFIG_SGI_IP35 branches in asm/sn/addrs.h,
agent.h and klconfig.h.

drivers/mfd/ioc3.c registers the ioc3-eth cell with resources only. Nothing
in-tree supplies a MAC property, so device_get_mac_address() always fails
and the code falls back to ioc3eth_get_mac_addr() as before.

Documentation/process/submitting-patches.rst says Reported-by "is intended
for bugs; please do not use it to credit feature requests". It also says
Closes: is for "In case your patch fixes a bug".

Other LLM-originated changes either use a plain Link: to the Sashiko review
and say they are not fixes, or add a
"Cc: stable+noautosel@kernel.org # LLM report ..." tag.

Would one of those work better here? That would keep stable autoselection
and backporters from treating a preparatory IP35 change as a stable fix.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 8ea6a54d6da3b..a3e6f511d43df 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -857,8 +857,9 @@ static int ioc3eth_probe(struct platform_device *pdev)
>  		dev_err(&pdev->dev, "Invalid resource\n");
>  		return -EINVAL;
>  	}
> -	/* get mac addr from one wire prom */
> -	if (ioc3eth_get_mac_addr(regs, mac_addr))
> +	/* get mac addr from a device property, or from one wire prom */
> +	if (device_get_mac_address(&pdev->dev, mac_addr) &&
> +	    ioc3eth_get_mac_addr(regs, mac_addr))
>  		return -EPROBE_DEFER; /* not available yet */
>  
>  	dev = alloc_etherdev(sizeof(struct ioc3_private));

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Can
ioc3_interrupt() run on a freed net_device after ioc3eth_probe() fails or
after ioc3eth_remove()?

The IRQ is requested through devres, with the net_device as dev_id:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3eth_probe() {
    ...
	if (devm_request_irq(&pdev->dev, dev->irq, ioc3_interrupt,
			     IRQF_SHARED, "ioc3-eth", dev)) {
    ...
out_free:
	free_netdev(dev);
	return err;
}

Probe can fail after this point: no PHY is found, a DMA ring allocation
fails, or register_netdev() fails. In that case free_netdev() frees dev
right away, because it was never registered. The shared IRQ stays
installed until devres runs after probe returns.

ioc3eth_remove() frees things in the same order:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3eth_remove() {
	...
	unregister_netdev(dev);
	timer_delete_sync(&ip->ioc3_timer);

	dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr, ip->rxr_dma);
	dma_free_coherent(ip->dma_dev, TX_RING_SIZE + SZ_16K - 1, ip->tx_ring, ip->txr_dma);

	free_netdev(dev);
}

When devres later calls free_irq(), __free_irq() calls IRQF_SHARED handlers
one extra time under CONFIG_DEBUG_SHIRQ. Without that option, another
device on the shared IOC3 PCI interrupt line can still raise an interrupt
in that window. Either way, ioc3_interrupt() then does:

	struct ioc3_private *ip = netdev_priv(dev_id);
	struct ioc3_ethregs *regs = ip->regs;
	...
	eisr = readl(&regs->eisr);
	writel(eisr, &regs->eisr);

This reads ip->regs from freed memory and does MMIO through that pointer.
If EISR bits are latched, it then calls ioc3_rx(), ioc3_tx() or
ioc3_error() on rings and skb arrays that are already freed.

Would it help to switch to request_irq()? Calling free_irq() explicitly
before free_netdev() and the dma_free_coherent() calls, in both the probe
error paths and ioc3eth_remove(), should close this window.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218081059.25332-1-kaloz%40kernel.org
