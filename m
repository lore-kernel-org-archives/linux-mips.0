Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903607;
	b=jcvUIabgLZ1dGaoz77JlHIV+OtQ15VStvX6ZJfXnuPhDMTHaUANEOc3kHCo85BKvtSc+
	 XRKmx4XKl1PTPv09SZ94AU5w9ZoPNG8dOB+qYWNN7SgUgMmNYE46j1XjSoOqzr2AAHUzF
	 hFFsLZA6H5JQpBjN6Z5TeqdL3BTw4sj/dYcLsSKxo17P/4B2zijXGPEJ5VamTGdwz4r2g
	 guGVh5lrjdFliUDKUMspZml+j+npk7TB/WN16L3Zyj4kPBYfyvL+HKD6PjGb21fUGBxRK
	 IlG4kroQtXzU4fIqWPpVaqBKoCau2UU9CbAo4zdbZmTOdrS0DKHfdP+ZdMh4fIWuOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903607;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OyMYfLZfeuT42fGQ6Cv4UbUCU37CwYCPhfIjdZxT+ss=;
	b=k60LeNsuDuHNJu6HaVnXX25AmCk9m27vuChpFHnE+3okuxxELjwuhFZlWTkgo996x+vx
	 dxWQwkk1cQ8TrTQZGNuThXF7U7TF8FNaxBO1DbrfTLBwk1rvSmf77k3QozOZqHdRR7LjM
	 +1jRob5dMYhZ/E1LUDQtQxfkuk2rwaFpsFXCO6hApUzc+XfBQz1eQPGUP0SoMBPvBxBTM
	 DVOJ+oYAO7CpZztTodVEsPXS/PDAqODtJ7J079a0IkfMXQm0VVDqcfGJNPXYLsmhu7Urk
	 DAEfTJdLd1dt1MKYmGiy6+q0VxsWNP85izFxfSdrsFdP1tYX9FVBIotwlxcSztciE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzaLA3PE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB6F606A338;
	Thu, 10 Dec 2026 11:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzaLA3PE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68CBF1F00A04;
	Thu, 10 Dec 2026 11:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903606;
	bh=OyMYfLZfeuT42fGQ6Cv4UbUCU37CwYCPhfIjdZxT+ss=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kzaLA3PEdF3VvmGk2daaiGZIpDRPBRMDnVxoQXkQop8IwIiRSRZYLo5okxAN7ccAG
	 w54ghG9Cg3vng2thFz1phy4EZJJc7KmKlB1eWppSMmtBAksVGIGk+CnMxIxfdyvCeC
	 X0NpnjV6FAx59ccG0qUu0nLPoFNKHtEeNOukm9YykGGaEOpvqZ8DS8jbYNd/r7Tg5K
	 JHIzRvCCK87nsQecDgYZzhf1XGPIS/CoZ8d0hJw0mm7vIoSz/gnqMB6BT8lq9rfP/g
	 JHPC/3kfVU4PQGS10hq+T2rACUT9lhD2giFy3nhNOoDejLV8ivD1NRvKrBwFTQIonA
	 bAxmrIUNj7nCg==
Subject: Re: [PATCH net-next v3 06/13] net: sgi: ioc3-eth: do not wait for the
 link timer in ioc3_init
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:26 +0000
Message-ID: <179690360600.3148.3058134114461204884@kernel.org>
In-Reply-To: <20261207115005.32526-7-kaloz@kernel.org>
References: <20261207115005.32526-7-kaloz@kernel.org>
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

- [Low] The patch removes timer_delete_sync(&ip->ioc3_timer) from
  ioc3_init() (drivers/net/ethernet/sgi/ioc3-eth.c, around line 726).

--

net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init

This patch removes timer_delete_sync() from ioc3_init(). ioc3_init() can
run from hardirq context, or with ioc3_lock held. The link timer now keeps
running across resets, and ioc3_stop() clears the RX/TX enable bits in
ip->emcr so the timer cannot write them back. The ioc3_mii_start() re-arm
in ioc3_timeout() is also dropped.

Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index d2cff1c912119..1373a2f0357f8 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -728,8 +728,6 @@ static void ioc3_init(struct net_device *dev)
>  	struct ioc3_private *ip = netdev_priv(dev);
>  	struct ioc3_ethregs *regs = ip->regs;
>  
> -	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
> -

[Severity: Low]

Without this timer_delete_sync(), ioc3_open() no longer makes sure the
link timer is idle before it arms it:

ioc3_open()
    ioc3_init(dev);
    ...
    ioc3_start(ip);
    ioc3_mii_start(ip);
        add_timer(&ip->ioc3_timer);

Within this series that works, because the earlier patch "net: sgi:
ioc3-eth: finish PHY setup before registering the netdev" removed the
probe-time arming. Without that patch, ioc3eth_probe() arms the timer
before register_netdev():

ioc3eth_probe() {
    ...
	ioc3_mii_start(ip);
	ioc3_ssram_disc(ip);
	eth_hw_addr_set(dev, mac_addr);
    ...
}

The callback then keeps re-arming itself. So the timer is pending at the
first ndo_open, and the timer_delete_sync() in ioc3_init() was the only
thing that cleared it.

This patch carries Fixes: cfadbd298e8b and a bare Cc: stable. What
happens if it is backported without the probe change?

The first "ip link set up" would then call add_timer() on a pending
timer. In this tree that hits WARN_ON_ONCE(timer_pending(timer)), which
is fatal with panic_on_warn. In v6.1 and older stable trees, add_timer()
has BUG_ON(timer_pending(timer)) instead.

Could the Cc: stable tag note that "net: sgi: ioc3-eth: finish PHY setup
before registering the netdev" has to be applied first?

The commit message also leaves out two things. ioc3_timeout() no longer
re-arms the timer through ioc3_mii_start(). And ioc3_open() now depends
on nothing arming the timer before open, and on the timer_delete_sync()
in ioc3_close(). Could the message say this?

>  	writel(EMCR_RST, &regs->emcr);		/* Reset		*/
>  	readl(&regs->emcr);			/* Flush WB		*/
>  	udelay(4);				/* Give it time ...	*/

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
