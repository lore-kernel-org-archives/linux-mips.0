Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098998;
	b=i3fK5nWDRgN3H7ILYYXgwAGYaxY16BOxubJe00+6hrwUKUkAOinkFJ9MTISAWcC6dhx9
	 hkZFly3e8AMEEB0UYtebWfL6WkWzpBUVh+bKn2qrJNGfZc/1QK+O7Xkv5Qbw3hJpjL7kG
	 pkKmuSzEwKg8WDpiHNDspdk2HVbctKWpjsP1FZ50O9oYAeh7NOX/mILnF4DZV5y3rABW8
	 wdSVQNODCR/D0t0mzUJfYsauOwInmomXKkVIwj02hUanJFUODCIHksQ6eO+Sy/oY9sGsW
	 0HnsGwbxgr4RuAPZA6eiRsbYG4Gw2z4sRMPWAdS0JB7zZ+2tw2YwaA1cu5qqnFi/rog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
	b=KGcrilUwgvif7zM053QQNxlerx7RcqDiFeqcXvlMkQcVDHbpro0AWkF6AolIE7D8608B
	 4vWJSuOuyYhueTFjwtDaOuj45mYyPCxoeaW63AvUlGdem3uSI2pu6S1KjbCz9oliAr6fp
	 y8Her57zHoC07qtd4l9GOgTw8rw9RbOV6dJdgM7Olt85JB6zLEldmDGLLTNfrLZjRkbBE
	 /pMYciiZmbR/Vn02x+qTHELGhY0U+D17c5QMCCjtQixX5gZ/yks94J9r3n+qSY1Epgg6X
	 +Ww6aoZHYCiZasTX06CM4QfMrJJnoEbpDnjjGerbsiJdwOIivDrPx6xzIJlZmq2Y4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDiKxAN8;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7F2606A32E
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 04:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7F2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDiKxAN8
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso59512705e9.0
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 20:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098996; x=1796703796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
        b=YDiKxAN8SknXUEVNzYMn056bcrxsAEFz4rm6VlJO4L51aYWiEXId/smUHfYLKBIunm
         v/AP6x+HTu7zzRlXlHMQHwpXVG19uuSWPCATMl00QgC4NJNzcypLxOmZL2tdxt8tE2Z3
         Z8S7saZtwFL4YgnmNwbdNjVTU8wBnT5LYjdxydCHpMU0LuaHmTDzz/20luRFjvVg5rRK
         QdwH/+MK4OnFVKKHR7psRHtdBmSAwrAj6bDOCYXyGbGX2X77dLrr3cTU9L1c8CEtFOWQ
         0N0PaA+E1AYc/PKhmmgOJYVTgMWO0Gb23Nu7WUfvfrN9CeoVMrDxbV0azvSP+UOZWr3t
         QPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098996; x=1796703796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
        b=EY5etkya/d9YwqC0HaLLOidizsc3IhH5sUW/6Wk3y+zOwkKNFNLzelN5ZUOzqWfHl6
         51yy4BhVhqm9p9E8SEj8P2x1BvxHx7o9cGBUlb5e8lnMQ/K9LP5YlsyUlhZi/+qbVf0o
         fj/OJgXYHyq13flaL3R8Fv4puz82nZTTbibYBQeSQuWWGqxI4vEuZgQ5KIq29shDmSpq
         XAFur3KgGYp95IymjkhtauOB/iOZkryjS15ClnNHys9mWQc81Dyz2mrcmBcIvP1JlJi0
         z78/4Y/LFscmV/VmLzltn53/V1J4FA5FRp2KxqlGQyP0UVl7S4DLECULnmDC+wh9lmyJ
         +e0A==
X-Gm-Message-State: APuU4Z88bN2o87HYWsimntyOnR799r0xdvd0LOObdyqyR2jmdkShA8W3
	biXtBvDu1vZNh0pbTagtNTZrh/HEL6UAvD6NcrSp/CwvC1uM3KgMNnE2
X-Gm-Gg: AZFdTZfUtRLphN6t5jD2MvnvC6rZq6R5WL/8Sl43MNAEnbGHbqcAPOzN9MGTDx7+snu
	vhBohEAmLOTOQ/E8QmsdftnGUuZJH/kev4dhAZUR34UGYkadd8QXRs0MOVafdO+SBJRlJh9Cl+s
	m8+CB0lubViRAgplvc9kxGv84cKrY9r/7KYxiqjRkFwLwDAarU5xb3IjrGMoAQANjbsfhfpzMXR
	tA1qqGVvLKkZqmzrOqlTXeD9y/Q40De6ptOm2P4v7ZSQlKVGSbNlFQq2c00OTvF19sJPXDeY2rC
	Qz7HggITjUXfpQorkf+KFh0Yv8oMvKTRS5A81bCaLpUN/IBaaC2CM3B7aMIH6iYUDcL6P3IPivy
	FHbH2l8uwFY1vgMPmQcwWbj4BoIC65lY2FAY92YLqAI2nAmUxZtMv6rPx2wy1WGsN+zx2y5tOYS
	NO9dOmpP9l6EIC9k3v6Bmd+XzGlyKjgU7bWQaZzVG9rzOAmli3191NVonUphQ64iNKU9qN3jSPF
	pY8nxShcuTub8KWoa63YymExm2NZ1z6Yuh3pssUUwAKKmObvyCxPUoqqmve9K2rQ/GTfi2E52qQ
	63+vKHr+vx1WTz9t5FuB832xA/2R1TbxlmLDQGDXGlxs9dzRxlXV1MYSxHZmeUxBNtnY6YE33yU
	=
X-Received: by 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr749696085e9.19.1796098996148;
        Mon, 30 Nov 2026 20:23:16 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm266360845e9.13.2026.11.30.20.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:23:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH 2/2] MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX
Date: Tue,  1 Dec 2026 04:23:12 +0000
Message-ID: <20261201042313.3010724-3-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201042313.3010724-1-orgads@gmail.com>
References: <20261201042313.3010724-1-orgads@gmail.com>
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

octeon_prune_device_tree() decides from the chip model how many
management ports (MIX), I2C buses (TWSI) and MDIO buses (SMI) of the
built-in device tree to keep. CN66XX has two of each, like CN63XX, but
the three model lists name only CN63XX. On a CN66XX the prune deletes
mix0, mix1, twsi1 and smi1, so /dev/i2c-1 and the second MDIO bus are
gone and no management port is probed.

The vendor SDK kernel registered two MIX ports and two MDIO buses on all
OCTEON II parts and two TWSI buses on CN63XX and CN66XX.

Add CN66XX to the three lists.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel: both TWSI and
both SMI buses probe, /dev/i2c-1 is back, and mgmt0 and mgmt1 exist.
A CN6335 (CN63XX) board is unchanged.

Applies to torvalds/master and mips-next, where this file is the same.
An LLM helped write this patch.

 arch/mips/cavium-octeon/octeon-platform.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/octeon-platform.c b/arch/mips/cavium-octeon/octeon-platform.c
index f53c983..37313dd 100644
--- a/arch/mips/cavium-octeon/octeon-platform.c
+++ b/arch/mips/cavium-octeon/octeon-platform.c
@@ -785,7 +785,8 @@ int __init octeon_prune_device_tree(void)
 		return -EINVAL;
 	}
 
-	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX))
 		max_port = 2;
 	else if (OCTEON_IS_MODEL(OCTEON_CN56XX) || OCTEON_IS_MODEL(OCTEON_CN68XX))
 		max_port = 1;
@@ -831,6 +832,7 @@ int __init octeon_prune_device_tree(void)
 	/* I2C */
 	if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN68XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
@@ -863,6 +865,7 @@ int __init octeon_prune_device_tree(void)
 		max_port = 4;
 	else if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
 	else
-- 
2.47.0

