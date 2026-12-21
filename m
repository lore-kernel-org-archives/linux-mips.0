Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876076;
	b=GxpR460+1pgn9czWfMly90P/T60EI7YjBdd1NSQfo8l7FhFnKdyG5i1rCw8UyUXRWdTe
	 GkFkDM1NZtJf9QR4mwJJfFJes9kM79LFrQA9b2mxi0DybxPbCpY0jld+/GdafFQulcS73
	 DlMN1nzqEoDTvUevYgrYk0s7L3b2cw8Os2fGubWj9WH0k0z785f0/tBsmst/OqT1aE/z6
	 8pLm3W8bYwfSs0dJJ4ta0zdJ/Zrw6ix1p5LB6WFeZYv6ZS+RkPXuGws5gwWG3A0ijI1tL
	 RmOe4K7Q2qI+ytmp0riT0Ls0nYGOJNC4xRG2sx4RAdt+IvfKFOcEXO1Fq8KEPmcD6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
	b=H6v5wRJt3/hEwp/2TPaJHOk5X/9FPN1Jwjwzz6rAMEyaIwDd9Cbn8YFj8eOvLoC3OclH
	 ia5M6cRCKXltF0J0R0SzpkdaALEjJ0/NfX78eS86M0V/oBtT6R72y3D0l7eJseIh7Fwfi
	 Wb7GENKeQ816kBbyRjQKLOcULtycQmUWqAqBRrO6jNBmAkAAtJZ9545+RJGTwBoNidQbd
	 BgxgO5+uyXyUELpg5i7bIzC9XOM/Y1jPIX6F0e48c7LfpgEEcUNsySk+Tlmeq2ppbHyVP
	 BmFXQtrkmhfqTmcwAXaQYMbyItt4lDggY4WP4g6xO89Xcm9Fl9/m3eZFlRIRXrHoQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03KDja7f;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45B9606CB99
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 18:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45B9606CB99
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03KDja7f
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1c00498b978so229506c88.0
        for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 10:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876075; x=1798480875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
        b=03KDja7fcm32Lz8nAFsY1fVNHDJ8VrnovzLwy1Ht9ecJ0Sq3d3IqniQa9Jbl0+ZJQu
         TvbxglxfNDzIhVA+bUNBuVSa8dYUXhAZIfctDnog1qpo2HBZO3NBNa4aYbNbQdcv7F5j
         HFkkHOYTdZ1xcHADt9MKoZdrGAYM2+FbibkVjLu+F8c56up0gubwQi771bzijew+LbaQ
         iXXnyguYqWExnXgapOF1/mEwXpbTVVWgKLC/2rKHnoOUYwIrWW8nVl+CCzSFmnRjEQKf
         3e0hoWTzDl6CXBO194xm5bGk59nceBCsiOjS4sctRC0S2hIRpxJUxoeiP9m6hqL9Fcz9
         EkDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876075; x=1798480875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
        b=oKMK2yJfPGqs25cWqb1nApDkVT+vH54z42i6VICeWVnSXsh8I+5Rvh8e5QYgis2iZp
         wYqmSf4OvC4Txd2LeyecnhpCEvqLeT4lKhsZ7M/CESRUKm1VMtOL2rOiY0mhzn/TMYyu
         1ZLXYvBCyGn2ee/KhsYoNEO+94ksKh1wW6k4l1fClG0P76IBP0nZvZ4cCbPvF+iIq62G
         nNLLaxSLfWF/qUjEe2wAMfwbPlo9YWXqT9D5qdyxBS0JXpJY362DUPV5he/HQMN+4yvt
         a1ojDZLRjWYZg4e6LJlBoEsd2/7c432srmGgRh75M3WgG4FdB1gtpknzuwyfWMjhmJY9
         h4QA==
X-Gm-Message-State: AB4q+uFpxZQjYC4ggXBcaeAOQ//yHnu/J/xgXjlalo77nCbff6qdS26P
	7gq6Dw5uhfSzkLzD3TMXXocBuNjm3C8yffuED6We1gE2Z5fP675xMPMtKNITfQ==
X-Gm-Gg: AZFdTZcn6dzZ5c+xXICWPpWK2czu9nCKffE3SCGyTLT5RKUGCw+1II8u8BmrNjWJ7M7
	3MuRSAXVRv7DXoVlxzLohQYoPSBEoCqcDNXpiTJ8e7PlWP46mb9i9t3hlTFC/OwCOW97HtjimZS
	uLNP0QFL6QAKuBheEM4NocTUXmIukEeQ7G2OOLNvvBS95P/pGhp0ZZvfvplvgsuiVsHHVRC4J4Z
	lS66TWf/ACSU0pFOfgRpf/Z8LHDV6oja5Nu2MIvL67ztdM3YmrcqoYJIXmRvmnknjpVkbzC4jKj
	OpRyv0ga1dgytuXLaj1yICkwNLceNuRv1cfV9em5qS2Bl1ZaGpKcs19DvKo1Gk4jusVmh/MDO1V
	k2niiOrpArEEhGODdouZllYhPVy1yH+unR4kWdgm4WDZc3se5OM5DjEjN4OqIb21ZKJCLa4HkMc
	ZCEG5VG9A92xncciKDrLYnh6+MVFpUXu3rpBfQqpFu2rGkjDW/s8YJwTlOVewybsQ9seXvvng5o
	zJu2HqXU3xhbtyemu9WoxYLDWPNh2J8hGQkVHx9iDfw2BPhoFoZq3uL2bwFoBYTbVWh/2yNB/2j
	xv9Uid+kluaMzrvdKNAlsdAvGoIlkw==
X-Received: by 2002:a05:7023:e4b:20b0:1c4:8bae:3c88 with SMTP id a92af1059eb24-1c8b5463ab3mr666970c88.4.1797876074468;
        Mon, 21 Dec 2026 10:01:14 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:13 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 0/3] MIPS: More generic headers conversions
Date: Mon, 21 Dec 2026 10:00:56 -0800
Message-ID: <20261221180103.2650564-1-f.fainelli@gmail.com>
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

Changes in v2:

- added missing Signed-off-by for all patches
- added Philippe's Reviewed-by to patch #1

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

