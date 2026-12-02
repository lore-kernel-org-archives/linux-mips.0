Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217319;
	b=Po3+e3z/HcyUehmOzIfu+f0BHF1qV/Y6HfRHoF7vgVl3LDd6/v8d3bXlC2oKzwzRbvtL
	 DupX/STgtczC3Bbu835+lrCJI2GpMewBD2DQmt5kO6bwsvUmg/LGAPQCN9c6AI1yVhhmK
	 181mpVBTBMR4WezLKHSsTqhGc4aDRvAvN6KDb+JDUFki1UN3C202BqNl7TjCba4PhBB6G
	 +6ywe5spw+aYHSOSg/UYkAEkyajl4my1FwUaCTCzTv88+bSaMXsXNxOF6hS9wYSO/DV2P
	 Y5iWoy5N6yJzNbXWonxTHLY8Bjq+pao+/Rpt+eE0TA4L4GWVu2jenYcuTYDCn70oUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
	b=JtMN+ZRkUJLDwg/HT28HJGjdWTT5cGvw7k+4pigpEGgW3xivJeD2+B7iOFFGBXT85pKR
	 VqPejCsIrE94dLRfjAtJvYxMjOKYZP+VHqOPNWg95cKO3yx/0kUYpWmEFOuVroeMuEbCn
	 1vV7tXWDIu88OZfrCaZMOjOV+Co5XpG0olt1VkJgJjGp7Or+exYW8sXi1kTL+yf7SFEzb
	 MaS9lPikVc8M06H6RNQcHBqlZdveg7Xj/bQFaNPcZUoKv1udFfhiE+l7WOh1PNzDmpBtL
	 FTYphCmFeGAL5rdS02CfhEGTXEOynRj4BibfzE5NdCt/vLTF1m92eWZOJstlrwiWNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwxWtkHp;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E87A606A323
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 13:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E87A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwxWtkHp
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso132384685e9.1
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 05:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217318; x=1796822118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
        b=RwxWtkHpbM8hFxsdZ3ZEus1KhonltKEkevVSUl9O8AkMEU+8kG2anxaHZvcFhlruDd
         Wm/dfbgN93moZ7wV4lCDgadGPO83j+hFvSpC46qTpi22bkvFoUSxN4DZ0YS6DCpQhTML
         NXnN7mjBNANYHP0ytQPZQxNf3fVdV7aQJ6AjqYkODVJgIIKtYsqpBZYVflBqiYkoTuKu
         4h6wRerNwARCcrnOauGPg3izqON1fmaH4nQOeXGyOjh8axHU9F2gKAdHFHJzh9lmH1Vg
         SoF3xHtDud4c0TNfXDWiynHR2LfxoMvf6UzXsQkDbSmkOsfQtv6LOGkHT9tVNZxt3jnN
         M/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217318; x=1796822118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
        b=rk6uOcxYsTACAcz+2cPL3KS6HlwUJDGNov7vEPpq9Q5+KSjzf1s57uovRVX46/ngis
         5Y11Y/sUbwUH4hnIsAR6I/554K1lx4i3C2mPGtAEyiEIcPBckg0Ky9ER3KxSwEWTJGI+
         RnEt7p6DVUzTSvk3UJ7kiOjArmFdD9rQpaUP90ehnD9K5S0QCdQeUQABT2qpUvxGauiT
         vmTC4T3n9UWC/U9WzJeNgZsWQ9E3dF8L5KLgyA+MZCxQuYSyS/Qy/v18HiOiVCyfhiil
         NJgvSF8zcAcBpAYeNHLEBDFt4bFFjNi8iR9F7aGcGtN1pU9RRsQGAzeGGqMKMbXi98yH
         1UwA==
X-Gm-Message-State: APuU4Z8VzgMSGuB2Lla3LaoWymokats4WXa7twwvRJIEXjtMGthvHuhh
	fyFGzts9U8npRVuUb84wcvqJuunI1+hEWVyWVFx6BMhItolZSfi9oy3H
X-Gm-Gg: AZFdTZdBng2GjlRCFksP5nGInaXHVGSP7uPD3d3mr9icvEfnE2b7VYnSGi6GByxwPx9
	fm4R+23BY57TBzr1WQPGY97uuFnkBJKl3clXb9ld6QvRv0z2R3J43XS1nEqYSvOWFIiTJG+l3WF
	vrzFCcGIg62fXLM9EulN9TpLgSY0D0Bm+EE8XB8lrqVUIyXKMpegihqwO7l4wEYl7c6ZrLhHrFN
	8erJdB4FICeH2IYL6ALFk7i80cUio4EiE8bo9synQBCCBEYwT8eFtV7vv+rtQDStJbYgDxnBNB6
	lJ7KkLkdZ1Xk4A8w9c2BJCvvBOJeeWiMHjDOE22Ujz8ZIFmBLTmtbsT9fPlqyFo0CKd7Kuw5CDS
	07+sfF0Z2uYSPfInG5aupHNH51RDljaGdrWD5VGiFmTAVkRyPeVP7a8u+WYWogRWlDPV4CDZRw8
	I2DuiXiczC0BJAhkKH3Rk5fIEfDZBj/E2ytl9TtPHsmpcmlEOU4K3iGVZ/XTzWBNk0hSWlPLEUn
	ZrxQJPfkXykyx/+KQFrJTXu7nN3RP4mzzq3cQFZsEbS5bHaTu1rb3ytjFKMVnNcRFYwCvCSWoby
	TqikoWrxwtu+UnPyGw9B+uC3/ZTnfrZUj3yYYYkMylJ4ilgV3JeyXQ==
X-Received: by 2002:a05:600c:4f4b:b0:49f:fd2d:23c7 with SMTP id 5b1f17b1804b1-4bb888226c0mr994472265e9.27.1796217317771;
        Wed, 02 Dec 2026 05:15:17 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm676358975e9.3.2026.12.02.05.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:17 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2 0/2] MIPS: OCTEON: PKO_REG_QUEUE_MODE on CN63XX and CN66XX
Date: Wed,  2 Dec 2026 13:15:13 +0000
Message-ID: <20261202131515.3630964-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

cvmx_pko_initialize_global() sizes the PKO's local command storage from
the number of queues in use. It leaves CN63XX and CN66XX out, and it
counts the queues before the interfaces are probed.

1/2 takes the count from the fixed queue map, which does not depend on
the probe.

2/2 adds CN63XX and CN66XX. Without it, the PKO on a CN6635 (CN66XX)
stopped sending under heavy load.

Changes since v1:
https://lore.kernel.org/r/20261201042313.3010724-1-orgads@gmail.com
- v1 1/2 is now two patches; the count fix (1/2) is new.
- v1 2/2, the device-tree prune fix, is unrelated and is sent on its
  own.

Applies to torvalds/master and mips-next, where this file is unchanged.
An LLM helped write these patches.

Orgad Shaneh (2):
  MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
  MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

-- 
2.53.0

