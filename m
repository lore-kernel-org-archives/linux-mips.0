Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643605;
	b=sZrX7vPyMS8U8vxzTV6K4DULrhn0HX9d5nh8tBhx+VRvWUgozksytxeE1BMELZVL2L1M
	 A+RFLG2ztpuSyeNdmRbN3LAc/JznTRgSc77Pi5JSUWgeTwZ1m35Bu1iPusELqXactR1fc
	 +XaDMxBMx1JUC25vWIDU+LuQQlhKOuFS5dXfrwQGdU1gDVPtBpLDHYZMf1qhURkqabZy1
	 lxKQbHeY4uYVdQMcuFMbTllRnLmTGFxv6Me/xb2teIKMZykeY5Q0kPpD4gEFC+hYwsXtW
	 1sWQQA8DlMhs3qcOWTZw3nUpbnLGPgZFNI7BIZFHJ2IECQC5buHTnXVO9qnr/EL9YyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FE4sywOYoAz+qrI32R6/Ti9l2Ld9JTdqKGfz8rY+PoU=;
	b=CsONkFelG2L+YKzGGRIrWpt5Vl1TWAOe3/9L1FFGS7c27tbIPhF3tqXb+e6lv8kF7fYg
	 YW7G99Q6I74dbwqWiIm4N3xkOoStu+Rv9kuc2MoqJGDniacPHJZwP6dUC0rayMUF+0uu8
	 GB7awBTQ4p2njqVM7aTyG1XWzT0/A1ZBUzHGoEU9Sag4NZz4h3/yDiQhPY8CIj5gOW41s
	 euoYo5wCg79ZR2QdcXNXTDZXiRoCC4YYpmoMK65FXQIeFJpRExF8dW1mcaX8yv5sQv6oc
	 x+qmTcjLrdBrm08zYjKfAnPG0l7wJgkPJIXF7EjZZAxUtgfCn0eDUWyFUMRBUuN7M1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+GJ6RHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6064D606A6AC;
	Mon,  7 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+GJ6RHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D384E1F00A10;
	Mon,  7 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643604;
	bh=FE4sywOYoAz+qrI32R6/Ti9l2Ld9JTdqKGfz8rY+PoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+GJ6RHur1Jv/Hfo404PNCZ0OwmCfaEEYQVoW1lNNM7iDmpx5m0YEeLeuaPNvfVmW
	 BXzeJy8YMG+fTAw8qyIPTHo5Qe6WlVtHZZwLIozEzuoonHREWeDpScXOS77jglB4QB
	 imgvFo/pFN5ZzZriHmFydZsU8whLOPGHkvSsvLuxxAYLLGfmV71KeQM/RTzGtZ1ENX
	 NyDvodF06ERb0uwV+bzcdr+8xD9F+LwikV5FRN0MW/XgedQAxxX7hXMJdUBOaKk1Jf
	 2KlaGPJ8MkZcdkd8sU+JuvK5oCQpwWxtCg5p4/alIdMqhpbF48e+XILK66vz4slN9g
	 PV+WDZw0q8kJA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/30] MIPS: SGI-IP27: reserve the bottom 64MB of node 0 on Bedrock hubs
Date: Mon,  7 Dec 2026 12:39:20 +0100
Message-ID: <accb4adfe595e6a0093f0466112428b08865bfdf.1796598827.git.kaloz@kernel.org>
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

On Bedrock hubs, reserve the first 64MB, the bottom of node 0, and
place node 0's node data above it. The PROM keeps its directory,
klconfig, launch and NMI blocks there, and firmware regions up to just
under 59MB on Fuel. node_getfirstfree() covers only the kernel image,
so the area needs a reservation of its own.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-memory.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/mips/sgi-ip27/ip27-memory.c b/arch/mips/sgi-ip27/ip27-memory.c
index 0204dc8bb1bb..98184dfcd8c5 100644
--- a/arch/mips/sgi-ip27/ip27-memory.c
+++ b/arch/mips/sgi-ip27/ip27-memory.c
@@ -17,6 +17,7 @@
 #include <linux/mmzone.h>
 #include <linux/export.h>
 #include <linux/nodemask.h>
+#include <linux/sizes.h>
 #include <linux/swap.h>
 #include <linux/pfn.h>
 #include <linux/highmem.h>
@@ -36,6 +37,9 @@
 /* A Bedrock node's memory comes in 1GB banks. */
 #define BEDROCK_SLOT_SHIFT	30
 
+/* Reserved at the bottom of node 0, which starts at physical 0. */
+#define BEDROCK_RSVD_SIZE	SZ_64M
+
 static unsigned int __init slot_shift(void)
 {
 	return system_is_ip35 ? BEDROCK_SLOT_SHIFT : SLOT_SHIFT;
@@ -370,6 +374,10 @@ static void __init node_mem_init(nasid_t node)
 
 	get_pfn_range_for_nid(node, &start_pfn, &end_pfn);
 
+	/* Keep the node data above the reserved area. */
+	if (system_is_ip35 && node == 0)
+		slot_freepfn = max(slot_freepfn, PFN_UP(BEDROCK_RSVD_SIZE));
+
 	/*
 	 * Allocate the node data structures on the node first.
 	 */
@@ -410,6 +418,10 @@ void __init prom_meminit(void)
 
 	mlreset();
 	szmem();
+
+	if (system_is_ip35)
+		memblock_reserve(0, BEDROCK_RSVD_SIZE);
+
 	max_low_pfn = PHYS_PFN(memblock_end_of_DRAM());
 
 	for (node = 0; node < MAX_NUMNODES; node++) {
-- 
2.47.3

