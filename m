Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750548;
	b=dLdwZYsLYZtqbYMPcoJ+YwFEHNegI2BOwTtIpthQPzd7VvsYzl8sZEEg90e1oMMfzvOY
	 B0xxYjDK3uAksKa02Y0dLwrFe7MQDozZ+V0csOZ6+BTXq3CwsflOxxcZMBnGtsLIPiend
	 i1L0urDC86WYPp3mwVirn1z1KrMo2v7v7PhDoZjoc7DnZX181rLcI/0QYSDBqyfbCwf9b
	 jsG7dd/MBSjrwm8JNeYmbUGEvEmNbOAWsnFLzeXeN8hRM3EC574ycs0t2B1eFXigaYw40
	 8NrbCs90gTe4xmrr4/H0LL4nQrTw/4wH4J8mPIklI1EwHriNQZwNxh0ARN1htN11R9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
	b=fcjoe2zmVl0vgyCJa2ZseE7iiltR6IdydiMYKSFSNqq2qm/rwQ+eEOojMvAJnpC4joAq
	 VJ5+DOq9UzB45pFkWeOK6LxvAnxcza5KqYzNzI8PYbdsAFyMcHevrASQps5TjK7q8JFe3
	 z0MvRlSEavkVl8r3JgjSHDua7JEf7pvyxjfOQK6YZVL9FvtIbu7WnuSqlMnbj64skyQg3
	 Q23MktrFUjC9+jZ8rIDSfe9Z8ViKpjN8mxI+tf6tnBP4U3YJFZMHGOTsmSO97eFQrUB4T
	 tfDrZ/DxAIHLYEZHvgWNLX2OoFIxQjKKxloIk1pJFeJS3KG6DHOvWHAFLWLJLBH+HXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nmNL/QV9";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE7E60A3821
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE7E60A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmNL/QV9
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d1f92f073so4879351eec.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750547; x=1799355347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=nmNL/QV9wJtC+7hi8uhBLdTqDt++Cu5M+p1BeePcIhDyqsrN0g02pp3kKGL2M6tcXY
         FljyudC37PWwf/JSyuDsVYYIE7wxAZXe7c26odhBezg2b+/xZeuukkokZa34P741xx8I
         eFUz9QLPza8Mqq29W/mAhNbSVyDzuZRfcaI4aijEn7A4EN9JwMmD6fGBju3ULesMeL9A
         LClGzHefEQkGqa0TpYNR68johVcOu3s7XIJhaYAtLTHDsOUKGZgpa9IiJY8pfURcQOJz
         mIj1Peb+bYFPYuOQsyaIH/pNgu2DhDuf0AZedr4jmlgqLjsZzbFm6NFXH87OPupT3rkV
         ntHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750547; x=1799355347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=N5KROsehuepoh/YjTda5+jIsH99VZb3LRzeXnKWWous9ZWJbJ+KAwUBy5++5RneNTf
         Ny8mF21qIzCNVHVAzsjq4XYuLpKkfkKMTyiy0UKRDIuHotmeM4jP/3YSCE4ItDfs2i5U
         RbnQdVElNBgj9ySAsHKe+tdDzSrqs/HbZaapX4kGDUM+Dtb+Chf77ZLfETfoJiz+M5PX
         +r8ovYfzhQ5ulrdYoSGJfveIolkQLOp0gijZRI0RbzzB0WaUBaUc29wpPeDKHvJGfC47
         GXqN0abj0GZJbatmoyyVF9oOJ12X270kNniobH8BqZIe8wCa3zHap0N9jykCcOfrK9+N
         jMJQ==
X-Forwarded-Encrypted: i=1; AL+hErFIOAXretJcqcTEXgY2DC6zEDdjWdl2EtKELwCwY7vIgKrb7DeQC52HTD+Qyhpo528GMDJ3p6KUhXuj@vger.kernel.org
X-Gm-Message-State: AB4q+uGqVza/alG0mCt453/smC5CBklW6KSBKyy04b5deS9yboqSq1Pj
	AuRlzJm6iYAf6UZcu4Ql1ZM4vRGERHNSTLaqYrVSVLHRltY4Q0+5juP4
X-Gm-Gg: AZFdTZc0LbRAwdjqlQi6lIbLLmk5YIXsqRfFU1eLEa+fX0WrqzyDWD/mNZtNKBmt90c
	/cfjIlu7BSEQ6ywMBPbTTIJaoVnwWvit4aTQxKP5+aykFIpZxT+QxIY1wrpOAdCfpgWbvm7YdUH
	Jxr6yG6NSLBpwR/Eb82kAIh50AnTNaBaViMIOoss8hu41j1cgMnY56Z6WyD3+nFwYFwV1Y27ze1
	gTXbvBr3cfJ+voGVCT/Z1jylxEzdsiicGqUS+aaKe1zA2G3pVtTgy8Nrs09DKrIN+CMbqjiMzOU
	X70WwEVxPg5+/Ag1RceUqOm11I7Xs8mxY6zFfqU4/fh+alGNuPqQo6a2O/IbADBiTMWtkJrNu0U
	I70PDm78e1Ip+/Z0erMd0DCfEAitSc9Tu20VGe7Udad2qwxEuEVD0NmtOiSlFekzLd3aFQwgLhH
	6YZy49Vs6b5tlXyQ9CTwIY2NJ05hIuMwP6HFS1/IbwgdkF/3dxQq5zmwlANnOWSTNNc6hVPTBiU
	SktXSiRFG8Z1lA4HOLaHE/NNrSwewRr2gX0czRBIBR57v1U0Xdng7fyPKIsTsdbxaN6Dt9BDLAc
	IKFuVUve9s5U88TUTtXbC2hXojHRX9w6Ys58GtMVOBvg7Tdszr4=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr23095388eec.9.1798750547398;
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:46 -0800 (PST)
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
Subject: [PATCH net v9 08/15] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Thu, 31 Dec 2026 12:55:12 -0800
Message-ID: <20261231205519.1376908-9-f.fainelli@gmail.com>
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

The MAC DMA engine updates each receive descriptor's address as it
transfers data. Clearing the descriptor control bits during reset does
not restore the buffer's starting address.

au1000_init() only set RX_DMA_ENABLE on the address left in the
descriptor. After closing and reopening the interface, a receive could
therefore start partway through its buffer and overwrite memory beyond
the allocation.

Reload each RX descriptor from rx_db_inuse before enabling it, as the
receive completion path already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index f72b4af3aaf3..3ec130d1e47f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -727,7 +727,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

