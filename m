Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728001;
	b=1js4WrWmEOBzZ3jVP2vCkkEhEIvL1XhdU0ic9DhZtqKPbj0Z49VO/wqdSG2xqk8WWasX
	 fj9owwwRrVoGCHW4DiUK0XrFpRM0tg37VkyPBQJ3PGc1qebcprk3GfUfRtRMGQ1Y6iobD
	 V2MHP8GYMclTwKlZtXuXRqr2cvBuJidyw6HLcn1GVwgPI8HNlbXW/kwpUup2PB7ADnO/A
	 bc5FzJpjGRPYo3U58h2HmDWaNTCzuPjPjxQc0W03A1uydjqzoDJf4YLfB2x2yjur/iNE1
	 I4k6XJrza3RpkAdL3G+qSmx8p2oNqRY4ddXlrCpKatiq1u8eZ8N/Ox5jp/yaP3vq4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NY2TbpbMeUSuiHnaMYYvXa6lwkvvG9VAUO3o1ar4TII=;
	b=V8Bg6ypS/mLTDi4wgGqUtM2i0VHNIHPdNUdI9+NqDsRlANKik42ZwP2T8GCxux9q97dj
	 JDFcnn308ncO8MTJJfH0snd5pFgLeVPpezESuv5QPpWvgxPZlJ6v7AObKjIysgzfspK8u
	 TCaPiA5+vyPXTr97ri+3E7bmZfWMyQPIHA2zA0T394JUYqrixlcMarg/ETMv/jFP5/7b7
	 hD9qYAAt6TecgkBpeWFkmreeHzIKHt6QP7avt0XnBGCYPpV+uiPspC3yC54edaXwTquMH
	 FCwfksBJu5UbS3zmbdGF0n6nQSANmAwaDiN0oErJExrAvOY8OMS8f3pMxg72USi9aWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kH84CiPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0CC606A32F;
	Sun, 20 Dec 2026 00:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kH84CiPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376F91F000DA;
	Sun, 20 Dec 2026 00:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728000;
	bh=NY2TbpbMeUSuiHnaMYYvXa6lwkvvG9VAUO3o1ar4TII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kH84CiPJzX9VBRlQmvBcEUwtZubhOBoZ+LRJviqKyXPNSWcdKLnguCR8SYlZYzC+W
	 Gm7HsDjRgJac0vrYNxb5E6fIPHhgZJ1EbvZJh2QIUN0OYAhUwf4LYOq1nZtYZVtbEo
	 dK7K2g7eZYdE03xJ+TJFKQQ48DiEx5Z9wmdmXsIX2qnFcmrTScgQfSEKiFJ5t1KZ3j
	 hzxy7In0I0qgpsnEMm1jQ0ETzJHfRvi+tVR4TMxC37QnTMPSWXThba9p+FIBJPUxF5
	 RRQbyltpQ54Pj6oJB5SJEP8i7AZXlkbmctOQn+kLkxnivgVqZzVodxFpccp+x1rQMr
	 /6AK/6si3ltZA==
Subject: Re: [PATCH net-next v4 01/14] net: sgi: ioc3-eth: stop handling
 events after an error reset
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:19 +0000
Message-ID: <179772799974.3147.15225003485839403470@kernel.org>
In-Reply-To: <20261218180147.6721-2-kaloz@kernel.org>
References: <20261218180147.6721-2-kaloz@kernel.org>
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

- [Low] The commit message understates what the fix covers.

--

net: sgi: ioc3-eth: stop handling events after an error reset

This patch makes ioc3_interrupt() return right after calling
ioc3_error(). Without that, ioc3_rx() and ioc3_tx() would run against
ring buffers the reset has just freed. It also updates the comment on
the EMCR_RST write in ioc3_init() to say that the reset clears EISR.

> When ioc3_error() fails to allocate RX buffers, the chip is not
> restarted, but ioc3_interrupt() still runs ioc3_tx(), which walks the
> emptied TX ring to the stale ETCIR index and dereferences a NULL skb.
>
> Return after ioc3_error(), which freed both rings' buffers.

[Severity: Low]

Does this description cover the whole problem? Before this patch,
ioc3_interrupt() calls ioc3_rx() before ioc3_tx() whenever
EISR_RXTIMERINT is latched together with one of the error bits. That
seems likely during the RX overflow the message describes.

After a failed ioc3_error(), ioc3_free_rx_bufs() has freed the skbs in
rx_skbs[]. It leaves the pointers in place and does not touch ip->rx_ci
or ip->rx_pi. ioc3_alloc_rx_bufs() then returns -ENOMEM without
resetting them either. So ioc3_rx() starts at the stale ip->rx_ci:

drivers/net/ethernet/sgi/ioc3-eth.c:ioc3_rx() {
	...
	rx_entry = ip->rx_ci;
	...
	skb = ip->rx_skbs[rx_entry];
	rxb = (struct ioc3_erxbuf *)(skb->data - RX_OFFSET);
	w0 = be32_to_cpu(rxb->w0);

	while (w0 & ERXBUF_V) {
		...
			skb_put(skb, len);
			skb->protocol = eth_type_trans(skb, dev);
		...
			netif_rx(skb);
	...
}

Wouldn't this read a freed sk_buff and its freed data buffer? The
hardware may have written a frame that the driver had not consumed yet.
If the stale w0 still has ERXBUF_V set, could the freed skb then be
passed up the stack through netif_rx()?

The early return fixes this RX path too, and the new comment in
ioc3_interrupt() mentions RX. The commit message, though, only
describes the TX NULL dereference.

Could the message also mention the RX use-after-free, so stable
backporters can judge the impact of the Fixes: tag correctly?

A later patch in this series, "net: sgi: ioc3-eth: free a partial RX
ring when allocation fails", deals with the stale index separately by
resetting rx_ci in ioc3_free_rx_bufs(). It cannot change this commit's
message, though.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
