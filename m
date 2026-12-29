Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583847;
	b=UZdfqOJJy4xR4tXIPCG58PYTOFYtmZ85+I/bYZLvLeriLnswUB3BULq1Fy5PsfrcnJaY
	 PCtwwccIe94aBGCsQ54lHmdoW88rmifUQF5hRbn5WO3OL2Q7DQe2okITC5UDauxUKPEwd
	 tS88vkgWigpfvmUai4dlsUXLiPE6fXonYXNOhzf/iFYG+9eBGw+qw441mEOlIi+cwLgvI
	 DKZCZ065hN0p2KTqKYsD3JpJPksc9aiODZho8owW+SLzeb4fUkuGr3XzZSHcZ+hC6dnIO
	 lnrMKXaBracPMVGHCAVDBUY8wMXg8Dp7LHdAH22tRc1FFsibaoYTHpBlQYfTMleKVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
	b=pA0mzXw/RxLwqi8jlRzIwec/Sm1NOg0mYvmRycdgiCQ9x3pyLaOXJ+NDOcNTLUhQVC24
	 GbPmpXSBGmQFFlBFuQO6r3/k+PNRz6Of7+Sx7uFOyZligdsHPUCG2075Iscv3GQikU5rG
	 pjq2PSI0TC4qRHeB/+0xmmFJQUGfmfsLITMswgEkhlaZBBZyNiaRUALcX7mDQgrj48vpv
	 ihBj1h+vVM+16K0BJutvDI4VRRWhnpf9+Sxl1LO+dIzqFgoZMPletYr/BAieJiuv/memx
	 STWwPD+OR24bH/2dfD9mkWRW3h8MM+BZLa/JZzwPZaPEARouoH908KsQD7qL8a5r5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDTGKPJs;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A057606A684
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 22:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A057606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDTGKPJs
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55e785b41fso1031074066b.2
        for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 14:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583844; x=1799188644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=jDTGKPJsZtn5TJ5DICtyWkFsK1iNBlUYdIKbj6HouLurRKekhx/IH5Uv0X5WiTuX2D
         7FHNra1lwTEfDxqMbVTkKj+MJ6B/IBqqFrrar2df3cSScJS4UT+hdhiFCgpsi5Svokb+
         p3b1uFcKYGiO9Eh8BBtIBiBo44pG6MVYKHWNKrG+rhN2AfdWBOT4aLSB2EuSVtPKdjUk
         aDFe5FrVdkLLYRXW4omX3FIlTda3zCTY5lgZ/xqVqcKdRI38LxMzxkKvl+5iZOOUtECv
         wc5EsM1yWIhSdnZ4wveVA1RdobvJ7C0KQPwxZUmVunJ3gMk34mYGa3qx4/C/2qqRvLs7
         kaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583845; x=1799188645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=nOmBBIlnyZPbycA2yHRz5eF/XK0Ebr9xNMd2S2bJ6bpOOh6OMK/5ZUaDDEafthvcVW
         lRlcQOsia1ZMOdjMe2GrtR43SvowTr1DxhdvYsaZKJ4jqYN56eNf1UULDkH93nCBN9F4
         rjgynImbDuK/Gidw1wuaredPzyjiHd3xmL1AIR0Gp7XexN8eEq284mbUQw1gJTKBk/H3
         0dnDt5JtI/k7KVG66jtTqYvFtgBhPEEFUt6T/5WDqbEOXSfUVCdkWY14sEkXt2XSap1r
         2r4sx9dD+2zFVbqZTL1MOiS+h5cZQTOOtYiH4rp3KmSiXmRRm/By6d2PaEWmc65hqOzX
         52+Q==
X-Forwarded-Encrypted: i=1; AL+hErF9ygCRoPCu4VeRfTpDP9o35gQ5ca1DK5FUnNXPrrZvZ7EP6yjbJUFS/5ChPiWgfOC6JU5US5zOOg2c@vger.kernel.org
X-Gm-Message-State: AB4q+uFRFHyQPMuZJ1dQoNqazo0hPKjieZ3SWAFHDjdihVieiH6CMHBs
	hPp//Y6kMj7yF20NJ/1fpH2Pd/Au9W6wVZM3MJLSkbNn5AsXKCCOusTz
X-Gm-Gg: AZFdTZe+R/CBN84a/jMmZaeqMqPYD7JWjnXLvzOLTcvbjyvl/e87w5UXjpJU963weAm
	kKkHl2KgTGkuvixgTmQO3Pze6ugywGuu6TVOHyJ0TjlBiFED1ziGmh8Zwe8oyCDtKfdMwrB45yY
	Y67yP4o8HVTlSyuxa0Z/QzPuXs7e4iAx5zif0rKPVprgOQhE1xlTZL77ndWDdlnDhm9mB5QlTmu
	YgHy4co1MWm0BVC+LZepmbEphXTyBED5BVkhVLNe6ZTDj1VSDHodSinMpPYBnq4Q59xmrNjeGRo
	pCw5dErWV4eVbz1fdbOoTe1Jkn0OVpa3b0KWro4sR+CYnYIIcefL4mZe2XUsszp79R7jTK++DgJ
	P6q3goppnm0DbyQ5/WtV0ar35x3IXIM/7jlUrHkhG0lDK/sw1I5gy8D2/ZhoNjtpY1qlEfwa4ZI
	ikpyH+UJW8bXYpq+SwTM4FpySUn6RMjyuXFiA6gqK0nH5S7XOP2L61Qu9kveH7U7MIVBH4vUmQ4
	J1ZU5fnUj8TDsNsK5O7w3eLY1wuKMYxCZwaED226r0QyCI7XA48WpENfSg2NDGsyw+L0iRFChWi
	u21tPyIvV4ObtFMJya7/DLObnyMXzmi2VtrcV5NF2ehmzGOFYzxTCaLWSN6uhQTiYoF4zC93IPp
	FOBKuuGsl2NxFrruZy8qjWH0dRinIvaBFSJtb+T4/SjS2Y4VlfCR6DLhXQSPhFl2gIes9nL8lML
	o3pvlaNV6bLGVGpYb0GFUac3mPyKEsBQjWMGTrkcoj
X-Received: by 2002:a17:907:5190:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c59ea80ebf8mr1342155566b.36.1798583844474;
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:37:14 +0300
Message-Id: <20261229223714.1655609-3-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The mips64 JIT compares the whole register with
max_entries, so a tail call with a valid index and a non-zero high word
falls through instead of reaching the target. An out-of-bounds access is
not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mips64el
(malta) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..48181f9814ec 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -570,6 +570,7 @@ static int emit_tail_call(struct jit_context *ctx)
 	off = offsetof(struct bpf_array, map.max_entries);
 	if (off > 0x7fff)
 		return -1;
+	emit_zext(ctx, ind);                      /* The index is a u32      */
 	emit(ctx, lwu, tmp, off, ary);            /* tmp = ary->map.max_entrs*/
 	emit(ctx, sltu, tmp, ind, tmp);           /* tmp = ind < t1          */
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
-- 
2.34.1

