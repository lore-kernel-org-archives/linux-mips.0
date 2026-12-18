Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616925;
	b=jULj+6XvacthJy3tIhWBnf52953LkTN1ZL3UNjcNIMXXCelfcFS+380+Iamf1psJ1w1i
	 cOWEkRbENTaR6UORVvq3HRzqQ/6LyTYSCU9Egn7HBzcr0Zc+seHvrfC9jkLqctvPQiGg7
	 MY2BV/4ST6yScNbG9T64XWFh2Mfd2TVzKSTLHvM1nkdVcpcenSPVTb4Qc+VuSHP68o6vL
	 cBJ+j2qy9AmCn5W8hsPA+Wm7SDDW81Oj1VG+o+mVnIjvuCKGf/7FGF0OxCEtJopzIO0wu
	 rJz648o0UoiGrnTDROsOG/7u0JJGvtIs8/VcZESvngsCOoX28C5lRswEmZn0wWZ5Cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cSwHNUp+ChkUMhhoVkzWZJK+R4WZe2lFo6+vLDDfi8k=;
	b=tCWPy2gasASfSM6vkFKb5mbTGLnd5MbIb//YnnN5ppEuM5+b/czCfn9gRFCdLWRCyUur
	 kEdt18/ey7iocl3xYuCsFYNDXt749Ev7waEzv68y7UCtGFSlP0Q8YEr6477LB509yuoqK
	 TK+kB5elRBlXjxe4rdejSLUrIOk+f1S+n9t5A4O0MoAnBjn5f8+C8UsmpjedrxOPYcdRN
	 /XcLgg/co9yzo0wOTjroDyogGaymRQqjjU5mn8Teqnb3DCSzFDYWagYY9iYyT/Y69XapD
	 hEbQGO8jjiRMvsJRGiuLsKr1EU0vwH7CT/7pU6FeVHZjy3OdD4oEbjw6iVYvxbC7PCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrw9HDuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F15606A32E;
	Fri, 18 Dec 2026 18:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrw9HDuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666CD1F000DB;
	Fri, 18 Dec 2026 18:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616924;
	bh=cSwHNUp+ChkUMhhoVkzWZJK+R4WZe2lFo6+vLDDfi8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yrw9HDuKVq+MZjJdD+r+BSnM02d/Ho+U01vr0TrU3sZ57P7aCXrMba4jsmS2UjAlp
	 69xxA26hCtK+GPhWfmUzJlZ+DUOhVGNhCbavik0oA9DgqpPUVxubIpxCK88CrlF11I
	 xK6Bg5EMDlBluLRNOPsSIqjS4qeWJQEFsmjjR7vASgCA+5FfSG4ogH4GVV0touNE5E
	 D66OBHvcB+gk216/lpsEg0OPH1XnzJ5ZwoWlZV0NuB682K+lQSoTx5Wyw0jS5eLZ5D
	 XF8GUU+vNW1VAeAB33BzNLDBuQaipbQvInMRkYWYqfDpz214xChZx3HaNu+MYyo/jh
	 IiyX537kv+liA==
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
Subject: [PATCH net-next v4 04/14] net: sgi: ioc3-eth: hold ioc3_lock for the link timer's MII reads
Date: Fri, 18 Dec 2026 19:01:37 +0100
Message-ID: <20261218180147.6721-5-kaloz@kernel.org>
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

ioc3_timer() calls mii_check_media() without ioc3_lock, which the
ethtool, ioctl and reset paths hold. Their MDIO transactions on another
CPU can interleave with the timer's, so one reads the other's result.

Take ioc3_lock around mii_check_media().

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Willem de Bruijn <willemb@google.com>
Closes: https://lore.kernel.org/all/willemb.1d854c02a7876@google.com/
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index bac848cf2eb2..fe2233c3f990 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -583,7 +583,9 @@ static void ioc3_timer(struct timer_list *t)
 	struct ioc3_private *ip = timer_container_of(ip, t, ioc3_timer);
 
 	/* Print the link status if it has changed */
+	spin_lock_irq(&ip->ioc3_lock);
 	mii_check_media(&ip->mii, 1, 0);
+	spin_unlock_irq(&ip->ioc3_lock);
 	ioc3_setup_duplex(ip);
 
 	ip->ioc3_timer.expires = jiffies + ((12 * HZ) / 10); /* 1.2s */
-- 
2.47.3

