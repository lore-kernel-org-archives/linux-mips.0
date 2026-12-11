Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977103;
	b=E33PxfiYq03Owd8V6yHY8nJx5tGaQXzxVWrwFluI6iV1YniCKEztYMocNaHLp5b/Ebj/
	 NSj21UIgsbfLbiAuMA7dV38BqLqgk7VKKQ3JivSrap46r4Lv+Yk/ZvxpCJjtbmfuYVaDb
	 YFzM7NGxwj811UK+c6tjuO+h4MxuJujD41AjZpVbssNXLd/3RdoubxYgYpeWgj+4jQCo5
	 Mey56/abklMqeP0wHnOw5tLxYPC6OoKgQedP3svEtbxCrtHJQrUzFfP7ViosR/6EGbLsr
	 0qyFE1YFpfAmM7xLFhhzdum28ZpGQ716hL6hq6q+7JAplkZ8tV9K4sscBO5fnlpRunA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
	b=akxMfwrjYqZ8jlvxZXkov3W+mhkGWR3xVVCRIyCjzeCTjNnTJCQiAZEephl5qkvZSA3z
	 ecuRZNLBPd6q4fKNaWo1AsWFMlGzpi9imIDNQR8S6NKwj3rq0EnnVRBqgt28qSIlQTaRB
	 M5USAThCHzg04jnzDwXhvrr9MQDTEN5pXXzBpjh8pCNdpF6lwCpTe9xllh4+A5uJZUoyq
	 pFzRZzUojQ3qSNDTLQ92fGIBQAa+GpTsTMNKqjvrwMjWCw7aYN+RVtsRWnLmChCsSUFX4
	 o9Aki1dpOZQcTlvy/KTVAshHgE5BZAeLy84acKGR82uMJ57bH6WKDvuK8L/BofPNc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E40606A31D
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 08:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so1975715ad.1
        for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 00:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977102; x=1797581902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=Miu8VJUVw+A0fgi/5PAHyg0nfAgLd3cGDiTqI3gZny61GEwZ4nU7vNgHItxpZnhf8f
         VTVkuBaDyuPXhaavAMIhugykpzJGqtRgQ633yULM6sJ/1z22g/P0M4X67Tvmo5n7R1lH
         2+/GDgKiKnXaASl8/VOTPPY/aZl7GTxUkSE8uNgYNgaahjRuLoozjHBEmlcgghB9TBd3
         D/3b7Vw6tBd88ewnSVeg1EAGMcQnPbpSqF6V/DYpi0Wj549XYQyyTQBAQB/NumlmFqVC
         /f/SRUxvQBVmxyT7fay7j6JEso2xIq+1w037JSBUYNp91PF/CWohs5xDXCtCMNVleHRz
         GDmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977102; x=1797581902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=j4WGkWNDoNdnhkqmXhko5SMg6uyL3x48K/ryAFx87wFwY4U32ZHHBW6qGxQT99yhwt
         g+hZzJL4MYDx7P18rD9tj5xH+ajx9joEImUc4mmXb0c/7b0giVQEigDtsR+yBVoPaM0R
         XEdxZxMjCiYB9hom5tHdrU3pFXrQ4EWErMkmsSo8Rzd5KUKck8ZXeLdqvdtUop2wE6RD
         P487iClIdx5bsC/jCNkquCS+TiscdNw7j4yTD8ODdZont/wnXrJVFbnTiAoun33TDWN2
         WUgFx/fJa2vndyzTsmqjtBaJFmWVwdlnbXKD8TJGdVAV3A9i8L0mHbSTH9Us+SDaoX1v
         m8/w==
X-Forwarded-Encrypted: i=1; AL+hErFdMnFAo8i1KaFRJK+mq75ibOUk+6cHa+6RHHfTScxHGY3bllb71l/mRmOqmDjkHROlPh5AckPvRpvN@vger.kernel.org
X-Gm-Message-State: AB4q+uHUqC/Un16GI5sS+8siYQpZi0cDBb9OQSclcPUtSOiyuhA5cMrW
	oqcS4zywg8dLpSHX8wNgT339K+Zqa6yPq3WjKHTQmMAsAIBToYJMX8/8
X-Gm-Gg: AZFdTZddJraC7H4bcq9q/XJXW+p6QLNJEhSOzAkgfnbLvrQ/m2yhscT0jUVyA2NsyZI
	+Uy+Ng2T3NPfX0AaVUILe2RFN49jz/iZncr16fx7bOHuLsXeSSTyP4LiJG7PL9ngcnYPZ8vD7vS
	nMdAl0BjQ4gssxn3pvQd6aDszODet+F/8xosYy5XAc49EHoSVlY52RNHJuhXYlixenH7d1nIfB4
	KgAJCcOzSPVzezjdXEGFAVdGavdJDHGhSPua+OGuAwIy25v0D4LvjV3SLs1+zquIP1sp/TXeaWP
	dxeGvHfGkVfB1Hxr48hryvmnSPK1EzEk5i7ItZon+slorh+1xXIcQ9AlBtNb4BoNCqI7UAfCBGr
	qYaDTq1QopA1ha1d8JcE7ossXnFIQuPYGQeZHJuc7B62UqCw2OR+nLZbQAcf7cbntZJB3tzVKMr
	EV8wvH+R0YzwY77e5J4DnNlaApDl4bBuPiCr/UsPeZV7SbIwCqjP9cnyXx1mnAFdRkqL+DDi73m
	fmzPr+UGt2851c5XaWqct+Sd5VHVOrARGLD9JgBRJplfyr9W4UsBu4VjFMKu4wYtgjG4ZG+uzyJ
	LClPCiQ/Z7F0x8s6I9BVAtAbm+dw+ln61Jx0Ac/1jf9I+mjQ5RqOvBRrUSj3nLQb7KR9Iy4w8Vc
	rXH+99sXsOovYVuVvW2QEYdbmkLmlFPtBtlto87Glx/t+u9UWoNA=
X-Received: by 2002:a17:902:fd90:b0:2e8:e17d:c8c3 with SMTP id d9443c01a7336-2f47bb300dfmr18905165ad.62.1796977102294;
        Fri, 11 Dec 2026 00:18:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm11370715ad.37.2026.12.11.00.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: bartosz.golaszewski@oss.qualcomm.com,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	stable@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 16:18:04 +0800
Message-ID: <20261211081804.560878-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211024602.514080-1-shanshanzhang711@gmail.com>
References: <20261211024602.514080-1-shanshanzhang711@gmail.com>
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
Cc: <stable@vger.kernel.org> # v5.15+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Changes in v3:
- Change the stable tag to v5.15+ because regmap_config.use_raw_spinlock
  was introduced by commit 67021f25d952 ("regmap: teach regmap to use raw
  spinlocks if requested in the config") in v5.15.

Link: https://lore.kernel.org/all/20261211024602.514080-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-262402@kernel.org/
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

