Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903608;
	b=eiqlJKmzNB1MtouTOIIFMpbCAg6zo/oqXZXEKm622YsIF+gffzf8/b+ZSNFCvdMNiMSb
	 JbKjvzpWpj/8rq0kF86U0s7WfnmGHb2VEuo0TFh9DgqYW3f/6QdZeaP4HmlZ8N6+VV9f6
	 tcqfV0oFGhhI7I/Lf1TeregS3aFyrRfElbfB8kYTS5kYE5P5bktzTbQxsjnEdbR05bVKF
	 Wl8N7j92N8BsBqUUle9CtT1RXh/UACflWoUuGzVkO0/HFq/zcVqakBGXQL+YTz9uevMFF
	 iWJGFDZJPq1R4g4m0QK/Np+uu7/9iZH+ym/tlLjX2lW4E6/JC1PD35C0kh3owTURAIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LXeYFYPlJZxGFtGR77mhDPmQ0c/dhh81SG6hAgmCc8A=;
	b=R1f8ZPWHcQnzalElXagdkDpotZvJVk7+jKhn5OQEhVblp6sZNaA91915RN2zbdYu0a+9
	 PogaZPtw5MIR00Bey27yOzYvuUGkUKoi5anSrEwoBNXGx6ghRxe2mPuSW3v6ba5lyQ2zw
	 XAinpevpbi83z5N/O5PLnlmwNMDkBeh6GwtcMuAPTh+uUWn0fqDUfRNEkuWmD1DAmxF1u
	 IPumWUdd/Ui0p0rqdY2IuKt8avxB2bdo+u8YSo5BV3t2D7qrf/F/6rYQhmRlK5xXavpjY
	 tYGM5KhT/vfdvWWJDf71gwI1GbUZIbLO5uPy7fnvpGGM72eUFlt28AWH9IEnTfWO3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kpJ0w/Do";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AC2606A68D;
	Thu, 10 Dec 2026 11:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpJ0w/Do
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757801F00A17;
	Thu, 10 Dec 2026 11:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903608;
	bh=LXeYFYPlJZxGFtGR77mhDPmQ0c/dhh81SG6hAgmCc8A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kpJ0w/Do4ednVR0pHPCk6rD+NFqot5ro6n7dhU3CqGE3wV99DsMFnGC31D1cqctgD
	 xwWPvngX3gFnqFM3Z6ah1oEqxs427WlCxEfrn/GMumQsr93Kmw7JQRnWtkj7zChstt
	 KUrA3lu948rtP7Rqk1ZHblDtlr4RgDiTYMNN4ts1miJTrGzWgRDGllJQErtVwf5ZQJ
	 uTFade4WLZzzB2rhhqRxzbsHJpaeNeA6jJSoYpjV9z8mNqVYxPYyvlEkiyPzsLqM94
	 9W9r4wLUvKrcBbq7vGYbGivmKNgVAFHkAg14u6TE2IKRktg1hqn2QmZa3mVNUQ861Y
	 R2Ozd2va7Cljg==
Subject: Re: [PATCH net-next v3 07/13] net: sgi: ioc3-eth: stop the chip under
 ioc3_lock in ioc3_close
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org
Date: Thu, 10 Dec 2026 11:53:27 +0000
Message-ID: <179690360703.3148.6164397922570552916@kernel.org>
In-Reply-To: <20261207115005.32526-8-kaloz@kernel.org>
References: <20261207115005.32526-8-kaloz@kernel.org>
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

- [Low] This patch needs the previous patch in the series, but its commit
  message does not say so.

--

net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close

This commit takes ioc3_lock around the ioc3_stop() call in ioc3_close().
The goal is to stop a concurrent ndo_set_rx_mode on another CPU from
writing the RX and TX enables in ip->emcr back to the chip after it has
been stopped.

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> index 1373a2f0357f8..35917de1a4d44 100644
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -826,7 +826,9 @@ static int ioc3_close(struct net_device *dev)
>  
>  	netif_stop_queue(dev);
>  
> +	spin_lock_irq(&ip->ioc3_lock);
>  	ioc3_stop(ip);
> +	spin_unlock_irq(&ip->ioc3_lock);
>  
>  	ioc3_free_rx_bufs(ip);
>  	ioc3_clean_tx_ring(ip);

[Severity: Low]
Does this fix depend on the previous patch in the series, "net: sgi:
ioc3-eth: do not wait for the link timer in ioc3_init"?

The lock here only closes the race because that earlier patch made
ioc3_stop() clear the enable bits in the software copy:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_stop() {
    ...
	/* Keep later writes of ip->emcr from re-enabling DMA */
	ip->emcr &= ~(EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN);
	writel(0, &regs->emcr);			/* Shutup */
    ...
}

Without that line, ioc3_stop() only does writel(0, &regs->emcr). The
enable bits that ioc3_start() set in ip->emcr stay set.

In that case the race does not need a second CPU. __dev_close_many()
calls ndo_stop() before it clears IFF_UP:

net/core/dev.c:__dev_close_many() {
    ...
		if (ops->ndo_stop)
			ops->ndo_stop(dev);

		netif_rx_mode_cancel_retry(dev);
		netif_set_up(dev, false);
    ...
}

ioc3 has no ndo_set_rx_mode_async and no ndo_change_rx_flags, so
__dev_set_rx_mode() takes the synchronous path. A dev_mc_add() in that
window reaches ioc3_set_multicast_list(), which does:

	ip->emcr &= ~EMCR_PROMISC;
	writel(ip->emcr, &regs->emcr);

At that point the old TX/RX DMA enable bits are still set. Can this turn
DMA back on after ioc3_free_rx_bufs() and ioc3_clean_tx_ring() have freed
the buffers? Holding ioc3_lock in ioc3_close() would not prevent it.

Mainline is fine once both patches are applied, so the concern is the
stable backports. This two-line hunk will probably apply cleanly to older
trees. The prerequisite may not: it removes a timer_delete_sync() line,
and older trees probably still call it del_timer_sync(). If this commit
is backported alone, the bug would look fixed but would still be there.

Could the commit message name the dependency? For example:

    Cc: stable@vger.kernel.org # depends on "net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init"

Another option is for the earlier patch's commit message to say that its
ip->emcr clear is also what stops ndo_set_rx_mode from re-enabling DMA
after close.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207115005.32526-1-kaloz%40kernel.org
