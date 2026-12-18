Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616918;
	b=iZlYJRAOy9zi6rfXv3/8kcIRV/pJE+DufhlrrNuVYuri0wiJdlLQ53AFNlqXsJGtl8sL
	 Jhm1F/uVqRV3eqJEQe4rAJmljvbbGx6TumRTI20qGqmxm8WAm6ASMpHh5N4+w+/FMbmSh
	 x8kZTjEOKNISC+Y2CSg84cpAPP8KtPaQH9IpqUkin/H4Bpv2UiWeH1qBCVIGip9I5qgXU
	 iN8pDeLaPSzOEsgFTZbkFq6D2wz8oO8thIgrAoNJ7w8/JQpd4I/VIaKeUHG0GWMIMBgNr
	 XHb/rxRNTfOwzVWYxlEdC3WKjWwTOm0C3celD6OJyu+s3dqPtnDyjOzqSdcIcQtfxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JyNFPIpz2tVz9QrQxEzk0UDz+q78WxaRF093zm8irlg=;
	b=r72ODLkKP6HY3cYh/BMhLaDAN2fuMXs+B+biOoIEhxmlXHVjbCNV51nU1fMvoG+iUSzM
	 Q/cXQSQXrC7zuSp1l5UlXM4I1oAYnaRLMlSYCGYtJZViYG8JWfpx/Gt+cXMznEA3Vz1kG
	 lcAyQ5NC+8rUipcqatZY5PVw//CnJpjauooFPFWGDe7WRJsf0xhMT/v0xp8Ib6tDH+KXA
	 kSn/Ox8YTl+n20dJtm9E2KeEnu2URzDTMWW8iQDADWRiok//TZ6omHG0Wb8SyBq/0f9i4
	 84A0OFA5dC3A3lb+uzN/cUnZBidKNi1qnQy+PiOaehQOPzsmyMD8MdV5OJQUamwV/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw3cqd7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E08606A32D;
	Fri, 18 Dec 2026 18:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw3cqd7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA0A1F000DA;
	Fri, 18 Dec 2026 18:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616918;
	bh=JyNFPIpz2tVz9QrQxEzk0UDz+q78WxaRF093zm8irlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uw3cqd7rrGx2iUgQdSVZXM+K+VDnh+51HGkfcqjEcKJJHiN7AcsDGqctqUfHEksSJ
	 NOlUVzGVjjw1B3W0/zUyTcH4eJRkKGEICIsZLJYGq3wcWTp2y1SZKHHr+5vtmiZQqi
	 FOY7qVylUpe7yLLZW9HWcyucnFvyYAjFpClmz4oq/v59l1En43R63mTvpqMidqr/5Y
	 vmdCYRlGcKo4Lwt+3+1QonBASpma6HAgrb8qlFeQhBTPubmw1HLCP+zFtbZGnF4BdJ
	 cM1KOzGhCq8qpKmjaLPIX/qMbvtxqHoYuWUAqLCN38XqC5XcW8nKtjPuWXL2I9ciU6
	 +ITfcWroHFm/A==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v4 02/14] net: sgi: ioc3-eth: free a partial RX ring when allocation fails
Date: Fri, 18 Dec 2026 19:01:35 +0100
Message-ID: <20261218180147.6721-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218180147.6721-1-kaloz@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ioc3_alloc_rx_bufs() returns on failure without freeing what it
allocated, while rx_ci and rx_pi still describe the old, freed ring.
ioc3_close() then frees those skbs again and leaks the new ones.

Free the partial allocation and leave a freed ring empty.

Discovered by an AI code review agent; tested on an SGI Fuel by
injecting the failure. Without this change, ioc3_close() then warned of
a refcount_t underflow.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index ad7486aa0a53..99c537baa53b 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -666,6 +666,7 @@ static void ioc3_free_rx_bufs(struct ioc3_private *ip)
 		}
 		n_entry = (n_entry + 1) & RX_RING_MASK;
 	}
+	ip->rx_ci = rx_entry;
 }
 
 static int ioc3_alloc_rx_bufs(struct net_device *dev)
@@ -680,8 +681,12 @@ static int ioc3_alloc_rx_bufs(struct net_device *dev)
 	 * this for performance and memory later.
 	 */
 	for (i = 0; i < RX_BUFFS; i++) {
-		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d))
+		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d)) {
+			ip->rx_ci = 0;
+			ip->rx_pi = i;
+			ioc3_free_rx_bufs(ip);
 			return -ENOMEM;
+		}
 
 		rxb->w0 = 0;	/* Clear valid flag */
 		ip->rxr[i] = cpu_to_be64(ioc3_map(d, PCI64_ATTR_BAR));
-- 
2.47.3

