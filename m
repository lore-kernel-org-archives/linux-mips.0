Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750537;
	b=JB2xJfafboYZME1lU5IAffzAYo2RBZvfild09PL65YhLgslbFwb00FzdkGvOGKq8B5Cd
	 je5VpahyDheRnadADnR1XI3gCaS+vUZGfYjIz1DfOmJkWku/+ltGg1zwa6yo3+0DrNh6v
	 l1Rjrg6tAFCmhyUeTIlnMVc/LxeojXRIWGADmj+o+fTDwtPzeiQUnD/FiScrQOi8qSs8u
	 145zgKlqD0tQU3bQcZIk6Ttg8kOG106APQzHz8y+BRLXWTddnbfpuNVHoTMpuIjDoic/B
	 RlxkdQgQkqjFa3VMB6nQNzRN91GYWsX8WkotMEru7NQ791Cm39hieWJLzzeYhu0UgeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=2cAGvr/U+OWqkihlhbUVofSzotXjlb0frnXsWtfLoRR6dwBdZhpcOl0x5VN3BNKmolj+
	 tyXqU8QweTM0sSTV3JSxLN89GuiXkHNtI1r5CQCWafaHPHIvAo+wVVNGYjJx00UhaQf+z
	 G1MLgjMhQoHRspg8CI7ylQ0b1jffzkpwYtb9EcGFpbijOp8i3S8qGOo3P9HTuqjXq0JI5
	 7qvPqJPvncFX5TH0M5E8HcnQdTUGuhK5vqZ7grgohUyi8iyG/JBwxRaAmQOVx7DX3yztx
	 hSVehsRl4hOxWrUbKW8WrUzQgNXRTi198wMv24iKDcn8L+CZaHVChbxqcKj4T3euHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E905606A6BA
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E905606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so9908504eec.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750536; x=1799355336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=Byo+edPx5s+sEXUWKv0Uc06BlA7bNtuDp3bthA8YBIkgclkO1eFCJKimpzx9Brwqvn
         qtD86b7G/p1F+hkf4UXpVCaCMgQbYwlrJbtyvxGycjRsU4VU2K+3XrXvuftNA8XlXAJq
         mZBl4Yz6mUhfg5Yzg+ZhIGtpe1y9saOgXyEG7QFT0S4aWWAkSsMFa2F/tBsTgDHhK8O+
         73B4rDANf7XfzVNJNfM6IyXEn8iWWnGMNUWOXdvvBILinG/mWpM2fjptbb/9NXoFMuSp
         IlQJ6Ex8Q0SB6dZlZtNwanpCU8zUlwK3nYUPwNUz0y51iTbag9AvyfD89kwMLdw82+PN
         cVyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750536; x=1799355336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=C/suXyjLhubLw1D2fDLze2kpighh3SM0C8zCTz4NW8QDHLTuMVEFXXoStBOca9BwxT
         fp3GUmcmkCm0bxOgHvN8wwu86f4oBtzxODTgNoZWTRap/ZHu6hkSE0SFsRjJ7/+UVxQ6
         GwoAN6KI4XLxWx7wdcOgHR0RZqa4uOduFeq1UulJMEHWmVXuVlX5hplfAxgCOVKNmQRb
         BGwY3sixj/D2brFYtkqcm+Ft2o3Zo8X+gQsd/lblqghu46BqtDhNADPst+HhOy34l9rk
         5Ex3jKLuxZH9VKnkpgaUny2Uu7iiwLTFmu+5bcY9/wKUHLxuq3V3V7cYy5eR1hbIZg+v
         08wg==
X-Forwarded-Encrypted: i=1; AL+hErGj90lgZhYcruFhUohEDXC2+M2tiNfXukR+ardxYK3nW5N2FRNjY5NezDXo6bAPrxBVYiXkRd8V7TaV@vger.kernel.org
X-Gm-Message-State: AB4q+uGCoh/EqZxc4xi2VExTMmH3as33Nvr35F2jQ8p5sw9DCExkaXxK
	UZf6dFMcKydIpZkIPzmB3zk1hz4kXbjYvxW3G7vcT0t/uKFtG7Wg+HPL
X-Gm-Gg: AZFdTZeZRKfztywu/pSba5rK0954bpvLG3KmigWfxvOxfNPlNUJRnRukfur/ygdgAtk
	YtfjKbzyBcaOBp/pxZUtMEMDmxuDeoS5hkdd6KL3FTU0OnFYPDru8ErcXCD7OLg3YNR+bWqQk2R
	3h4zi05uGBg2+5lkVLk6RyZPA99Oi8oBCB5oZifiCaGhu5m9w1qm89H/kqJMb4Ko3C9RKbj4UXJ
	tSllJZb7kxywv2k2TI76XFMhianF3AV/8FAECzUGuPdMPnc5nJV396y5p9vHxGTwVlF3WqbvaVW
	Q363S/z82XBoqfgftbZRNZ7mpOz4VG9hRp40Fhcl3LRc/SqAiBzUUN2ub5wsK57Y9kcel+xjWcU
	WoaoUo1Dzwav/B5dnkDPZuayYd5pEQb/Qvugaw3vvsaQdia7u0XG6nVNdtffPvOYGcaR6F+zhbn
	9ZpLxuJKikZeFJqqxvjj1st7MTmmxFJfXxbsc2nffvzsN1xYI+fkLm5eJzynRXEZo1SELijiLrJ
	pwQ1N3Tp39yy9mHbIkiTwcvBd2KSm/KYc7qMtltgb8SZOmO9vjpgnJCVUcnuqhneDSyyr02Of+i
	t9m+7HWz802rcZTVwQCRvogqRnCjtQ==
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43557286eec.13.1798750536197;
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:35 -0800 (PST)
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
Subject: [PATCH net v9 02/15] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Thu, 31 Dec 2026 12:55:06 -0800
Message-ID: <20261231205519.1376908-3-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

