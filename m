Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123140;
	b=RfcZDF5aCCVdL5B7Vh5ngxTlHzs0zujIFhOnaq3+hs3JBBCHuqZeRRjcLcmmw4ZOeBLV
	 PWn+ijyIErCaO3DZgHajHBybnkkP6ME4zngEkzmUqDN2wkZouHDBXFp5DPA1aXfpOQ4Yj
	 F4WhshmH3uLiwRY2Zs2mwjKNkGUImZfEKQdhf7ji4/j33/6GbRTw7vJnYcqCA/YE/vqRC
	 p3fwnizOgX4MpMF3Fith0wPcBKyAl4b7R0GRcEQbS6UW65qtYM8tsbvPmuk4M/hk7rv2P
	 zokSwNJdbkyiNJknXemyVS/Nb0OW5OMWSQDOmtdC9gtcV5O2Hy+sNPZ9haX8FNaYTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123140;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=I8wZA7kCtrBPfJvb4+td18wuDtvS8oAC2Ew4iUjuhqw=;
	b=jZa0usEOXg3TqjDRiInSsAGqdRechJ7plIWme9QpOI5zbZhKu+nkUVxVVeFYSgvN2mAY
	 T6r8cN0Rh7qNJcCkxeHHSpklGjOHZAtzTr8OFDa4h93f/aURkFielXiZkZU7yGuF1OR73
	 i81TAW4VFdHpj0KXupcapQL4g2A/vlvyjay3zSKDO3VPZcae4F9KsfZwq2Rsmd/HfrZZ6
	 5QfbIDJf+kzX732AZu1GGw0ArSCZBLzgAVwL3RiAlsdN+veca3s3QMFbp4XsBoo1RCK/9
	 M1RV1FMHERfDr2FymgQJ5zB67MMtSxeoTY+G5mwzwuQAqL5JBrN/D6vB70e1O9ZR9WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cdqix441;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF22606A31A
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 11:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cdqix441
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AFE8B1A188F;
	Tue,  1 Dec 2026 11:05:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85896603CB;
	Tue,  1 Dec 2026 11:05:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33A2D11EA148E;
	Tue, 01 Dec 2026 12:05:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796123137; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=I8wZA7kCtrBPfJvb4+td18wuDtvS8oAC2Ew4iUjuhqw=;
	b=Cdqix441znie9zbW5peja/0lldUVXP8LI58SgfcDl0ELdrSANppPRjxygRsPb8P4VYApnk
	5LjmMPO23cHHAtd5kZg+8fLMVQNRV1fH7ZezOqAX+oMndYk7BDs92BT6sidXM4z6qsz59g
	P3whz17l4o9QxqpAii53mqEWCj0nclF1lLvESo0oW6KX6jwo6DC8glgRYSvmXG8TcXMDCO
	4650VZWfidZjc8UOxjcDDUnYhngZe/kPtqSNQ0rmbS7ZudbObuS/d9sH29FNUkS2pF9Mpg
	tddiMRNo5LkQhT00Mp1182qr5WWuZwbY8JuDoE3049BTK6jKV+QXj1fdBDTmCQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Tue, 01 Dec 2026 12:05:35 +0100
Subject: [PATCH] mips: drop redundant 'bool' in 'config EYEQ'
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-mips-kconfig-fix-v1-1-e0318c1f5aaa@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAP6pDmsC/yXMQQqEMAyF4atI1gZsQEGvIrOoNdUoVmmcQRDvb
 h2X34P3n6AchRWa7ITIP1FZQ4LJM3CjDQOj9MlABVWGCoOLbIqzW4OXAb0cWFnytbdUct9Bum2
 R0/xPtp/X+u0mdvvTgeu6AchlfnJ0AAAA
X-Change-ID: 20261201-mips-kconfig-fix-6a2f9fa25edb
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Cc: linux-mips@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 stable+noautosel@kernel.org, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Drop a stray '<tab>bool' line. It is parsed successfully because its
type is the same as 'config EYEQ'.

Fixes: 101bd58fde10 ("MIPS: Add support for Mobileye EyeQ5")
Cc: stable+noautosel@kernel.org # no need to backport; it fixes nothing
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index dac3ec5120a3..fbbce4398a08 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -661,8 +661,6 @@ config EYEQ
 	help
 	  Select this to build a kernel supporting EyeQ SoC from Mobileye.
 
-	bool
-
 config MACH_NINTENDO64
 	bool "Nintendo 64 console"
 	select CEVT_R4K

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-mips-kconfig-fix-6a2f9fa25edb

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

