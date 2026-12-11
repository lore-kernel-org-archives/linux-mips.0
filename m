Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957175;
	b=WVr4wDdUFcSFsP/6HRxeAa6VHJ2gIbnhy1hcKRsZzmdhlkGuUwWB4oxwPyrGz/wrzOyW
	 aVpcaCgGXWaH6Yy2jr9TStbY7hOSvozJZSssVcgmuGKHRVEp3oTSxTQKPM58OMulGw6rU
	 WffIxPNksse0PM4Cv41cbsIjRQ+GrDiPPku0V0yfHpM+sIb6BPpQ6GSPMS/TFk5FgExLa
	 YMBLOYXZxM/pFInBrr5sTreuz5V5HkoaJzgWRATtmOOxOFpsqYJRbdRDgoqEthoIoRTE9
	 F6jwx2Ntk5uNJ6EEpThei3Wt1rsYTd1EQfX08jSaeLqw0L45uRQgBt2pFiTNjtPNM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
	b=CrHfj+PChA/baVDmN9AHeKNli5HTPKmK1ZzMCD5gr72ddhITC1iknTLt+V5LnsOtT+fn
	 ZO0MNdLHPaAyEmWHQOTWDlNyakCDWp6jH4kkXhaGhZdna4tI1FDarrED6LtQL7gOncguh
	 HozO30aJa9swcPgGwyFhslxPDndYPiGznVLZ92xAxOJpSF880BxFvSetxrx4Dj1MeWr5Q
	 bu/biqPhAt8MAZclV5QFbRa1IcC8z4mMDLuPDfY58tzPHRM++jAWS6d2/KG50P7Yv85XA
	 NTw08mHLpSny+b5FptY2z2fBKEPkLh0iKh5BKbGXHfc15L1GlvQhuz6up4nPG4AVacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661F7606A327
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 02:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so164639a91.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 18:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957175; x=1797561975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=rexXke6f56TsOWlpoi7HsOH7Y5X1OtZApgMEW4G+SHwgdXYTfWlH3K/ch0qaF1bgYy
         HeJ7g+xTTZGdx0s357QGI8GvZFeljywAZHneNUG2TqTeuL/UrK/MXp5g8dIUS7XKV3Vb
         DCGUf/FRNAK9vwCyVnDTNCotHdrdEwXBrtH7xBfrhGTBmPXR4Xh6xy6desjudfuFF+sA
         Vy5/BULzv0s1i+Twc3xCJr+vzFxJ1wHoaQkrzeKllgvhEJOs0FSylacHyNMbARKhWECK
         V/tq6NLBwoXW7eRref06zIiC7cswe86twTCnWP73vDkcWrN0wNDHe/BxqUPctAJHxMzJ
         PhmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957175; x=1797561975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=qSUICr7c/4nUC1SruUNQQzRRp+oQCcYAWQZ3UovsnL0bRcQdlWUKA9I9F43kXB0xLM
         nc4oS5eGMWK7dlVhR3eg98I36JDHa2O93TKrHDgEowHb+FwZeEx4Jt14vfH30M4p9mq2
         +s4U5qnn/eY+vscqnkZrEtKzmmpGHF/WmWHaIqzheO/EKB3hBi+fZmoWLFUziNY+dOtt
         qyaVz9ngyUb1Kgs4C/nbpHJadOGV0+ZO+qjThDl1syx+L/xfvVm9cS4zv1yX7RkUaKhe
         MEpP539F25ovjVprZYPovfe3/4ZAiSzfsS3cforCMW8/ES2341LOMNhZ1Azu6RfRvSXm
         RPQg==
X-Forwarded-Encrypted: i=1; AL+hErFDawtRfgLK+EEvTnUcXJeg3rLCC6XPVF38oUfEAT6nQsKy+8/OU8lkXkH0Qma150dHW+qzrrCcyfPd@vger.kernel.org
X-Gm-Message-State: AB4q+uEMBjBc4NPAyrOlwEx45LbG9PfUqMNNmtwjRScXnc1Jpp3mEt/O
	fhwk2mf4jg/pq77l2j1I3i5+SnFto+2hAWboHQietlpCrZzSn+aLQCy+
X-Gm-Gg: AZFdTZfzFe09O0VPcDdT8dbXjR0F0vUasVOtlxWJt7ZsO42xUTJHjAq/vhwK/j23XBG
	t/khnepeBsQqJc5PnEBEnixwDpGDhLhsAYdefMu/xGDu6RZtlPyfbElY2VBis9PeLSrqh3Tx00+
	Tq2gm3gv6+GRKWwbSp1gxBK/UwHyPEtghW0jqIjDUG+zf0Tbr26Cdbx8gMGupFMYARcsgI2IcKc
	7uaM3eS1hBagqbBkKykI7opP682KDLIf1S5S13YGbHnY0HJD2WvwFiXj8Z7pFjBRF1DXK1NdC6R
	gRsWpN1g7o8DEBZ3kU/ZA9MoA+UAVJcJF14HiVnVgOGVnjeP12u6TKAM2KHZqZ/zAyAQrtQHMOf
	B9OldPXDCWHBl1214YMUffVgv6tDYdSyXL3Ay0yy+J4lA2Y0fHBnVSnhtMUkvBeZgtRoYwWURbD
	k1bgJCloLUSQoWuNCrigDl6WwuFj+vXaPds57L+sMo5RAhNIvXH01ugTaJajnfo3B6/2B1rVyk1
	NKNTwuBbYIIbgNEq3EgVORpuo59GGOj+Tpwh2vFUK9HJhNvdrQVu5XyFnkWXY3HWvXgn0R+q7wb
	6XozfpidIEcM7FOqoQhEkcnlqYjvHUphvymb9yHF94c=
X-Received: by 2002:a17:90b:4b8d:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b8ba7e989cmr972212a91.35.1796957174638;
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([195.86.215.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm822557a91.1.2026.12.10.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: stable@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 10:46:02 +0800
Message-ID: <20261211024602.514080-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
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
Cc: <stable@vger.kernel.org> # v4.20+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Link: https://lore.kernel.org/all/20261210100914.417267-1-shanshanzhang711@gmail.com/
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

