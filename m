Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459321;
	b=qzRZb0hrnoze0JSXRVNLtPpv/NCZkLonRRz0TIeNvymTVnLjvqm6HTp41VG7/2gdaxFe
	 2Z2AmvDu28K5KDt1T14iE2oOTAdxL0gJ3LjDE4cbS9xlU6IDOu2TvrrPLBYCsTtRyycTc
	 L2a3oV/DB583rdMXclWW9O0knwH5uyI96kMVhOxkhWnktQAMHM1/4Lx69ma8ZaSoEHHzA
	 x5JW6pwWj9HbyF50mmT879QANvfjyKpKSWQJW0rDSZBbtjkJ8/EYn6eqi52aEGMh191nI
	 jg/AWJW8GqPtQMBbLCrmieQn6mg3ou6QA9rQxulRQbS/sAzHUp92mPm3U+Pdx/z5tQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
	b=BEx9ZHYzuyXba66uypMVZTHyFASz7DAmhUknPhZWzN42AgS0s7A6gCUf2RBkplxVXx0K
	 qUqZXj4tJY+V6QA6GxyFAfUPSqRTPL9hLC74BBRq6InhG7UIvkZEsNka1dGkFIxvv5AfU
	 PiOB1IwheCZ/YavU4zzWdXxhcjuoFGgTgN+pFiV+u+a2novGsKr/oKPEwjimzspWIVnAm
	 2WAjaHbg5I4e4ZgJL9ms3rNeHJxHkyInHTgsKG4y6x0xeOatSZ/MUAdANsOjayvBkXjeU
	 wwuhWT7i/BJrjhe0BTD7FUM2QqteQB0sWU14K9M8+AUwkNJhNxquT6+4J4WODB6136g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF29606A6A8
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 12:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF29606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso47231335e9.3
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 04:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459320; x=1799064120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=c6lyYGIX4k6O3aD6KOBnfZUr7PGy1kMXj4T4R1JMMEQUlKAImTZl9SkI35CY1ra7sr
         H0irA5cuULFaUpJ3rVv24ua32TlsWzYuq+Tq5jiOpAEoyz7en/bcDQjCuel2GoOSdkKA
         oDqwF8rx46UNDVJJ7XZTWC7bODkUvmOWKo1rYnBOpfHE30c63GJ55pNvq3FQtzXfHvDa
         Z9BrWafG1uWqDsMP5cKzQPuuWDu3yJU49XMyanyYAFyFlRurBBlJUVKOguNT4XdgqEoS
         p1lqEpURxJfJ+4tQwVgW1jKXGmy6droxrYEdKk5PIVUIAKwWIh0fogghQAPwQ05HtrjO
         UiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459320; x=1799064120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=B4TNhq4SNmpXuDaSE8OYsXi9WcPRyBVt39m8wWPZAO9CgNt4xafsnvmwAH978f6mhZ
         pCOy+TLw3pYVz04FDekRvkSqD9IxU6tHDbvqH98XSa0rsBj7dff2pTt7+TwDuST5BtkH
         qzPjD/ImLYXkyvhU8vEUq+61NFkT3PlVHACNCqkx7+7InTa1KzCU775MnsUoCGUirAyO
         klloXfAKSmHaw0LvROAgC8W9eBsturxJEUaHrnvuFkqRVmYybuewvJuFooH8v61crc12
         Pe2Gi+lgpxJsaHAGsA9NAjXiPcncGNdLIjFMy3W2Ghm6eIOr6SHqT3uLd7/hT977qLdY
         mC/A==
X-Forwarded-Encrypted: i=1; AL+hErFyL2Veb6ntHeg2leK0xFHN9vMm/iZLkfdPGAFiGwZ3Pj/vxX6sNBTfUcJ/M1NUXY6LqGX0AYZzRP8j@vger.kernel.org
X-Gm-Message-State: AB4q+uHjIJ1dAajOE7GLx2bdYUYRA/+SLEvF0FxViPESco5ThYtv/GDe
	q9mcaIhZjSt98HcnSZXLMvuECb/wJXiycMMYUyNqULqTHQNrNs7kMC44TCmxcIhobBU=
X-Gm-Gg: AZFdTZec8tW2UT9Vpu5BawSQDhJ5vwrGPIvmw5g2Mdxkbj5mYC3DnDvJufYPIu8N24z
	s9ZpHDG4omn76ilLBC7FxUb8MwPc2WRvHPVYbSf8NB7g2rF2HGnLXcoB/fuwq8CKsqSif4e8w8j
	6809d02ksW4Z4xWV/SpjJKHslPbzXgG+Oc0YXcUqGO4l6lGMQy+ed5YomZ1YCAcaeQEYTXT60+0
	XNVMerlEjhNcE2Z2bw964JqVfEzy0i/MdNJl4LkLVqgfALVmGA0IZ5BF2X3GcFkc2SKbst/72HP
	l0w/oaGUiZvmkNDJHIwWLqYx20dA9iJW7NWbhRxSgPxE5RtZ3Dn8SM+8ZbioHmvGYxmJyWX9b2o
	fWKx+BGn+6sa0q69al9vediwpAa9LQjW1lHSO/4vtAg1qlGmb3u5OU1+FMeN+q5keVRouBtbLwC
	6FJP9YCZ7EP3U99wpyRFMMal7FFiN5u4Q+YMNReJ08wzOWfbq4+E8xrUuHob9uePkyrLzY1Y+oc
	A903O4xUx3gB/dsj+DoXe9uW1VDcXzPgi0evmSVi7X4eQM7utNGf5QHIGkpfbBFb9GBMqX9knlU
	sfsS9m7OMqhDcsCwMwArYd95QPAxSwK594PeLysjaE3dUpBg7aI+Gunn9nys43pMI0g8W4Lms33
	zLM876hu18qycN7ys49Juytjz7MEUDCp7zLfRgvzkN7vqk5l+faMmd46Rw9zHAX6qAmKvUMDtwx
	39M09+wSjlJCrbWpZ5hiv5+wAY9XuZVISBTfJ0pg6jL27Pe2mOzVmOgIJmRfb61At3fX75mRAp3
	FY=
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr31673153f8f.34.1798459319450;
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register in the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:54 +0100
Message-ID: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
restores it only in the epilogue. But the kernel keeps the pointer to the
current thread_info in gp. Kernel functions that the program calls use it,
and interrupt handlers too, because the exception entry code does not set
gp again when it comes from kernel mode. With a wrong pointer the kernel
crashes or hangs.

BPF_REG_AX is used for constant blinding, but also in normal programs. The
verifier uses it for signed divisions by a register, and also when a tc
program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
7.3.10 and 7.4 when the program runs many times. With
net.core.bpf_jit_harden=2, Linux 7.3.10 hangs in one of the first tests of
its test_bpf module.

Use the ra register instead. The JIT already saves and restores ra when a
program changes it, and nothing needs BPF_REG_AX after a call.

Tested on Linux 7.3.10 with the same module in QEMU, big-endian and
little-endian. With net.core.bpf_jit_harden=2 I left out the longest
tests, because one of them alone took almost 15 minutes.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 6577fabab52f..8f3c556c1252 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -89,7 +89,6 @@
 	 BIT(MIPS_R_S5) | \
 	 BIT(MIPS_R_S6) | \
 	 BIT(MIPS_R_S7) | \
-	 BIT(MIPS_R_GP) | \
 	 BIT(MIPS_R_FP) | \
 	 BIT(MIPS_R_RA))
 
@@ -104,8 +103,10 @@
  *    only one general-purpose register is actually needed for the mapping.
  *    We use the fp register for this purpose, and map the highest bits to
  *    the MIPS register r0 (zero).
- * 4) We use the MIPS gp and at registers as internal temporary registers
- *    for constant blinding. The gp register is callee-saved.
+ * 4) We use the MIPS ra and at registers as internal temporary registers
+ *    for constant blinding. The prologue saves the ra register when it is
+ *    clobbered. The gp register must not be used because it points to the
+ *    current thread_info.
  * 5) One 64-bit temporary register is mapped for use when sign-extending
  *    immediate operands. MIPS registers t6-t9 are available to the JIT
  *    for as temporaries when implementing complex 64-bit operations.
@@ -136,7 +137,7 @@ static const u8 bpf2mips32[][2] = {
 	[BPF_REG_FP] = {MIPS_R_ZERO, MIPS_R_FP},
 #endif
 	/* Temporary register for blinding constants */
-	[BPF_REG_AX] = {MIPS_R_GP, MIPS_R_AT},
+	[BPF_REG_AX] = {MIPS_R_RA, MIPS_R_AT},
 	/* Temporary register for internal JIT use */
 	[JIT_REG_TMP] = {MIPS_R_T7, MIPS_R_T6},
 };
-- 
2.54.0 (Apple Git-157)

