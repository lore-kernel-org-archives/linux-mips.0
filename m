Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741547;
	b=puVXZOUktdqpf6APYDZJUw3HqBhDJltylYp3mBb2t/8X2oidmtcpDwfgStfhKipZewza
	 XnHCi8/uqyfhl7wk8YLbeLCGsEz1XzUkPGGf3puQSi5+0M8dNG3PyJFXzZhwJKNls+kEq
	 wFzt4Iw7xQe+ylTGGWb68ubFLMO2oCuXHPuiI+Vw0YdsSqaHPvzoUpTwEoF5j/P8ZPUM5
	 HoKbW1mBon0Yrll/pKKtQJl5A/zPwSQDHmcdIF8kbn3tj1i+DBjZPp9vl/SrxIzpB9qCb
	 nXVxWxfs+/3+rOTdgN2xOPh6OaThiDLpLB5LpvVPQKHyoiNT1G4z6bhPGZlG9uahygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ajSYHgjqgCzAnULJ8yhLku0CkonZhZFlKeJgM07KJBA=;
	b=CI7wsxOrl/xj+4mKSMiDPDh/9EOdm80/vdSs/Yk564+Pm19PI+1SzhelSuobOJwZd4Pc
	 L5uh7PfI3e+hhdrgRdEgGxtdTkVAQG/3LYQ193jtcsSgjwS0eUtJaoSlSFYd3GNYx50M+
	 SPBxecNqu2klJ1NhINvkDnegOAl0JFoa8JtAcq95ChzZE9Y2VX2fT4F8NPAshZoBdpVRK
	 ek4wJEPv2X1MypDGkAywkJDo8rY8GnYVTCLNuBRIHbYvu1FgPUAmc19yCk41jwasD4/pT
	 IuBq1nKUZncwatjgxw5OCuZzew7Hy4Nq5yCZ2qSd/Xb9NTAp0aKyk6zuedWjmncBkXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efBcrWue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21695606A335;
	Tue,  8 Dec 2026 14:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efBcrWue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBC591F00936;
	Tue,  8 Dec 2026 14:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741546;
	bh=ajSYHgjqgCzAnULJ8yhLku0CkonZhZFlKeJgM07KJBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=efBcrWuekQKpyT3+Ajg3wT4pWqoSMfDbrXur8eG6MyMKphRnXrZUF7mi/vHTD6Oag
	 P9Lin11nz6PVaBQoUIgsPOVzSDDh+tnOwSwa+VW5BdEdTXS0nAQ9vWyXVoYAKqkzoQ
	 blRG7DbmgqJEfcl2Ug9QOWeNSp6Z+Xo6s8X3SnmGcEFOcc/tSzC6IrKCkL1PWA8Gns
	 klPot/vRCimHzeu6hazyaMV5OhZzg6FfCXDBpo4Hh/3UpvtfDPQG2VBl04P15F6sg/
	 iIahd6BhZDbT7Q0dq2Kjq+Pegg1QGhCDJJWqpn4VrMaDRrTpIKErO09+BGBQyQHQqH
	 j658etcB7pfmw==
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
Subject: Re: [PATCH net-next v3 2/2] net: sgi: ioc3-eth: take the MAC address from a device property
Date: Tue,  8 Dec 2026 14:52:20 +0000
Message-ID: <20261208145220.540179-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128155146.2836-3-kaloz@kernel.org>
References: <20261128155146.2836-3-kaloz@kernel.org>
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
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128155146.2836-3-kaloz@kernel.org?part=2
---
net: sgi: ioc3-eth: take the MAC address from a device property

This commit makes ioc3eth_probe() try device_get_mac_address() first and
fall back to the 1-wire MAC PROM. The goal is to stop the probe from
deferring forever on boards like the SGI Fuel, which have no MAC PROM.

Closes: https://lore.kernel.org/all/179508377126.3136.8138823841306639675@kernel.org/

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

[Severity: Medium]

Does anything in the tree supply this property?

ioc3_eth_setup() in drivers/mfd/ioc3.c is the only code that creates the
ioc3-eth platform device. It passes the static ioc3_eth_cells[] array to
mfd_add_devices(), and the "ioc3-eth" cell has no swnode, property
entries or of_compatible:

drivers/mfd/ioc3.c:
static struct mfd_cell ioc3_eth_cells[] = {
	{
		.name = "ioc3-eth",
		.resources = ioc3_eth_resources,
		.num_resources = ARRAY_SIZE(ioc3_eth_resources),
	},
    ...

The child device therefore has no fwnode, so fwnode_get_mac_address()
fails. No "mac-address" nvmem cell is registered, so
nvmem_get_mac_address() fails too. On a board without a 1-wire PROM, the
code still falls through to ioc3eth_get_mac_addr() and returns
-EPROBE_DEFER.

The tree also has no SGI_IP35, Fuel or Origin 300 platform code.
arch/mips/Kconfig only defines SGI_IP27 and SGI_IP30, and nothing reads
the MAC address from the L1 controller into a property.

The commit message says:

    The system-board IOC3 of the SGI Fuel has no MAC PROM on its 1-wire
    bus, so an ioc3-eth probe there would defer forever.

and the patch carries a Closes: tag. This patch only adds the consumer
side. Should the message say that it is preparatory, and name the change
that will provide the property?

Also, ioc3_eth_cells[] is one static array shared by every IOC3 instance.
A per-board MAC address can't simply be attached to it. How would the
producer work on multi-node systems?

[Severity: Low]

ioc3eth_probe() declares the buffer as:

	u8 mac_addr[6];

with no __aligned(2). Should it be annotated, now that the buffer is
passed to device_get_mac_address()?

When the property is present, fwnode_get_mac_addr() runs
is_valid_ether_addr() directly on the caller's buffer. Likewise,
nvmem_get_mac_address() calls ether_addr_copy(addrbuf, mac) with this
buffer as the destination. include/linux/etherdevice.h documents that
both helpers need the address to be aligned to u16.

MIPS does not select HAVE_EFFICIENT_UNALIGNED_ACCESS, so
is_zero_ether_addr() does u16 loads:

	return (*(const u16 *)(addr + 0) |
		*(const u16 *)(addr + 2) |
		*(const u16 *)(addr + 4)) == 0;

Before this patch, the buffer only went to ioc3eth_get_mac_addr() and
eth_hw_addr_set(). Neither has that alignment requirement.

>  
>  	dev = alloc_etherdev(sizeof(struct ioc3_private));

[Severity: High]

This isn't a bug introduced by this patch, but can ioc3_interrupt() run
on a freed net_device after a probe failure or in ioc3eth_remove()?

ioc3eth_probe() requests a shared IRQ through devres, with the netdev as
dev_id:

	if (devm_request_irq(&pdev->dev, dev->irq, ioc3_interrupt,
			     IRQF_SHARED, "ioc3-eth", dev)) {

The out_stop/out_free error paths and ioc3eth_remove() both free the
netdev explicitly, and remove also frees the DMA rings:

ioc3eth_remove()
    unregister_netdev(dev);
    ...
    dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr, ip->rxr_dma);
    dma_free_coherent(ip->dma_dev, TX_RING_SIZE + SZ_16K - 1, ip->tx_ring, ip->txr_dma);
    free_netdev(dev);

The IRQ is only released later, in devres_release_all(). With
CONFIG_DEBUG_SHIRQ, __free_irq() calls the handler once more for
IRQF_SHARED actions:

	if (action->flags & IRQF_SHARED) {
		local_irq_save(flags);
		action->handler(irq, dev_id);
		local_irq_restore(flags);
	}

so ioc3_interrupt() then dereferences the freed netdev:

	struct ioc3_private *ip = netdev_priv(dev_id);
	struct ioc3_ethregs *regs = ip->regs;

Without DEBUG_SHIRQ, an interrupt from another device on the same line
can land in this window. ioc3_rx() or ioc3_tx() may then touch rings
that have already been freed.

Probe failures after the IRQ request take the same path. Examples are
"Didn't find a PHY", a failed ring allocation and a failed
register_netdev().

Could this use request_irq()/free_irq() and call free_irq() before
free_netdev() on both paths? Another option is devm_alloc_etherdev(), so
that devres releases the netdev after the IRQ.

The problem appears to date back to commit 0ce5ebd24d25 ("mfd: ioc3: Add
driver for SGI IOC3 chip").
