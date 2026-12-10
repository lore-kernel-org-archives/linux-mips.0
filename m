Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903606;
	b=RYfbWEPs6n9aXfaoSdX7oNIC31QECavvhnfQumL71tZVWvz7XvTr8VN33zBalDvK794o
	 SuLDPCMvrslGzLAmk4uUrgTsdgyiOCHG8kMv4+JvmFIykWFq3+/+XuSV8NQEZFbKOi6Wq
	 vpPzUwOAs574+M3jeoftpR6KQtUv0oeCtYEvpeFlVrGF0GUozjegXGboAnjzxGsD0Yw/3
	 fZyI5nV2Oo3t+RHUx91Clb+SeHnZlAvF8RfWWH5G2Yv/Cf3KHT6HEpGjYSF2zGfj0JMKN
	 6O1XVqSqz+Gf8TMDeCOwoxKWmQmOiqP61P5uo27ZHl33rAuayoicGt/qQFK9lKXLvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903606;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ArVl5FErqm9vrnQ89T9t1BBpQF7PkApMO007jQ4eNT0=;
	b=LBEDuEx1Y9kXuJCDkQdtSN9ERpNlp6vAsbw/VPtx+y9Tq+nTwzac2wfywDcBiYSqPG72
	 be+L5Hbd66PjUZXiOySWAB1G+qCij+MRZ4UKt28tp/2OP6P85884hm5oJofmA7lsIVX0S
	 +6CiaWZYeUwRStg2bocgWeYKcLcDPZ1ainmk3Lpb01G1ZcVM+agcM9XbTlZO0xSXmCbSl
	 6ACXx1LRqAN5CeOQ+tEcSKXMoBOgx1Gwdtt6g0EnEctOHX1OE8MEeEcixXAgXUhVGqFte
	 hOjPZq5PeeWVfOrrROt8dbtjLOau/gx/R7CNIRFDlduWNn+2ujHmUI48Bk6Ps4VIesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sh/PzRwy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE23D606A68D;
	Thu, 10 Dec 2026 11:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh/PzRwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A3E1F0092B;
	Thu, 10 Dec 2026 11:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903605;
	bh=ArVl5FErqm9vrnQ89T9t1BBpQF7PkApMO007jQ4eNT0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sh/PzRwyNXJR8UM9N3Fkn028x10lTJlyGLklX6AChnsjnf34tmqNzznCTJPs6IFa3
	 lHZIa7yBlf/JI3XWNf60JBeAFVEK+z+8ffbNaBBLjp5JdrHYftwHfTlOnc/Aja0Cln
	 CS+Yz8BCVpFlueZ6GHq2xYgoa04QaovWgEonKUEplAg8LX9XO2rUL4ZDWAJ637eogL
	 DV/fw6LqCDH81jtmw2x1zQ3e2yaKDxJvk/GSx/4YectEN/Aorp2evE7H0IAwDxNtC4
	 woOhaofZ0/luSX6KNL5P4JZt3XKNjvQt+/+ox0pqEyhxa7YNbObdneyzTqUTIwuIAd
	 TJ0SOfHUDok3A==
Subject: Re: [PATCH net-next v3 05/13] net: sgi: ioc3-eth: finish PHY setup
 before registering the netdev
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:24 +0000
Message-ID: <179690360487.3148.4389460540817623610@kernel.org>
In-Reply-To: <20261207115005.32526-6-kaloz@kernel.org>
References: <20261207115005.32526-6-kaloz@kernel.org>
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

- [Low] In ioc3eth_probe() (drivers/net/ethernet/sgi/ioc3-eth.c), the
  patch adds a local `ssram` declared as `u32` (line 851) and prints it…

--

net: sgi: ioc3-eth: finish PHY setup before registering the netdev

The patch stops ioc3eth_probe() from arming the link timer. The timer is
now armed only in ioc3_open(), and the carrier stays off until the
timer's first run sets up the link. The mii_check_media() and
ioc3_setup_duplex() calls after register_netdev() are removed, along with
the timer_delete_sync() calls in the probe error path and in
ioc3eth_remove().

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 71d9cf7f7a40e..d2cff1c912119 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -848,7 +848,7 @@ static const struct net_device_ops ioc3_netdev_ops = {
>  
>  static int ioc3eth_probe(struct platform_device *pdev)
>  {
> -	u32 sw_physid1, sw_physid2, vendor, model, rev;
> +	u32 sw_physid1, sw_physid2, vendor, model, rev, ssram;
>  	struct ioc3_private *ip;
>  	struct net_device *dev;
>  	struct resource *regs;

[ ... ]

> @@ -946,26 +945,25 @@ static int ioc3eth_probe(struct platform_device *pdev)
>  
>  	sw_physid1 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID1);
>  	sw_physid2 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID2);
> +	ssram = ip->emcr & EMCR_BUFSIZ ? 128 : 64;
> +
> +	/* Off until the link timer's first run sets up the duplex */
> +	netif_carrier_off(dev);
>  
>  	err = register_netdev(dev);
>  	if (err)
>  		goto out_stop;
>  
> -	mii_check_media(&ip->mii, 1, 1);
> -	ioc3_setup_duplex(ip);
> -
>  	vendor = (sw_physid1 << 12) | (sw_physid2 >> 4);
>  	model  = (sw_physid2 >> 4) & 0x3f;
>  	rev    = sw_physid2 & 0xf;
>  	netdev_info(dev, "Using PHY %d, vendor 0x%x, model %d, rev %d.\n",
>  		    ip->mii.phy_id, vendor, model, rev);
> -	netdev_info(dev, "IOC3 SSRAM has %d kbyte.\n",
> -		    ip->emcr & EMCR_BUFSIZ ? 128 : 64);
> +	netdev_info(dev, "IOC3 SSRAM has %d kbyte.\n", ssram);

[Severity: Low]
This isn't a bug, but the new ssram local in ioc3eth_probe() is declared
as u32 and is printed here with a signed %d.

Before this patch the argument was the int expression
ip->emcr & EMCR_BUFSIZ ? 128 : 64, so %d matched its type.

ssram can only be 64 or 128, so the output is unchanged. Would it be
cleaner to declare ssram as int, or to keep it unsigned and print it
with %u?

>  
>  	return 0;
>  
>  out_stop:
> -	timer_delete_sync(&ip->ioc3_timer);
>  	if (ip->rxr)
>  		dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr,
>  				  ip->rxr_dma);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
