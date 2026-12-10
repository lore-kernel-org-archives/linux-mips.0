Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903602;
	b=F8BFD5wFsRoCgVk1XLzkupb5w/LCeCRyCywbGbiAbmxTz33xuRY7zMlYCgnP+kMmg4Q+
	 zJ5w3Ucc0yrs8uWFrp1naZQ9w9Db05d7k06mZJNaqT2TusN80RkCSHl+KJ/mCp0MXcLQy
	 +12Ts5wjkgbyYZ4QZh2tTKJG8qymtden1RtMIovg85WvHFgOnI0YHE5vTkr/HnG/v0sSa
	 Z9ZKWC5AZXynvXo/HIesfq+5Dxm85vDQ9yVWVT7Qu+SQIFiCUu3gIQFyqN76QCs5lxa5C
	 g2bLj3TaxHYqnxyhfkgmQBp+mBQhil24gBoUndpubZPuR4ZwBO5TwEgU33JD5aBpAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903602;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xZo4EaKiGwCLzb428S0dDxjSfhKFihpcCgi7Ho0ZMOM=;
	b=oKO77PDm5nusK2hoHrF4za0UGFaKFkembhBbobqTspUOpO6EfhdGMyd3CzIKPQKMFAI7
	 g+w9sWr57qu0bhBQ5cYqLpNFWrniU45Q9KebpwkWmR4M9HQAU37C8UwCL+89aN/i3Vvhr
	 sVvtIsRLwCptgs96vOBMDukR/AXaPLBNyx4B14bxm+PPfNhf/5weoYtX1aiES00n0cie0
	 mnjWHQOOyO8a5a7FU22CoSLrDbC3VSvSrVD9ZdLIQEXEE/gBOD0e5C+vFTRvh8xoCbnpQ
	 q1wFHjpYEWzLvAz7dK8cEaQEO64Qn58essmF02hx6Eql/d8z5q1rTCvTP9ZYHiPdABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBiADG5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE40B606A31A;
	Thu, 10 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBiADG5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95531F0092B;
	Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903602;
	bh=xZo4EaKiGwCLzb428S0dDxjSfhKFihpcCgi7Ho0ZMOM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iBiADG5vHUtmR/H/e+I6Zyi6ePbJMjGbbjBAmNanlYftrh0uyAGeObYSRudYZiLmC
	 TY4I8aCcbWKWx6rS8o5Oig2JgYyz53PQUy2ZvMi2JBbh4ktu1rPLJ9APB+vcXJ7Pc0
	 GHjwmPwN03pREhva6BieWGtVShUzh+k5u7MXtut5bx829ANW1EHBofUKBtTi/64jJL
	 R36Lav1xqvN1DJj4bpfjRdjf2EGwRJj4Vlg0LV5F0wplqa2brWEi32vK63kWFNd+zW
	 bPZYuDUdDEhfUwNxLW7Ga0F6PjN2Cc+1I/3SmG9aw4dcEwZhE0ux6nWt/2EVjv/V1P
	 gpBRnlEeoXdrw==
Subject: Re: [PATCH net-next v3 01/13] net: sgi: ioc3-eth: stop handling
 events after an error reset
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:21 +0000
Message-ID: <179690360152.3148.11476494728374563548@kernel.org>
In-Reply-To: <20261207115005.32526-2-kaloz@kernel.org>
References: <20261207115005.32526-2-kaloz@kernel.org>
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

- [Medium] In ioc3_interrupt() (drivers/net/ethernet/sgi/ioc3-eth.c), the
  new early return only covers the invocation that called ioc3_error().

--

net: sgi: ioc3-eth: stop handling events after an error reset

This patch makes ioc3_interrupt() return right after ioc3_error(). That
way ioc3_rx() and ioc3_tx() do not run against rings whose buffers the
reset just freed. It fixes a NULL skb dereference in ioc3_tx() that
happens when ioc3_alloc_rx_bufs() fails and the chip is left stopped.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index ee284a4f75ff2..0199b10bdf1e4 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -540,8 +540,11 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
>  	readl(&regs->eisr);				/* Flush */
>  
>  	if (eisr & (EISR_RXOFLO | EISR_RXBUFOFLO | EISR_RXMEMERR |
> -		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR))
> +		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
> +		/* The reset freed the buffers these RX/TX events refer to */
>  		ioc3_error(dev_id, eisr);
> +		return IRQ_HANDLED;
> +	}
>  	if (eisr & EISR_RXTIMERINT)
>  		ioc3_rx(dev_id);
>  	if (eisr & EISR_TXEXPLICIT)

[Severity: Medium]
This covers the call that ran ioc3_error(). Is the next call to
ioc3_interrupt() also covered?

ioc3_interrupt() is registered IRQF_SHARED and acts on the raw EISR value.
It does not mask that value with the EIER it programmed. It also has no
way to tell that a failed reset tore down the rings.

There is a window between the writel(eisr, &regs->eisr) acknowledge and
the ioc3_stop() call in ioc3_error(), because the net_err_ratelimited()
calls run first. A TX completion or RX timer event in that window can
latch EISR_TXEXPLICIT or EISR_RXTIMERINT again.

ioc3_stop() only writes 0 to EMCR and EIER, and ioc3_init() only pulses
EMCR_RST. Nothing on the failure path clears EISR. By contrast,
ioc3_setup() in drivers/mfd/ioc3.c clears it explicitly:

    writel(0, &ipd->regs->eth.eier);
    writel(~0, &ipd->regs->eth.eisr);

That suggests EISR is a sticky write-1-to-clear register.

Suppose the handler runs again in this state. ioc3_tx() starts at
tx_ci == 0 and walks up to the stale ETCIR index. ioc3_clean_tx_ring()
has already set every tx_skbs[] entry to NULL:

ioc3_tx() {
    ...
	while (o_entry != tx_entry) {
		packets++;
		skb = ip->tx_skbs[o_entry];
		bytes += skb->len;
    ...
}

The RX side has a similar problem. ioc3_alloc_skb() does not write *skb
when it fails. So rx_skbs[rx_ci] can be NULL, or an skb that
ioc3_free_rx_bufs() already freed, and ioc3_rx() then reads skb->data
from it.

The handler can run again with EIER == 0 in several ways:

- the Bridge/Hub latched an interrupt during the ioc3_error() window
- another device on the shared line raises one
- free_irq() in ioc3_close() calls the handler under CONFIG_DEBUG_SHIRQ
- later in this series, the handler waits on ioc3_lock on another CPU
  while the reset in ioc3_timeout() fails, then reads EISR after the
  teardown

Later patches in the series stop the engines from being re-enabled.
ioc3_stop() clears the enable bits in ip->emcr, and the queue is stopped
on failure. Those patches do not seem to add a failed-state check or an
EISR clear, so this path stays open at the end of the series.

All of this depends on whether EMCR_RST or EIER = 0 clears EISR, and the
code does not show that. The commit message does rely on ETCIR surviving
EMCR_RST.

Could EISR be cleared after ioc3_stop(), once the engines are off?
Another option is to mask eisr with the programmed EIER, or with a
rings-valid flag kept under ioc3_lock. Then ioc3_rx() and ioc3_tx()
would be skipped when the rings are not set up.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
