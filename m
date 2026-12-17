Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535808;
	b=W1rAefTUR/8BD4697fA+HtrrHppncz/fqNfIM7si/jcj/rhZdUPx+mR6OEAE1udWfRXz
	 QmfoEmEpOw1EhHVUAh0aMNwkQ1UaI3SHU6BC9jko6X+SGO2A9a8f6EestNv51ovgVTevd
	 LdgeuOGYsox0wH77faFk5iD402cl1/zyI3GTPPKGcrZ3KVQVFfrDRRvwm2xNW61E4Xt3I
	 zRdEAERVWlb3Qe8UufaH05V2IWmxecjIRfRztg4jbYHFT3P3Of86YVJq2mCLSce57vted
	 4F4G2F1FFx6dCvrxYyypM1Sh6JDcbuwo/Go9PQkENjNT5z1gZt1Db+vO2ImNAR4GqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
	b=WFOPoAmy+hU5LfWwrv08HuOwqfcNAo/UKk/XmZxKAvxbZFC8bEb6vvomie4pGS9ksbXu
	 ocHLScxOHtVXmSZ2RC1q9YCCMnGRzcVXYYSzl4HhfYOL3Qt2njmWUH5WfHHbGt3pTHjLF
	 gXSTPqHA7EBh7Dus7T/yKiDcJ1+0rC0+IVThsCi2W2058FYZFInYgoqJy3R6r5JYi4EXM
	 zs7xSW9NiAFnqQfLHGEby74yoDA9Mj3/cXimItXkvQ0ANz8IlhfydDP16hlt9UNUrCdPn
	 A5slg2AQU4jQJ/K8wtwTCpNDBYjWHeT+bM3D8EqhixRgGQuCQlUgzex4DpHqNRo3ujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83605606A6BD
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 19:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83605606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so1435763a12.0
        for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 11:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535800; x=1798140600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=chHFnHS7MztOd/NJbJI8WBsjpR4mlIsdeglvZwVvTYnto13TOX7/AVN8fEN82Yp1vg
         B17PVP/KDs49+qmj9fsNDakmAc+SU9rJA4PVIySBsYiBEoELGdyccaZA+h0u5kgXOfo6
         fFQ226GLYx6IAdtqpWYdbb+ZsKgmif4VZWXWK2MEfjkYullIqypX4X9YV5wPE5WdFujg
         +yudru5xiahkUjUY/7zgHVqQTGtF1z0mMlxWYmCCTDJsAk/KL7Utpz1bo0FNEY6CEcEM
         RXy3Znn/WthLqw5luPlGVRxkPAE2ZVjL4XJLWaClEL3hdIUvNimbWhE0n0KPB4sFXIQg
         XciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535800; x=1798140600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=x1DXMj0kXoRfoT8SCDbcdvYzSq1jtg6NmFW3gs3g0COTSmbNga1Lmpzo9LGbtVc+KV
         5ZKBOj9pxRGTn4if2Pcb4T1npFlrFypnKi3VfNlNwCZRQGfwlI32k9rz702ePzIuxp4z
         soJhKB5+NbSAFaUOsDL9jZJsdSO2iN6qYlrL2GF3P7pnHY6wPn7fontZpcU523SclQ6Q
         2LsJHaURa53Y/LqmQZJdcSCzzYzDkNzFKimAw000OtgL5Mvp5tCXr/fg48hNrold5ScT
         e4GXPhD1UyFbywCIuaoIUvi/PkuFH1KyHF6Yldtg2NdTkuXgLRMi1T5ba/lSdgjh7IDZ
         7Rag==
X-Forwarded-Encrypted: i=1; AL+hErFuJFTeB9Be4zKVLFIxb7Bn5JfGlfJ9Wjqn+u1Js7Rk2u2qKyPi8N4+GsSH02xnHOU/G95P1IQaIlcO@vger.kernel.org
X-Gm-Message-State: AB4q+uGZHw2E0pxW3M5BNlGfDRf+6It0Cao/SLgQWdxpNJxjA9/r37zI
	TBUMc7EQPHWr03SX+NSMMrasP3ZnBjy8lyQA9ryP6mF8AcnJE6bWp1Ac
X-Gm-Gg: AZFdTZeIMgwckxxEUFRh+8jKJ4ADeDy3mMy0twPt3XLVwn4618xeB+z6B7/0WPOdf6y
	QuMg1Oy7H2UGLa8Xp0mAiAMpUcne/A4fAZZwApqsA1UAxBH9uU4fU+XlTXy7LEPZH+zO72OCGBd
	Wjl5c4YKgGwsfIGcMiDn1UruGZ17NP2Lw6hKimlRjLm/ygXMfjvlYpAYAqHhLlkPlk8CQ8Pxbze
	YxOcZc0myBmhc4G11ihhsRr7xI5d7p6hSOiVE5gNxViCkEoJsoyFF1gWwLINDLv+Ovda8AY0ZJG
	zQDW31ItY6ot5nIUOq5ZsYvk30RjzgnuGyuflvwtsA0/TGT6DaEumiDvUb7KTqD8OuQJo1MywX3
	06brRFamnrRA+dS81USiwBadMvH50U2K2TAS3NtAN04+wN0i3FS9eDv5LJ+VbPpL+6Z/nA7j7nE
	qrMrqt1QsWX1yVdRrYLEsVQTqWJxOXwGKY6HYanP8WHk1USmOL9TP44vTb6oas+plclJsHVhAKX
	MK3CvXbYQR7q6Zceyf2Ep2K9M/OQzCOJ50jWMwWHeiCqhCecbrEoNFCexldvTwOC61q5PXKEwIq
	vKu4wFF/dPgFbuqblkfyTIja8BXjIhQo1ytSVKSUKqMSJgsB2aN1Q57F3Okpt5S0V3rXKNqZ2KT
	YGprIXBULd/kdvZAinCteg+CkCvHsFDnYFoPl79F/Yowei692mFTfkgLMeFv84Q==
X-Received: by 2002:a05:6402:c891:20b0:6c4:dcc9:4b97 with SMTP id 4fb4d7f45d1cf-6cb35b4d31dmr1346733a12.45.1797535799669;
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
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
Subject: [PATCH 2/2] MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0
Date: Thu, 17 Dec 2026 22:30:26 +0300
Message-ID: <20261217193026.24565-3-GermanAizek@yandex.ru>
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

On MediaTek xHCI controllers, each IMOD counter tick is 8x the xHCI
specification (2000 ns instead of 250 ns), so the driver default
imod_interval of 5000 ns configures IR0_IMOD = 0x14 (20 ticks), imposing
a 40 us hardware delay per interrupt.

For synchronous USB 3.0 Mass Storage (BOT) transfers on MT7621, where
each SCSI command exchanges sequential CBW/Data/CSW phases, interrupt
moderation cannot coalesce interrupts (IRQ count stays identical) and
instead adds latency to every transfer phase.

Setting imod-interval-ns = <0> on the MT7621 xHCI node eliminates this
40 us per-IRQ delay without modifying the driver default for other
MediaTek SoCs.

Measured on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1
flash drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 107.07 MB/s
  - Direct file read (64 MiB, bs=64k):    59.83 -> 92.21 MB/s (+54%)
  - Direct file read (16 MiB, bs=4k):     8.76 -> 12.51 MB/s (+43%)
  - Direct file write (256 MiB, bs=1M):   58.61 -> 77.00 MB/s (1st, +31%)
  - Direct file write (64 MiB, bs=64k):   9.89 -> 17.52 MB/s (+77%)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/boot/dts/ralink/mt7621.dtsi b/arch/mips/boot/dts/ralink/mt7621.dtsi
index 0704eab4a80b..c6ebdeff6571 100644
--- a/arch/mips/boot/dts/ralink/mt7621.dtsi
+++ b/arch/mips/boot/dts/ralink/mt7621.dtsi
@@ -333,6 +333,8 @@ usb: usb@1e1c0000 {
 
 		interrupt-parent = <&gic>;
 		interrupts = <GIC_SHARED 22 IRQ_TYPE_LEVEL_HIGH>;
+
+		imod-interval-ns = <0>;
 	};
 
 	gic: interrupt-controller@1fbc0000 {
-- 
2.55.0

