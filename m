Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459320;
	b=tpPb6tBQHszvcVecaRqoY23SkzYR0clasJJfsVY4SEfSosBqwKnbWFCcrbTJa+Ik1XFu
	 hhzxiEAifJE2xFybZCG058bh1l0bHoL1RbPJfqlGym4aF3wZ+HcyvgI0InevmQOYx6QMc
	 h0YvRDKu9YA1RWK6qYibNIk4sIdvAMxzitIbdvRgq9ecCndqN9zcJInyuWowTNFSsM+5H
	 EimU/JOyvAlQEHNovF1FaXuZW7qkOKzEhHgraC3DzfPfhKO0T0NdZlRdDQjPiF923VM0/
	 wrIxpXBTZFSl8nnzyK+GJGshKtb2GtXgYovydC6rB+Sr2DpheYb3WJeZWfY7mxCPncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
	b=YRO5IK/3a0m+/OhzYtBwdhA3alDEuRov6wZ3hcOnmaqTiIyRz+XpO0QRoFDFsFt9XieZ
	 IJRKtGN14bV9At53YKUKeq9qQqBCzU2b5LYwsabwAq6oND/gzH+fU7PDlffbXcC99vKku
	 iFjS3bcOH7eQQjqcYFo5M6oQV6CD2vBmifNu7B1dwrDaUnOUuQYjlCOGVIEOuqwhGtJOR
	 EXiKqHGRFcnIjFvB/4DyL/7JaGyNgQLPaxMml1wIIhWeYEeeychJIzU1ytpZlKElaMf6J
	 PhmU6ZwQMnYRA5IzBAJzmVG9ZnfKoYRVBYfQF0r4tSMu1icesufVTZxC1AKvWz6GjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3242E606A6A2
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3242E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso3672405e9.3
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459318; x=1799064118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=C+0ROxYQU0RJxlkVktYbRVa78LAcDgYWdt6AdvRi/Lj1mGnF99sN3YGdqKMU9N3fTX
         wevEBgB4qACwK/4diF+WSOPEe0cm+QqodSoYzD3c6xIElLxaV3ony3irSulN2qng5sSh
         rqS8z9T6OZKpKJmlLYDjalXfZWuRCvUYRyHTW0ehr5M72MZbTTZPY/2gCYZ3+d5qlKI9
         MoCrkgPBOk78NIw7wqlIq4+Ysj2VFSRAHVQIyOUquRVYzuzDzYVkLsH/HJ01f/xU3byL
         U8p30BIm7o5Od2yXicnQ8CVxDWsKSnlWvvPVM1sHnuY9T/MjlvynhF41Gl8PWZdmA7Lp
         BjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459318; x=1799064118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=L14LHdT5w5o3gWpzK+8vFsfJiakd5Vod3MKe2/9OTBYBXxCaiReUSDv9QlNB0NeS81
         d+Xy+Y6yRQ3aFwVDPzgwmuOBFdpfpqvAxhRto6tRA79PLkXM6UIFzueE5LjVam8CguD6
         7k+5I28jNUqo+n3jXxNyPdRgwh1tIgCp49zN5DSVXFAPxADUzY0esoG+lyx6LJpp3mQ/
         bI+pQB/w6YBirKi+4/vumN4Jk5i3VdcchQGFSmmSEhkBSTxnTXlXlhJcpBu56KjPK4fq
         sPUlFg8td1dsI3FkPtZ3IQAas7ZD301iRidBOJaZnvR+Yew8alLueu7BRn3ggZ/oxu4j
         wWRw==
X-Forwarded-Encrypted: i=1; AL+hErHh/BIDVUnjbIjsLZuy2fS7P5xcnJUUGCTttqQyLHmk6dpt6nB2zfKIFKE2KpjCrv6zWVHTCRA5hIqo@vger.kernel.org
X-Gm-Message-State: AB4q+uFbB0mTFS5lMs1RkqiXIbbJDYu6q9TEsL/t9+ERxZrONtBYgdDs
	qhi6/P6xdZK4vzEuazq2WF0SUGNlhJhtDcKUNTKNbQzCYFis+XMP2LzG
X-Gm-Gg: AZFdTZfMdvbPia0vjqFn9y1afqCHssoc3ZTaScds+EFDvWrN0/QqH36MLd14C04pFUb
	5p7264/OMPqjt3RQsB4V3Gq/d72cMvrSmRHcpdplCh+EvPDS/GzrBlsr3z2clzTTL7Mvbe+nEuh
	4Ss1DXn0HrCvDIhMD5oebAv0o35D3JloxHRz2JJZ39RfBn8VcRATNvt8Y3tGD7QwI892JuViyFi
	fI6/rbVELur8mpZ18OxrwByUv17H/v5yXquPCoCdPGKa0/UI9nrADphfKo9NbdLUDHdL77qlSpb
	Y/7NEYdCAevkqpx2nFAYAv/3N1ZcnebLprvxuWSpBxBaUH8CUIYEpfbIXMIZdQRF1Ovey1Goq9t
	Ml6xtKCmMW9yn2oD3AvA2CGih9b+NZDDJU08oQLDiwgiHzxpFyGPzO2Ri9o8emhz/ZOQx8N3UXP
	dCwpmIdbEWIWRolktB977ZaAi8q0HlipmjGP1aIN7hTJoLtlq74ZP8xKYno2vujqb7idgYo0/B1
	qstvGstqK3E+NieSYeDg+olyRFJWMVleagatOsKs/sipCjo95pyXz0Y+u5LdN578P9MY0o+tzuj
	nPJWRuATJgPZNaFluqBPOIlcjR/h97b1fpbDf1s3kdWhGEWsFEA5GzJ+wcIJ/xu5sguxwEMZTVs
	d4TTWfOyEFhdGAOtayx8MroqVQF66YIwX+WFcPSmG1n9S3AzGjjgNktO2/wFsqMBiK93QeZo5tm
	nBvVfw3PR9bsAJqFicHIoYpfR0FDNVHHTmSS42pELDejzBFpeYY8cgbirWkZM9oe7b0QhfGDxSC
	GQ=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr293223555e9.11.1798459318504;
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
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
Subject: [PATCH bpf 1/3] bpf, mips: Add a load delay slot to the epilogue of the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:53 +0100
Message-ID: <20261228120155.58498-2-pepe.schlehofer@gmail.com>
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

The epilogue restores ra from the stack and jumps to it. On little-endian
the jump directly follows the load. MIPS I CPUs like the R3000 need
another instruction in between, otherwise the jump can use the old value
of ra. This affects every program that calls a kernel function.

Call emit_load_delay() after pop_regs(), as the rest of the JIT does. It
adds a nop only on MIPS I.

This was found by reading the code. I do not have such a CPU, so I only
checked the instructions that the JIT generates.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..6577fabab52f 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1519,6 +1519,8 @@ void build_epilogue(struct jit_context *ctx, int dest_reg)
 	/* Restore callee-saved registers from stack */
 	pop_regs(ctx, ctx->clobbered & JIT_CALLEE_REGS, 0,
 		 ctx->stack_size - ctx->saved_size);
+	emit_load_delay(ctx);
+
 	/*
 	 * A 32-bit return value is always passed in MIPS register v0,
 	 * but on big-endian targets the low part of R0 is mapped to v1.
-- 
2.54.0 (Apple Git-157)

