Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728007;
	b=A6bTtqli6gaKMip185fQ9jNHprkp/S+lFCSAacA8n3tPocvoZxSpr7yCs2xuBkwpN4Pu
	 kfy11gf7cNvmO2NGegJtBkb3xu+yy+2zdP1Xu2YA9mwQQOTBJFEBsLEr4B4lQweKNRuRd
	 PJ4NSfkkrFRJTVuPZ80j3H55ofs+noAaR8Lg3xPvGGG0yPjesm2DXW3oD1rmyKfAgJ0nk
	 UiQHUj/60Mplidw46CaqAWRYoLJwNLlhkzH3W8+7abdwvrwDkw9NTaNvAD2ZqiFtJTviU
	 UdD02yobo9tkdTZX2Y5pQFzIjpgQ+zWIZ0DXdrkJHVD6uJurNU0epvDQPy1j8zyt5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728007;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jsO6roCb9Wo17OFQPHpvvXWm3xR/Jfm6Yy415ih//6o=;
	b=4Bo5kgImrqwyDuJuBQ2zXxRnyjFM71iMAtlirCCF4q7H039N//QcU9n43pw5m4uXq9AT
	 oav+lX23tsYzUdsxd3yF1AIK87q0a05Ec0CrmEBie4A3h9IE0CZS3RPYW+Fs+n9vPv/UU
	 Jl4735CJcVGTFkbXcmDsIW0CsMbgai8SZKB1pct4XCX7+pzVjTyhImGI/sxGlnyEwmpTu
	 o3WhP9tmF9k6tnwo7qbeUSaoce+/KdIT33nbHQtTusqChJzQyaq3YPDat9PngPhrZSraj
	 7lsBKnyzd88uP1SKf+dKxFBpnbo2t0sFGR69pX50OckoWVXqDnrFkqxNGLJZHDX/KvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSWuOiuO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFC9606A338;
	Sun, 20 Dec 2026 00:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSWuOiuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CB61F000DE;
	Sun, 20 Dec 2026 00:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728007;
	bh=jsO6roCb9Wo17OFQPHpvvXWm3xR/Jfm6Yy415ih//6o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KSWuOiuO0VzlCT4eqNznBDibZgNGITFUO1IpBied1aDMuAnePDWeUXWsyfj5R1Y+S
	 z/YeBPj9raBQc30wXD6fVgXmaooTN9qI6SFUeiUuhMKjGRzb27IG1zoaSl+9V9rYBx
	 lOe8BQc4Lzzq8A1m9XJ3QdunywOXcGy8PD2kjyRyI2I8z7NDTm/+zRvUbms3osNIwh
	 8VUwxwwbQpKHmCBnPcKbVR/fIZOp0vrsJ91J6tC/d4jmIahauCQuFSjgZYbr1DVYLt
	 7mgvlnJ4TBQZvdXmn5MFejZJCXfPDmDP+nrgEVR9EANMIdYpKhf4s0sZCfuH7iTaEl
	 S5wf9iU+GieEQ==
Subject: Re: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits,
 scan for the PHY only in probe
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:26 +0000
Message-ID: <179772800656.3147.9303386722647575050@kernel.org>
In-Reply-To: <20261218180147.6721-13-kaloz@kernel.org>
References: <20261218180147.6721-13-kaloz@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes ioc3_mdio_read()
  (drivers/net/ethernet/sgi/ioc3-eth.c:271-287) return 0 when either…
- [Low] The patch has two Fixes: tags (1da177e4c3f4 and 34a568a244be), so
  AUTOSEL and the scripts that scan for Fixes: will pick it up for every…

--

net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe

This patch replaces the unbounded MICR_BUSY spin loops in
ioc3_mdio_read() and ioc3_mdio_write() with a 1 ms
readl_poll_timeout_atomic() wait. It also removes the ioc3_mii_init()
PHY rescan from ioc3_error() and ioc3_timeout(), so the driver keeps the
PHY found at probe time.

> Discovered by an AI code review agent. The busy bit and the missing PHY
> were faked by a modified kernel; with this change, the longest MDIO
> spin was under 5 ms and the PHY was kept.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 34a568a244be ("net: sgi: ioc3-eth: Remove phy workaround")

[Severity: Low]
Should this also carry a Cc: <stable+noautosel@kernel.org> # <reason>
tag?

Because of the two Fixes: tags, AUTOSEL and the scripts that scan for
Fixes: will pick this up for every stable branch. According to the
commit message, neither the stuck busy bit nor the missing PHY has been
seen on real hardware.

Other netdev fixes in this tree for problems an LLM reported, and that
were not seen in real life, use that tag. Examples are 0faedff8daaa
(netlabel), 76d544c391a2 (bnx2) and 65447c68972d (stmmac).
Documentation/process/stable-kernel-rules.rst describes it as the way to
make AUTOSEL and the Fixes:-scanning scripts skip a change.

The patch also changes behaviour. It removes the PHY rescan from
ioc3_error() and ioc3_timeout(). After 1 ms, ioc3_mdio_read() now
returns 0 and ioc3_mdio_write() skips the write.

Could the commit message say whether these changes are meant for stable?

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 568a05efaba39..f0aeeaee548c9 100644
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
Does this comment hold for every register that drivers/net/mii.c reads
through this callback?

A 0 is safe for MII_PHYSID1 and MII_BMSR. Callers cannot tell a timeout
from a real register value of 0, though. If the bus stays busy for more
than 1 ms and then recovers, a 0 from MII_ADVERTISE or MII_LPA looks like
a valid value.

ioc3_open() forces the carrier off, so every open and every link-up goes
through the carrier off->on path in ioc3_timer()->mii_check_media(),
which does:

drivers/net/mii.c:mii_check_media() {
    ...
	lpa = mii->mdio_read(mii->dev, mii->phy_id, MII_LPA);
    ...
	media = mii_nway_result(lpa & advertise);
	duplex = (media & ADVERTISE_FULL) ? 1 : 0;
    ...
}

mii_nway_result(0) returns LPA_10HALF, so mii->full_duplex is set to 0.
ioc3_timer() passes init_media == 0, so later ticks return early while
the carrier does not change:

	if ((!init_media) && (old_carrier == new_carrier))
		return 0; /* duplex did not change */

ioc3_setup_duplex() then keeps writing ETCSR_HD and clearing EMCR_DUPLEX
until the next link flap. A later patch in this series, "set ETCSR in
ioc3_start", also calls ioc3_setup_duplex() from ioc3_start(), so resets
from ioc3_error() and ioc3_timeout() apply the same stale value.

Against a full-duplex partner, wouldn't this leave the link up with
mismatched duplex, instead of "no link" as the comment says?

The ethtool path has a similar problem in
mii_ethtool_set_link_ksettings():

	advert = mii->mdio_read(dev, mii->phy_id, MII_ADVERTISE);
	tmp = advert & ~(ADVERTISE_ALL | ADVERTISE_100BASE4);

If advert is 0 because of a timeout, tmp loses the selector field
(ADVERTISE_CSMA) and the pause bits. That value is written back to the
PHY if the bus has recovered by then, and mii->advertising = tmp is
cached either way.

In the forced-mode branch, the library sets mii->full_duplex and
mii->force_media = 1 even if ioc3_mdio_write() dropped the BMCR write
here:

	if (ioc3_mdio_wait(regs))
		return;

Before this patch, the spin returned the correct value once the busy bit
cleared. A busy bit that never clears also zeroes BMSR, so that case
stays on the no-link path. The wrong values above need a busy period
longer than 1 ms that later clears.

Would it be better to make the timeout visible to callers, or to narrow
the comment to the registers where a 0 is actually safe?

>  
>  	return readl(&regs->midr_r) & MIDR_DATA_MASK;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
