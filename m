Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534967;
	b=FVdvyG96jxYmZqNcHY4p17Y/ut2+zoLr9LhVePTjhFVo+aAeBDrbG/WK9rZvswq8JNI7
	 sk2hX+0XjtYipaPUUhW1a41yYefCBQ+PANDtj/vcF2sxvLKBifGBJm7g07QVsUZpeFxqz
	 aKprLzVnSs1J4XI//abxRPhLs5CrMDuL6JZ2u6EoOsFrvU8dJxwFrQC+aBDGNUzcGxsI9
	 zG3idiWMA/1u0EpsWA2RgN6ZbqTIFLkQnm2dYAv8gSk/1fGpMNQioUqd4mhzpiltqYQwh
	 q6R2mPYhrEl1AoxXOVZo0awZ0vcgnsTENkZUDIXJ7pz4rvNMUa0ijokiyrEa3N4A7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i/s0SAP7EKf6Gprom/m+LgT5zpxkr2BXmOFUhsi4LQQ=;
	b=Mc1ce4WxDIX/oDiFqdB2qnQU74Q7nAoXhhCbrI5D5xJdhFEcacztljVHTosvj54qJ9bw
	 lvtGprQmbYttFPSDxlLWaKdfT4W0eVHD2fkdBankib7YD2FLU/je7OuH5LVePfegsqAtI
	 94g3/YuuhtRTzwL0wJZ+xxzIJTQAx6QmVSJ/nEay5IF4imkyScV8iNUvLqnYUbrPVnyf9
	 ITgn5bD+WTjHPRKg0wB2BOQUEXvC3sDdjrCP9LO9psK/StrmLsUYW1ziBJCWbCOPk+k6T
	 zN2ZNwOtkfWWExj6L+D7p+6JJavTsJ4Vvhzcs7m1wEsLedBTp1bLsAHzf3huGH3rPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NWIb/Jpy";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CAC606A332
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CAC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWIb/Jpy
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so1025972c88.1
        for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 11:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534961; x=1798139761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/s0SAP7EKf6Gprom/m+LgT5zpxkr2BXmOFUhsi4LQQ=;
        b=NWIb/JpyswAeD0EBdE4Q1DN0VGfpKkFKi7yq9u0FOO9jPN/uh/wq/UqrrvBB+T+wGc
         3EYQs/8k7CnV6Rz5R7lLGDZPF9OqDlFcG+KzWOrxnPbpWkcM0EcgsZNWyu3Heub90XzP
         OQNISlY7GwevWfLVA5Q/hAN1GrH0ULKzZLNmsHzFApPenLXCOx0MS438WSwp+nWvrQXL
         3Gb++dajT91MOp6TAl2fLNIpMKzfh4uygIPKLc0UJmyp6RnOCH0xlxI54dW91pLVXMe6
         dB8f33/J4i0xNDSXDF9BWxQP58TVpCT1ow7FR1EnRfManUnEOI1Hg8RogwMBPjc8M5rQ
         2aKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534961; x=1798139761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/s0SAP7EKf6Gprom/m+LgT5zpxkr2BXmOFUhsi4LQQ=;
        b=aITvmbhbq56Hfe4IK3Ser6Q8OTNqOdsla0GDj9dn4AeaPW1J3/cIYonG4c54ExMmnZ
         hYega4mLunQtPj7p5J6aDrojAmDwuH+SjxZ5KBUHc9fEwU/8YblOfYm1tCqYcShnweu1
         PxzbQtfGeqlxXo0h8B2Q3K4tT1JDTIqiEMmq4Cz+O3C0aUfWGvBiHDw+NWvp0ZCTQpJg
         cpUoJhpbYqsI4LGv7vN5qZqKXYQl0bo8q4LodNm9WIQHs+8FIn41LnhldxjtcqPx3Xyt
         ORrhT//pkutcP/XQOxizU+Z4oCu0jpiW3Yiv5wmwKG0eeYNyHHIet3EFm7pUhnOfPoUx
         r3Yw==
X-Gm-Message-State: AB4q+uFp3EuU3YsX4yuF8D3C3u5Yls5Zr62ZFkBd9SrBhaFPPaNOJUst
	/oFHVhfLs3EZFqeCevYjve43kmxBrnJYmO5friWqF/mzvcdIcQYKJ0+PXjt07Q==
X-Gm-Gg: AZFdTZe3vJ4xyVwroCzo7PKSIuDpSx8Ql9QUlBUdpcT/YLSMcR2BmF9zOCEuGMUgem8
	P/n1ThjYtREP3z2dwBab3M/D1TpnH3eRRJ7vEQHBGlXfSXh60q954jpCW8SEsbcfXYKdeB9JiFP
	3GaC8kYOumroRvDSVTv+TLVldBCxB87YCwGPRuVQS+dPeOYGVxBuxJuQxBsjFa0QcAKxqf9y50x
	c5/bTj9EAZJpn7/tPD73tOerqHUAOHgK+rNsBzgf4HcbYmOov8bfyjL78PJ9Ue1Q2c1L14c2gMK
	H+lxBpconaqsjgkpbqCDuvOoOsoRABT7PmrX6LQZIX4VtaELwregsGu9xNB0N7mCCnXUSY57EHo
	xG8Q8CV0qUhkbR5evu9i0PDEcdERiGaIocUzUZDa4YcTf3ZmIt4+jt31lMXDzHjXTiiTPFF8Egr
	HbCEUxJk4ofBI3UbbMPTgNhTeqiKRymQXZUJmTLwkTbYmWxwxOBU+3mxNb9NQpVz/kMytbfrMD+
	9Ekp8VOB+4seRsr/qRoY4m+f1eDVaDm9mMnnLplMtcf67M5U073IFuysRn89NRTo+lSE5DvFTBI
	1rFCc7gezFOjNcoRlpvSkxQXcODWSA==
X-Received: by 2002:a05:701a:cc88:20b0:1b6:2066:f506 with SMTP id a92af1059eb24-1bc09e44329mr2468243c88.32.1797534960159;
        Thu, 17 Dec 2026 11:16:00 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm20040989c88.7.2026.12.17.11.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:15:59 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@openwrt.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MIPS: Speed up the IRQ-masked bitops fallback
Date: Thu, 17 Dec 2026 11:15:24 -0800
Message-ID: <20261217191531.1298617-1-f.fainelli@gmail.com>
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

Without LL/SC, the MIPS test-and-modify bitops read the same volatile
word twice. Use generic non-atomic bitops under the existing IRQ
protection to test and update the word with a single load.

Only the read-modify-write needs IRQ protection. Compute the target
word address (addr) and bit offset (nr) before raw_local_irq_save()
so the compiler can keep this work outside the critical section
whenever possible and shorten the time spent with IRQs disabled.

Move the fallbacks into mips-atomic.c so the compiler can inline the
IRQ save and restore helpers. On the 64-bit Cobalt Qube 2 build,
GCC 15.3 eliminates two calls per operation.

A kernel initcall timed the old and new fallbacks directly with
ktime_get_ns() in the same boot, rotating the order each round.
After a warm-up, it ran 12 rounds of 50,000 iterations per sequence
on a private two-word bitmap. Times are medians in ns per sequence.
The first sequence runs test-and-set-lock, test-and-change and
test-and-clear.

                    Test and modify         Set, change, clear
Kernel              Old     New  Change       Old     New  Change
Qube 2 64-bit    795.41  498.66 -37.31%    674.82  473.91 -29.77%
Qube 2 32-bit    766.13  494.55 -35.45%    656.90  446.20 -32.08%
SiByte 64-bit    172.89  146.58 -15.22%    154.06  136.58 -11.35%
SiByte 32-bit    172.84  150.34 -13.02%    154.06  136.57 -11.35%
MTX-1            508.42  449.22 -11.64%    453.49  414.43  -8.61%
CI20             143.31  140.84  -1.72%    130.61  130.75  +0.11%

QEMU MIPS32r2   1208.91 1159.32  -4.10%   1044.84 1044.82   0.00%
QEMU MIPS64r2   1234.29 1186.25  -3.89%   1120.65 1088.65  -2.86%
QEMU Nevada     2528.48 1648.08 -34.82%   2169.38 1500.05 -30.85%

Only the 64-bit Qube 2 kernel normally uses this fallback among the
boards tested. The others use LL/SC, which is unchanged. The CI20
set/change/clear difference is within run-to-run variation.
QEMU timings use virtual time (-icount). The Nevada kernel ran on
an emulated 24Kf.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/bitops.h |   5 +-
 arch/mips/lib/Makefile         |   2 +-
 arch/mips/lib/bitops.c         | 162 ---------------------------------
 arch/mips/lib/mips-atomic.c    | 144 ++++++++++++++++++++++++++++-
 4 files changed, 144 insertions(+), 169 deletions(-)
 delete mode 100644 arch/mips/lib/bitops.c

diff --git a/arch/mips/include/asm/bitops.h b/arch/mips/include/asm/bitops.h
index 42f88452c920..c3e54e93fd3d 100644
--- a/arch/mips/include/asm/bitops.h
+++ b/arch/mips/include/asm/bitops.h
@@ -60,10 +60,7 @@
 	__orig;							\
 })
 
-/*
- * These are the "slower" versions of the functions and are in bitops.c.
- * These functions call raw_local_irq_{save,restore}().
- */
+/* IRQ-masked fallbacks for CPUs without usable LL/SC. */
 void __mips_set_bit(unsigned long nr, volatile unsigned long *addr);
 void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr);
 void __mips_change_bit(unsigned long nr, volatile unsigned long *addr);
diff --git a/arch/mips/lib/Makefile b/arch/mips/lib/Makefile
index 5d5b993cbc2b..03f21ebb3b8b 100644
--- a/arch/mips/lib/Makefile
+++ b/arch/mips/lib/Makefile
@@ -3,7 +3,7 @@
 # Makefile for MIPS-specific library files..
 #
 
-lib-y	+= bitops.o csum_partial.o delay.o memcpy.o memset.o \
+lib-y	+= csum_partial.o delay.o memcpy.o memset.o \
 	   mips-atomic.o strncpy_user.o \
 	   strnlen_user.o uncached.o
 
diff --git a/arch/mips/lib/bitops.c b/arch/mips/lib/bitops.c
deleted file mode 100644
index 00aee98e9d54..000000000000
--- a/arch/mips/lib/bitops.c
+++ /dev/null
@@ -1,162 +0,0 @@
-/*
- * This file is subject to the terms and conditions of the GNU General Public
- * License.  See the file "COPYING" in the main directory of this archive
- * for more details.
- *
- * Copyright (c) 1994-1997, 99, 2000, 06, 07 Ralf Baechle (ralf@linux-mips.org)
- * Copyright (c) 1999, 2000  Silicon Graphics, Inc.
- */
-#include <linux/bitops.h>
-#include <linux/bits.h>
-#include <linux/irqflags.h>
-#include <linux/export.h>
-
-
-/**
- * __mips_set_bit - Atomically set a bit in memory.  This is called by
- * set_bit() if it cannot find a faster solution.
- * @nr: the bit to set
- * @addr: the address to start counting from
- */
-void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	*a |= mask;
-	raw_local_irq_restore(flags);
-}
-EXPORT_SYMBOL(__mips_set_bit);
-
-
-/**
- * __mips_clear_bit - Clears a bit in memory.  This is called by clear_bit() if
- * it cannot find a faster solution.
- * @nr: Bit to clear
- * @addr: Address to start counting from
- */
-void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	*a &= ~mask;
-	raw_local_irq_restore(flags);
-}
-EXPORT_SYMBOL(__mips_clear_bit);
-
-
-/**
- * __mips_change_bit - Toggle a bit in memory.	This is called by change_bit()
- * if it cannot find a faster solution.
- * @nr: Bit to change
- * @addr: Address to start counting from
- */
-void __mips_change_bit(unsigned long nr, volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	*a ^= mask;
-	raw_local_irq_restore(flags);
-}
-EXPORT_SYMBOL(__mips_change_bit);
-
-
-/**
- * __mips_test_and_set_bit_lock - Set a bit and return its old value.  This is
- * called by test_and_set_bit_lock() if it cannot find a faster solution.
- * @nr: Bit to set
- * @addr: Address to count from
- */
-int __mips_test_and_set_bit_lock(unsigned long nr,
-				 volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-	int res;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	res = (mask & *a) != 0;
-	*a |= mask;
-	raw_local_irq_restore(flags);
-	return res;
-}
-EXPORT_SYMBOL(__mips_test_and_set_bit_lock);
-
-
-/**
- * __mips_test_and_clear_bit - Clear a bit and return its old value.  This is
- * called by test_and_clear_bit() if it cannot find a faster solution.
- * @nr: Bit to clear
- * @addr: Address to count from
- */
-int __mips_test_and_clear_bit(unsigned long nr, volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-	int res;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	res = (mask & *a) != 0;
-	*a &= ~mask;
-	raw_local_irq_restore(flags);
-	return res;
-}
-EXPORT_SYMBOL(__mips_test_and_clear_bit);
-
-
-/**
- * __mips_test_and_change_bit - Change a bit and return its old value.	This is
- * called by test_and_change_bit() if it cannot find a faster solution.
- * @nr: Bit to change
- * @addr: Address to count from
- */
-int __mips_test_and_change_bit(unsigned long nr, volatile unsigned long *addr)
-{
-	volatile unsigned long *a = &addr[BIT_WORD(nr)];
-	unsigned int bit = nr % BITS_PER_LONG;
-	unsigned long mask;
-	unsigned long flags;
-	int res;
-
-	mask = 1UL << bit;
-	raw_local_irq_save(flags);
-	res = (mask & *a) != 0;
-	*a ^= mask;
-	raw_local_irq_restore(flags);
-	return res;
-}
-EXPORT_SYMBOL(__mips_test_and_change_bit);
-
-bool __mips_xor_is_negative_byte(unsigned long mask,
-		volatile unsigned long *addr)
-{
-	unsigned long flags;
-	unsigned long data;
-
-	raw_local_irq_save(flags);
-	data = *addr;
-	*addr = data ^ mask;
-	raw_local_irq_restore(flags);
-
-	return (data & BIT(7)) != 0;
-}
diff --git a/arch/mips/lib/mips-atomic.c b/arch/mips/lib/mips-atomic.c
index a9b72eacfc0b..d68e8afe04ab 100644
--- a/arch/mips/lib/mips-atomic.c
+++ b/arch/mips/lib/mips-atomic.c
@@ -3,14 +3,16 @@
  * License.  See the file "COPYING" in the main directory of this archive
  * for more details.
  *
- * Copyright (C) 1994, 95, 96, 97, 98, 99, 2003 by Ralf Baechle
+ * Copyright (C) 1994-2000, 2003, 2006, 2007 Ralf Baechle (ralf@linux-mips.org)
  * Copyright (C) 1996 by Paul M. Antoine
- * Copyright (C) 1999 Silicon Graphics
+ * Copyright (C) 1999, 2000 Silicon Graphics, Inc.
  * Copyright (C) 2000 MIPS Technologies, Inc.
  */
 #include <asm/irqflags.h>
 #include <asm/hazards.h>
+#include <linux/bitops.h>
 #include <linux/compiler.h>
+#include <linux/irqflags.h>
 #include <linux/preempt.h>
 #include <linux/export.h>
 #include <linux/stringify.h>
@@ -111,3 +113,141 @@ notrace void arch_local_irq_restore(unsigned long flags)
 EXPORT_SYMBOL(arch_local_irq_restore);
 
 #endif /* !CONFIG_CPU_HAS_DIEI */
+
+/*
+ * Keep the non-LL/SC bit operations here so the compiler can inline the
+ * IRQ helpers above. Split the bit number before masking interrupts to
+ * keep the word address calculation out of the critical section.
+ */
+
+/**
+ * __mips_set_bit - Atomically set a bit in memory.  This is called by
+ * set_bit() if it cannot find a faster solution.
+ * @nr: the bit to set
+ * @addr: the address to start counting from
+ */
+void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	unsigned long flags;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	__set_bit(nr, addr);
+	raw_local_irq_restore(flags);
+}
+EXPORT_SYMBOL(__mips_set_bit);
+
+/**
+ * __mips_clear_bit - Clears a bit in memory.  This is called by clear_bit() if
+ * it cannot find a faster solution.
+ * @nr: Bit to clear
+ * @addr: Address to start counting from
+ */
+void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	unsigned long flags;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	__clear_bit(nr, addr);
+	raw_local_irq_restore(flags);
+}
+EXPORT_SYMBOL(__mips_clear_bit);
+
+/**
+ * __mips_change_bit - Toggle a bit in memory. This is called by change_bit()
+ * if it cannot find a faster solution.
+ * @nr: Bit to change
+ * @addr: Address to start counting from
+ */
+void __mips_change_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	unsigned long flags;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	__change_bit(nr, addr);
+	raw_local_irq_restore(flags);
+}
+EXPORT_SYMBOL(__mips_change_bit);
+
+/**
+ * __mips_test_and_set_bit_lock - Set a bit and return its old value.  This is
+ * called by test_and_set_bit_lock() if it cannot find a faster solution.
+ * @nr: Bit to set
+ * @addr: Address to count from
+ */
+int __mips_test_and_set_bit_lock(unsigned long nr,
+				 volatile unsigned long *addr)
+{
+	unsigned long flags;
+	int res;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	res = __test_and_set_bit(nr, addr);
+	raw_local_irq_restore(flags);
+
+	return res;
+}
+EXPORT_SYMBOL(__mips_test_and_set_bit_lock);
+
+/**
+ * __mips_test_and_clear_bit - Clear a bit and return its old value.  This is
+ * called by test_and_clear_bit() if it cannot find a faster solution.
+ * @nr: Bit to clear
+ * @addr: Address to count from
+ */
+int __mips_test_and_clear_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	unsigned long flags;
+	int res;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	res = __test_and_clear_bit(nr, addr);
+	raw_local_irq_restore(flags);
+
+	return res;
+}
+EXPORT_SYMBOL(__mips_test_and_clear_bit);
+
+/**
+ * __mips_test_and_change_bit - Change a bit and return its old value. This is
+ * called by test_and_change_bit() if it cannot find a faster solution.
+ * @nr: Bit to change
+ * @addr: Address to count from
+ */
+int __mips_test_and_change_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	unsigned long flags;
+	int res;
+
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+	raw_local_irq_save(flags);
+	res = __test_and_change_bit(nr, addr);
+	raw_local_irq_restore(flags);
+
+	return res;
+}
+EXPORT_SYMBOL(__mips_test_and_change_bit);
+
+bool __mips_xor_is_negative_byte(unsigned long mask,
+				 volatile unsigned long *addr)
+{
+	unsigned long flags;
+	unsigned long data;
+
+	raw_local_irq_save(flags);
+	data = *addr;
+	*addr = data ^ mask;
+	raw_local_irq_restore(flags);
+
+	return (data & BIT(7)) != 0;
+}

base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
