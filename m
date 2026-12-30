Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652806;
	b=N6ITMoP47LNbE+EkrpqHGKpFEFIxf+H0IpZ0bRM4oN22SyExrxirKFqcCALql+yoG7/b
	 dJ3xEqg6qOCr7LbVquxSAIpF9pLqWQyheri1ktpBiO35OQdvv88Ek/egHV1C20RsyKucD
	 F4xhL7P990kdMJfwsy69G6lUEDBZrxgB3x+scuobZfs3rjt+IbOkrHbTs5wr+ZW+1q0GF
	 Brr2oNlpkdrF5nEm/x6BVBSopyc7GPjiVJU9Wp+y2XPqAAnJoRmiGLuXVRTMGsz93wR64
	 JluBE0vXj4apN9X82R7JNIG12uM2Abg3dOl9cfDtEBgNwm09NkXYVDN0//x6AtBZNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/1LYPSOSD8bDgJbSLIgw9J3J0TCgB9InCmAiCrbNFJw=;
	b=FOhe2q68Hq/nb5YSQiTEaKiinvwWSLHkr0EyWR761/7sr3H1eKudrLLLoKdqX5xcsski
	 QmkNsWGM8ArO7rBRrnaluozQYZ+3+YNAdxgvYb7UrwoSXtph/NicZSxgRIYQ5MgY0oID8
	 puXTJu192BRPEnvzFxI+WkWeugI1BF4EbrVOVK7J6DSw1PoqSuEzndEfJj3dTJfTXsBI9
	 cFBCF0cu5j4n34mL5CdCKvdwbP/YFyGL3Q9lt/ilTy+eykY17FxAkaxMuH5hazATPEAMK
	 RHiCUAY5Occ5GAwT/wW890FdhTXsfYK+UKyTLh8HLMpQ8D5rHpCyFvJ4YIcLMjI6a7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi+RrMsb;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1C5606A6A2
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 17:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1C5606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi+RrMsb
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so3330523eec.1
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 09:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652805; x=1799257605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1LYPSOSD8bDgJbSLIgw9J3J0TCgB9InCmAiCrbNFJw=;
        b=Bi+RrMsbaiekK6Hh8wADHlyIrtSUWZpX8r9hXfALoGhBJ0b6dpRGz0/1InU8QBa4o0
         VrSEWuG+ntfKxKRjxRsp7WcPCg+Pv9FKjE/MjsVnCYGYNnJE8/9LNIduWaQ2iwnC1Iui
         8e3tLVS5c6HiOgHkvZ1HwAvV0z1WM1rXL3C/eWfdcnCn4rTbWhDoTg7x+1XPGMnlELg/
         yAb3knnTCgLizcSP69T5nf+rweZVdrM8qDIR99ip1NJNxYhXnp+ZyccQp9usY9eavtCv
         pcnGJbiOo2q+7tNzOr0RG4kcvrNngi3K9aH2FHrwYDgNkxBDFcJuW7wmp4W9h0uWmU5O
         qQaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652805; x=1799257605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1LYPSOSD8bDgJbSLIgw9J3J0TCgB9InCmAiCrbNFJw=;
        b=bsSIGgaQUa21r6SksIxAJZJ/9xcU4s6YLvTqNlTwJO1K3Xo100Cx4kulRs5lB4o1sp
         Et7rnv7cliWllqji7uOByB1AiNk5Ywnch3GFQ7Wu26R+K4wmIm9x1h01PRnVCpcx4fNl
         e5fyxRifa4AlzM13zaGavhdyD2Ymk54r1IyQrkBRcu6+tRiJ5wIe+mbnE+0hju5ED7XM
         p2vwCXHlBlQUVmOLmdK8rTG2MCClUovM7m0GImLNzPika7zce0uYvT44EJfRgaDBK+ux
         OJKEkCTGGEzPhsLUTADKJVFZ3OKfjdFcDdxtmrf04hiFVjG4ekByl2oQq4r3hNhnsms5
         tNyg==
X-Gm-Message-State: AB4q+uEEYtPDblw7tlpuZjl4GRDZteO92MIa15xifivqSdO0F+y0HjdU
	7m7lfXXSYC8wJtD4ex3AllUZg0mar0pZms+Gxdqlq0/5RXUC+/QROLediSY9Ww==
X-Gm-Gg: AZFdTZfmbDIi2DhRdBRI2H9vvf4kg0a3ay7Ptr1fzbkaxG9SxuczBl8FntNRPpZ/Abk
	ZCGP0Uf/79i6QiUGHMQ5ARDsNJ/mYX3Nq6Z6fKCLFOuZ2zdVYJuL5szH3Jpow9pE2N3ZEf/uO7Z
	Y/bLqPTygc7Z3C/fTH6dY/J49KxZQvvtjSoz9N/mLAeLTFVXxhPW55aWxdoWRoPheDNKua6cz+1
	Tc2G4HlPv1w7kFG/8x9jXI4C7/2WXLKW18c0VIIybE33nHY74d7GZZuo5o5WXYZdXwPFnp9BXuU
	2e4il/ZG37T7mIU5peMfbhtUZ4GRqwJ+8tOuZh8kpxwDIxuVPmtG6J1Kb6dwZIEhcsIbMukCd4L
	HMZaHjtc5y1CUC6BTXMkpFOzQRBxMhZO6JlpuqPusNcU0XHWjTC+ypOQdhqM10vJLiMEBdbuOsI
	x4+DN4cuqaA7Jy6L3Ehr4j09EdZtb6Zjhrg70md0c+bt3YRWEsy0kBUe89SidTOqtiypR8FY7yU
	MDBjIYCg7RNUDzlXTcb74xSHQqrZBEHuEQFihNSr0mKoGFqmZTNIRH9+YDyViRxz3mBxUrt/rzb
	KuQJoN8j2bBAZvXT74jpC8hXhyOcmQ==
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr23675213eec.12.1798652804858;
        Wed, 30 Dec 2026 09:46:44 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm46576292eec.18.2026.12.30.09.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:46:44 -0800 (PST)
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
Subject: [PATCH v2 2/2] MIPS: Speed up the IRQ-masked bitops fallback
Date: Wed, 30 Dec 2026 09:44:59 -0800
Message-ID: <20261230174459.1131808-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174459.1131808-1-f.fainelli@gmail.com>
References: <20261230174459.1131808-1-f.fainelli@gmail.com>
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

Without usable LL/SC, the MIPS test-and-modify bitops load the same
volatile word twice. Use the generic non-atomic bitops under a raw
IRQ save guard so the test and update share one load.

The public bitops compute a word pointer and a bit offset, but pass
the original bitmap and bit number to the fallback. Split the bit
number before acquiring the guard. On a 64-bit Cobalt Qube 2 build,
GCC 15.3 then emits the three word address instructions before
masking interrupts.

Move the fallbacks into mips-atomic.c so the compiler can inline
the IRQ helpers without expanding the CP0 status register sequences
at each bitop call site. This removes two calls per operation on the
Qube 2 and adds 96 bytes to the kernel text. Keep the original
copyright notices with the moved code.

  Qube 2 64-bit, ns per sequence      Before    After   Change
  Test-and-set-lock, change, clear    795.41   498.66   -37.31%
  Set, change, clear                  674.82   473.91   -29.77%

These are the original direct fallback measurements. An initcall
rotated the implementations in the same boot, discarded a warm-up
and timed 12 rounds of 50,000 iterations on a private two-word
bitmap with ktime_get_ns(). The guarded helpers generate the same
instructions as the ones measured on this board.

Cc: Ralf Baechle <ralf@linux-mips.org>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/bitops.h |   5 +-
 arch/mips/lib/Makefile         |   2 +-
 arch/mips/lib/bitops.c         | 162 ---------------------------------
 arch/mips/lib/mips-atomic.c    | 128 ++++++++++++++++++++++++++
 4 files changed, 130 insertions(+), 167 deletions(-)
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
index a9b72eacfc0b..cde3f6fbaa0a 100644
--- a/arch/mips/lib/mips-atomic.c
+++ b/arch/mips/lib/mips-atomic.c
@@ -10,7 +10,10 @@
  */
 #include <asm/irqflags.h>
 #include <asm/hazards.h>
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/compiler.h>
+#include <linux/irqflags.h>
 #include <linux/preempt.h>
 #include <linux/export.h>
 #include <linux/stringify.h>
@@ -111,3 +114,128 @@ notrace void arch_local_irq_restore(unsigned long flags)
 EXPORT_SYMBOL(arch_local_irq_restore);
 
 #endif /* !CONFIG_CPU_HAS_DIEI */
+
+/*
+ * IRQ-masked bitops for CPUs without usable LL/SC. Keep these here so
+ * the compiler can inline the IRQ save and restore helpers above.
+ *
+ * The callers pass the original bit number and bitmap. Split the bit
+ * number before taking the guard so the compiler can calculate the
+ * word address with interrupts still enabled.
+ *
+ * Copyright (c) 1994-1997, 99, 2000, 06, 07 Ralf Baechle (ralf@linux-mips.org)
+ * Copyright (c) 1999, 2000  Silicon Graphics, Inc.
+ */
+DEFINE_LOCK_GUARD_0(raw_irqsave,
+		    raw_local_irq_save(_T->flags),
+		    raw_local_irq_restore(_T->flags),
+		    unsigned long flags)
+
+/**
+ * __mips_set_bit - Atomically set a bit in memory.  This is called by
+ * set_bit() if it cannot find a faster solution.
+ * @nr: the bit to set
+ * @addr: the address to start counting from
+ */
+void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
+{
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	__set_bit(nr, addr);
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
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	__clear_bit(nr, addr);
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
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	__change_bit(nr, addr);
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
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	return __test_and_set_bit(nr, addr);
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
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	return __test_and_clear_bit(nr, addr);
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
+	addr += BIT_WORD(nr);
+	nr %= BITS_PER_LONG;
+
+	guard(raw_irqsave)();
+	return __test_and_change_bit(nr, addr);
+}
+EXPORT_SYMBOL(__mips_test_and_change_bit);
+
+bool __mips_xor_is_negative_byte(unsigned long mask,
+				 volatile unsigned long *addr)
+{
+	unsigned long data;
+
+	guard(raw_irqsave)();
+	data = *addr;
+	*addr = data ^ mask;
+
+	return (data & BIT(7)) != 0;
+}
