Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126633;
	b=IULNWE9l/ClXZ5MppwhNLe6W/BZ5/YE+0wiZftIs1xE3L/Yvgx2GN0f7Xc/wh8f8L5IC
	 vF5izwrc1lrpngx3l6l/FXDDpTF7t9Bq1x6JBAhwucmXzM1vHBvJSNjK3rxZXty3B1BMw
	 ZdmXEy/K0m+zN0Gj8H4JnovmNU957M+dKQy31L7DXeIR/DJHyaBg4d/21IRdzQnkX6zFI
	 4OY7gCopYphuKal7PU4s8C3WpUKiQ7KPCiD9KtPZ2bn4ndhII//rreY53TyQFkoaTOiXW
	 N+6W1u9ts5c502E5VGUn1RN6iFUgv1TARCcDpiamwMNk+nZAK/6IWzLY50A8l1hRr0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
	b=hxlCqgAEH8zQ/1iTTWv6VcQrW0aDv4+1lRjV2gyY+7f45ZM4WN+W5KWcacnJi7FU5wCk
	 CYmk43hTg6SQp//2nlckvZYGDuZhPuEf9b0mk/ZiA2+RTIYhKzvCUcILHbFwmpN13Iutn
	 y2mcBKMiIAbQiHIA9PyW/Wcmy29DOvbsSUO4CEw/yO4cZN14THjMXUQ1fBa2GCYsLX6b2
	 MOrdcX0PahYzTrNo4BRF2hvy+gQ+oonxgQwNt9xsWG5Zzp0Je6/V65KxXrZtC3ylKdYCM
	 UaFsxVHvbi09XPczYG+azyxTFvlNvBZ4eDaXtUv09lWpl21Lk/mlevO/Byfa7IcBbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D0C606A31F
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 15:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so15585595e9.1
        for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 07:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126631; x=1798731431; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=BKDCBvaXNXJxulA6ZmEbr+5Mpae62UY0zWVwCd0x0gTq5ffMGkqISfLUICvfbtvcVE
         9XWHo+qg4TDlV7ztMZdJMe6fbgprO8TyKRAAY8Is7ud7p7iEQZIM0bTOz85FxdCCXlUe
         U4Ho0uV2ElcBlMF9HAxfsPc/WcO4Mn4XcXDKvPJNiEwjkKfApoCaAaV0Pmvz1ynU+Hnp
         OuVi5E5Gy/ZjkInpjDvbF87SDeJPdcrfAqb3wDpkAvdqlpUnoVpt8nayXlv+1l5/nVZS
         vLMz2XArHUNrcBP6Y5NQmD0O+6u203jOES/awoRcGV4F+ihSCezbOYIcUPh8xWI8GngR
         kaEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126631; x=1798731431;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=wYzCZWn0HRiMdyOd6czCe4Z3hF8L5nrkFk4huvgui2qRivj5RYPDdsAqHpWS+wsW+O
         Rv7QK12xFemT3R4nNTVEC6DPbdu/21vP9oWiwOStM2gLsonDNMg4LQ9fFXFlbEpA2UiR
         0dKK4BTSQij2urS1FPZlaMzurpmZsxdVPtZGX4/1IcSjY8QMl9A6ijJuYlVPh437S7ZK
         Jq4jEPzo9EPXUXWZYW2KH9LFgUKqXG5xJ+2W9VRcUnmonWvDTpQfzVtRhryA95dnlxh7
         nGMTapRGIf+wWDaHL1akNT6v2XvRZCocpr2+UQqs/4IGnMlqLBVTZva39Y2XmSDWx4/7
         r8NQ==
X-Gm-Message-State: AB4q+uHXTNwdwF+8NUWeky5/SWzU8YATlpNZZCtgOwpxhkuYYSc5iZrq
	aRl7FbUb8dManQfCV0vzAfAhnMBtZjlrvQnFySH+lYlDWG2kOeWpEzKk
X-Gm-Gg: AZFdTZeQr2m0q6UxkKb0qaDdrSg8zEn07wFTgKSk1mvALTTp+8/exQIA9XpYyBr18O7
	Rp8yXuOgQr0z5Zxv3rOi3lPCW9qlPzFAus9kBgxWQIMMbIp5tnE4egm1/O/JCc5dEtmp/3AVkiF
	pZvNbSKTLuwkU0rltGvdjSFkh1iGVGLmGNhulxEAqt11LKU2ZMUGKHQrhQTAZeQrFJGdgeawt7U
	8Yiyu49V2WNWtvlPQNL8Xr9hkuraLXS8apW6Kqo7dkYhccu5w2pmGJOAfOvzr/rMsIIVLfpRrL7
	Iw6ymrtCHVYkOFfxlszIokr6BfPUzlOyp2KBneRSrMePsovYzE10/8O//L0SIelQ8ZiyVTQjwPR
	A84HjcjqUocjEZeNaac/sjFid2dMFcVEpH4lJHspV/bUCKpVe8zLKmhqg2tsgXwoxYCfkmXlYX3
	gCNefhTtc+vcGTYMp6lCU0burBePO6Q7aZOm8U0s66tDGEM8mMjyn9Rv6cUbaqPhQ3r0SW/COQJ
	uASVpcLoZK6CdN4w2jmTcfCHRzFQx8avHf06oCunCbHltbNAWzvFjoxF93EURtShLDEBZS1CTN1
	kQZnaVoiJHrrL62ZyAiVSBL2lduQVUA4qnngOV1MarV7GmAmYW7pBuE3UstAkLY2mt+yVTXhwSe
	0PMcM2dXs1J3hlc0Pgm3IP+gGFw==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr154119795e9.30.1798126631198;
        Thu, 24 Dec 2026 07:37:11 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm417507335e9.14.2026.12.24.07.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:10 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Thu, 24 Dec 2026 16:37:00 +0100
Subject: [PATCH] MIPS: rb532: fix RAM base/size detection
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7bsE269BXokPqWnvQQiMC6e9Jx
 4GZKZA5CWeYmgKJb8lyxApd24Dd17gxiqsMpGjsiDQmM/SEXh4MHNDxxfZC7bxRox2U9wQ1PRN
 X49/Oy/t+S0Y/LmYAAAA=
X-Change-ID: 20261224-rb532-fix-mem-detect-4dfb06c50ff2
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Phil Sutter <n0-1@freewrt.org>, Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The RB532 specific prom_init() function tries to determine the base
address and the size of the available RAM based on the actual value
of DDR controller registers configured by the bootloader. However
instead of using IO accessors for reading the DDR 'base' and the
'mask' registers, it simply casts the remapped IO address of those
registers to a 'phys_addr_t ' type and uses that for calculating the
RAM base and size.

As the result, it always registers a memory block starting at address
0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
wrong.

Change the function to use the readl() IO accessor for reading the
actual register values, so it detects the configured base address and
memory size correctly.

Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/rb532/prom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/rb532/prom.c b/arch/mips/rb532/prom.c
index 8c370eb180ef..e27622b097d2 100644
--- a/arch/mips/rb532/prom.c
+++ b/arch/mips/rb532/prom.c
@@ -113,8 +113,8 @@ void __init prom_init(void)
 		return;
 	}
 
-	ddrbase = (phys_addr_t)&ddr->ddrbase;
-	memsize = (phys_addr_t)&ddr->ddrmask;
+	ddrbase = readl(&ddr->ddrbase);
+	memsize = readl(&ddr->ddrmask);
 	memsize = 0 - memsize;
 
 	prom_setup_cmdline();

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261224-rb532-fix-mem-detect-4dfb06c50ff2

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

