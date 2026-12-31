Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749202;
	b=4hNs7suJw1C7MciwOV2ea+U5dkmrsbq41Uzeuo9HmPyXsZsSofB6X57E0O7XX6pAnUZ0
	 vDjHaBsygPUchhqyEvcMPOw8ELHFFJ7HifbQQWHM3B5x++uO+329y8wkFjrekqvv1C3Lm
	 MZE6MzzKIgZCOC4RdQ58BQ11brob5uMK+Owra09qXNzy0Tvdkzd7/MLIGfP+/p+2mPLD3
	 Ps6tBr3ylh52Y67wgXgA46ZbyuQrhU+hHtFozB5dMYCLDuQzVtngYcFldRldL9zHuGpK9
	 z8+WfP5zWNOTwXv/QxonLe3fjSZfrcZlchwmzHud911s/df2+97+COcjgZk23HvhnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Rk3uAKeOPUK2/AkLAYTu81dyC6dIBGWCHuaGUllN32s=;
	b=g0WyVUZZuXBKTg7Dpk3af/Z33d0u0MjEUPdkNmafqAl7YfPZWe60FpK71A9m5Mb7oU9u
	 BrpKgN/PnBpQQl0OIdXeCxVVXbCF7f1xLuivo/lDB9XSM5xQ8N9ut3Z5eJJewA2HePO/p
	 5Zoe1Kl/hvTKXkMtd6ulOqmQeUXhVWJ9yb0YWY49RQXMua3YMpG7+PhE4y8Lp3qEJrnxl
	 Mivtz0SmJilpFslFgZmtOXm5C8AkVwPddUdm1k94hz4ACNdiKYx3anP4lPhG9l9pbzAyg
	 ETDgVdyucSbz/dz1gy5CV3wpl7vlV3IpFUXAHA5tcRDomBVHNHZQxJKiIyna+a0+DTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXjraMYN;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3FA606A31F
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXjraMYN
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b922b10020so71016357b3.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749200; x=1799354000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rk3uAKeOPUK2/AkLAYTu81dyC6dIBGWCHuaGUllN32s=;
        b=GXjraMYNXNZCuIrwfSTVwe3b4KjXEYfkNHanKgcl4glTi9fWStcs1Jink4hkQccvI/
         v7zOQhorHAVuCWr6Rw0ECWtMi+ervid53WBc7GuF1fsQQO5xDa0e7zMd/16OOgOLT16J
         1+gh/C87s7zksXShKEWC7v+xEIZTvxTyDVtAmF75vcZ2Aa/ptQtO3mC2MKF+1HATsQ8B
         mInMnuQ6H0Yh8/62Czns8LtIOrtKIfTPA9GUZDjpVmzVos1CTx+YxPJ/3gzdzeMF6UPA
         NfSTmubdOhiWV9hGgZDNkjgc5Q4wLlFJYCEXioL2B6faHp14tFxoFPUgx+w/8K4IW1B6
         6bkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749200; x=1799354000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rk3uAKeOPUK2/AkLAYTu81dyC6dIBGWCHuaGUllN32s=;
        b=OCzdR/rtCDPbFFjX5YA+S4bi2Uyewa31Wc7wqc2lER+/qUb1sbXo4JCA3I3UtivyMw
         mSsZRn8ceT3jKmVwS0Dmka5XFexx6+G7t+POnw95XBK4uO9+hJWe3PoZLm6hoWBIXLa+
         CGa3Q3WidkdnwXd6bL7tpf1VtezvDSaZmfpGs07uqThjV1OWoYBb1filTM8cw44xPrEB
         6ZXAve7ao21c0bZk6JWIR7QgKqA8bwjTCWRy5kqe40n+VrhXnFaCTyBpqSKDr9NR6iHD
         9STySWgx+USVCBqHq84qdgoWAqfHEOr8outxA9v9vxhCPBXtP9WSuq+AF1+1tUaCCPAK
         FAFw==
X-Gm-Message-State: AB4q+uHuoAqhq4dPwl5OQeLAzmerh9EUFp0vQ7NyepoTkH/ygd+u0ycZ
	zxq/+1NNPWKyqp4l99mwTff1X/7Z0AWC0q79s9c6EEdvHxkh1k9y/li4XBKl83bj
X-Gm-Gg: AZFdTZd1IN3WjAzkl2bSfwFTIV1O2t61DG7fn4zz6bY6MIOWa+0HxcHWNoVQwgYh2IX
	ZkSjhW1ZCmdM3hYY+WmZoUbpqN0+xoA2+AlARhZ9IEcXuaQYdma9cJNN+gb7IIYPo17BD+iGQxt
	v0IiQbUFy1LuI52kHwvhZe1mwMD0C/yk5sGWikRBXD3uaH+pW7vT5XyGbtdWrt3Dfy0K5Lb3AJ6
	H392vbg9ykg2767lZfx+/nM3GEK0A4tUw4Laq/GBPjH0RCHJ35mggfe+r2Fh8yQvVfyYvR6OrP8
	p1MQfE8YT6ibISMgHhHkpe3rkI1hadPbM52DtTnfKoq1nZ4276bWawcX140VEnR1yEhO5QYedLV
	MuC5WG/lxHxawFknPKQfNvaOQTAOsPfT+ifh/yly7xZo2qdtyob2375V1jI9OkdIkuOgdbAh5na
	57o7XdPjqNzfwznQfg+iSQLNxfhYUD+fO2OUCNxqnmeZZkYaJFA5X41e46jO8JuVqwTfzemr10j
	Xm0gWR6XTI79DZS2zXIfDuiUVj9pgTqkl9fNDkd31B57O5tTQD8vTMLRmjggSae9KpP6Mn+HCuM
	zK4qqf1BXcQXXaG/0qeuHiByL9a+rNcClpumWxz4mAGYdwZYbrLOnkNOXHI89SX3lB/3ZrEzhJr
	OGENoc1s/fNYubMxJ+HPkCtg0tG82UewCVqmbKEJ7drUMH0Q5ONCZLzAe7Gkg42xIXG0ZwwaC4O
	ZD27p2ttVSLObdnwF36B96QL5BRzEZbA==
X-Received: by 2002:a05:690c:6e83:b0:8b8:f063:b9ef with SMTP id 00721157ae682-8b919297de3mr104093077b3.47.1798749200428;
        Thu, 31 Dec 2026 12:33:20 -0800 (PST)
Received: from localhost ([172.58.14.200])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31fc2bdsm166385417b3.44.2026.12.31.12.33.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 12:33:19 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dongwon Shin <dongwon.shin@gmail.com>
Subject: [PATCH] MIPS: c-r4k: Flush the icache in flush_cache_mm()
Date: Thu, 31 Dec 2026 15:33:14 -0500
Message-ID: <20261231203314.75512-1-dongwon.shin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When a process exits, stale lines of its code can stay in the icache.
If a page of that code is then filled with other code, a CPU may execute
the old instructions.

On most CPUs nothing flushes the icache on this path:

 - exit_mmap() calls flush_cache_mm(), which flushes the dcache only, and
   does nothing at all on CPUs without dcache aliases.

 - exit_mmap() then unmaps with tlb->fullmm set, so tlb_start_vma()
   returns before it calls flush_cache_range().

 - When the page is mapped again, __update_cache() writes back the
   dcache if needed, but does not invalidate the icache.

R4000SC/MC and R4400SC/MC with dcache aliases are the exception, their
scache flush covers the icache.

Commit 0550d9d13e02 ("[MIPS] Remove redundant r4k_blast_icache() calls")
removed the icache flush from flush_cache_mm() and flush_cache_range().
Commit 2eaa7ec286db ("[MIPS] Handle I-cache coherency in
flush_cache_range()") brought back only the second one.

Blast the icache in flush_cache_mm() where the mm has a context, and the
dcache under the same condition as flush_cache_range() does for code.
Loongson-3, which keeps its caches coherent in hardware, overrides
flush_cache_mm() and is not affected.

This does not close the hole completely on SMP: flush_tlb_mm() can clear
the context of another CPU without flushing its icache, and
flush_cache_mm() then skips that CPU.

A test program writes small functions to a file in tmpfs, runs them from
a shared mapping in a child process, lets the child exit, writes other
functions to the same pages and runs those in a new child. On a Realtek
RTL8198C (MIPS 1074Kc, 32 byte cache lines), one core online, Linux
6.18, old functions ran in 358 and 351 of 1000 rounds in two runs
without a fix. If the child called munmap() before it exited, there were
none. With this change and a second one for the SMP case above, there
were none in three runs of 1000 rounds, with two cores online. This
change was not run without the second one.

The problem was found by reading the source with an AI assistant (Claude
Opus 5.6), which also wrote the change, the test program and this text.
A second one (OpenAI Codex, gpt-6.3-astra) reviewed an earlier version.

Fixes: 0550d9d13e02 ("[MIPS] Remove redundant r4k_blast_icache() calls")
Signed-off-by: Dongwon Shin <dongwon.shin@gmail.com>
---
Built, not run, on this tree: malta_defconfig changed to MIPS32R2 big
endian, SMP and UP, W=1. The tests ran on an OpenWrt 6.18 kernel for a
board that is not in mainline.

Not measured: the cost. exit and exec now blast the icache where the mm
has a context, and systems with several cores send IPIs for it even
without dcache aliases. If the dcache part is unwanted on CPUs without
aliases, it can be limited to cpu_has_dc_aliases, I have not tested
that. BMIPS5000 may want an exception, I cannot test that either.

I have a patch for the SMP case, too (context 1 instead of 0 in
flush_tlb_mm() and drop_mmu_context()), but have not reproduced that one
alone, so it is not included. I can send it if you want both together.

I can send the test program.

 arch/mips/mm/c-r4k.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/mips/mm/c-r4k.c b/arch/mips/mm/c-r4k.c
index d15e05c51..6e059286d 100644
--- a/arch/mips/mm/c-r4k.c
+++ b/arch/mips/mm/c-r4k.c
@@ -517,14 +517,20 @@ static inline void local_r4k_flush_cache_mm(void * args)
 		return;
 	}
 
-	r4k_blast_dcache();
+	if (cpu_has_dc_aliases || !cpu_has_ic_fills_f_dc)
+		r4k_blast_dcache();
+
+	/*
+	 * exit_mmap() does not call flush_cache_range(), so drop the code of
+	 * this mm here. Its pages may be filled with other code later, and
+	 * __update_cache() does not flush the icache then.
+	 */
+	mb(); /* cache instructions may be reordered */
+	r4k_blast_icache();
 }
 
 static void r4k_flush_cache_mm(struct mm_struct *mm)
 {
-	if (!cpu_has_dc_aliases)
-		return;
-
 	r4k_on_each_cpu(R4K_INDEX, local_r4k_flush_cache_mm, mm);
 }
 

base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.53.0

