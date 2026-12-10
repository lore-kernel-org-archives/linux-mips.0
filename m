Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897377;
	b=rOiItyU2MdYkUbUxHx39AFzn0BOc/8U6fCe5BYhlQRkrjTk8R0Ws09jhavJ0YZnfLIc2
	 DpPhrUbqJSEgYlcPO8BSFtwMg3tNDCGHMYuUVy71QRImTiK6NBy2lG+ZWMVc3G9CgGBZ/
	 vvaC5eOltl2vH6BlGmzwwMY8vODkaUmyNN/KMM8TSCKijuVnrNfStcqTJv8uHKsKbYqs9
	 XElhf2050BBeLB4LrmYf1b7Xa3NVWPSyoTTgeyRenXviJJix3zbS418Nd9StKwaVFKpuJ
	 UFd47d4H+ROMAOi9iqiH7TBtD2rexrHj42LB24Z72uVhnW32+12PDmufGkJyAl+QHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
	b=Rr55JYx82HQNEKNFbEcvHsPLSiZZWzDTL+RaQwLNx3VQshltzZlnv9mQzTQwiq3GuC0j
	 5Ca+REtSsejcmWEEId0dr7YNsvmB2Gqlo6ZXZ5qY5Y3x7foO07eLu7KpSpqcKjMWp3heV
	 1b1q8V7m00sLI5ktFNiFtmvFkY5WXnoz0dSRVNRNjIxrfFnW4G8gkj4Oiat7TSyERmTZ3
	 bDHb/XGbFXp9TCpSxcWseAL4QOJNmKe7pYzPODm3ObdnXruzbC71e6YMJ8o89Xco9RJ2X
	 GbOyqaqHkLVbUsM5yQ/UkeksNXAlFIi6hxFZvuMvVdbwXhiIF9/2f+8mzRBDtUohP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1X+qgvE;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FCA606A6B0
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 10:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FCA606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1X+qgvE
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso2612373eec.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897365; x=1797502165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=t1X+qgvEjcPLX3ee6pNAj8H/xD12ahQMTmoS6qiu69eWrCqJmqfTWaO64a+8Z/+uXr
         9TXnkX9XNcDjGbJqqh7ZwIKAxB2+Ix84MztR8Vo91oLzHLjYd0FFHMYHAL6/8hPwXXup
         q41HDoqRybNjNGNzgXFOs09m7jjiGz0AXs3pa4l8UtK2iFa7T1MyF52o6mDwmAIFIaFe
         htJMquUPxOIJFy9QaClKUuGnyiJWmvTgWcJ5iVu8AU8Pagv61mG0iWFPh2q4VLNl0CSk
         QrHIjZQ0awxlWBM4BTJqiklQsELE0voQKrzhaP1XH431nqIPwCXsJ5Dfk/Mwp/NMYPvt
         nuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897365; x=1797502165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=I2tBLwZpFfoHK4k7yBPltVUUc412v9dJEjhw64BCQggoazowkI7zcuoawu4d1mCZed
         EXkarm3Uino5XBNAgx2hPBnZRoR/P9odJSLYvDrivLQEgTBizCReSJ0SuRnHN71CbziI
         vm9XQcCN50IVcGyaXHx4ExEcDAEVJIbk+l1aSWTye2i3jU6qXaswNsijNcYa5PwNo8+2
         wExQBTZk1nB9PLii6FBbYA7mCm5pvVuatbHJC/ozRKucIqLgmPiDkTlGB8JeC5vyHnkM
         JjT50eZidHxaSykQi77Dbgkbj05JzevwK5h8zm4eRlYdvzHrFFZk791REc+3H9N7pCGD
         iTdQ==
X-Forwarded-Encrypted: i=1; AL+hErFcE/R5h79NwyWFwZip4yEez0rrTxnycxDXbhOsEU1gsFDh/jAn3GZNG50kywHROR4ObH7aVYeAonJe@vger.kernel.org
X-Gm-Message-State: AB4q+uGhpgfs+m2HarSVsjbN2VjOYxsESSJ2tj4cfBvIjh6OHO5uiE15
	iUhnCpAzHO51AzKcElpidmQ3t5GKre7LAGpHLo1ryLpYK4lYpC8J9DPX
X-Gm-Gg: AZFdTZfOcWN7Qhvpj3Fdf5nK68ZJodRN10SArvnJNdEyIsDC5UScQJky3/1guUB5VaA
	ZIS/XYewMzagNZYOMSFwIB8vg1uZ0BPmiFt/RpJS+okCgufLelxe05+KiWM8D19E4zzkM9KtL0l
	560bzJ/B2J8VKcya7blBz+l/CAKvK3nI9xyUvDkMWX9of2hca3ktEcEHktyqaQ+RMtWyxP6h2YJ
	+FKzODFnoOcoFIJQSo+w52ndYndXU2439e8eCh3uGgNX9m4yuoADSEEdqtOsCquo5643am1J7dp
	Jcrw1vUivePk2et+lnmAGww5oA9LS8mh4dfxpzI5IA8R1dzTuzLjqSD7F99+SR9ltjROGB+L7ip
	+MwH36S1GUXuhnffJB/HNJHat7GyeR/I0+hYPw3faHHg+KUwk+Hja0w1onY6QOYdWsWyg3Ocmuh
	PlC7FV6zud4SSJdab1oSowqbkB9D/mu16ShuHLlJNGVigYbNGCfWoqakn88s+/tWZR/Yhola7Bq
	WOi6bI7LG/z2Byn0DVS55fs/M+X6XEB7dViuWNUuwNpmNDs61h7JCu0JRQp5BN4wW1eCWzOJ2eq
	Qno4tRq7Z1rwhTUBEMp+YjSwG3dHpodihHymWTjb
X-Received: by 2002:a05:7300:a191:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389cc12c9ecmr2979673eec.24.1796897364537;
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm19172661eec.15.2026.12.10.02.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: ingenic: Use raw spinlock for regmap
Date: Thu, 10 Dec 2026 18:09:13 +0800
Message-ID: <20261210100914.417267-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

