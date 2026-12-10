Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903610;
	b=2NLB9xtaLAD/Dxpbely3QvHHT/J1DtWIJcqVCcxJsNQnyGMp8tT2cJHIh29F2wDw5h1M
	 WgjPbTDmRt4eNlaWSeYGbk0j1V/AYTYWBVXayhzxskyHr+5HXF4QunMjsuiRZJqFWmKEJ
	 LXvaMEbj7Y+LL0Abt5K7gJRvOE9f+hm3MZG6AEoMmxjv0pNy19YFrsEzIgEm2ZPdTYPkf
	 mFpDE4VzhM6kv30V/BXf4uX1BetJv1Vm/FfogydX2PMxwh9t6oJlb8gd+G/E1H7eX9H2X
	 bP8UntWuB0XBsPohdygWc2HEbxb61L/ehmL9CCj5nWjFZ5kQX96Mh4WQW+6uLMhmSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903610;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6fX2PNEm29v4uH2oLhNisiFj3QG80NvZ+tQBVOMRYE8=;
	b=N/HfoQ11X5d5cUuTwxOWquyXhuLtqAwr9ifujWtz3U3CrdW2KdRvUipVLFZyR1rewowR
	 sXyP1wuYocshMaacQR11tknK0eBrmK0HKHMgIqu2mATcWzHQAtN5/iRuSyfOof8jWtKaM
	 6mBy2uyfDoQYXdqNVl1zCtCJ/eHllL2RlMYuRfaORPIJPHE55Aqv8BA09QDGT1Ij9zQ0C
	 OR4bmE33bIelwlwknpYtdoTvvakrdcOOodG/Mnx2Kjf1lSq0tt9Iv9RqochAkgnqDreqG
	 wYJbfsYFoKp0j1exAd0S9ylHl7fvP2CD1U0t/4BZnRvNS7nA6DJMGLDFZlJmr3npxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SemhfG81;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94B8606A68D;
	Thu, 10 Dec 2026 11:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SemhfG81
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8461F0092B;
	Thu, 10 Dec 2026 11:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903610;
	bh=6fX2PNEm29v4uH2oLhNisiFj3QG80NvZ+tQBVOMRYE8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SemhfG8192+h1xrENAMRIAvZeoGs5WSYvIdxY1c39meW1HkDfKtpyQZJUpbNB9Ta8
	 /IfGHkxOXlo2nHKgl5LKo55AxXsNSKMYIF6Ur4H4sz69aIbrlY6TToQaABcANM1xEI
	 Hb4TyDioVu3QtzzoY33AmQ7zHYvTpwKQt3yyTzDyiYpx/hOE69P3B8CBBRE8ycenZn
	 XUB56N7XkiPavWrSkZmTlYeHheQgt2xBep8HOnnsISp6XsefTFeXpjG+cubAXHmiV0
	 QeupL8AGAnFdzIVaWRYrvdz61L0MQWa0lhQEmNfaTkwiwK/Xz68zyPNwSxPutLWpA9
	 l8zcVzDFZYpeg==
Subject: Re: [PATCH net-next v3 09/13] net: sgi: ioc3-eth: stop the queue when
 an error reset fails
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:29 +0000
Message-ID: <179690360930.3148.12004308077698978831@kernel.org>
In-Reply-To: <20261207115005.32526-10-kaloz@kernel.org>
References: <20261207115005.32526-10-kaloz@kernel.org>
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

- [Medium] This patch only closes the gap partly.

--

net: sgi: ioc3-eth: stop the queue when an error reset fails

When ioc3_error() cannot allocate RX buffers, it leaves the chip stopped
with the TX queue still running. This patch stops the queue in that
failure path, so the TX watchdog retries the reset.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index b6708c2196772..c4c2647656d2d 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -516,6 +516,7 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
>  	ioc3_init(dev);
>  	if (ioc3_alloc_rx_bufs(dev)) {
>  		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
> +		netif_stop_queue(dev);
>  		spin_unlock(&ip->ioc3_lock);
>  		return;
>  	}

[Severity: Medium]
Can a concurrent ioc3_timeout() undo this netif_stop_queue()?

In ioc3_timeout(), the error interrupts are turned back on by ioc3_start()
while the lock is held. The queue is woken only after the lock is dropped:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_timeout() {
    ...
	ioc3_start(ip);
	ioc3_mii_init(ip);

	spin_unlock_irq(&ip->ioc3_lock);

	netif_wake_queue(dev);
}

Suppose one of the EISR_RX*/EISR_TX* errors is latched while IRQs are
still off. It would be delivered on the same CPU at spin_unlock_irq():

ioc3_timeout()
  ioc3_start()               /* eier re-enabled */
  spin_unlock_irq()
    ioc3_interrupt()
      ioc3_error()
        ioc3_stop()          /* emcr = 0, eier = 0 */
        ioc3_alloc_rx_bufs()
          ioc3_alloc_skb()   /* alloc_skb(..., GFP_ATOMIC) fails */
        netif_stop_queue()
  netif_wake_queue()         /* clears the stop again */

After this the chip is stopped with interrupts masked, but the queue is
running. That is the state the commit message describes.

ioc3_start() in the timeout path has reset txqlen to 0. So
ioc3_start_xmit() would fill the dead TX ring until TX_RING_ENTRIES - 1
packets are queued, and only then would the 5 second watchdog fire again.

ioc3_error() wakes the queue while it holds ioc3_lock, but ioc3_timeout()
wakes it without the lock. At this commit the window is wider because
ioc3_mii_init() still runs under the lock after ioc3_start(). The later
patch in the series that removes that call still leaves the wake outside
the lock.

Would moving netif_wake_queue() in ioc3_timeout() to before
spin_unlock_irq() close this race?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
