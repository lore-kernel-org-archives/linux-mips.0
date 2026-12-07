Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643612;
	b=VQ/fnaF/NwRjRjdxEhIwfH6an8SiotnkjfYD5saIj6n02vhJ2ncjF5VQZQMoxnH7qmcl
	 utVXvmYqYHRgKeP5ltfairQo/JbrkGqQ84gCF7hC4zhHouklPa0FDOLqmc9EMEHHbSk4G
	 1UbSusMOciQchJgfo7dJ6XESe1xUoIoRPFj1MOSLGIzz2Vz2XGdC8ClfkC0N4XdTYNkpT
	 O0V3fwfarzm6FmhPd78iblZnPdK4jVABKriY9FXlO5QCcejFowDN+wx3wAHB50fV9Dtwx
	 HsgHVWO7j7Kc6PljcvkpmL9abJkNJ9s+csul0t0I+PwmatDU97xzKCMqzuaHlYVyu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jlKKRxlvZkRUu+C+kl1CWieHNo4K4Czswyg7La2EkZY=;
	b=CnM2Sad9uR3AIBu2L4ffYXA4Tn8qStBKJ1efO5xZT/7jOTRxFscFJZyi5eshWQfryKxk
	 60Ys96BmuCPKkyblRi+1VHJfrCFFacs9C5Xbmy6ZOQOP5c9nD87k3wpBqfC8Av7zqVF/D
	 fyE8ap02HiCprnd9uXvO451lyWcS7C3lFk8LY23jVdZRTL/I3Xab4J1XixdhYliS9gfoD
	 xtR+3PSFtyoQYe4AfasgL4YS8O9MQBMnoExLoOi+D/ZyNfbxkW/BruNAKrjjR8csQHRuJ
	 +KNQZgT8b0Q+RAtuYC+zJQ4WWbn+gjiiU8jYo6szkUzSNLyZVSxrp7E3XGvrwrXR9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUIB7SRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AA2606A6BD;
	Mon,  7 Dec 2026 11:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUIB7SRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B5F1F00936;
	Mon,  7 Dec 2026 11:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643612;
	bh=jlKKRxlvZkRUu+C+kl1CWieHNo4K4Czswyg7La2EkZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KUIB7SRETW1fYgvtsgkMeeZs4j/NrPhrb7D4g41mDzYC6c6V97CFPN9tcmfdAgYQk
	 hmwgCESfOb5HPsKpoBObBOvvpeygUkZxkPVPdOhqjbBP8FYr3LQpE5r+JC9hlt+JiO
	 MsQ8I6YV+g85B3akzYd1boUy1f+u0Zt6M349Evdw3cPWr8Lup4Zt2Ny4iHDV+7T652
	 JNl0GsdnzB4a/Apu3hXxL7jdBb2kiiaP7zPKRci9tvHA/sZVbnKaZDLvgxQpjrz+k3
	 SYJVjQ0BsKvTST/zJa/BwyA91mdbYdSGlAjnpxTlDDwy2ARxDVq82IAfOyPpcKuDq9
	 vPRE5gGZCwufw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/30] MIPS: SGI-IP27: resolve the mapped-kernel node shift at runtime
Date: Mon,  7 Dec 2026 12:39:24 +0100
Message-ID: <5636c762f699253b049aea7a1b7b99f76975b84a.1796598827.git.kaloz@kernel.org>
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

A Bedrock hub puts the nasid one bit higher in an address than a Hub
does.  MAPPED_KERNEL_SETUP_TLB builds its wired entry and smp_slave_setup()
reaches the kernel variables before any C runs, so take the shift from
the hub's Crosstalk widget ID.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 .../include/asm/mach-ip27/kernel-entry-init.h | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
index cd50e6d3d966..1bedd3c3bc58 100644
--- a/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
+++ b/arch/mips/include/asm/mach-ip27/kernel-entry-init.h
@@ -21,6 +21,21 @@
 #define PAGE_DIRTY		(1 << 8)
 #define CACHE_CACHABLE_COW	(5 << 9)
 
+	/*
+	 * A Bedrock hub puts the nasid one bit higher in an address than a
+	 * Hub does.  Returns the shift in \shft, clobbering \tmp.
+	 */
+	.macro	GET_NASID_SHFT shft, tmp
+	.set	push
+	.set	reorder
+	GET_HUB_GEN_ASM \tmp
+	li	\shft, SN1_NASID_SHFT
+	beqz	\tmp, 1f
+	li	\shft, SN0_NASID_SHFT
+1:
+	.set	pop
+	.endm
+
 	/*
 	 * inputs are the text nasid in t1, data nasid in t2.
 	 */
@@ -33,9 +48,10 @@
 	 */
 	dli	t0, 0xffffffffc0000000
 	dmtc0	t0, CP0_ENTRYHI
+	GET_NASID_SHFT	t3, t0
 	li	t0, 0x1c000		# Offset of text into node memory
-	dsll	t1, NASID_SHFT		# Shift text nasid into place
-	dsll	t2, NASID_SHFT		# Same for data nasid
+	dsllv	t1, t1, t3		# Shift text nasid into place
+	dsllv	t2, t2, t3		# Same for data nasid
 	or	t1, t1, t0		# Physical load address of kernel text
 	or	t2, t2, t0		# Physical load address of kernel data
 	dsrl	t1, 12			# 4K pfn
@@ -78,9 +94,10 @@
 	.macro	smp_slave_setup
 #ifdef CONFIG_MAPPED_KERNEL
 	GET_NASID_ASM	t1, t0
+	GET_NASID_SHFT	t3, t0
 	dli	t0, KLDIR_OFFSET + (KLI_KERN_VARS * KLDIR_ENT_SIZE) + \
 		    KLDIR_OFF_POINTER + CAC_BASE
-	dsll	t1, NASID_SHFT
+	dsllv	t1, t1, t3
 	or	t0, t0, t1
 	ld	t0, 0(t0)			# t0 points to kern_vars struct
 	lh	t1, KV_RO_NASID_OFFSET(t0)
-- 
2.47.3

