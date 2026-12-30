Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656086;
	b=UGuCh1AFrSTOeWw27X3QIbQ4cuTYD8n9zDjannNLSRRR2sY1FDvdVQ2XT4kwlPoAxSn/
	 RHEcFh5O49wdJHzJrMgYSL+/BbHFPpiZEwobBPxMfAMz+1z6kxe1+wzaZnODmFLRwpVhZ
	 pzQ53q6fPJjC924qsOdTVxCeSdfRo3Bb9nkVNQcF7Z01ABSM+L1rtAs78HqJAwE+pv57V
	 HM8ivlWIe9kDjPhm5IdoOfE/0Yalw8bZ92KvryZ5iCmXomEJ1Oxmy4h5Sc93PUouDyRyC
	 Vg8uOxMooNKzUXs6BXlMJjqnfHpRNICFpv7UH8gA3uAcat2ptc76HALCjXMLsVXmJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
	b=jQ/3YeFa4JN2Zaro9Z9DXYqo4in0J5Lu3IMTBlxqVwmL/7e/0JrfvZmUG93ZsMUeKxAP
	 +hDvC/317iYYJr+MS40llP6x3x65Jghr2bqMrViPA7pENAAkf3WgjYY9yis6VF2n0AZqS
	 X6+Md7Y3magOb4OS51Yif38Vcx79RbEguNu+HL0UwQIAd029pe+3g4aVRLsr/u5HdkXYV
	 39XPn9d5ou1fDTjwzXBvXMlxVc6oola4OTia62L4JKaqFJpxICzokFdQvwFuQ8r4eUBkp
	 iI51PHEuQ5eX1tu4wTwLq/8m5jt8esunzxTAENut+Eg1dhzSo1kMglwj4LpvnyyStZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjLw1U+Q;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B985F606A31F
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B985F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjLw1U+Q
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-96409406075so422396385a.3
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 10:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656085; x=1799260885; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
        b=FjLw1U+QBWzzfBHyid6OpJU/MNLXf9UVT4BtUQFS019H2BXp0d3j2ck1iCieaSTFy0
         wRCVgzHxqV/p/xYXk2F4Qn97QEGH1zopQyWw1IlnC9AzIUwkrG0DSDgrXAzbtkqjkSjL
         y3vPtD9Rel5ciyuMAlc4GBdpM2WYj9VnxxOP97Hlr2+lNLfR0KC5LuagY20FKtowrtpX
         5+PKBBir985hqjWQBHmMBr0sGwwEMqFLvfgg2m3LrThU04Zbr4jy1qfCHlXN1qKxvDSZ
         bPzxWumsL0vS2hB0ndyD8HOUhe0QXrqEv0qcsz12MjaVH3wHij+pDCXAFFT0f8SFtW/z
         zRDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656085; x=1799260885;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
        b=FL5fHvR2Tdsz2ZOicIlW3QRSaxK7bYm8Sevmqj4f2iZxySQ30qN259Es/Y/+TEnpl0
         zvCJv+Upm7E9cyL3placO2ScHkKVnkh58nw3GiofIEGZbEuOy6zcFqLsWp3t4Bz+iJK3
         JXLiDv4QR0K9zYEPCnTRdSXE20kGNXogCfkbt9dZQdiPn5XnFoZ4jSb5iGLwWFXKLkvi
         B+Lz2YmuXOw4PZBkMebt07Gjhe0+MospvUXegA6e9KpIdkot/zngFTL06eGFuuxD1laJ
         5H+weattT++W00ZDde5Uy6LECmzcDeBiMFOPOg1GAL+zgEW6JydgcV+LmkbeVE3w/rPl
         3Ifw==
X-Forwarded-Encrypted: i=1; AL+hErFeIflgrz11gmRviqtj2IsZkq1sS2EDrg5QmzCQq1zt+RHh0a9p0t7nqciukzlS6d6/X00/JQgeSSIr@vger.kernel.org
X-Gm-Message-State: AB4q+uHozfXTYkvGKykvQPXTcOlY0S1IXNmgXrFjDVoIA2v6oN8K34gP
	D1eOji+mD2ka0wSxJ0o4eYi25j2l+OqlHzOX1yx19jCNePrN7Aok3HpF
X-Gm-Gg: AZFdTZfR3J5brz5zDGXRxp//3dfq1iVCLEmuRUYPelmpP1XgFlO3spmOKbJzIwmCfd1
	JHSoGUIVyK0RNOsGsq5bhIW35xE5MT1LakQRJ4oRPEYzxpd5D7oFKGH46T8BEAnEVmbvObktALp
	PT8N1X8Ihjbpc3mlJaH52MMR3iJLaGVWY0jmm/mfosrLUDo61XfdSFxbVtzmlmCoTKsG9pq2ta2
	+EWyB5h5HTvuvTaDgP19xCVAmvjWqWLGC/3g6f69NV+sjqaDOFHkMOvf8XlvlO1UUj6EajYX3H1
	emzkfA3CeG+iiDdWyMK4P4KUkbPjusxOJszKF3FNLnWm+Fe1cT1NoWK6eKSVRcNpqDz7zXZ4c+D
	YbbjaObxNdNZUdjjbRhRGuPMgNM/jIRS+3YdREmO2Jlmve086oZac4/cGjR27CDmeNgP1aJwDu1
	TbdZcelJ7BMVQ9vYhbuiWmsPYj9Iq2nbbOJEwltHXaAhKVhs1vRX07GB/Hv7yeUtw/kgfyg4LUM
	DMUZ0M/q+H/oUOtuPdCmN5K6alEPZ0KUUTZ3K5NblVB/SrjJdWy/zWfMgJPRgobKQ2tGmF/fCzu
	pzMQJukDcGaSrtpwDRi2EloaMU+QrTTUVsWWcb2n3fpOB4PhTHqbXg==
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr4845425385a.63.1798656084692;
        Wed, 30 Dec 2026 10:41:24 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm2586214385a.3.2026.12.30.10.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:41:24 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 13:41:05 -0500
Subject: [PATCH bpf-next v3] bpf, mips: Add BPF_MEMSX support to the JITs
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mips_memsx_v3_20260924-v3-v3-1-3da9d6b96fd5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWMWw6CMBBFt0Lm20Yc5OVWjGnaMkhNWkinEhLC3
 m01fp5zHzswBUsMt2KHQKtlO/sE1akAMyn/JGGHxIAlNhfETji7sHTkeJNrJbMue7yKtRJt3fQ
 1diMOQwtpvwQa7fb9voNeRuFpi/D4JfzWLzIxX+euVkxCB+XNlNW/fXaKIwU4jg+Xg7XqqQAAA
 A==
X-Change-ID: 20261228-mips_memsx_v3_20260924-v3-7569528f2dd7
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Johan Almbladh <johan.almbladh@anyfinetworks.com>, 
 Paul Burton <paulburton@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-mips@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

The MIPS JITs reject BPF_MEMSX loads, preventing programs that use them
from running where JIT compilation is required.

Codex-assisted analysis of public test output identified the missing
MEMSX support.

Add signed byte, half-word and word loads using lb, lh and lw. On
MIPS64 these produce the full result. On MIPS32, propagate the loaded
word's sign into the high word after the required load delay. Keep
signed loads separate from ordinary loads, which can clear the high
word in the load-delay slot.

Under QEMU Malta with CONFIG_BPF_JIT_ALWAYS_ON, ./test_progs -t jit_insns
fails ldst_zero_off and ldst_offsets without this patch, because the
sign-extending loads are not JITed, and passes them with it. That is on
a 64-bit little-endian kernel, and on 32-bit little-endian and
big-endian kernels with [1] applied first: without [1] the 32-bit
kernels hang in other subtests, with or without this patch.

Link: https://lore.kernel.org/bpf/20261228120155.58498-1-pepe.schlehofer@gmail.com/ [1]
Suggested-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Tested-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Acked-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
On 32-bit, supporting MEMSX lets more programs reach the JIT, and with
it the gp bug that Josef Schlehofer's series fixes (link in the commit
message). That series is for bpf and should go in first. This patch
applies with or without it.

Changes in v3:
- Rebase onto bpf-next. No code change from v2.
- Drop the dependency note: the SDIV/SMOD and MOVSX series are in the
  tree.
- Add Johan's Tested-by and Acked-by.
- Drop the Assisted-by trailer.
- test_bpf is gone from the tree, so the test is now the jit_insns
  selftest; see the commit message.

Changes in v2:
- Keep unsigned LDX and signed LDSX as separate complete emitters.
- Drop the helper-only preparatory patch from v1.

v2: https://lore.kernel.org/bpf/20260912180643.1426488-1-main.kalliope@gmail.com/
v1: https://lore.kernel.org/bpf/20260821024640.1601299-1-main.kalliope@gmail.com/
---
 arch/mips/net/bpf_jit_comp32.c | 29 +++++++++++++++++++++++++++++
 arch/mips/net/bpf_jit_comp64.c | 26 ++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..de912cf5f76d 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -758,6 +758,29 @@ static void emit_ldx(struct jit_context *ctx,
 	clobber_reg64(ctx, dst);
 }
 
+/* Load operation with sign extension: dst = *(signed size *)(src + off) */
+static void emit_ldsx(struct jit_context *ctx,
+		      const u8 dst[], u8 src, s16 off, u8 size)
+{
+	switch (size) {
+	/* Load a byte */
+	case BPF_B:
+		emit(ctx, lb, lo(dst), off, src);
+		break;
+	/* Load a half word */
+	case BPF_H:
+		emit(ctx, lh, lo(dst), off, src);
+		break;
+	/* Load a word */
+	case BPF_W:
+		emit(ctx, lw, lo(dst), off, src);
+		break;
+	}
+	emit_load_delay(ctx);
+	emit(ctx, sra, hi(dst), lo(dst), 31);
+	clobber_reg64(ctx, dst);
+}
+
 /* Store operation: *(size *)(dst + off) = src */
 static void emit_stx(struct jit_context *ctx,
 		     const u8 dst, const u8 src[], s16 off, u8 size)
@@ -1733,6 +1756,12 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_LDX | BPF_MEM | BPF_DW:
 		emit_ldx(ctx, dst, lo(src), off, BPF_SIZE(code));
 		break;
+	/* LDSX: dst = *(signed size *)(src + off) */
+	case BPF_LDX | BPF_MEMSX | BPF_W:
+	case BPF_LDX | BPF_MEMSX | BPF_H:
+	case BPF_LDX | BPF_MEMSX | BPF_B:
+		emit_ldsx(ctx, dst, lo(src), off, BPF_SIZE(code));
+		break;
 	/* ST: *(size *)(dst + off) = imm */
 	case BPF_ST | BPF_MEM | BPF_W:
 	case BPF_ST | BPF_MEM | BPF_H:
diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..74a465a586a7 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -431,6 +431,26 @@ static void emit_ldx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
 	clobber_reg(ctx, dst);
 }
 
+/* Load operation with sign extension: dst = *(signed size *)(src + off) */
+static void emit_ldsx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
+{
+	switch (size) {
+	/* Load a byte */
+	case BPF_B:
+		emit(ctx, lb, dst, off, src);
+		break;
+	/* Load a half word */
+	case BPF_H:
+		emit(ctx, lh, dst, off, src);
+		break;
+	/* Load a word */
+	case BPF_W:
+		emit(ctx, lw, dst, off, src);
+		break;
+	}
+	clobber_reg(ctx, dst);
+}
+
 /* Store operation: *(size *)(dst + off) = src */
 static void emit_stx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
 {
@@ -907,6 +927,12 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_LDX | BPF_MEM | BPF_DW:
 		emit_ldx(ctx, dst, src, off, BPF_SIZE(code));
 		break;
+	/* LDSX: dst = *(signed size *)(src + off) */
+	case BPF_LDX | BPF_MEMSX | BPF_W:
+	case BPF_LDX | BPF_MEMSX | BPF_H:
+	case BPF_LDX | BPF_MEMSX | BPF_B:
+		emit_ldsx(ctx, dst, src, off, BPF_SIZE(code));
+		break;
 	/* ST: *(size *)(dst + off) = imm */
 	case BPF_ST | BPF_MEM | BPF_W:
 	case BPF_ST | BPF_MEM | BPF_H:

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261228-mips_memsx_v3_20260924-v3-7569528f2dd7

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

