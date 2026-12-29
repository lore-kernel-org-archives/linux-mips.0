Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583841;
	b=PyBklPaN0kpSD309ZIwIARwbxgy+NAmigzZ3DxKYLfH3nZlACT7tCMnSotE08pXJUn4v
	 C0xskqkro7bzbOyoWL0yBa0m+uCP5BjddUqdpKfb9rNDEKoh1y1S4znXRMPCuYsJZH7DV
	 G5JgB0VsqrPULL7W4Qbvy+hy/6iH3QWEKlpgZH13aipxPJe18EzbZiZ2tJM2el3+lMfNl
	 hLMnG0etSUiMNoYVMksed2/8hFp9ecGoHHtSFJ+NScvKik+UvzmWfj7u2gm5L0kxlvFoz
	 b/To+Cf4ThLSdRo4ezYkpAFgtU7tl+UOz6UuGYY3QXdzukkjLt8vpiUigwllpj/ylpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
	b=pBLkLNpEqVioONqu3dF8U76bufnvQeFerKHxJXQG4QOGsJcD+/UAQ9x/aW32uUBGizo7
	 yZqr6jBSQfYwcS81gWVzUyS5/93SGEYdxn9jHFsh+kQUuW+IMIlcD1mhIggjf5AH9Ad5U
	 A86cXHhjnnx9qpeC0GGJx/7DZgf4sD3A9IjndlbWoIf7iRlBKlp45qbfYxM49vYiYxm8w
	 FbYbf4CoT1sPmu4lFV+CTs1X1FuXvabIXZ6m4xSPROoXEUr3S7ZZbpaT5CjnfC6u7Tymo
	 DSJCvwnAEH/aT68NBfjGozOIU7X6kTc7U/kmSof9fIXVTvrdAq0AMUqWT50v56hzOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuynbeOH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6854C606A335
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 22:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6854C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuynbeOH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so940090166b.3
        for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 14:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583840; x=1799188640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
        b=kuynbeOHDJ8iwk3P/Ssma+gbaCIGQsSZVyeuWVD+cXB3iauBwhdL0dwikZFRhMyNOs
         uB9FMday4l1Q+eNClKBJ9Uq3Kv7xSv8rlmN93I75li8RIykiAinLOE26RSpR8+zQT8kK
         Av3viw5w43xOfwd7gkO64DBeq3yJAS+nsIZaEKalnNeLXR71rQpuO5d1sp1juFMDF9el
         NnI/dY6z3h+2Fk1dLJLfJSnPvrUjut3foeSfjG9bKKfdXfPnBzohGRfsbBoVnQmptNtM
         Si3hFIzDyThpL10hoAp+sCmo//iAmNFisPP7Y/Y6Zv+ASuUtpfisorSJWc1gSAbEIX30
         n4xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583840; x=1799188640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
        b=GRFd6WDRubKsmXxrQWn5rJqUg0Zer7dcBL8E3c6Fqw5jw5rP+XVPzw4sSfC6/0txZ/
         jE8w2avZopn3blms/8SZhvsI1ss0tF1UVmbOnRdOHBjISHov3Np+GFE0XK21Tdtsq1Ed
         lesEv6Ar41Iij3u+YqAsHRsJXuZMJtdjDpUCmwpX6vuUkC0m9XyJFY/CsI0tbBcL2Vf+
         HErRHHyR2sKtcuQ3lw7hX0ksd4pxn3JjUzAEejt2/tQhIP5sS3Czsc95Wdu0Y5XODQr7
         MhcNaXR29KRC9rsFEqQVZRfyQwZalWYlqHam8ikO0ZFTu9sTU5Viwwna2Y507FUU7J0G
         xF0A==
X-Forwarded-Encrypted: i=1; AL+hErEEsb8qwrVPa+YsUHi9xdCGb9IP1sgveFZZzeKsc96/hv+nQMHl+gOR2xknWuLGFcki83O3GiolIsnB@vger.kernel.org
X-Gm-Message-State: AB4q+uEuR+p/UOvjBUesOWdswplkTja1fb0Cfbsvy88Q6VDPyU5bqB9G
	BXMEHXOFmaQ400R9xiXHqIUURvJtGphlgyoWzA+gQmg2PS8VY+rmqM1h
X-Gm-Gg: AZFdTZcz9qdO7AA6NJ1MXdzhAMomk/XAGFYbLohbkLnj10zR8orThR+m3FxlJq36AGr
	yexozWO6gvxvEOgb1VPWu9UD/XuZHoYgvp1VrjaW8tYCk44O+VjYZqYM2smumO7q486spMjhJ5H
	hfVD0Y6d3rgcGkK8nuaQU6bhRisAv82AMW9UfD27fkIw5JhnxyBo40nyO//cownNCY4WyT6+pg4
	A5/33HDqgWVXB6CJX21cilTGd+7kWuv+txUzEE9r4/Uemcp+PBxdAvIS/wJXTrhgVOEqH0vhQEX
	I7LJ7VgU2WOhw9G97NpiqjQ9Jy7ovyCa+txvyUXuScw+07yCuPy3HAGbZ+Xg0k3XiZqs2aJk9zA
	M3whrD3d7HN+v5mL4OArZmBxY8jfhFtgTyFsSIF5ybApfK1XbueO6bzTI5OuWaYQjnuyZKl1pTq
	RB+Tl7VdOFQWgjCzkDhtkz5dN3gvD6JN+ZWjIFzbIv5edQPs0YaZ6/LywR0DWd9bqrM/98Udiox
	dmpqNrTXOtRElzGB7KwdnwDSV9f4ytwA1XYMOZsCN6bH2iVaTK3rZPAb5uF8hxGQhvOmQqFDelz
	CNrw9IWWG/hK4gP+FkTHNPO27J84WTSNss2GLzxKuGAgLNEekeI5zjbwkvhHuOU2XF6jOZ507NZ
	T/5tmev6MYABmrSihTEWHCwXhgVPVL3zIOgtVqFtocSRDUF2NyLw2r6SgCbCNyAxX+m6aLfBoli
	cfUVB8pvZy0AmJc749b7YZBZByhnyZ77NYBzKIQNk/
X-Received: by 2002:a17:907:2d25:b0:c55:7e1e:c956 with SMTP id a640c23a62f3a-c59ea81981cmr1431530266b.23.1798583839521;
        Tue, 29 Dec 2026 14:37:19 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:18 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, mips: Fix two JIT miscompilations
Date: Wed, 30 Dec 2026 01:37:12 +0300
Message-Id: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

Two independent fixes for the MIPS BPF JITs, found by differential testing
of the JIT against the interpreter under QEMU:

 - Patch 1 (MIPS32): 64-bit shifts by register overwrite the shift count
   when dst and src are the same register.
 - Patch 2 (MIPS64): the tail call index is compared as 64 bits although it
   is a u32, so a valid index with a non-zero high word is not taken. No
   out-of-bounds access is possible.

Patch 2 touches the same function as "mips, bpf: Do not count untaken tail
calls in the MIPS64 JIT", which I sent on 2026-12-29. The two apply in
either order.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
