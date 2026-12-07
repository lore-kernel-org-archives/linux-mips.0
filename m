Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643614;
	b=Hgok/hCkUgGUHAIZQUm5TAG3FXg7fbHwq4b8RRU58qzlvmQtbiGI19N10GA+QT1S1n5u
	 rDZzB+sJn2bjvHql6k4utLUkMSejssgJGsb+qbxK+8JYLyrCNyXqAf8rTNlURMucc+LpU
	 /eaPWiyd7OBqyH/03YUDRqmaJN0s2DXXBDwt9MyVepGCnY8uSygoolV7ItYU9myFw1Mj9
	 4T+C8m2V6ulphBYP1Th8IvHV39SoaxUebhjzGdfd3vHonKqJRUMWbZmRQukIedVf4trd/
	 D6OwkFq/Qu67K/+a6aBGpTU0HAy0zi8qNtWQeZpjEmlWPfhKwoqM6OY1xxm5+nEou7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=poBhghnObYxhWWfQ1lKp5AWTCknazXXlCxi6JwoNMT4=;
	b=p6C3zWKsSIHyVQ5xZrNb0RiN40Ag816baXR0z8AK+5BDWlwZXqEzKIJNdsMftGAQWrrR
	 xus0MoTUpCOWtn8wHRYIwVU+O/iltYtAj/YfxxMYXy1Goa3NfUIko3JKhAfJy8Ezh1OUL
	 gl4A3sexS9zSgzdij2evGmF4WvpX8u/rs1SZVPLTANTq+r10+7/l3l5Tu+5r1nLlq+li8
	 R10D4n3F4z1BvZDK/WNw3hKLATGIczLUOj/+IV1hAbMEBVnXksqz+KO9QhjiY60nDbf4N
	 KPF6SYx9ikz6TLJ2IKYQ199fB0xvJ+ItzbgLtsqxj/q5NL3Iq6YFkIIorNlNjhTKBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaURYgIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7C2606A680;
	Mon,  7 Dec 2026 11:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaURYgIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0421F00A2E;
	Mon,  7 Dec 2026 11:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643614;
	bh=poBhghnObYxhWWfQ1lKp5AWTCknazXXlCxi6JwoNMT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PaURYgIjd9NDyr5dcV5P5XjGWHnSfUJFsYZUs7B+t5UeJGbQwoFLfoEeWVzpLzOMS
	 SUN8Eho09YYtRSh9sjN2BmnIh3w2VKv2p3RuFy04QVN7Wbbyv186HT9lAkKAJ/40DT
	 9muFLQs0691Py1GYaIzu2i2//8VWcR63C9trgGr4Xe01KZpgu5JV4vYuUxEvU13Sxb
	 4hyhoBaZ6LDVFRfu0GtQQDMi0QiDjiao423DFdAN5nzBpqIP7R3rUP+GTBdme1Sg7U
	 ptHJwXVYXuf95D8bayjvaaja2B+ZfOfQ4q2z+C8S0H6vG71tN4DCiBhZuvMqvN5O1l
	 IU/+X08ye1i6A==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 11/30] MIPS: SGI-IP27: load the kernel at node offset 0x40000
Date: Mon,  7 Dec 2026 12:39:25 +0100
Message-ID: <807636b99ec77395ef63f849d91d0aa8111c430f.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

A Bedrock machine's PROM owns node memory below offset 0x40000. Link
both the mapped and the unmapped kernel there instead of at 0x1c000.
On an Origin 200/2000 the kernel moves up by 144KB, and the 144KB
below it stays reserved and unused.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/mach-ip27/kernel-entry-init.h |  2 +-
 arch/mips/include/asm/sn/mapped_kernel.h            |  6 +++---
 arch/mips/sgi-ip27/Platform                         | 11 ++++++-----
 3 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
index 1bedd3c3bc58..958f4b390df8 100644
--- a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
+++ b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
@@ -49,7 +49,7 @@
 	dli	t0, 0xffffffffc0000000
 	dmtc0	t0, CP0_ENTRYHI
 	GET_NASID_SHFT	t3, t0
-	li	t0, 0x1c000		# Offset of text into node memory
+	li	t0, 0x40000		# Offset of text into node memory
 	dsllv	t1, t1, t3		# Shift text nasid into place
 	dsllv	t2, t2, t3		# Same for data nasid
 	or	t1, t1, t0		# Physical load address of kernel text
diff --git a/arch/mips/include/asm/sn/mapped_kernel.h b/arch/mips/include/asm/sn/mapped_kernel.h
index 3f1049807018..28227718e391 100644
--- a/arch/mips/include/asm/sn/mapped_kernel.h
+++ b/arch/mips/include/asm/sn/mapped_kernel.h
@@ -10,7 +10,7 @@
 
 /*
  * Note on how mapped kernels work: the text and data section is
- * compiled at cksseg segment (LOADADDR = 0xc001c000), and the
+ * compiled at cksseg segment (LOADADDR = 0xc0040000), and the
  * init/setup/data section gets a 16M virtual address bump in the
  * ld.script file (so that tlblo0 and tlblo1 maps the sections).
  * The vmlinux.64 section addresses are put in the xkseg range
@@ -18,8 +18,8 @@
  * on IRIX to see where the sections go. The Origin loader loads
  * the two sections contiguously in physical memory. The loader
  * sets the entry point into kernel_entry using a xkphys address,
- * but instead of using 0xa800000001160000, it uses the address
- * 0xa800000000160000, which is where it physically loaded that
+ * but instead of using 0xa800000001184000, it uses the address
+ * 0xa800000000184000, which is where it physically loaded that
  * code. So no jumps can be done before we have switched to using
  * cksseg addresses.
  */
diff --git a/arch/mips/sgi-ip27/Platform b/arch/mips/sgi-ip27/Platform
index e734ee6abd44..b312bf69bce1 100644
--- a/arch/mips/sgi-ip27/Platform
+++ b/arch/mips/sgi-ip27/Platform
@@ -1,16 +1,17 @@
 #
 # SGI-IP27 (Origin200/2000)
 #
-# Set the load address to >= 0xc000000000300000 if you want to leave space for
-# symmon, 0xc00000000001c000 for production kernels.  Note that the value must
-# be 16kb aligned or the handling of the current variable will break.
+# A Bedrock machine's PROM owns node memory below offset 0x40000, so that is
+# where the kernel loads.  Set the load address to >= 0xc000000000300000
+# instead if you want to leave space for symmon.  Note that the value must be
+# 16kb aligned or the handling of the current variable will break.
 #
 cflags-$(CONFIG_SGI_IP27)	+= -I$(srctree)/arch/mips/include/asm/mach-ip27
 ifdef CONFIG_MAPPED_KERNEL
-load-$(CONFIG_SGI_IP27)		+= 0xc00000004001c000
+load-$(CONFIG_SGI_IP27)		+= 0xc000000040040000
 OBJCOPYFLAGS			:= --change-addresses=0x3fffffff80000000
 dataoffset-$(CONFIG_SGI_IP27)	+= 0x01000000
 else
-load-$(CONFIG_SGI_IP27)		+= 0xa80000000001c000
+load-$(CONFIG_SGI_IP27)		+= 0xa800000000040000
 OBJCOPYFLAGS			:= --change-addresses=0x57ffffff80000000
 endif
-- 
2.47.3

