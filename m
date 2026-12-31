Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750583;
	b=LZKjiCYDU8WxFW0WS7gSVkw8pfSEPsjxXxXOJF8WXgG38cJOBpjSG5mWeI7IRxswdnYe
	 zKf3vAbeeergtc7K/5I3/ni9QmsdvDFcqQWYkUgBJ61+nuvfeufYwU04q2ggSI/f8hIAa
	 eEc/BAvJJ/v0aymt3l91UOidgFM5Cgv0HuhqhDukF6HJAeEiL44LwV5UjVPccUF0cwtZb
	 DxR5ZL1Bzho7zO6ol+8pQpuZ2dAZW4SAFuQ3iBZ3FMc2ptb8W757aEmwjkAqNL3G3Btat
	 sX7V+BLlgfps9lNgTXyPO9D3duocI85ZJLD/g+v5H3HsLC/QUt4J1PadBOvI2EI7sBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
	b=HLOL9BRBn9u2Kd/4aJ4xxqQmPFrUpCvzoCvKPpdIhg7SXWDIcrRzw6VH+0cLVKa6WtFO
	 fDDo6y8gfAM8IgrMBE6iAbKW1AO/EGEkRJkvAKAJlACWNBUMfv8RjkOuX6zcJF+MB5tcB
	 +kf3fvltNpMxfFWZxLHITvBBhEqlMMvwe6ET9cBiT3DrZfkHB7Wv4Jc211daAUYIGbZAh
	 +88Zq9deHkZNPjC0v6bGJGt+vk9glsyA8wB8YMY1ZaY5gvodtRR6Z/BQWYG03Z3sA5LFz
	 Gi9u80J+1hTj2/I2BGv52iTt5LTWKpgH+dxGduPr2d+ts+ll8EuJvX4lCv5qroLyn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGZar9zJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA837606A68B
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA837606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGZar9zJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so13258514eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750582; x=1799355382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
        b=uGZar9zJ8UjGhWnQMJeGNHaTObXLbQ49STxtc4F1U+I3abzFm40GSQOmpnr8NXU54r
         9CfJkyykT2EO+ttuzAr5ZcgmMOtnjwojJ43Z2DBi1Di+rXCoxVLBPAGHzN+RJhosXZTK
         b7xJRpApQIuxhA0tts0bJRER27QbzDyk9h+SDJLijT/Q3lkKgSVVi8bPTqZnmw+4SRA4
         Z/W5MvP///iuwJCWpEIVKPaI2FSPRXrTdBOFjHlZJJFE7sW8WIxPxM3KGjKsonfVyjzR
         6iXqvTSZ+pOFUvMDBmyV8fUELSRS48cxzc/P49T0/hzqn30pp5LQuPipK+ujCNH0PAXr
         P7Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750582; x=1799355382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
        b=kI3neGijLjne1yD1fRtZpwwzaH23b0BTOxqiRrEVTkipOr8zQpkDhLnygZzUSbbBxx
         Zi5ZTJ/aUFfxYCVBHuSca8sMQpzLW3XgVT5zlyk3BwPeu+bD9/vCrgcCVUAsE5G3FzMO
         C5xduWqNrM5JXOtXiROtiVjgUobrn/aJRSVHLN9vJKoKCaa/mtrT50vFHH7lSiP6JabE
         kFD5YiV/LSrJAmXtKGTcBbIXk4DhlO+mGDmyoC+9/dLoWfOZEQm5+L50D3PqZ211CEfk
         5vDANfhwDOtXI3cJjRp3ucO1mVnBgYIi7Fg8IDWAuhHc7jfcNxj/n010ieqQN+oUXulH
         bgfQ==
X-Forwarded-Encrypted: i=1; AL+hErFezAvAmuyXobuKqZHWohL/Jd/AwBuQX3uoLZJrVoFL1sF6/OkyjZb4Vi2jvBLtBWF8xMctlS/oWS+M@vger.kernel.org
X-Gm-Message-State: AB4q+uFlpuaPw5f6nLZTvmiJUZOZZEE3XGrbrFtLfKBPNzM7D+qAZt2f
	UKpAu4D6+MXRmkosGUjt32Uvxcu+sQEliYL/YeYJun8G7pLf+N5TFIR2
X-Gm-Gg: AZFdTZe+MwiibUmSI9qUlUOw3+Qbwx6wdx9Qh5fhuQq4Pozr5WXVKlxRq+CT7skTcBa
	a3usAyywzB4bu9GUTtyLNEXDs3LztAhDhI+AzBbmODfz7uyAsipEy3390L91ajraN2OBsi4s9YV
	1HOpFeyRycpuAIw8QCHKHhUaJYjhSarcY4/vnp/W7n959hzvg3cJF+6END9U7AdUI/H9Iul37Ra
	OcCI+SbSNn+3Go+HKRewPDrgC9Rc/n45ctWndKUcEAz8IfgmJu90PKR3wftRwq+gCJZ2q1lT3u0
	X2+jDqgtXgN8A2dSLLzMbYsXtsyi90EpACZMp/taFzSo6ku4lvClvd7RcvIQtWU8mQ1eCikDH0u
	l5Sk2DFKAMfKsj+9Nk1plXXSwzwdZYkJrEqQmGe/kFaJxPYK++ofM77CWQvIe4jzuUE13WYlYde
	udVtT8e6bWwZhQqiho2/vRR4pDCxKp5c+KeooC7aNynnH8JXaJickyFalLs1FkaQVIvlnhPint7
	iKL8KHJseBEpMFcPyjRWWMQvUZxCG1jjlQROQ32/13r7ak9QKe/R5rPtLwOFbCkBHCALmd19yGy
	dfgNt9QhemInY7HtQeCr4FexCU5vmw==
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr43477499eec.17.1798750581894;
        Thu, 31 Dec 2026 12:56:21 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:16 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 15/15] net: au1000: reject frames larger than the TX bounce buffer
Date: Thu, 31 Dec 2026 12:55:19 -0800
Message-ID: <20261231205519.1376908-16-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

au1000_tx() copies skb->len bytes into a MAX_BUF_SIZE coherent buffer
without checking the length. The copy can corrupt neighboring DMA
buffers or run beyond the coherent allocation.

AF_PACKET with PACKET_VNET_HDR can deliver oversized frames through
both plain sendmsg() and PACKET_TX_RING. In packet_snd(), a nonzero
virtio GSO type bypasses the MTU checks, even when the supplied gso_size
is large enough that virtio_net_hdr_to_skb() leaves the skb non-GSO.
Genuine GSO packets can also reach the driver as oversized frames:
au1000 has no TSO, and software segmentation using a user-supplied
gso_size can produce segments larger than MAX_BUF_SIZE.

Drop oversized packets before touching the ring or copying any data,
and account them in tx_dropped. Use an IRQ-safe skb free for netpoll.

Identified by Sashiko AI review; implementation and validation assisted
by OpenAI Codex. An extracted-function harness passed ASan/UBSan checks
for 2049- and 4096-byte drops and a 2048-byte accepted frame, as well as
TX ring regression cases. MIPS driver compilation and checkpatch passed.
Sashiko AI review identified the additional sendmsg and GSO routes;
OpenAI Codex assisted source-path verification and message revision.
The complete AF_PACKET triggers and hardware operation were not tested.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 65d05d2c7b97..7949ba7b52d5 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1208,6 +1208,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	int i;
 	unsigned long flags;
 
+	if (unlikely(skb->len > MAX_BUF_SIZE)) {
+		dev->stats.tx_dropped++;
+		dev_kfree_skb_any(skb);
+		return NETDEV_TX_OK;
+	}
+
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
-- 
2.53.0

