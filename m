Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903612;
	b=dAWNyPwXam9HNXLVfkTmCZ+1r5YPCyJ4W1q8Lrny4G4gEw8wna4NIJBIZM4lJGZDEK6U
	 nlG3eraycCo2vkY1nSk5AgVqXAhjYWt/PQCGFQSAnzKOS2waLBxAZFx62zdyBG3Xg1zcf
	 tUqHHyWrWrEHQR/+FSXX/XL5Z68a+Xyhwt0wNnm7A5uiKxPmW//z2LRHTgaG1oH3vqeak
	 c8O1zye85ynH237yORBqiL2C/GzFg7DNUAYndx5YsomS61X3Up6SldMDsk6iqawR6GoQ2
	 JtmEUquT6DC4Ay+KRj6uEpV/d3O2rGyBRYK7VU8b8kzpimHVx62VBd2EbfIHJO2kDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903612;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8qcLGrcHHefJc+7EUL/mVX36BduXwPy0KdikxiQTGc0=;
	b=fhNkXNFVovxu4ZBqkrztXSsoMTc2BKSOKtq+lpmmoQawkd5HBC5kg0UP19AFLypnm6Ug
	 qvxiaK5fBxI8mo6XlOTAiSKLdYtBVGtK2yv7MXufQJ2Nsu1me401iTD99CBnUAc1vxwnD
	 4Uko0NXiMBJ09aGd52f1tgXlkpPwbdRdWnAaTqVrPgNJibRuRNCJQ0bnTEY4Tfo/BYuxQ
	 S2aSt2X2T90AjehfXnD9/mmlwFgO+LcbVXpk6ZAaOus9doWGYlUg+v+Xf9BHPRxVegl2V
	 3JJjw6KNP3eTRTtqw9pAd7M1SOlGWOXRGP+N9MHT+UOEOQBYwU/E1VIf3Jst+cVH31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwqeSqgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD18606A6B2;
	Thu, 10 Dec 2026 11:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwqeSqgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E403B1F00A10;
	Thu, 10 Dec 2026 11:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903612;
	bh=8qcLGrcHHefJc+7EUL/mVX36BduXwPy0KdikxiQTGc0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CwqeSqgHFYsH6vTJ8pTGLcC3Oz0ZWl4TqFesIm6LZUU/uorjfctqU5vG5uUX6aOfm
	 T7AOFa31iQd5QrReUgVpSnh6DQAvXlVfZDHzHZJRXTjALf1oPhbaAxnBP5h30tphUV
	 6QKLirmbczvOnuNX2WqCsXE4Az2CxOP65o7S6yriGvzau2DD/HZjZwk5tyN8T/tUXf
	 Qb8ARcTO9fBjk8wqLaPERDl6M79y1RBNuyBEOS6y9NeLvvRClGDnTeaSJQypHMkBSG
	 N8z0NYskLpyQIGQ4KllIKBWaFynty1E3rSTyXi7En27JMuGz8wwdNe8cZsHVThe2MV
	 qsI7fYPbCb21Q==
Subject: Re: [PATCH net-next v3 12/13] net: sgi: ioc3-eth: bound MDIO waits,
 scan for the PHY only in probe
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:31 +0000
Message-ID: <179690361146.3148.4136238616844925363@kernel.org>
In-Reply-To: <20261207115005.32526-13-kaloz@kernel.org>
References: <20261207115005.32526-13-kaloz@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When ioc3_mdio_wait() times out (MICR_BUSY still set after 1
  ms), ioc3_mdio_read() in drivers/net/ethernet/sgi/ioc3-eth.c returns a…
- [Medium] If the first MICR_BUSY wait in ioc3_mdio_write()
  (drivers/net/ethernet/sgi/ioc3-eth.c) times out, the function returns…

--

net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe

This commit replaces the unbounded MICR_BUSY spin loops in
ioc3_mdio_read() and ioc3_mdio_write() with a 1 ms
readl_poll_timeout_atomic() wait. It also removes the ioc3_mii_init() PHY
rescan from ioc3_error() and ioc3_timeout(), so the PHY found at probe
time is kept.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 5be0d0b04c6bb..d1774399b62ff 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c

[ ... ]

> @@ -256,6 +257,14 @@ static int ioc3_set_mac_address(struct net_device *dev, void *addr)
>  	return 0;
>  }
>  
> +static int ioc3_mdio_wait(struct ioc3_ethregs *regs)
> +{
> +	u32 micr;
> +
> +	return readl_poll_timeout_atomic(&regs->micr, micr,
> +					 !(micr & MICR_BUSY), 1, 1000);
> +}
> +
>  /* Caller must hold the ioc3_lock ever for MII readers.  This is also
>   * used to protect the transmitter side but it's low contention.
>   */
> @@ -264,12 +273,15 @@ static int ioc3_mdio_read(struct net_device *dev, int phy, int reg)
>  	struct ioc3_private *ip = netdev_priv(dev);
>  	struct ioc3_ethregs *regs = ip->regs;
>  
> -	while (readl(&regs->micr) & MICR_BUSY)
> -		;
> +	/* The mii library takes any value as register content.  0 reads as
> +	 * no PHY and no link, and adds no BMCR bit to a read-modify-write.
> +	 */
> +	if (ioc3_mdio_wait(regs))
> +		return 0;
>  	writel((phy << MICR_PHYADDR_SHIFT) | reg | MICR_READTRIG,
>  	       &regs->micr);
> -	while (readl(&regs->micr) & MICR_BUSY)
> -		;
> +	if (ioc3_mdio_wait(regs))
> +		return 0;

[Severity: Medium]
On a timeout, ioc3_mdio_read() returns 0 and logs nothing. The mii
library can't tell that 0 apart from real register content.

The comment says this is harmless. That holds for BMSR and PHYSID1, but
does it also hold for MII_LPA, MII_BMCR and MII_ADVERTISE?

In the link timer, when the carrier goes from off to on:

ioc3_timer()
  mii_check_media(&ip->mii, 1, 0)
    lpa = mdio_read(MII_LPA)          /* 0 on timeout */
    media = mii_nway_result(lpa & advertise);   /* LPA_10HALF */
    mii->full_duplex = 0;
  ioc3_setup_duplex(ip)
    writel(ETCSR_HD, &regs->etcsr);
    ip->emcr &= ~EMCR_DUPLEX;

Later ticks see old_carrier == new_carrier and return early, so MII_LPA
is not read again. Can the MAC then stay at half duplex while the PHY is
at full duplex until the link drops?

The ethtool get path looks similar. mii_ethtool_get_link_ksettings(),
reached through ioc3_get_link_ksettings(), always ends with:

    mii->full_duplex = cmd->base.duplex;

A 0 BMCR takes the autoneg-off branch and gives DUPLEX_HALF. A good BMCR
followed by a 0 BMSR gives lp_advertising = 0, which resolves to 10 Mbps
half duplex. Can a plain read-only "ethtool ethX" during a short MDIO
stall push half duplex into the MAC on the next ioc3_timer() tick?

There is also the ADVERTISE read-modify-write in
mii_ethtool_set_link_ksettings():

    advert = mii->mdio_read(dev, mii->phy_id, MII_ADVERTISE);
    tmp = advert & ~(ADVERTISE_ALL | ADVERTISE_100BASE4);
    ...
    tmp |= ethtool_adv_to_mii_adv_t(advertising);
    ...
    if (advert != tmp) {
        mii->mdio_write(dev, mii->phy_id, MII_ADVERTISE, tmp);

If that read returns the fake 0, ADVERTISE_CSMA (the selector field) is
dropped, and ethtool_adv_to_mii_adv_t() never sets it again. The write
reaches the PHY if busy clears before the write's own wait expires.

Wouldn't this write an advertisement word with no selector to the PHY?

The old code spun until busy cleared, so it never returned a made-up
value. As far as I can tell, the later patch in this series ("net: sgi:
ioc3-eth: set ETCSR in ioc3_start") only touches ioc3_setup_duplex() and
the ioc3_timer() locking, so the mdio helpers still behave this way at
the end of the series.

>  
>  	return readl(&regs->midr_r) & MIDR_DATA_MASK;
>  }
> @@ -279,16 +291,13 @@ static void ioc3_mdio_write(struct net_device *dev, int phy, int reg, int data)
>  	struct ioc3_private *ip = netdev_priv(dev);
>  	struct ioc3_ethregs *regs = ip->regs;
>  
> -	while (readl(&regs->micr) & MICR_BUSY)
> -		;
> +	if (ioc3_mdio_wait(regs))
> +		return;
>  	writel(data, &regs->midr_w);
>  	writel((phy << MICR_PHYADDR_SHIFT) | reg, &regs->micr);

[Severity: Medium]
If the first wait times out, ioc3_mdio_write() returns without writing
MIDR_W or MICR. It logs nothing, and the void return gives callers no
way to know the write was dropped.

Callers update their software state as if the write succeeded. In the
forced-media branch of mii_ethtool_set_link_ksettings():

    if (cmd->base.duplex == DUPLEX_FULL) {
        tmp |= BMCR_FULLDPLX;
        mii->full_duplex = 1;
    } else {
        mii->full_duplex = 0;
    }
    if (bmcr != tmp)
        mii->mdio_write(dev, mii->phy_id, MII_BMCR, tmp);

    mii->force_media = 1;

In the autoneg branch, mii->advertising is cached and the BMCR
ANRESTART write can also be dropped, so autonegotiation never restarts.
ioc3_set_link_ksettings() still returns 0 in both cases.

generic_mii_ioctl() does the same for SIOCSMIIREG. It updates
full_duplex, force_media or advertising from the value it intends to
write, then calls mdio_write and returns 0.

On the next tick, mii_check_media() in ioc3_timer() returns early
because force_media is set, and ioc3_setup_duplex() programs ETCSR and
EMCR_DUPLEX from the software duplex. The PHY keeps its old mode.

Can this leave the MAC and PHY with different duplex settings, with
nothing to correct it later? The old unbounded spin could not drop a
write.

>  	ioc3_mdio_wait(regs);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
