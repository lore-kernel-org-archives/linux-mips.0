Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332877;
	b=HIyhEp1ORSjqPd+zzmnTKZ39ECePt8H4Oah+Qa6JtsGyklWX3oviF6iOAzDV39okC51O
	 1yuV+/GpGAVFojAgNHGEnJmsWmi9w5tac5zFZ5m9NWH9Letkb8JF2vXEcsg/RD738U80G
	 6MMue0qFSv6OaSmuozH6y0yjrB3PYiOwdhRXsNYrkKyi5g7yiFzl5+UQY3df9pSlierxy
	 OnE+qcQONmukmpV2/998sYNE+dsJnnTRT8MRCqrACvNIFqBRc1VGPSicqDCB5PI4lgnrM
	 N5w1zdAlRhG0laKzshrD6npIQk9VkVPBoQu0yC6kHNenZcDPYBLwWqO36Mu7PCdVbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
	b=JslR8olTgw39bO9bDrM+8H7FpyPzO0OwCDMSgLtK8oqQWmndqf5qjjA+hp1pHe7/LGkb
	 M/TQvxRJlTqPYBGVYeWvuF6vWWZksYOhZ0SXR9OBV7/BKvKDqBAVWCbaGES3sf6VGAry+
	 xshbPQYczVU4te7dERHxVBUN9Lm7em4uVkw2kwQxFTqf9PKwVDLFBAUcop/zRF8XL8myj
	 cviP9sTZw23WQn88oR95iNcjPLHnAxqpfanGc+O557FHNmUAxzSihcBGpqj3qwwZIrN/O
	 /weGbidjp7Ku4hAdWTc6hVL6lExbYbzZUqB67ZlrYH7xczNxIqWuclMVW9U1rHCr2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er4NqxMC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5044D606A337
	for <linux-mips@vger.kernel.org>; Thu,  3 Dec 2026 21:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5044D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er4NqxMC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso2258595e9.0
        for <linux-mips@vger.kernel.org>; Thu, 03 Dec 2026 13:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332876; x=1796937676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
        b=er4NqxMCz9wkQh1GI2qmBv8/03iPcD8xxUQ8znrBS7ZYdENEr9GipEtWHfIqkOx6V6
         QYmklK4Q6qsZk1C6JjU8xQFfzRzF05okeSsowNe4qvY5bwijBJYLirWk0fYY6n3a0YQD
         fApkC4U1zhizTcOW86dw18V0jeQHrnHYT08FtlT4al0L65L3bX4majEP9E8NGVoj0wxN
         CsRxjTRruyU0+raI5qs9thLJIYBQXiiLWlx+wl8uLFdUHiN6T3BECdbgyPdl1UfxPwZH
         zZfUlBSUf6Bc8Pmo819NDPWpkwPGJ1cCq/bJ2tS0gWS8lAhWR/JnBnGJPn+axpndH+JF
         NfUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332876; x=1796937676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
        b=cuhopfn2qeFmGqyWJ0Dj492j5V+gKL4cdf7juEIB43VgHd/5jZgLFNO9e2KwFPCYLb
         DnT0haRB/clhbSEH4XAFl+SxIgWR7TmAhCh/hHJS62DtrcaAf1qgXVD67yvBZlcb6kkJ
         40nYWbxIlArATsO8LELJWFOzYmE/jopVQDVfGUd0Oi4s5Y9KJH7JxGLL4HEgtmieLer6
         KjjMDfZufgL801NJ9HpcAmpv4UwCdk7gzGXgyiovtvOXP3Z/l8nKACReuK8JUrq1mjgX
         yDJQ2Pu8n/nnbfbxuz7a7H85WzTDaGRGpTBsdd6H5ruxn2antb7SRASpBgRSWinDWq0P
         yBug==
X-Gm-Message-State: APuU4Z/K3i2gwpPVLmc07G9Cq3U0m+XYWHxQJEQAHQVuHLytgEVDQclY
	4QYibYXqx79dZfGy4XLpB5CFyL1InF/7W/Qx6VpINm0U2ZLRwgRmbTyW
X-Gm-Gg: AZFdTZdzrnRTLxSk4PF/laIDUm51XWhgy8Aq7aZGVeJcuZuVGwuCtfJ902zqd5gWNw9
	fmBEYAuguuo4uFzfsSwZpwySXHfYHpuabRtG409m96mYQtysFlVmAkJ61SD0JxFSstDTj1tFKQa
	DsErXu0hqrLaA/mIPV7niWRqxwJH774QEHp7JNoIrOCcqyaRvHZkUREIApCFy6d5HAc0v94Si4z
	5dnsscxsVjHGmnwI0YDGNBI+e8aU5eBlvmfdI4EDrYwNqJp0Lso3VFNDHcS33TvcAaMY+6IekBJ
	Xn3Jhc6JrCNjiGCbTO5Q+oiei7W7fVh2F6h9iE20HCzycPMvU3ZyAxaLttbdAKx1Vn6xFwuaiQm
	/P8EnHTw/Pb2ZXDFJ9hay7+iwQJeiZ8Pw4LVLufNUz/OfaDMOdd/bxb0M3Pn4gBKodIyz//gTSu
	rC67W3CXDn4XeGQF0a8H6XsHwqYok7cg3450cjZETCcFCUPGewW+kw0PPcYwhCXSZ7YKFQxL/Ii
	V34WkEv2bTlILaUUbZC8ZmI7o5uc8kmdq0W4WyKN93XlIXJ4EFuBIR7WmTvmkSZtJ84s5sjvUmV
	sQq4r/EsqHeaMtKbP/URgElEf3wT15FIFufVIj6E/T3IaAnsetXhyg==
X-Received: by 2002:a05:600c:64c9:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bb88804d1cmr921046505e9.5.1796332875650;
        Thu, 03 Dec 2026 13:21:15 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b6dccsm4177535e9.2.2026.12.03.13.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
Date: Thu,  3 Dec 2026 21:21:14 +0000
Message-ID: <20261203212114.42640-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202131515.3630964-2-orgads@gmail.com>
References: <20261202131515.3630964-2-orgads@gmail.com>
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

sashiko's review asked for a Fixes tag on this patch. The count has
been read before the interfaces are probed since the driver was added:

Fixes: 80ff0fd3ab64 ("Staging: Add octeon-ethernet driver files.")

I can send a v3 with it if that is easier.

Orgad
