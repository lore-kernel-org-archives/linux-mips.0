Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785777;
	b=pHEW5PfI2vSAWyTb6rWg+X1XFt3cCK73r2HjGuiDLoJpVvfxlFDjYOUvFqqrAsx3gH2l
	 BlnEg2JXzilz5WVahSDufRqiSpBLMA3CuqZgSvytLahtzzH7HM3YlBHdWnuI1bM7g+511
	 mcXnHDNI8VGC8Nt0BiyRA1wO4+BWLV/09pmNCBryr/vdxLA7jGxjXHAGZxBiB9+aj72Ij
	 dqk/ZAgq8gTka+Gm9CLyxWvSMxqMg8HjfxWTLyufd7AA0CoKOmAGzfSOyA0XX7sCnvXQr
	 Rp96PcOLltiEdeMk8ngFx1A8gerKQl8RKsnSfdiXa2RFCe0uGiiz6tbryHJJxYdWwgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0Qgs5BP58YmtVYaj0Ex9UOKSaR9vkFbYdxXGfCS0F3U=;
	b=gp5gV+Th9umyAKLZCTCJaF+JiqmShWx/JQi/5wgsSkLpr49MJgYI6VjyRlfrhNHnDz1p
	 v1n+VAky+c6kN4q/yNq57zq58U+8NgMLGU8mn8tvfilq1UnClhJBKPsZXTzaoZDEfcmL3
	 XeTyizrDMwCybdn7DHiv8VXLd8xyvs3ot7U/LCyPTikHZENksXIPsLzJJBuVeOMgWzfHg
	 4LXwiuxfcWmkcIN0ylZ8P1Ja/Ft7XRfm4CtYZOiZ8yNu3lApVBA/uY/DOckUGOis++P3Z
	 +yKVGphRcidRqd8E45FOkHU17Du0fL396NNBgXGCMB7NjDoehtD4WX4jXo/k7its4wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQa2VI9w;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85499606A31A
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 16:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85499606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQa2VI9w
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so509225eec.1
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 08:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785777; x=1798390577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Qgs5BP58YmtVYaj0Ex9UOKSaR9vkFbYdxXGfCS0F3U=;
        b=hQa2VI9w2s+ib55En4wTPjMUEYLxELfeJS8oEbKBIz43PBZ6awfUJEbXi25hSnMQgQ
         vwtykEFvcfQVwrTm9zNMC5ptbH0VfRJlanZE8kR4iftfOl1qsfUkUSS1XqyHhxBNZTtv
         dmEqOCyGk/11uqX1kZ95qwYET+C8z7Am2g19/mgmTvEaYRUaCstBzYyanz+advk7UHJr
         uk2QQP1CRRJFipuuSh8dLLF/YcGvX1ErSLDri1ylxgfo4eNXdTx9m67cLbjSokcLLsNo
         AokHocmqqvtS8OpahbMaJqu96lO/1kTaZ9qcChNjvzG/1E8drMR6VLgrxUNeWf3tDKNN
         54yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785777; x=1798390577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Qgs5BP58YmtVYaj0Ex9UOKSaR9vkFbYdxXGfCS0F3U=;
        b=2w3J8hOylaIEY138YvscXarpogsHo2s7U+RvlEpF0az9gQypSfwU/tJ/gg762DoNTY
         2OfL/khwm/iEAWUzC3hftwoyQ8cvrMm4nj/Fkjok3VJHSIwUxGJuziv6oHbUEPOxeTbY
         qlTxsLaPKLHYI7miJow1FCmW3rV1OZ8z0LY96BuNYhpFl1ZxLJvVBPXWpyt1gBXR5XKR
         fLwfnWEvclxfhqSzzmOuzOsWQPdYim6BkIfi8/R2ibaMreE41L0Ju+8vsBFoWiYhHK05
         +EUR0Rb3/kIesdAnMBA+wRkzOSHe6QQGRKpj/T7MJhaEvwZs1RHpZJMUAJ7sZReq+/5g
         pdXA==
X-Gm-Message-State: AB4q+uE0pcSHTp+mVMjiF2z86osOXWYt0WR+ILaq4+8LUewUdVVG0muy
	LSHOJC5KGK0lIH1ZILbDjk/iwu7qpULxzMuaiLR2lEZVSZm0LKQ8W+cBxwFfqw==
X-Gm-Gg: AZFdTZcrpglxwdcAhLI0XFidY2CWmhcLzEGGlOO/oQ7ZRatozb6BvEBSNt1iTcguyP/
	h80WYyuNcAj9MTQwLCZWP5u9mA7Yp6Oa0IArgfYEyiDj7j7GSV0HZ/GSA49xDWaDNkturfszNqy
	b8hhHkDliPirvzdATSgfxW7ROToR5rdR3T7r/AuMtX3ze9fMkmCRHcdqSKPbhHHUMJB+TvC9jAO
	cC35ZuiQdhRUVth06d2OxsSPE9UwKLejiC3+55EK8tmdSN/dnV8zXBdt/rL5ccDOepVvUg9vwX5
	qAAx/Tpfzv9pQQuiwoBLnZVKjWzd+4OpeQjQEhxWnVlSyRemxTrqj4IOhBdyIRrUiWxkBX/Jtu7
	i3TNZ6VaWSLP/0jotLcyovOTaQz7aunNvAtK3NmCKa0Ocf5vWmjXQvSSp6TQVUNyXwZgi2j+JfY
	4UoGlFSL2xhePQYcOB+l5HNgFoyd/lAM8l3RNk6RzgrOzkXtf8rpGV/VUK/N83bmM1kqkLK57+r
	kUWBKLAwYeEAUIxIvyhZ90x8HDIfDrYqbtrQjcB8Ad9EduJFXnrjPwN88EPWWrFvoZXrOIZcsXq
	solCyHjazPbSiiMOjZNR3NK6aM4M1w==
X-Received: by 2002:a05:701b:450e:20b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c1be238082mr4794444c88.3.1797785776493;
        Sun, 20 Dec 2026 08:56:16 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:15 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>
Subject: [PATCH 0/3] MIPS: More generic headers conversions
Date: Sun, 20 Dec 2026 08:54:33 -0800
Message-ID: <20261220165444.2601479-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This patch series does additional generic headers conversions for
MIPS: module.h compat.h and compat-signal.h.

Florian Fainelli (3):
  MIPS: Use the generic ELF definitions in asm/module.h
  MIPS: Use the generic compat signal set definitions
  MIPS: Use the generic compat signal set helpers directly

 arch/mips/include/asm/compat-signal.h | 29 ---------------------------
 arch/mips/include/asm/compat.h        |  4 ----
 arch/mips/include/asm/module.h        | 19 +-----------------
 arch/mips/kernel/linux32.c            |  1 -
 arch/mips/kernel/signal32.c           |  4 ++--
 arch/mips/kernel/signal_n32.c         |  5 ++---
 arch/mips/kernel/signal_o32.c         | 10 ++++-----
 7 files changed, 10 insertions(+), 62 deletions(-)
 delete mode 100644 arch/mips/include/asm/compat-signal.h

-- 
2.53.0

