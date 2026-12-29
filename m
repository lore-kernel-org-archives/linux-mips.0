Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572812;
	b=kw63msQpudU7fguS1mAb7cikyK7QQpXrX5v9azqM4KLfPxLd1xQiqXCHddkweOvL2uxM
	 k+7RkB9OX8aOBWKQFObSfqAR5UUpBDBdykSV7AtFqoXNm6uQSxXJTA7U1eFeMGPJSNrwf
	 gMAzja5YBtTji3bY4kvrNYHJ97d0914YQ0UCdM9VBku4wP5+rr8jLxzxQE/8gTahirk+j
	 kN3Bvc0zHuB9oClxOtk8Odwy4I5UBr7bkeH5wDeqjNiYuqSiB8uttv81QzyYmf9Au2sfI
	 emuP7v+/wjCr94nT9lakb1XZNsvim9wmUlivH38MHPn//3mp3BvmYKM1KWCZhBr0oEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
	b=jhnlTs72+3zxPiGBQ3wZrT+oZlTrC3yTVCJKSOmRMzpkUddG9c84pnCwVWTsdMZDgd1Y
	 S4VVLX8opKn5lLfVV9gkObtNkyE07OEGrdvzGoxqZPRWc+ZhxY09uoMBkkCAo6BCihhNG
	 adgGnH1cjYJNgK5NjQPUrvG0wvMPtLrSRsysFfxK/3rY2WqwZ9yk4OigLfTkyX7UOIMXI
	 rUUQBxtOI96f3dtLEvE/92vtu+lwJZOFsVC0lKYrXdkL7cBDirW3VVa3PnW6QHPBdXBYk
	 JQ4yR4DhRpQkhWW6+r3+CdEg/OVE0mcg51unOFB39PlH7yX6U9ZusWEr3x8+euIL3HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vze9AZz5;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9B1606A682
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 19:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9B1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vze9AZz5
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7932979a12.2
        for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 11:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572811; x=1799177611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
        b=Vze9AZz5u6pDnZc004X3HpOaSBwlX0auPzpmZX2yaGvsQPkyUfQepazu6U1ikmQ1vk
         b2jBA0OWD1MQYbPSUtTBQlZLzr4rLIBu6jhPmm/NutXw7owhNbxfJSS9KBA/21dJqgvm
         X6ktuxnjxcrUwMN9pLo9lB90l3rq3gb086knFP4wIgFcIsfsBOF2v1DizCyQ1a8aaxZA
         CdymP9o5Bd0iYWyf4HJSW/77rgQ3Sr+w5v/n11SEUg3ZLMrqArKivze4otk2891cTNP1
         JnYeEh+nf1QK7AwvM7O17LxfnY8eZlVr/NQfZkqkTA8gjZHc4M9j/Qbq+6NMEwa9cy0E
         ofIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572811; x=1799177611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
        b=1morX+rWZPGPM9f6ov9z00E/wpWPBZjpHwIg5WwoxpTyobJNlEBPZpbZ3/iiDeHM+J
         5chEq1nYBUnjqvFUve7kKQ9ftlIxPPOeK4p5urvB5g/Pxpop3aZqwGBDgywn0MGxDP93
         St0Ph8FgTWAFP8JtlFhw2ac+dxgA3RxQym9p5vfF83orc4jeRDCg/tdDQbNfC9EzeaGJ
         eQzhym3pHnhWljYElP8QF36c4JxBkYpf9GayxPCszZuOApPyhxAkYhgBo9ytDrumKoC7
         ngdpC2sRisBR4u6PE2EQtYkQ4MheR2ouU8nS7FAHbdkIIRwaQ/H3fxg60LyHOP0fKLAj
         wAGw==
X-Forwarded-Encrypted: i=1; AL+hErFiabLvCwOGjNN1lq2N5mYPv4M68Dbw9zrQNuxMv7sECn3OdAaqOEozY1cp1KMdhblNUOhhK9HywskF@vger.kernel.org
X-Gm-Message-State: AB4q+uHtcl34qtRXuwiUiYmnABmVpztHl1k31MKoKcf8AXQkLFqoPueG
	LmuywExDWgWb7/br3/3OOgG3Qr+/uZM3Pt9kwllYEgY7cBx9CHFPRMwX
X-Gm-Gg: AZFdTZcyZJ7Ufe6t2uUXa1q1ZKqz76PzSNNrgWsFC8qfRX16AvcGpxAEMRuldg0UdRY
	jYAEzeY6DehELmd+No4/j8vqUW0jGWhwgna91zU2f25NImUfWEv3D2syYaQVeqQKkFZr1adir1M
	vbBJes/ykp/L1F1BZbBF0KpKYijzD9uYV5g7HsHZdjIXWn//iusEy1jDEaiwcmS13HKCcuQgUsY
	8IFd02T43vyNiLpy/qzJT1AsjUwOXycZn6ZtTpLIaUnuFyEl1o5KzgZeG9ul+fZYUTkvI8CpFCB
	/0Oga1yRuuptCkBKnb4zEqJN3m4abiNHucPKtwpey/G8cavVsj37CORDFIFS079oaIknUD0rK0v
	LPBxOmQPg1dgBRS6prTiOCTGQ2i+WBBHZ9vc7ObGY00hTdKE1OcgttHwu85A6n/VwF93BNw3+y6
	A/lS/I/n3cxB55zHvb9yETTv+FMu0whwgn0+FcbJqneMTf7B6Gfhlf5cf61Wnu4w7ovF4d//mv7
	xC6RD6gpd9nGqeEtXtnC5S5OLuAZEKbuUu6w6FBFdhV800zCQVjlLIRGc+ee2k13judCfKL9tB2
	pKe5sXgOmFT5+G2IAIU0LNqYyYvg59CZSN5Uz9ZEmZJCpbK+fU/bBUWR0m75XlNgQnogzCrS/GD
	gWSdMF2SYlHXLmylcqBLHFmuzdrmfA55ayVyLgs5eAWUnlkRXFpcx+el+gcw0NgoqtNvpGE3RW8
	CeDRp/Mx+M0fEaD3Ke0X/CSJSjRKlCF40eL0At8HAX5w==
X-Received: by 2002:a05:6402:1f84:b0:6d1:d898:7e32 with SMTP id 4fb4d7f45d1cf-6d2ffda3784mr13192046a12.33.1798572810744;
        Tue, 29 Dec 2026 11:33:30 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2ed85041bsm7252522a12.6.2026.12.29.11.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:29 -0800 (PST)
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
Subject: [PATCH bpf] mips, bpf: Do not count untaken tail calls in the MIPS64 JIT
Date: Tue, 29 Dec 2026 22:33:16 +0300
Message-Id: <20261229193316.1130140-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

emit_tail_call() decrements the tail call counter in the delay slot of
the bounds-check branch, before it checks whether the index is in bounds
and whether the target slot is populated.  A MIPS branch delay slot is
executed whether or not the branch is taken, so the counter is consumed
even when the index is out of bounds; it is also consumed before the
NULL-slot check.  Either way a tail call that is not actually taken still
spends one of MAX_TAIL_CALL_CNT.

The interpreter does neither: it returns without counting when the index
is out of bounds, and only counts a tail call once the target program is
known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots or
out-of-bounds indices the JIT refuses a subsequent valid tail call that
the interpreter still runs.

Stop decrementing the counter in the bounds-check delay slot.  Check it
without consuming it before the NULL-slot test, and decrement it only
once the target program is known to be non-NULL, so the counter matches
the interpreter for both out-of-bounds and empty-slot tail calls.  The
same NULL-slot fix was applied to the s390 JIT in commit e4094d56c559
("s390/bpf: Do not increment tailcall count when prog is NULL") and to
the powerpc64 JIT in commit 521bd39d9d28 ("powerpc64/bpf: do not
increment tailcall count when prog is NULL").

Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Tested under QEMU (malta, 64-bit MIPS, MIPS64R2) with
BPF_PROG_TEST_RUN, comparing the JIT against the interpreter:

  M1     1 empty-slot tail call:
         interpreter 0xb1, JIT 0xb1
  M2     33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  M2ctl  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc
  M3     33 out-of-bounds tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb4, fixed JIT 0xcc
  M3ctl  32 out-of-bounds tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc

M2 and M3 are the two divergences: the interpreter runs the final valid
tail call while the unfixed JIT rejects it, because the JIT consumed the
counter on the 33 empty-slot (M2) or out-of-bounds (M3) tail calls.  The
32-call controls run on both, confirming each divergence appears exactly
at the MAX_TAIL_CALL_CNT (33) boundary.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on both the interpreter and the fixed JIT, so the limit itself is
unchanged.

 arch/mips/net/bpf_jit_comp64.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..84852e70c8eb 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -574,9 +574,18 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, sltu, tmp, ind, tmp);           /* tmp = ind < t1          */
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
 
-	/* if (--TCC < 0) goto out */
-	emit(ctx, daddiu, tcc, tcc, -1);          /* tcc-- (delay slot)      */
-	emit(ctx, bltz, tcc, get_offset(ctx, 1)); /* PC += off(1) if tcc < 0 */
+	/*
+	 * if (TCC <= 0) goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot or an out-of-bounds index does not consume the counter
+	 * (matching the interpreter).  The decrement used to sit in the delay
+	 * slot of the bounds-check branch above, so the counter was consumed
+	 * even for an out-of-bounds index.
+	 */
+	emit(ctx, nop);                           /* Delay slot              */
+	emit(ctx, blez, tcc, get_offset(ctx, 1)); /* PC += off(1) if tcc <= 0*/
 						  /* (next insn delay slot)  */
 	/* prog = ary->ptrs[ind] */
 	off = offsetof(struct bpf_array, ptrs);
@@ -590,6 +599,9 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
 	emit(ctx, nop);                           /* Delay slot              */
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(ctx, daddiu, tcc, tcc, -1);          /* tcc--                   */
+
 	/* func = prog->bpf_func + 8 (prologue skip offset) */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (off > 0x7fff)
-- 
2.34.1

