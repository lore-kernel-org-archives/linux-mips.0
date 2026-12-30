Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652804;
	b=KaWEQrFSezne1p2eJ751rsnb+oi86vELaac7ijk4fPcN4BlBhYH5/deeXf+b83d4i+At
	 YayLVj2YRluxFN/y3j2zkGVsBmyi/OxB1OhPfuGCHt5lr8S1AuT5UJLhhu9etPaP9wqDo
	 MgoSENcU8WmGL0zcahMPpCtL6T07wptiIl7XaQrISWMcP++3Pl0HRFJZp61A09rb8ye3H
	 qRAj9mBT6kzMnomc4gFsrJ/5WQFhrwxlOqeG8MQXQMsBwaDtf1sBofABeR0JR9CLwlIr/
	 VSBPICrZWee730tb+I1tlIiaIF0a1FKcl1vbSL42IpwAdQJPTcx2J6fCpejoSIkOgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
	b=Jmzl5OdJsIxknpLsHWNVsloOC6N448PPe40WdUQnAG+QjctKzFdvG9vJeGC9elz14Ge2
	 PMBvN08O9O7TiJskBS++g7kPIDu7kDFEX+6LOZtjOYXLkXIARJuhSP0RsTN8GaU5RkfbZ
	 5vK+SSH9/yY8yfS5vbwVlDQJ507dvzp0AKAKuz+ntU/pAtLv+jYm76Y8U4VSfsm0ETf10
	 tNSTcBJ+wbC/fM8+qnhUOBYSbklpItgnsRj4c3ZFgwUsNH2OJlulAnX7R9db46P7UWYAd
	 bj4+fAqPFaF0UVZxVmqvj0WArq8CVIQ+bAu+1XlvNb89Wplq3Oklh2zofVCQJC92sNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikXwbdSz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4B6606A683
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 17:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikXwbdSz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so12717659eec.0
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 09:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652802; x=1799257602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
        b=ikXwbdSza6jhY4iCda3lDwz0EU7xqCIwjteO38BFuKMJafosMbMzXdUCXitouoxaAQ
         X6kMIr3q2FfuujWt0FENnQ/CEOqKiTRyQZo7r/TlbdEMvwWqm5WgWH7307DqHpeKOMwu
         N7MVA3RJ/cZUCA698mHp4J4G/oLkjcsMHOwgS7FTL+5Yj42R4qk3IPgEKN7Q1uu32RnS
         l15cS4/ZikyojKDIaK7B7JAjiJtuM5olW8yU565AtB5cWcgE+ScI7TXnEX0lgXdUOAhK
         cu90LPkCfFh+tWEDVQOcImiCk+Z5RJFVYzdlYok+wk5B110565UuHqRj8rvMkZSVPVNH
         17FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652802; x=1799257602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
        b=t7JTUJm1yxi4xc5ntZW54Vo/BYHXtKdzac7C87NZprmZX+VecgC2na14QTseSuhAb0
         hwJstdnWh776g3NwOFop5bu7e34rUdNssFAZZVH2b0uQRrIpui43Agd/u/ZGxcNObg1J
         xwQCjwg2KgdRe0p0sCcG1seEqJg/zhRXj1YWWH/htBOBWCedyBpfliuHzJGTyeYD+H4X
         k8vUE3GP9SfhKcBtNhE5/jlRSA/R5pbG2dY9Up7DvnLAJUO5tX1PYVUSXiXt+ZWQ9yo9
         b5w4/APPxk/AK63izHJWGSSt/pl/D+iw1wIk2Q50pOj2VZoOkoFCDBCKfbOD9wXJN/mw
         H4WA==
X-Gm-Message-State: AB4q+uFmHWeANa5N/QVtGFN6bPPgjfunNkTKUdvLwXhpMNuqAta+X1v1
	/BA3OTGtGXJt5CMIsg2uLm3ghGmAklEM3vE8gCuntyJdpiYP+g6WB7wY8FAXWg==
X-Gm-Gg: AZFdTZfqa5Qh/0M03hKFaMXUSc75q6ffIVeZuCPVw5G7uwKpxw8fE7N+XTQIZXmr3W2
	7O81hWM4EnW1yIz7fewl6a/hHXuNC86DNZpUUyuXXErySivef+pcrczM7IbWs78FzWfIfnX5rj8
	LQZbRgzK1Nh7RD188/247/gJCJTDW9dSoAxo3OKQPyHqyPxbubFiALTHAzHLeTf8CmfWIBUkS6E
	j+i1ZBZMjp1qVZ3oCq/KJow4ct5vmVPaqOwKQLo3gy2Jdv1dX4xObSgrFE9FKSmNP98LcOQ25zx
	X9wShOVkpK10KxcdrqScqVrV/+wvxqlyg4Dw/LQZOrC5ad9OhE6Iuk7vaw8Hsj4BnxoI2sYkXis
	Xd/bO222/C5BFWKopwbGpWZiwitHWTaGwKakT0XRtkpCmUq3GzIQSkwPYeBZnsciYNprCD6axfh
	4UTK9yt0ykcamur382NpUwvjC6dbjcHweON0Lo6Jg8CTc159KoeHoMqoyse96om1D9bmL0/ihZh
	sjAGDf/P1h4KctTypHO9GDLguF6SSAslHvyIdmOuiMhHAhQb5PVfKkoOutD1FjI0KNUAwyyupMe
	3wGFzyifFAP6UNGBeogpCb86VG0Reg==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr37285132eec.19.1798652802291;
        Wed, 30 Dec 2026 09:46:42 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm46576292eec.18.2026.12.30.09.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:46:41 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org,
	Yury Norov <yury.norov@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Ralf Baechle <ralf@linux-mips.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	kaloz@kernel.org
Subject: [PATCH v2 0/2] MIPS: Speed up IRQ-masked bitops and add benchmarks
Date: Wed, 30 Dec 2026 09:44:57 -0800
Message-ID: <20261230174459.1131808-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Yury and Thomas,

This series speeds up atomic bit updates on MIPS CPUs without usable
LL/SC. The test-and-modify operations now load the bitmap word once.
Moving the fallbacks into mips-atomic.c also lets GCC inline the IRQ
save and restore helpers. The LL/SC path is unchanged.

Changes since v1

* Add a standalone patch for lib/test_bitops.c at Yury's suggestion.
  It benchmarks both sequences through the public bitops API and
  checks the old bit values and the final bitmap.
* Use a local raw_irqsave guard for all seven MIPS helpers.
* Preserve both sets of copyright notices and copy Ralf on the series.

I also tried Yury's suggestions for simplifying the fallback. The
public bitops compute the word address and bit offset for LL/SC but
pass the original arguments to the fallback. On a 64-bit Cobalt
Qube 2 build, removing the split moved three address calculations
inside the IRQ-disabled section, so v2 keeps it before the guard.

Inlining the IRQ sequences at the call sites grew .text by 53,952
bytes for set_bit() alone and 120,720 bytes for all six operations.
Keeping the fallbacks out of line costs 96 bytes on the same build.

The Qube 2 timings in patch 2 come from the original hardware run.
All seven helpers match v1's instructions and relocations across the
nine original configurations.

The new benchmark passed on QEMU Malta with MIPS32r2 and MIPS64r2
using LL/SC. To exercise the fallback on a Nevada kernel running on
an emulated 24Kf, I used CFLAGS_test_bitops.o=-Dkernel_uses_llsc=0
for the test object alone. The module also loaded, ran and unloaded
on that configuration.

  QEMU -icount shift=4, virtual ns per sequence    Before    After
  Test-and-set-lock, change, clear                2573.99  1695.45
  Set, change, clear                              2166.79  1499.25

A separate PREEMPT and lockdep build passed checks with IRQs initially
enabled and disabled. Both the baseline and v2 reported the same
smp_processor_id() warning sites in signal, cache and TLB code.

Florian Fainelli (2):
  lib/test_bitops: Benchmark atomic bit updates
  MIPS: Speed up the IRQ-masked bitops fallback

 arch/mips/include/asm/bitops.h |   5 +-
 arch/mips/lib/Makefile         |   2 +-
 arch/mips/lib/bitops.c         | 162 ---------------------------------
 arch/mips/lib/mips-atomic.c    | 128 ++++++++++++++++++++++++++
 lib/Kconfig.debug              |  13 +--
 lib/test_bitops.c              |  89 ++++++++++++++++--
 6 files changed, 217 insertions(+), 182 deletions(-)
 delete mode 100644 arch/mips/lib/bitops.c


base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
