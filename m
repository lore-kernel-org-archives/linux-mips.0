Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472975;
	b=dRL4r+JkhODSomgcvsmpkwxR0FP5tCtdX2flrkYYDvsgcqZLgn0G8p26h7Lw7zX20blq
	 2H6ReVUp2CuYbPIH2Ekkz+wvgrqpD+zVRddlKsw5W2xQkq5ResO5eXy86r1PU5FkHd20z
	 Pn1+qB2/plNiCBjVfgbS+aWgH7rzpmIOZF+AyCIHFk2Aru+ECsv9Isa3WOb5Fuysw1/cp
	 3/dluA4wcK0pEcHOI3lQFIUJquSyVxT2Ztkdqe1TG3ScP+55rTtK15uYYx/WWQ+yPWVX6
	 I/pqs9rZgM18AsDNXOPwaQqFadFJ4N0A+bttX+OZjfoP7oDuM3lKsacj+G88sXe1Bhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
	b=ohJRXeohwYalsVzkMzTTXQ+mIUUs3Tovt9kZQpB3SMQwDVG7RIGqgyGt0Z1UOeZ6dmbr
	 rjP2bslyEwiCCH0OYTI3I56nF0+8lb2C02WvJPdQD9mbYQ0KKAY7mweCYEA3pBCko2BV9
	 robGE5zCTfZ7NJ8Zg4d/Ge6HirUs5oLul859gwH1So7D7BmWaOpnhA9zzQmb8xKXn4pVA
	 FPQoYdYfX34R/Af8jA990HcpilvZhOz7ZhF5SjA9PMJ0x4P9o1czmbzpEJx+GWphFa3Vz
	 hjA5o5A8XRfxpdr/aUZIKNYgJMe30ZpifZu33s0rwpGxkouYHz+cUpGS8c/g5amgSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM8j3pxO;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088E3606A31F
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM8j3pxO
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1647210f8f.3
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 07:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798472973; x=1799077773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
        b=MM8j3pxOC8cPWZJzcyg5hSMvOOP3CY+HxRXcxMaKKrReVk/mW4CyYoH6CZmT1kyRVG
         zscV+Eq0wYkMC+tJ3Xtb5D7bns4BSCWolkPhquImh5whJU/sj/gn49ET1zq+o/m0v3RQ
         FK/v1ICUVv1IlI/I2YvLav5BfFhy5VU1UGV9/8/+mZE5cJaaLvHzwXl80q6oEFJzt58E
         JQZrffUzHb1GX/fAabZxDgvdh3rrk87a53CzLIm4QgrFrTNtfqsE2u024alkFwBBUE+J
         dX6DEwys4bhyEh2er6/mY+rTPXB2ab1GZRY4C/7RAykmK+dGZHwMjNgsf+oE9vmBmGaG
         75dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472973; x=1799077773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
        b=f8X2lWfGoWWFjMcpmP1yE0W57yKMBBCNZIJ0pqDNyGmS2Hw2zCyYoi4atY9xamD1aJ
         XjKC0huPjeXJ6SW4MAXckvAi9/In0mO1UAMbdXgXa14y2hV9yzm2Uzs+pomZf9zX6hKp
         z5a0BDeqxbvnqdkZxtxvl2JMB/eMz9IGBBQP70fePsb6mY78Svt+xNlC7eTepZOy5PyC
         xtg8YU97E/rSO/E79mwU/o6BkIh3dleMLcS0ivv86Npgt6y1mWZncMLOWPQH2BavzMlG
         7zbeXCznIfPlM4k6tw6L8qu7MRi98KhDbISyU2QUZU82h/wB5V8ZY0+w/iWW9V41Dkwb
         qb1g==
X-Gm-Message-State: AB4q+uFqZ5Oxi/jUVYlMfDNBG3VmXOhjEwsACbU+1iy3UN30bmdOgZbt
	ZfEvu8/R2c8sjQxgxlZ7xnlszvg01lJjBvM/0/bJvCpO97wyK0wC19AV
X-Gm-Gg: AZFdTZfoT3WoyXSN9ea1IhJOQOP3nXgg4lRgzHbZa4cGx7HKRI/xm2Nt+m1/LHAqPOw
	nYqFUJ3am/MgiUUe6hiAKj4gNKGNYo6YG0x5ige/VVlnr4t9OLxSLMC/C+gZV5GP1mpSdWa5tqf
	w/2c8AJ3tYhf3IVMJtT52+c39IPBKPxlgl8LyJY8YXZ1FxLm0wE170MotJQlnOC3BN+lS1paWaO
	CQ0g3Xj/sgz/zQBAofNwIM2JQos5zVBMv3AtXVqVDf03eKEzogs8Mbqn/o1rWjTPmjEtbqxsZEz
	Kc0/o/WKY0tYoYpvt0mhNQm0ETCi81mJC+jivFkpudFcixtHMNnRVN9R+GRWy/+pIOC0JWYWP3l
	Hq4DMP5hWDrPBkCSPqgTvKzMRrO4Lc6ml25v3PN8/7do2lGJqil3ksut1gm/V5+uEiToQLFZzFq
	d0lzdbPY+hF5poSIZE1jCf59LzQknaDfuWPCX2wxDbpgT8fLD/te7zMIY7chnunY5rX9dX0f29m
	KeRHqV9RtYIhRLvBtpEymnYQXm4SJ6lvqnxhyc1BdW6KXLrczLDFpVFMWqSyYPA+zhr4JqPdpn9
	hi2iwrdwjPlZmvl9f1jSAVRZCfT5TK6ArnFuUFMnJ4cvGzRCF9pRVSKAtHHk21jGk6P4/vLZ3Bq
	JlN37
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr31853574f8f.49.1798472973265;
        Mon, 28 Dec 2026 07:49:33 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm54301816f8f.38.2026.12.28.07.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:49:32 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 28 Dec 2026 16:49:26 +0100
Subject: [PATCH] MIPS: rb532: add early printk support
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
Message-Id: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQpAQBCA4VfRnE0xLPIqcsAOJlqalUje3eb4H
 f7/Ac8q7KGOHlA+xcvmAtI4gmHu3MQoNhgooSIlqlB7kxFyp+uNu4o7FiTTFza3Q2kShhDuyqN
 c/7Rp3/cDZJQhf2QAAAA=
X-Change-ID: 20261228-rb532-early-printk-25b6d4dc750e
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Enable early printk support on the RB532 platform by utilizing the
generic 8250 code. Although the platform is quite old, yet having
early messages can help to debug early boot problems.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/Kconfig      | 2 ++
 arch/mips/rb532/prom.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..8be642c4fd08 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -1024,6 +1024,7 @@ config MIKROTIK_RB532
 	select HAVE_PCI
 	select IRQ_MIPS_CPU
 	select SYS_HAS_CPU_MIPS32_R1
+	select SYS_HAS_EARLY_PRINTK
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_LITTLE_ENDIAN
 	select SWAP_IO_SPACE
@@ -1031,6 +1032,7 @@ config MIKROTIK_RB532
 	select GPIOLIB
 	select GPIOLIB_LEGACY
 	select MIPS_L1_CACHE_SHIFT_4
+	select USE_GENERIC_EARLY_PRINTK_8250
 	help
 	  Support the Mikrotik(tm) RouterBoard 532 series,
 	  based on the IDT RC32434 SoC.
diff --git a/arch/mips/rb532/prom.c b/arch/mips/rb532/prom.c
index 8c370eb180ef..5dfc82a5c56d 100644
--- a/arch/mips/rb532/prom.c
+++ b/arch/mips/rb532/prom.c
@@ -122,4 +122,6 @@ void __init prom_init(void)
 	/* give all RAM to boot allocator,
 	 * except for the first 0x400 and the last 0x200 bytes */
 	memblock_add(ddrbase + 0x400, memsize - 0x600);
+
+	setup_8250_early_printk_port(CKSEG1ADDR(REGBASE + UART0BASE), 2, 0);
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261228-rb532-early-printk-25b6d4dc750e

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

