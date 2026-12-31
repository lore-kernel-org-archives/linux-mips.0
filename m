Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750536;
	b=3eDn/U836qyGqFEJYBPAoZWe8N0q0yPuAI1Dh8yWDwJ6SRLXvkLSY+fhafaBKb2l9tYM
	 wqH3aZNT5sMMj0ROtbsjmR6bSWSfc/oq9NcHNbRDJG4eaVbXzqdbUR1XmPz5JoMxUWFhp
	 tovkO3cSxjCrPbMOqY0TgYRQf3WxIiEv66ZtDUiAuimejQ6Q/rYWyjBxx3Qh0xnwzZZ52
	 Q82rwOTrT1dVWRgun12wenZ5vHQCmKEFJ+zjrBFYhx4GRpNzz4M9jnolxz4d/KWxS3GW6
	 v6eoVHy27I/jTOci9Rcwg1+gIZaHzI1CJja3xPKpMV9spn15ED8n4VkCLtkdCmq0gBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=L8JjPYOSwnquta45h9Xe/PHGzhusHTRbLze4KUS6FlFI8X7pdUdofxmm+Zn2msJUQGa3
	 4N3c0i3l+IUBeJxZJ25hPyGDSOmbaSrvpJSZPDICCoEMNJ1gxKz7Zt/FddtMy1wmc8gr6
	 BIpCNeQPHwxJa4EHiaJAOjLdkakJMwsLfWXZ0O4wJlWFyLXGMwUIJoLP4kHjTmwBU26Zs
	 RC/YxrFiGmIxNiCW37EufJhXGlZTH/UbNDRvq3ttU6+forbmVPRgtbIlzFfZmnz3+ovSR
	 zVWc/xI1+6/hj+yJ/PJ8DpnBhZ0VClnFXDHJ4QsuJHHbeLq+fqfnI65Ewf7yksMa9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFF9606A691
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFF9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adbe81e8dso9929091eec.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750534; x=1799355334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=MyjpXESbHJnrxCU44dqCy5Y5kQ6boVZZJwY0uQxJqTkVI6MHQPUQc89n7jGiAo7d8g
         v0o+gHrsd1nhh6vKiUfcvtDF/hXh654Ur9Jl2oZbuwLGbziwjIg7WpfhVZi67jkxU20S
         OmVqVnCM0t+rp1DmuiHoTGlZdCTd+yhOzKx+QgkmMyGgKJuNB4gd/tIqeu4/oybBZxAw
         9Qek69Vrn7k1hkpKDnu41N5ZUR3Up6ZqXBLw8uagWB+N77GxoAVikJf0wMfXsBGg3J+A
         haXYy0bZyqIV//aAjnjG8+h1VYI2pzO6rL4xn1kU3CkklhzwYZf+OivKCfTLTVDDjbt1
         nUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750534; x=1799355334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=JSZzWwU9yAMxGaqVV35Yhko249QpZI8L3RmSQnejol8qjRYd8uUUl9K/YbnROCAaIV
         XXKG3WQHByg8gcLWbK69oZvebZymBxcY67uregT6efQ3wf2ozWvhpmBgNmAOJiiDAxbA
         HtzF69BC+Zge7KxuoncioN0ynixcQJmzuE6LnY8aMoVHdzAg2zr1mJbPmghZsRxMrP6o
         ZIJhO4UOYr/LjzFnBlkG6FdnDMPjCeAw/oDHFny2MZdi47Qku0v13IojW/WiuNWck8lS
         LDcdqVPZ+W53+9PPWW0vCwWnY1NntmbTeKkpQnrymouWgR2l5R4nuOL3eWM9SxyN3uo5
         j7hA==
X-Forwarded-Encrypted: i=1; AL+hErFx9SFzUNizVUzPofSqwIU/spCVRENMYZ1E7RZNuw+wDTkxA93CGfsJTn8Ge91aC70SOADXNX8iyvEW@vger.kernel.org
X-Gm-Message-State: AB4q+uFNm6fjOr+Im1mWKVBfWTMLnzH4mLDE0ZhugQb1xmPZT7AhxAy0
	H3Ogsa3B/EsbfrZ8IICmkdKoudDS3UOqdsq/DTCZIL6ez5PY3GIcDTcY
X-Gm-Gg: AZFdTZd21oHHLr0HIQaRcKSgcgDq2aJ0hvhb8KmBCOzAdxIpegacp2yw38iXLtvoKfM
	WGmwmQo4sf+eS5/Fvyo8kPNfBV+u8HPhIhzmHll5QtIeTPsI0jM4Xkz+zs0DrD0Bjkrl9HM87xw
	ChS0+trBgFDnxSj6wK72MR9kgsRN1Uq5jkDFTy48qO+lrxYm4RMwIa80Bg5tHK6R/dAxz80VQNl
	RO3d3TeWlcu64mKniHId36nPwP+6dOK5HDbxGJxlKmtGaxAjXUNEZ9mx74ENHCc/GshMeGFxobr
	Ufs3Mz3gouyh+1jT5MPwVnvTobHO2NUOxf73KAeFr/HAmKbUw4XR4nJAJfNwYzXH37kunD0NL08
	C6SfmEV/GdpY1Sx9e8SOLSjkiyObaCkJza4L9MRoi6tTJ7soZStoreM8F5ht600m8JoVF+/ERvn
	OvvbUPeb2J95hb8q17BChEIdvUjCUVG26vbN6zUW9m7jKCnU8R2cgdewjaNye175qj4l8MQapaq
	ViggopusYSO0JfaLT9QHBdoCagIOWPES4D6MfzmOLhfRsTYDmg92at8ACZQLmpPqJNjj0Y6sXr7
	R6o1jhtHUgleDHRBAkpnkKXz+LwzczyNUQIu4Cd+cH5SPHdUwN8=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr44915652eec.4.1798750534600;
        Thu, 31 Dec 2026 12:55:34 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:33 -0800 (PST)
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
Subject: [PATCH net v9 01/15] net: au1000: recycle RX descriptors on allocation failure
Date: Thu, 31 Dec 2026 12:55:05 -0800
Message-ID: <20261231205519.1376908-2-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

