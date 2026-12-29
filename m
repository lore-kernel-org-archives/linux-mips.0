Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583844;
	b=dUBUnFC+NVExaBS5vXyA1ak/MNho0v7QRsG++OQLZ+6lxj5amNhRjNsRElmtJrQIkwxw
	 jZI7quJ0bNpanwNnE8F80ioYXa0GwpbI/sOSQxJw0RCtov0cd+iUeQ6kLXtAOBCUi5CqQ
	 aJTFVK3SubajxvpGwZMmEO9NfOgs+EqXUsKAP4+cYw1f1WAO3iDGuVbHPA1dLehA2Zqxf
	 b+wi53oS/9g0DcUwxRk8gX4yi+cvDvKsqpcQzoQBmlBCMQ/LVWcf5j9gZcNOaRm4kU1YL
	 pWu36gloaukGEG8lVnqjqqAOuhEm4HjSW2RXjeDtIOvxsRbQICFNjFm7lUu4Bl403OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
	b=VNb+b0EX5j6k1Sg0A+dZ92UZxLIYB0O4N+URZdbT5D4YhmkfoINm09ckW/iy6ny5EoiO
	 eCp2aBBSddn5k/SV2CfegfXWDHiDpJsMh7u4ajN7B81qVGo82py6LvV6HLAtT+QMKrvCE
	 vQi53Q9Xo/dh/NVLXXR4tsERHQJMW48sDulV4m2GV/LIDgeNxxPoSH1xjV3WInj0xKE8c
	 eK1FLQcshgLx67XBdPmV4DDzq57CObWtwyGvn/ux14R6dHuPW5BCVqhGrMswNzGuRpDk6
	 h1KoXEQ7Ei7I4gmBK1i6Iu1P+IbMOW1l8JHceKEUBpl5TeoJxpEKTSh3AthdxVhsmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33DE606A31F
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 22:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552e47aa3so883054366b.3
        for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 14:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583842; x=1799188642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=BTpnNs56qcHsYte45wQ1UiKp6JP/MrLZOi2FqAGxaFJY7TUwfla0BWQRRrOS/nHPLp
         RP4eKK/lDAZqrKfRCM50/5WTDKV+vd1iI7k0JT9BSz6owAEYP7ZoraF+HePyMTc1aNek
         CQT71fz7poFSyiC/bZLdW/iwWSloUaPhgtu2vCQonvzsACsVWzXexNyx45nYlTNDh3Ue
         UjXzUPTOoeRG8nhSsoR0OZtt9b0ZTJmxeXIWbYfua1sqn9lTMtrFX0gDM8Z1e2Gz4ZKa
         XPcbJ73G0yrQjT81T7UvKAk4I7EZc5xs+//BlFCmqJzh6GR/cMaw8lkiytAHfYQaHU4O
         WmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583842; x=1799188642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=ltOUvdxK8q7TszvkqfZACES3vNqxNc7/B0nC63MocvilwTipBFw+L2xkK40NleZtSI
         ON5OY4AtgGTfLWaoJMzKViwzclclwHpRjLEPVMsfiIJS3NZsye10zu/bz3BC6RmbyM9d
         J7rwQPteemowhpG36Tx+WmakmTohnEgacr9MCYUe3mIoSuwMQoases3q6WZ7MqHh8Yfh
         gUwe/KN+s3tXLbo9vSrGfOkVhkk2nmWqmYgGUfuLFqvdzQCXJdf2dM4ps3S+R9CIjDsN
         Hz4XqDekpqZovbuQT9Wy/CY2VComisFHpI3bN2PEsp90OOcqsrIVlqOCFqwGwP1PeZAS
         x5Dg==
X-Forwarded-Encrypted: i=1; AL+hErELIvYHnJ/xxSZQQaFm+akzwu3ScJBHeZAhNk5KOmWxbMa6VOZmLPbkg5NxIieOL0yyhIiQbteMtP6G@vger.kernel.org
X-Gm-Message-State: AB4q+uEa0fUFzAR2nqX8ybaqiu+uov5dfIvddgwak9RPjaOEpbsw9wWe
	A6sPtmfWhN7CvycyyhdoNfir2t1xDDWDOWAcsRUKaZDu5BxhoLdffEPm
X-Gm-Gg: AZFdTZdM5GRwkCBZPNumYVrCu1gEu2aJDKH3ki9a+0/AAc3I9pcrGlFWuZ0gzYk0iwK
	qzb1MRvse0ju+D0wU/xJwwXPiZ9IUe8OWYY0nvBxx6PlIu1kcXwzvEvjt62m/eX/jUVQmaDtJ8C
	UaFzgy7vszoZwUNIp3trfQP0dgJHQc5dY6Tw1z9k65/gXNWw4cVmC7hi8ZQdDIqJ4fW5DxW5F+o
	RF4hfrcELj+JRZoiejshvspEwCSROlaYZfyo7OBdxb+ptLrnGMbk/1Gbp3vCG3rvL/MFSWFAd/I
	tUGz1pOp38HWFgYJ5tWJ+TTK12U7o5wvDz499BnIj7oxh/8dYQaVSGooNY6AsdhTJ6gXNX+ifC6
	U4n9jBgvJSiRa7JgR3J9z22bUfReYEv9dHGKGn2FBcFjrb08/c+WC8voL6aoV0UCmzu0AB8B3H7
	ZGsGZMiLFoUS3q+/EZBnJ1O3UzNwf6+FAHOYHFLGwrww1efSoAOHdXoarfBEx9mOlcEiXQoFOBv
	+LyPGQ5/en31+Os6/8dAO2C3NmFPW5jAWigTlV3VOjk6CKKXNvb9UaKA2ndq3iMc9KjvQqhVCuf
	lgRvesWXFhJu1qkX/vy3tzaJc7FD7fQI9/6V5TZE9/k5jg0fdvb5ozE5H73m7mZ03APyEYFl3Qh
	l4VzYjVRCotqeeJXV/aujiE4Rm//1EzqoP3GCmlhlUN7Tl+XgNjJqcyvdxKxJoGE3oJ4No84Iaj
	hOG9SxvTK2tTFPzHv4hXfKfmZP4PoFYBWFPXCWhMFP
X-Received: by 2002:a17:907:608a:b0:c56:b19:435b with SMTP id a640c23a62f3a-c59ea947585mr1565059366b.46.1798583841969;
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register on MIPS32
Date: Wed, 30 Dec 2026 01:37:13 +0300
Message-Id: <20261229223714.1655609-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

emit_shift_r64() writes the low word of dst before the last use of the
shift count. When dst and src are the same register and the count is less
than 32, the count is overwritten and the high word is shifted by a wrong
amount. For example, r1 >>= r1 with r1 = 0xffffffff80000001 gives
0xffffffffc0000000 instead of 0x7fffffffc0000000.

Copy the count to a temporary register in that case.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mipsel
(malta, 24Kf) with BPF_JIT_ALWAYS_ON=n: 55 test cases gave a different
result than the interpreter before, and none after.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..49b74c28b93a 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
 	u8 t1 = MIPS_R_T8;
 	u8 t2 = MIPS_R_T9;
 
+	/* lo(dst) is written before the last use of src */
+	if (src == lo(dst)) {
+		emit(ctx, move, MIPS_R_T6, src);
+		src = MIPS_R_T6;
+	}
+
 	emit(ctx, andi, t1, src, 32);              /* t1 = src & 32          */
 	emit(ctx, beqz, t1, 16);                   /* PC += 16 if t1 == 0    */
 	emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 = ~src (delay slot) */
-- 
2.34.1

