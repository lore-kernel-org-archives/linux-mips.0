Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633962;
	b=0KFx8JzBHiUeV6D+kQKiygRKbmXpRL8aQxqWblniG8U+sWN03DtJ3XAFt7gMC2rER1QG
	 MhU4VXNboEMC4+EVIt1bHzyNGc77hiz5fonHlfrqCHu3rkkYeVJQBWbQZUP7FeMHrjpG+
	 4MDiblwH4oSV2NtBUBMgrJX4nJ5lfhda4ROXXroC8Fv342N5SzoWgIOVDlqr3n0nmV3/e
	 JaL2IT5rgCAYIz9EZ06gQrP7PnachmZughjpO1ycrb6UKYHCaGWC91asCy8ptW8caVDHd
	 9AytoYtz+351qC7RnJvOcMYNiLSDYdq5wiDhmoRXBiI+oFHYD+/QXDZXZKYyUPYl0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
	b=JIlm2QN80lFVSeji0b0ylmqTzZzllZpg0yqg3vgwJNuRahw6109KABxb+R52ngI3l7o8
	 9LsZwVSsYFrYEYe0J4vhs/yW/IR49JqMMG0Syn06C6B2VOvXjpALucwQip7w0A1dSOs2j
	 fzYhlpFJALOjvSY6Nk//Bodn7sWC97ZHn/Ja4OgR23zXEZfZ705O+UQA3MIqVB52x1dhB
	 sTxTFfZWjXPhydy+YiOctust3aYYaZhacN8MOMBaG6xvfc951S78nbMjuJh4srkN/m62K
	 3qs6Qj2+yXWlorNlw7PAP/QDdggqWyLGp3mo42b4FUD9LTMpIFDqqi1IXy0bT0GsaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87355606A31F
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87355606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so1035475a12.1
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633962; x=1797238762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=jIFe9S4XxwtHT/5egkUoMxFBfVhm9nQOtoKNTwAj3h1HjN+Rt0AogGai+si+HmowVN
         vuxq+SqhXpb8EW+8ljFZnzgbJbxxryS/afoKygugQcslxlecXQRRAL4AsW3VQ1noPGJr
         IIKyEiQhFnf8/cqHoZOVdxi5mfTwZrf39ITuRKzV0d6Z+EYwG/qbCit2ymItubfS0LlM
         FQEeQ6DCEiV65dU6JIzNsAlaTvk4L8y8SBYzMazbAgzQRrI9HKilwzwSX1mylOP0rR3d
         rieGPv3tU3EREp3w5iwHi0ZKWzzMdH7JulOy+GAlKSGhNpFsPjDDdZFfTKN8fBh2xSs9
         /snA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633962; x=1797238762;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=TEmJAUXcgBN06rJni9w3wQOape7uSyTVnA+gctIJS06lyaidzN8y+aVexKgFnxkW/q
         oW1Ut3wImFZpF7KAuM7Y0U/vQkINChExssPvnN62absJlekv3P5oNbg0lejtfaJ8bbCv
         a9L1DD7Z2Odl0goITiLjVjc64JdtKV7XKGZGY1TaS/rofqILiIc5T27I3/AQdde56igZ
         k3R28X01i0jmvxjdLPWTmpihDCM1B+8jPACH2Sbx/TeAdMS2fO15afiVX8ioIfXry/Gi
         2gWhhlOQbv+DGtq5+iPNdTmIWQ0WO2GgU8S77UuCqOjDpL45dn5rVodladZ4ihn1DIEB
         UfPA==
X-Forwarded-Encrypted: i=1; AL+hErHO9JncUEVTlx1OaKRZhxf77QrHsccQiPwCIwEg+T9Aa5Egt2Ilh7BZIYa4rtbUT5zely9jWaugvyxm@vger.kernel.org
X-Gm-Message-State: AB4q+uG4cqmEYBc+fo0z3RkYBrWpUgInABkr4yZZo2WThU7Sdp4CSsvt
	coQ12Stez6jbdGu5mGvag2lvsMH613nGkZTpeQqCHla4bWwHPZt32xnq7yOGkg==
X-Gm-Gg: AZFdTZfKsN0sBj9X3b3pxYNN0OivfKUsgLYs1/jSeJAP6ugERG7sGFVLBd0pRaTAJAg
	Bw9gY4JHufWGtcWYfRaXtxPdTDvIhbTjjm8x3LgngcAMGFTchtx0eGaP95CqjYv3EZr3VmzN3zN
	43wRPnCRCkio/FVoovw4SCyGbRXenlvsZUkEjYtPnOz9zI7nl4uTkGsuQNzSsBYCoXYeaIPANLN
	nyQEdbO8P6BOP8z5yNPwlJmP2KGVeNC9XKIEqZEkkJy63N1IOjGzeQtIu3KW5KB7Yn+Y+o5XCV5
	ieyYWnpahRXX6xhXh48hTDi6xopJEBn5fnlT0ACPWKWvl9NAtbFzaWN7ey5o7ApyM6gAjgw+mFY
	ZR5XyMAl5DjLdKpuqLFttQH2RS+ksR5W6D/bGRPK6n4bAVy6SBx7eWttX1hgs2wKXazmyMZ/DME
	bgCPhLETaeAT4FKhVdy6BURe06v3773vHqcIzvwfOE5XYTbFdHMyitjordggqn+MqK6u17VK3NF
	jZqCOnKHkFXfR0ZpzdED2Ok4kKy5m8CrvzQ95vktYG2hhIFo02QOewfS8qtVoDTbyV9wwj2n8qL
	r7EdEU9FTaQrPPvH8H3JtaZDkvaMmeMtU9Ozi17qVfIogKMkE64=
X-Received: by 2002:a17:90b:4b0d:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b5cbcbe490mr9526442a91.37.1796633961694;
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
Received: from loongson_v3_cover_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e2802c7af8sm758407b3a.16.2026.12.07.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] dmaengine: loongson1: fix empty lli_list handling
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.4617208337571372786@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_prep_slave_sg() builds a descriptor with an empty lli_list for a
zero-length request, and ls1x_dma_issue_pending() then dereferences the
first entry of that empty list with list_first_entry(). The first patch
rejects the zero-length request and the second makes issue_pending()
tolerate an empty list.

v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Simplify the commit message.

Wang Haoran (2):
  dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
  dmaengine: loongson1: guard issue_pending against empty lli_list

 drivers/dma/loongson/loongson1-apb-dma.c | 8 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)
