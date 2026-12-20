Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728005;
	b=2EEnlIHVwMPDCH5tl6xNHZ19oFpr/BdSsSjkiwuTG6U2x61XsayMow26C6xnM4EaPJGG
	 A4P5nE3xWafQW0tnkC0eb0oI3/gq8a87geTVqjFcayzq61j4PmzOzwVSh/NdZsCrorHeY
	 7ynCUoliHQTzGcDVkXuI4S2G2Cbzoc03ngfU+vqeGTkNYR/qqWCyPJCCqOvtANiuCxz5L
	 2mm2+ke3ezpyBsZIh2Fj505D1MKPmZKI/0Dt7oMsTfCtsj2h2bmSoRcKYBlVbHrKbq3l8
	 wNo0uOPYTqJ+eu8amEwS74IKaTRlANsxBvWTzjo2NthJQe22+4OFQ2V4E0sjEAWK+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728005;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i0aESaKhMgIYs5Fr3ucbrougMKjntlLqA8S0hWcsxqQ=;
	b=zrPQzeB8BhzP+es7tyJXqAo5aliFYo6MqZVfsF6EDUa/X5A9m76UW2WHO4CMKrZ8BYFh
	 AsgLYaJ5sMHZiteDgQlFl+z7DqMfc/UHOw2nnDOdUlIix++/yvgLmFHDzbUJyhXYEE/jG
	 Hyuwh46itBgH76fZzfUAKMbe/P/39Ix08bSvHxa6z4wbdckXXLnB5RUxzOjqTvfvgoADb
	 PIXTaZ82VCP2ePlCbZBex3MsY0QswaY/9+EWFI2UbneVbqytXJE/VemRIGlHLOsV2SSXa
	 D4nvJxghM4Uh+k0qpk8WoXA5+uiP2Oc1zZLFza7dX016k5pvK4I2Xnkjd1PkwFeojMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqgu0SCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71630606A332;
	Sun, 20 Dec 2026 00:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqgu0SCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD121F000DE;
	Sun, 20 Dec 2026 00:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728005;
	bh=i0aESaKhMgIYs5Fr3ucbrougMKjntlLqA8S0hWcsxqQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oqgu0SCM1ww35PsmXn6JkmfZuJgfoSb4Z5X3PCgIvmkPYKev6bxxJzan6BPiCVOaq
	 9TfAUdeCfJNqiY2nkvuIMmZuaoGDbUuFi1ADgbY/GXZUFn1g0Top50t7wZ7PVKUjcz
	 7Om5lFfvSF5/UThi+6Cr5IMnGkgiBCXTQOrCIUGQK1a9lkRyKTH4y6V2AynSRoK1Iu
	 Sjf4bZxnRXzbhbgNetYaEvmzEeNIafq/ShnKx6w3Z+yOJCTV6is3vCeaH1SuRTeqqX
	 A/2c8XGwQmzEfz78WP8Plk4g6VIFIoTNTbGEb8D0igHOUjrr4qpOtBlh8elZ5LST40
	 OMxlBnhdJxQIQ==
Subject: Re: [PATCH net-next v4 07/14] net: sgi: ioc3-eth: stop the chip under
 ioc3_lock in ioc3_close
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:24 +0000
Message-ID: <179772800430.3147.3310709709152803176@kernel.org>
In-Reply-To: <20261218180147.6721-8-kaloz@kernel.org>
References: <20261218180147.6721-8-kaloz@kernel.org>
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

- [Low] The commit message does not say that this patch depends on the
  previous patch in the series, commit "net: sgi: ioc3-eth: do not wait…
- [Low] The commit message understates the impact.

--

net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close

This patch takes ioc3_lock around the ioc3_stop() call in ioc3_close().
That serializes ioc3_stop() against ioc3_set_multicast_list(), which can
run on another CPU during close. Without the lock, it could write the RX
and TX enables in ip->emcr back to the hardware.

> ioc3_close() calls ioc3_stop() unlocked, while ndo_set_rx_mode can run
> on another CPU (IFF_UP is cleared after ndo_stop, and dev_mc_add() needs
> no RTNL) and write ip->emcr's RX and TX enables back.

[Severity: Low]
Could the commit message say what happens after the enables are written
back? As written, it reads like a race on register state only.

Right after ioc3_stop(), ioc3_close() calls ioc3_free_rx_bufs(). That
function unmaps and frees each RX skb but leaves the DMA addresses in
ip->rxr[]:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_free_rx_bufs() {
    ...
		skb = ip->rx_skbs[n_entry];
		if (skb) {
			dma_unmap_single(ip->dma_dev,
					 be64_to_cpu(ip->rxr[n_entry]),
					 RX_BUF_SIZE, DMA_FROM_DEVICE);
			dev_kfree_skb_any(skb);
		}
    ...
}

The ring base and producer registers that ioc3_start() programmed also
stay in place. Suppose ioc3_set_multicast_list() then does this while
EMCR_RXDMAEN and EMCR_RXEN are still set in ip->emcr:

		ip->emcr |= EMCR_PROMISC;
		writel(ip->emcr, &regs->emcr);

The MAC can then DMA received frames into the freed pages.

Since the result is memory corruption by the device, would it help stable
triage to say so in the changelog?

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

[Severity: Low]
This patch depends on the previous patch in the series, "net: sgi:
ioc3-eth: do not wait for the link timer in ioc3_init". Should the commit
message say so?

That patch added the ip->emcr clear to ioc3_stop():

	/* Keep later writes of ip->emcr from re-enabling DMA */
	ip->emcr &= ~(EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN);
	writel(0, &regs->emcr);			/* Shutup */

Without that patch, ioc3_stop() only writes 0 to regs->emcr, and the
enables stay set in ip->emcr. A later call to ioc3_set_multicast_list()
would still write them back to regs->emcr, whether or not ioc3_close()
holds ioc3_lock.

The call path is:

dev_mc_add()->__dev_set_rx_mode()->ioc3_set_multicast_list()

The window stays open because __dev_close_many() calls ndo_stop() before
netif_set_up(dev, false).

The prerequisite also removes timer_delete_sync() from ioc3_init() and
changes ioc3_timeout(), so it may not apply cleanly to older stable trees.
This two-line change is more likely to apply on its own. A tree that takes
only this patch would still have the race that the Fixes: tag says is
fixed.

Would a stable prerequisite note, or squashing the two changes, avoid
that?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
