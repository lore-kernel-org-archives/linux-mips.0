Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903609;
	b=3UxBNE2KAuDEhHSawFKRGv3mhoXeRu/WnesL4ttG2PRIIzRtHz99BFjY8MjiMxryYD4N
	 X7qQA9rIXiJcADApqP4RHD2pPCrRmSCYbrM67fAKNGXKy58H98qWTfA+DJExsCISotJIP
	 8p8FdLOJtDvNDP/LlG6ccNrfNiX88tALXOUfJY942YeeKFmlgFmunW9Py++rCBcqUv+jC
	 a8lSBdHACvWDs7nk65egEUbdx/5uxBro3hSbq0GRaCBuGuVh9V18PGoBLreDf0r58oGj5
	 d4v1PwlYJcNaMEa3iuubPqqSgZThaDIdRHFTq9kPOm98Pt4SySq02YJwX7IyOfc5b+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903609;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yju74lvgCskDTAZUTOnziA33mjcjyLQTJMWeaO2qU68=;
	b=S0XTrE+dE8pW7X1mUmNsS0ZCpGca8Hg6cIip8AQEk20oei4fBadjjJ2S2i2di3N469vg
	 /7Cdzki383u7190avKtdPYqnMhmwZ6tsoFic3hHpKPL1iYajP6RykQDIRgRjARrMRlSO0
	 m39GJyaqUsM7c3Lhyku8bbrpmYjnJdy2nuEGcVt7JZxFDhEFxAZ7yl16nwDLQSpefzRPv
	 eGRmO0UvO7oA3Obf+vC0AKn3AdjSJU80PyXq9jx+fmepe9kdX5+jmcidZUK6Bxh3VkcGK
	 we+vCnK9ub7jw+tWuGEZnaEc5AKqgzrztMnFA4QxpzBJ8mkCaJbx0S7V6O1yDquNC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtkNfVvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F87606A330;
	Thu, 10 Dec 2026 11:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtkNfVvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9596E1F00A18;
	Thu, 10 Dec 2026 11:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903609;
	bh=yju74lvgCskDTAZUTOnziA33mjcjyLQTJMWeaO2qU68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BtkNfVvW42ftjnphYz2/hze+9bVPfIxY/uikeTx6YKKl83C6Ckia37eaSoLHFaJKz
	 jpxh5huiiPw1xWsPorkfZcksfkdLOfFwlHdjdaC3SxMwxRP9JhY2+RbTy2VleeBrfX
	 QYZ3yQZDwD3W5TjWPQXl+WC4BMsmP1nvdIItG3CdwjTVNSA+9ATf0yJQBG56HFrFK/
	 qrZXNvI6AE4fMFtCJwlZhsB3ujVZ3WnICU5M8yVCebqbvf4VjctIbBmSR0R1YG+qXK
	 b4wDXei32L6u84S+Qd1xOYZ1pXwmSL9DpHu71AOUmCEH0qXmno73E36XXSTSp8QNlS
	 cXn7pmq74/PCA==
Subject: Re: [PATCH net-next v3 08/13] net: sgi: ioc3-eth: allocate the RX
 refill before consuming the skb
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:28 +0000
Message-ID: <179690360813.3148.4359598312892568237@kernel.org>
In-Reply-To: <20261207115005.32526-9-kaloz@kernel.org>
References: <20261207115005.32526-9-kaloz@kernel.org>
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

- [Low] The patch adds a new drop path to ioc3_rx() in
  drivers/net/ethernet/sgi/ioc3-eth.c.

--

net: sgi: ioc3-eth: allocate the RX refill before consuming the skb

This patch changes ioc3_rx() so the replacement RX skb is allocated
before skb_put() and eth_type_trans() run on the received skb. If the
allocation fails, the skb is recycled unmodified. It also checks the
hardware byte count before calling skb_put().

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 35917de1a4d44..b6708c2196772 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -382,11 +382,9 @@ static inline void ioc3_rx(struct net_device *dev)
>  
>  	while (w0 & ERXBUF_V) {
>  		err = be32_to_cpu(rxb->err);		/* It's valid ...  */
> -		if (err & ERXBUF_GOODPKT) {
> -			len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
> -			skb_put(skb, len);
> -			skb->protocol = eth_type_trans(skb, dev);
> -
> +		len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
> +		if ((err & ERXBUF_GOODPKT) && len >= ETH_HLEN &&
> +		    len <= RX_BUF_SIZE - RX_OFFSET - 4) {

[Severity: Low]
Should these length-based drops also increment rx_length_errors?

A frame with ERXBUF_GOODPKT set but len < ETH_HLEN or
len > RX_BUF_SIZE - RX_OFFSET - 4 now goes to the existing else branch
in ioc3_rx(). That branch only counts rx_errors:

	} else {
		...
		new_skb = skb;
		d = rxr[rx_entry];
		dev->stats.rx_errors++;
	}
	if (err & ERXBUF_CRCERR)	/* Statistics */
		dev->stats.rx_crc_errors++;
	if (err & ERXBUF_FRAMERR)
		dev->stats.rx_frame_errors++;

The CRCERR and FRAMERR checks that follow won't catch a frame rejected
only for its length. So rx_length_errors stays at zero for these drops.

The struct rtnl_link_stats64 kernel-doc in include/uapi/linux/if_link.h
defines rx_length_errors as the "Number of packets dropped due to
invalid length". It also says rx_errors must include it.

Before this patch, GOODPKT frames were always delivered, so this drop
path is new. Could the GOODPKT-with-bad-length case be split out so it
increments dev->stats.rx_length_errors along with rx_errors?

>  			if (ioc3_alloc_skb(ip, &new_skb, &rxb, &d)) {
>  				/* Ouch, drop packet and just recycle packet
>  				 * to keep the ring filled.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
