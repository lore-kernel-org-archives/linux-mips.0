Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535801;
	b=A5rhfj5GItXoNUj77u0n0DwnilE/HCExhhyxTwWeS8XXMLgo5e2wJUiy/09LXNF4XeWF
	 miqoPANnfssGmtqzdxRcfolmLKRQtSwCyms7RsbXR9BM7BnJ/AhRxookCqleC9K5ldnW1
	 4Lr/k9mI5croVrpKZ+XNwQXep+HktX5l2TB+L4aJPxU++XYeYX0qE2KfJoppGSfWEbian
	 ZC/NWK504Kxhmo6BLcxwACirZgrm00Z9zqC1qoNXo4aNM8cbAQCD1vuvkbJoY1v59oAkm
	 KBKKheZEQB0AFd0J0JnCTdvecVmy9jrzixf7B+/cXLIHiaxly0g5j0QJnXz0tZPtqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
	b=qyML0BMXaM60uuZeegCXZKpkp0EIEjOr2D+il2JT2by3DUlXHz9Kc4HRd+6W2kgTi7et
	 G3A5mkLE2ev4//WioFBauchIbAiYzctrU9iuIhbwe2kKYTU21n7iFYuBXkSrelDgnImvy
	 I2lq6cEAR0DKOoS3oG+ga3Q01Pqpk21gd+QSY8DkLIdGtAr+rwvoCozZPktjVS/+Hr0OI
	 rNHWPRQAOK15wRRFK8HuifI6VCxJpg1mfN0QdEBlRBb9WiCIeqyFxiXFgyuZX5lXIVBzA
	 WVIHI39mKNtP09zSJjQbmbN05ZV18EpWo1y30M4iF7QkYsknoxO2ueZ8I5dU5Na2TfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7884A606A6AD
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 19:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7884A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso209926466b.3
        for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535799; x=1798140599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=olLeC89Tn7d6rXGkqpmPZld43iqRa8wKNKB7HEsKNruFrpq5aFj71GgaaRkDFSlwf3
         Hvwbkfp98DgJU7e6bIFxl0nkOZgIF4GnFKLfnYiUjS6QVtmXdzOpMmBJsIWuTWtNzTXO
         zYNS+tA50bJpQjUYlVuNYuMCEl2CS08PFvPr2CRTNHELhgQX+G5d2gV002Ob9cfyacot
         ou1yMRQcmJguRlRHsuSvDLjFNGuvjgN9uo7DSgCyqXZltrQSzo0N/rvw88dgDHjnN8P0
         HNt+g4Y3SPiRFXDrMWz8FxtL1W/epmn3fgMVTPNk2YFCfVx7cCH9ooU1nhuYMuJurQLg
         oAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535799; x=1798140599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=V7Sjo3j1bd06wx5PpQPn5zU88njJjgUKHOyNHLPFCLPAOPwMtgMq0DYH6VW9gYEmdC
         T38+T9b9T153mzrG/wVkgAII/Bf+kxXM9AlskDfC0LMf+asFAaNeD8/UVdIyI9CfXMGF
         JG6h+5dsNdXS8+iJ2/Ihd7JD5WRuhTMutwMafxuyuf27LP4zLnlMu7DaGYqyy12LwIFs
         9YnDUFoov7jEf6tzJFswc/ZSLFgicJ8qPpkzHPpwq5T7njAC7a1Djpb+3GLDu3hBStNW
         1aWKmaGQfIyLUi66+qNh54lGlSuy4LdpnoG+RYGXYWUqJxIEit0GakAQQw9NpPhJhGcm
         OiyQ==
X-Forwarded-Encrypted: i=1; AL+hErH1rZdYflyw3rryBcSj+FuV4H+114Y5OTDnc2twovNfjAkWjezH1r3FdTkyd1DGXEOsMq/ogjkcTmeZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFDUmOiidkmudeX6ExgFt6mRbZKna6Y+wuy++KA635FOwTCQiZ6
	2+dXH4eb2b+Ezl4nzEP7Ad02X13KYSRx3xQeGLYVIlPNHWMt//bFCTKU
X-Gm-Gg: AZFdTZeX/CqYOoCMbgvuOMJcnvNqFt+p1gQrOrzw0zzHIUy/vwkyZX6uJWS0mu+YXaD
	w2joqYwhb9HqNJb5cM/AdPekTkF9j2Moml5jJulIK4igOyx/PsOfmFIlFNU+eZW88VchbMXH5rN
	jFqmHUKZ1mypjaTMEYsyd1kUpyh5lIJFxN7mH+FLt8qNbZm8/3GfhPl8BN1fQ+My5f7+sMSXlDS
	xkW1nQhiciA0uQlZx/dVMqWCkcRZ4+/zg+F2LxE1dKuaYpgEultCOvleMN+khtnNItw3u/erpTF
	oeE+NEF/NFnZDMpubYr+wVb4uq3w6LdZrLoLynXin9Qn0OzEmcoZFl2qcwEV14pkcl7VKLJ7wKf
	G9WE18yi5i11yxy9yaXezT4Cq/fqgcMACRyMnJi/TgZ2iXYYBG8vqmYoLxvyeI/K7/lpohYpG8w
	1soF9cf2mZ97ahrkRhMkjiASnWamSCmhEzenO2//2QAO9eiULsGOv39JANVYT7xLRyrKXV3twbL
	D6z40CPrpQdRNnmh8Wfd/yJP6ah2LFqNmyhF3EaJ/tRUSpP0CzCCTBqgRWIqnywbOSWzUDuj348
	WjNVrCNwxDsETlQiNQrzFBihy63i8UjJ/GooVHHLX87iih04tSclEuYKpePGM7F8lUN6s5Sj3FX
	MWsgM3n6BFqR2AQSP4X4A/xeejtH6Cure9mNC0fpvX1vghxHM2BVGTtFzynyzVg==
X-Received: by 2002:a17:906:4fd3:b0:c50:8ff9:4f40 with SMTP id a640c23a62f3a-c56a3569ed2mr208982566b.11.1797535798614;
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read when clearing EHB
Date: Thu, 17 Dec 2026 22:30:25 +0300
Message-ID: <20261217193026.24565-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
is currently performed unconditionally at function entry. However, when
clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) ==
(deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
immediately overwritten before writing ERDP.

Skip reading ERDP when clear_ehb is true, avoiding two redundant
uncached MMIO reads on every xHCI interrupt handler exit.

Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
imod-interval-ns=0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
  - Raw sequential read (256 MiB, bs=1M): 107.07 -> 111.87 MB/s
  - Direct file read (64 MiB, bs=64k):    92.21 -> 98.13 MB/s
  - Direct file read (16 MiB, bs=4k):     12.51 -> 13.39 MB/s
  - Direct file write (64 MiB, bs=64k):   17.52 -> 18.54 MB/s

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/host/xhci-ring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index ec278a9f9540..3313104ef5ca 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3048,7 +3048,6 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	u64 temp_64;
 	dma_addr_t deq;
 
-	temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
 	deq = xhci_trb_virt_to_dma(ir->event_ring->deq_seg,
 				   ir->event_ring->dequeue);
 	if (deq == 0)
@@ -3057,8 +3056,11 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	 * Per 4.9.4, Software writes to the ERDP register shall always advance
 	 * the Event Ring Dequeue Pointer value.
 	 */
-	if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK) && !clear_ehb)
-		return;
+	if (!clear_ehb) {
+		temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
+		if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK))
+			return;
+	}
 
 	/* Update HC event ring dequeue pointer */
 	temp_64 = ir->event_ring->deq_seg->num & ERST_DESI_MASK;
-- 
2.55.0

