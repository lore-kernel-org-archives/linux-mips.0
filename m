Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217323;
	b=4IeR2FSOD1vGu4OOoAqz5x0fEV5UY7FHKnKo+mL2frDIERkh2Yk811PSqs81TK2Prj8s
	 dsKeTVHq0Vulj8E2Ujb7i4kCJlL/Pt25QQ2JTp+oJZG4fpjac/EZ0TE1H48FHlwn2ZSKQ
	 MAmy5IXvJH3vqsVjWbj1rmwU9HhLfm6UvSDVJMIZFIPtz1zKS/zGsKxBXrO+ef4fZyDQp
	 Okfh8mAIRJOOFEGoWQ4qhZRgyy9gqBj9QJQzLwlZ3OSla8pTwZAdw5zZBeg771xhnd86+
	 8vnp1z+JXoa3fmrV+fpfO/494GDEEsQPPXyn/cUnt+wQddDejl//rmiTXC8HWDQh5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
	b=MHFLFPLqQrQVNhYzH5bsV3PX2EIUiJP+UQ747FEteHh+9zlPih+4c6JOHgU0boCyGntR
	 utVWLPga11uvkcgrW89ZpvYyJBYS53800Ww6ycGTSh8RLe8hpb7/3afFdOyFWetLBXjcO
	 4qcSQZFEQ6tIVdGlWxHLnwuucfuGyX9lC0ta7xD4OuciVRa3TIp3n7afGUqbVLGP6fzXI
	 Kkge70n/gUOw6gT4PlgOPAy5Xpuuqg2MOW7E87TKwDAy8VqmNTrWU1W2wt7LrwdonFdKj
	 baCXWjkUaLahepRfYGYNigv52jyQg+s/u9jmcLrQcohiJC33VEKtK7NyJn52gK8XNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFdSWtHq;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B924606A334
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 13:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B924606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFdSWtHq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10856699f8f.1
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 05:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217321; x=1796822121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
        b=mFdSWtHq1/RfBpBe5mtrrMcJnvYQGJ4k8er00YV73yB3Yzi/M2jkhP4NirZGASkJuX
         RsR9pNDtiGgbUIRbv+2M6MWeDh1uG+SMjZirwDunu9Ksm6/j0k6aO/76TSxMynk/5xwi
         N7PrOZDAOhFQugGq7bxhGfEBvV/XrBz7zR0cYH+epg6+HgBRqkL0wz7W5snKHwjXqHus
         0Hzpaxf3BI5v8Fx7wxtyZXmLkCnw7y7qbF7T0jqMUbE8pK6kA4Do1c3O6rps3JS90XVQ
         dB8iRCIV1V2ABMvT+OHFLFsT/jRJ8OYIIlTolvDEbrdRRQbp7jVM6kue9OCtHn+6/+Vd
         EQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217321; x=1796822121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ETF5iPftQO+pizGlGKxfGKYbHhft/WQBx3qLnrw7Jv0=;
        b=UaluvurcR8tYpynk7QeXs0Cyw0fzoyjUW47iwkEf6HQD0qnry+zgysuaKOlCjIvWwZ
         6a1MYdyHO1dU5Dn6uOjOwvmn07ulj2pNGNokoYsZ2wXXSW56KuDCc4cNiohHn9iHnt+j
         YjYdIILxeIrajGQYN4VMAKF9LuQYv7DCsyTx2eZgZv3/e3mjFdDD9tGQe8QYJbKvhSgL
         2CZ02j5Q4MexUaMZpyly47gUYifcSYp93nFU2Z4EcUQrPT67sBA48B0WSi7CngwI61uo
         7+Q30nv+RG8m+2YgkkJ+Kb3E0cHkZpJW5sb3UGnLsyGVbOtSeA2gmcc2aI0mOT8WvJ8/
         oZ/w==
X-Gm-Message-State: APuU4Z8ZzY/eDvQlw6KsedYk4atLGrqdJ+tqAMkp3qtlp0Z56XE81dCa
	fc2PxeG9DrQnEi9VvQojvWLn/ddYZJGFVrATIoY6Ofbl8JKBuB69Dsel8sHR0dgJ
X-Gm-Gg: AZFdTZcuOsB013vu1We7Bo2A+zsDg+RqL9jkrcWkkOVAye8F7z8eJEME0h3zYgl7JE7
	sp/NO4rHugSc0Cqpfm9y/rmeaZysoyFDDvXbKX6AuS+y61iOO5vfoLjqzaxiwiGjsaEQfxwE7D6
	QcWURqg8GE7GNTh0ng7GrSNCLc4y1XxLj198lCvNVU8DUu8ee2v2XcgsqpIczSSmkZN1dFrLzvF
	giCgeJlhTHRumVxUe38PCIevr8AQFeKzCAfymhD8DeTOh3YLksPoC6f1r0oZ6MbTvNkmZz0Xz4Q
	0hGYVkYcLhmlK8yXpHnZ8NxBnBMtsHd+Xf5UDxia11bfOXhbUnlCF1UqM6pchsZg4MTbQeNpfvi
	Lm2phBvEeDaraou1iIqPTRIvLRfMAYpTw/r5R63bXOyeJ6DwjDWRd+auuIB86AwZi7BlJX4La4B
	x6JQuLyF5AXmmV+GS3iTagKliDSYz4TsqOMtjVqcui8HnW05glgbCZGMtDgbs08gtaab7ZIh5N3
	mkR7U92tpGQnKxk946RMYTnp9NeLC3P4mWjzEiL8aiEjXB67Dp8zta3XwCnV09ZWK3dQ1QlPNd2
	Tt3T/kzla7qN3y/puwdtjybs6zrDKraZzca8ulsLi3/WNe+fvAreVg==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr788561565e9.3.1796217320470;
        Wed, 02 Dec 2026 05:15:20 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm676358975e9.3.2026.12.02.05.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:18 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2 2/2] MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
Date: Wed,  2 Dec 2026 13:15:15 +0000
Message-ID: <20261202131515.3630964-3-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202131515.3630964-1-orgads@gmail.com>
References: <20261202131515.3630964-1-orgads@gmail.com>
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

cvmx_pko_initialize_global() sets PKO_REG_QUEUE_MODE only on CN38XX,
CN58XX, CN56XX and CN52XX. On CN63XX and CN66XX it stays 0, and the PKO
splits its local command storage over all 256 queues, 8 words each.

On a CN6635 (CN66XX) the PKO then latched PKO_REG_ERROR[CURRZERO] after
3 to 15 minutes of heavy traffic and stopped sending. With mode 2 (64
queues, 32 words each) the same load ran clean.

The Cavium SDK sets the mode on these chips too, with the same
thresholds.

This needs the previous patch: on CN66XX the last interface has no IPD
port, so the old count would be negative.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2:
- The queue count fix is now the previous patch.
- Shorter commit message.
- v1 was 1/2 of a series with an unrelated device-tree fix, which is
  now sent on its own:
  https://lore.kernel.org/r/20261201042313.3010724-2-orgads@gmail.com

Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel, both patches
applied: the register reads 2, as with v1. With 8 queues per port on
interfaces 0 and 1 (72 queues, a local change) it reads 1, and the load
ran clean. The transmit path that triggered the hang is ours, out of
tree: it hands buffers to the PKO to free, which mainline's
octeon-ethernet does only when it reuses skbs. CN63XX is by inspection
only.

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-pko.c b/arch/mips/cavium-octeon/executive/cvmx-pko.c
index b1b0a8a985d9..6fd5c3a924e5 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-pko.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-pko.c
@@ -208,7 +208,9 @@ void cvmx_pko_initialize_global(void)
 	 */
 	if (OCTEON_IS_MODEL(OCTEON_CN38XX) || OCTEON_IS_MODEL(OCTEON_CN58XX)
 	    || OCTEON_IS_MODEL(OCTEON_CN56XX)
-	    || OCTEON_IS_MODEL(OCTEON_CN52XX)) {
+	    || OCTEON_IS_MODEL(OCTEON_CN52XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN63XX)
+	    || OCTEON_IS_MODEL(OCTEON_CN66XX)) {
 		/*
 		 * This runs before the interfaces are probed, so their
 		 * port counts are still zero here. The queue numbers come
-- 
2.53.0

