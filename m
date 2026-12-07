Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643600;
	b=Epa234LXxZIQIGOxXVIMBWOSb26O1Zf1yOBkv0cucu4XkQ+pmM+sC5wXE12d8ZCGIOdE
	 XP7T1V8z6wb8pAEJJuzxsIyno2ghTcwWn9RcG/wYCz+/m8VjgsBVnrH6uhYy1dAXsEUQt
	 fEKgHaJEyAMTWZC50BLVbIcLWF/Lu6o4nTh9ZBY48OC2MQ8evomQxcNUlx+ldXVrnxwPh
	 WAfxqYo11fjIWXaSLokX/xVL744alofQVWJOb2gX4unuB3MpWGnVLWgTbF7IWfPZy+bpP
	 WW1F6QYQu/pHyfKJUJRydfV+HguWKMEjj6Vhbvq0IHpPKGz76EXiFCD8DzC7cGe+gpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y4euRqNwFsp0RHDmGDcIA/hY85UtJeuKkmtBDZHkwzg=;
	b=1DrImRKom22vM/PePhnlgh3csMy90jmw8hx/ktGkIaCVa/AcwOtm9GSualLN0lGotAiB
	 guyhZaPuYbZeUmSHWWW5VOG79d3WBFu86VpygxRzVm+Ae1bPQ1Fe4AvwX5zZ1IJnbaCm/
	 Wo9R9V1wsHi7w3E6uM97fREsPM6IDiUL1ozziSHGZsXtbX1Ue8KeelTf8sRvsZlSJj7Zx
	 mN9JzGJjPZAsP8NecPNVfmTriXnyYFMeGPxRqoldIHUm/kKb10FGURyAE57NJdRikgea+
	 K2u0B2mME8yj3cUWSrixm1vT4mnxvieNFUqTpn3N4/yFeeydmzNrvaM5n4Zj2PvU+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cE5ngI0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068B5606A688;
	Mon,  7 Dec 2026 11:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cE5ngI0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C501F00A07;
	Mon,  7 Dec 2026 11:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643599;
	bh=y4euRqNwFsp0RHDmGDcIA/hY85UtJeuKkmtBDZHkwzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cE5ngI0KVV05zkTvX/UT4RWp+pv/xPwg7BmcYLs+0CtnFNatYsToyDI0oxkfmgWJq
	 otwiYnnC6PobM+9oUkf1z9IC4xVAyrnGFvqJXnt6qOU2wWHsPOttw724Mf4dhi1PF6
	 jVK0TafhfjNCnMSJ8w0kFS9UH+kk2EnTnYVp5LZoxWUrP9KbXzMt2/hhFgcxTt9f3p
	 kS37OI1klqOo1ulRx0W9rV/EW8nwWKa7gr0pwdTKrAwBaMwb+XtTW39REQQL5aO1us
	 mrD5wbpgMvqt8kGKGzB14WMqKSYP5lmHI/hYlUYrcEHnpl1V9NzAsD5i/bYvZ6EFDS
	 XAYGVU88mxX/g==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/30] MIPS: SGI-IP27: decode a Bedrock hub's node id and system size
Date: Mon,  7 Dec 2026 12:39:17 +0100
Message-ID: <774014b5cbd3302ea066472138297a5eb046d772.1796598827.git.kaloz@kernel.org>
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

Bedrock's LB_REV_ID holds the node id in bits 39:32 and the system
size, which sets N mode and the region size, in bits 47:46. Decode
both by hub generation from a new Bedrock header; the MAPPED_KERNEL
assembly keys on the widget ID.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 .../include/asm/mach-ip27/kernel-entry-init.h |  8 +++-
 arch/mips/include/asm/sn/agent.h              |  5 +--
 arch/mips/include/asm/sn/sn0/hub.h            | 37 +++++++++++++++++--
 arch/mips/include/asm/sn/sn0/hubni.h          |  3 ++
 arch/mips/include/asm/sn/sn1/bedrock.h        | 24 ++++++++++++
 arch/mips/sgi-ip27/ip27-init.c                |  6 ++-
 6 files changed, 73 insertions(+), 10 deletions(-)
 create mode 100644 arch/mips/include/asm/sn/sn1/bedrock.h

diff --git a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
index 3e54f605a70b..cd50e6d3d966 100644
--- a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
+++ b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
@@ -65,8 +65,10 @@
  * arch/mips/mach-xxx/kernel-entry-init.h when necessary.
  */
 	.macro	kernel_entry_setup
-	GET_NASID_ASM	t1
+#ifdef CONFIG_MAPPED_KERNEL
+	GET_NASID_ASM	t1, t0
 	move		t2, t1			# text and data are here
+#endif
 	MAPPED_KERNEL_SETUP_TLB
 	.endm
 
@@ -74,7 +76,8 @@
  * Do SMP slave processor setup necessary before we can safely execute C code.
  */
 	.macro	smp_slave_setup
-	GET_NASID_ASM	t1
+#ifdef CONFIG_MAPPED_KERNEL
+	GET_NASID_ASM	t1, t0
 	dli	t0, KLDIR_OFFSET + (KLI_KERN_VARS * KLDIR_ENT_SIZE) + \
 		    KLDIR_OFF_POINTER + CAC_BASE
 	dsll	t1, NASID_SHFT
@@ -82,6 +85,7 @@
 	ld	t0, 0(t0)			# t0 points to kern_vars struct
 	lh	t1, KV_RO_NASID_OFFSET(t0)
 	lh	t2, KV_RW_NASID_OFFSET(t0)
+#endif
 	MAPPED_KERNEL_SETUP_TLB
 
 	/*
diff --git a/arch/mips/include/asm/sn/agent.h b/arch/mips/include/asm/sn/agent.h
index 7e9b3271737a..da9926173593 100644
--- a/arch/mips/include/asm/sn/agent.h
+++ b/arch/mips/include/asm/sn/agent.h
@@ -15,10 +15,9 @@
 #include <asm/sn/arch.h>
 
 #if defined(CONFIG_SGI_IP27)
+#include <asm/sn/sn1/bedrock.h>
 #include <asm/sn/sn0/hub.h>
-#elif defined(CONFIG_SGI_IP35)
-#include <asm/sn/sn1/hub.h>
-#endif	/* !CONFIG_SGI_IP27 && !CONFIG_SGI_IP35 */
+#endif /* CONFIG_SGI_IP27 */
 
 /*
  * NIC register macros
diff --git a/arch/mips/include/asm/sn/sn0/hub.h b/arch/mips/include/asm/sn/sn0/hub.h
index 916394319af5..cd42ce23a1a2 100644
--- a/arch/mips/include/asm/sn/sn0/hub.h
+++ b/arch/mips/include/asm/sn/sn0/hub.h
@@ -38,14 +38,38 @@
 #define UATTR_UNCAC	3
 
 #ifdef __ASSEMBLER__
+#include <asm/xtalk/xwidget.h>
+
 /*
- * Returns the local nasid into res.
+ * Clears tmp on a Bedrock hub.  Nothing has read the hub's part number
+ * this early, so take it from the widget ID.
  */
-	.macro GET_NASID_ASM res
+	.macro GET_HUB_GEN_ASM tmp
+	dli	\tmp, LOCAL_HUB_ADDR(IIO_WID)
+	ld	\tmp, (\tmp)
+	dsrl	\tmp, WIDGET_PART_NUM_SHFT
+	andi	\tmp, (WIDGET_PART_NUM >> WIDGET_PART_NUM_SHFT)
+	xori	\tmp, WIDGET_BDRCK_PART_NUM
+	.endm
+
+/*
+ * Returns the local nasid into res, clobbering tmp.
+ */
+	.macro GET_NASID_ASM res, tmp
+	.set	push
+	.set	reorder
+	GET_HUB_GEN_ASM \tmp
 	dli	\res, LOCAL_HUB_ADDR(NI_STATUS_REV_ID)
 	ld	\res, (\res)
+	beqz	\tmp, 1f
 	and	\res, NSRI_NODEID_MASK
 	dsrl	\res, NSRI_NODEID_SHFT
+	b	2f
+1:
+	dsrl	\res, BEDR_LRI_NODEID_SHFT
+	andi	\res, BEDR_LRI_NODEID_MASK
+2:
+	.set	pop
 	.endm
 #else
 
@@ -54,8 +78,13 @@
  */
 static inline nasid_t get_nasid(void)
 {
-	return (nasid_t)((LOCAL_HUB_L(NI_STATUS_REV_ID) & NSRI_NODEID_MASK)
-			 >> NSRI_NODEID_SHFT);
+	u64 id = LOCAL_HUB_L(NI_STATUS_REV_ID);
+
+	if (system_is_ip35)
+		return (nasid_t)((id >> BEDR_LRI_NODEID_SHFT) &
+				 BEDR_LRI_NODEID_MASK);
+
+	return (nasid_t)((id & NSRI_NODEID_MASK) >> NSRI_NODEID_SHFT);
 }
 #endif
 
diff --git a/arch/mips/include/asm/sn/sn0/hubni.h b/arch/mips/include/asm/sn/sn0/hubni.h
index 4830bae723e4..3fa0819e5ea0 100644
--- a/arch/mips/include/asm/sn/sn0/hubni.h
+++ b/arch/mips/include/asm/sn/sn0/hubni.h
@@ -252,6 +252,9 @@ typedef union	hubni_port_error_u {
 
 static inline int get_region_shift(void)
 {
+	if (system_is_ip35)
+		return BEDR_LRI_SYSTEM_SIZE(LOCAL_HUB_L(NI_STATUS_REV_ID));
+
 	if (LOCAL_HUB_L(NI_STATUS_REV_ID) & NSRI_REGIONSIZE_MASK)
 		return NASID_TO_FINEREG_SHFT;
 
diff --git a/arch/mips/include/asm/sn/sn1/bedrock.h b/arch/mips/include/asm/sn/sn1/bedrock.h
new file mode 100644
index 000000000000..38bf466a1b82
--- /dev/null
+++ b/arch/mips/include/asm/sn/sn1/bedrock.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * SN1 (Bedrock) hub registers.
+ *
+ * Copyright (C) 2026 Imre Kaloz <kaloz@kernel.org>
+ */
+#ifndef _ASM_SN_SN1_BEDROCK_H
+#define _ASM_SN_SN1_BEDROCK_H
+
+/*
+ * LB_REV_ID, at the base of the LB block and so at Hub's NI_STATUS_REV_ID
+ * offset, holds the node id in bits 39:32.
+ */
+#define BEDR_LRI_NODEID_SHFT	32
+#define BEDR_LRI_NODEID_MASK	0xff
+
+/*
+ * Bits 47:46 give the system size: 0, 1 or 2 is log2 of the nodes per
+ * region, and 2 is N mode.
+ */
+#define BEDR_LRI_SYSTEM_SIZE(id)	(((id) >> 46) & 0x3)
+#define BEDR_LRI_SYSTEM_SIZE_NMODE	2
+
+#endif /* _ASM_SN_SN1_BEDROCK_H */
diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index 3cb3e3bc8a81..f7650b929fd0 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -121,7 +121,11 @@ void __init plat_mem_setup(void)
 	 * Try to catch kernel missconfigurations and give user an
 	 * indication what option to select.
 	 */
-	n_mode = LOCAL_HUB_L(NI_STATUS_REV_ID) & NSRI_MORENODES_MASK;
+	if (system_is_ip35)
+		n_mode = BEDR_LRI_SYSTEM_SIZE(LOCAL_HUB_L(NI_STATUS_REV_ID)) ==
+			 BEDR_LRI_SYSTEM_SIZE_NMODE;
+	else
+		n_mode = LOCAL_HUB_L(NI_STATUS_REV_ID) & NSRI_MORENODES_MASK;
 	printk("Machine is in %c mode.\n", n_mode ? 'N' : 'M');
 #ifdef CONFIG_SGI_SN_N_MODE
 	if (!n_mode)
-- 
2.47.3

