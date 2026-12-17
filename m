Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535809;
	b=ZoABhxLoGcJ8TpcYoMNL4QHUMxfcA+KJ8AyKU7xvDZppA9sKNidurHG71mYJUDTuYXg0
	 N16p5P0ZlPxCLXFfiyAtogS08BCMw+oNiDkt96MlHPHKFJhF1gDVAoTunprOC8Pau3i/J
	 0o5xFJ1wmPAD67UrltxRkoImnyzqY6CcsbYIRTRY/yWajARqdD+ULb3saNNCXuKrmj0xR
	 3IbGTf5OUFt+ftSFwRLMc9wOEKO0mRQEJdon5DGkXD7CWZPeeqiHBYCCDli6+kRTZbIBM
	 2HV2fCnRj1SvxVtH5vIuJmJGc5Z0SKOwRSgF61voOthFaZ5RkD2oaGfNGY7oazqHhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
	b=dZ42O8szk5MY2rVRjsOFzgXkBpdD9l5P+ZxP0/i/PiLRcKueYMPacsSAMt5GdQA7dAeU
	 TgqTYHuU9jHiPezXjSkgiSAPwUW21r1EOpdOaA4S8VAqz3Yh7nmK3AwQf8jsdWToRUddB
	 81zBXtQbsSThwKvdtlH/jsCzgSRbHyqh+6wT3XSLIDXvwo9WcYQhb4csWAMW6sCCpjW3i
	 Uof5q5x7xqNO0C4wxTlDz/YG4cIe8fJVkWbdH9H0x40PZKMWlHySZT4Z7kUKMUs4NP3SH
	 /KKAea7QPjI7SFBJPNSHcF8+zEeKsdHXFW+2VjOI6hiQUQ8wOl7Au+G6s62vMLnruOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC07606A6B0
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 19:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC07606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1474962a12.0
        for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535798; x=1798140598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=Cjj9F9FanYlikzG3X06yGWzCpROAYeOeiOAykfvcHnwrG34iOEZlR+7w/ALV6XmjBL
         oaS/Bz43RYIGuzOPF27BHU0OI9IyMb53mZ6e70J6wM7bCkPOtobUco8M5K71hLqkjwob
         4lCjaVnwyx0PGd4RMMcl4H8GqM2FXNWXVJCevjF6IJLxeXGBJp/reS2BGTrcSeo1Ylw5
         z+rpSFHv02D0Iqb1OaIExd09TPkmIojrXfonmO92ceJ2qzYQbQRMwdQjjA0JNPnMilq9
         efRLzRjAhpk5r3/PjgBEZJDey3fz6p3MAyJQYaZtCPwh6EzMpu7XJuBIJMDnE8HPpaBd
         BPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535798; x=1798140598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=0YV6M94hov6mngQ/Zkc/RqLmQNuciCOmIWRrtFylEceXEuzUtvM8FkRlMkTlFjWvQ5
         rprMo6DcMizu9tA4nYF85SbrYYoAWLuF7ITRvnVRC/lnotrlKQj6SOCcdFhg5opMHOR6
         74A14QC76OzaWf253Wj5f4qrmQOlRJdNJS/DbhgAjvE54Un0wbg5uOUAGHOiy2gxOmMF
         /OnVLpEXDMVU8RLI4w2fSkYPhMdUULr7yBDZV12aj1GQmzAKmdqSGyK0oaiFrCDFLv82
         fRjkxnsQnR07r6afaIk0Cgo2cUEjz2gMgtP//iaO2N5mcuPMcOJpbsG/hAEYH2P7sJT4
         D4JA==
X-Forwarded-Encrypted: i=1; AL+hErG+FXmwwLx8RJNeHhBYx19pdENBOR/xkgaw/Dl6+3Zi+n0CaXriSQY85oFXSI9TWo/UnfXvSwVsQbit@vger.kernel.org
X-Gm-Message-State: AB4q+uEJAJDRsfvpN9bWqtL36OImIqKmDr2czi0udSoHCYiVP4sJ8ABD
	vevYMCZJGUgAseP6Y87GAJLvFng5S9cVma3zsDbefM//nH8ypf0XBxjI
X-Gm-Gg: AZFdTZfMdZrgIJdpL2Yegg6jrV2ZwMmiVYq2+8rEI5GF/EGbT9ByNI6/lK0WtQ0r109
	DBIksilK34fos+7RyeYRQdVN1/7ZdE/nHo5E2FqNd5OEIE0V7+6hseHApGeZQJjaTO78hGDYQ2L
	qTr5s7q1VVT0nCsSSa973MHl0tG2N0q7tUq28AcQX3h42fLFPf6+Mtl3sY6WtECHLsj33xNCtO7
	BMGTyCAz9cT58EJuHkSRAMec4JKWZtWn0IyilThOb4uzTPnWQfRAZXinftn+IW1EPqTuf9B8fSN
	P73ukXhbw8+fXWlh9YhYFm8PUonVbGImgMTBEumoiSuGn4aqR50gfDQtTtd506eBehGlfWJxGFg
	UajwFUdG5Ve0PKiTk92W9IDQX/rKcvsIc8biG8Z9REwYOlreISmwoP472d6bLqjFUqkAvJ3MWEJ
	YJZMCG8DOgDb8Q/tJNhr4xfk0h4HXSCq5UFgFkudx+brrm2Nr5CVYbwIjnlE+VZo51fdf2PBYQq
	B4PSOyxR2T2bexurcYvscYXHjlBoNLvT4riwJVMADk9qKYS/RVe/Y3nYyN4clakBlolY7EEv3BC
	CMlZKE78G3VzE7NhgHNUTvLSxq3+tuq7xgaXm02GJjZQYqGAJ+ow//rPu7r0rdvGLq6UsNrcBzA
	8EphGWUDCgLI2r1nbd6IctQ6tgcAPlw02XKHfrrbP4CltKVr8n72ayS7DbXsbwrn6q+e0ReHYaU
	pKE6vEWUQ=
X-Received: by 2002:a05:6402:1e93:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6cb3548300amr1819828a12.8.1797535797584;
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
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
Subject: [PATCH 0/2] usb: xhci / MT7621: optimize USB 3.0 throughput and latency
Date: Thu, 17 Dec 2026 22:30:24 +0300
Message-ID: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This series optimizes USB 3.0 (xHCI) throughput and latency on MediaTek
MT7621 SoCs without changing compilation flags, disabling features, or
altering block device max_sectors:

1. Avoid two redundant uncached MMIO reads of the ERDP register in
   xhci_update_erst_dequeue() whenever clear_ehb is true (every xHCI
   interrupt handler exit).
2. Set imod-interval-ns = <0> on the MT7621 xHCI DT node, eliminating
   the 40 us hardware interrupt moderation delay per IRQ (due to MTK's
   8x IMOD tick) that stalls synchronous USB 3.0 Mass Storage (BOT)
   command/data/status phases.

Tested on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1 flash
drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 114.41 MB/s (+10.9%)
  - Direct file read (256 MiB, bs=1M):    111.30 -> 116.93 MB/s (+5.1%)
  - Direct file read (64 MiB, bs=64k):     59.83 ->  98.13 MB/s (+64.0%)
  - Direct file read (16 MiB, bs=4k):       8.76 ->  13.39 MB/s (+52.9%)
  - Direct file write (256 MiB, bs=1M):    58.61 ->  77.16 MB/s (+31.6%, 1st run)
  - Direct file write (64 MiB, bs=64k):    12.20 ->  19.65 MB/s (+61.1%, 1st run)

Herman Semenoff (2):
  usb: xhci: avoid unnecessary ERDP register read when clearing EHB
  MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 drivers/usb/host/xhci-ring.c          | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.55.0

