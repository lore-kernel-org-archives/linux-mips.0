Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643603;
	b=PmiuArZsFlQjMp+HfGBoHRGNVpHtL0LY9vv0PZpnG++VJ3TkIRf13NFtW+6+7Q4xVvzs
	 cfnSKOAe8JEZ0QP8eHZbdZIMOlsWc5u3sIqLMGgF0H4RsVDEYva0Z0SL1KUKuiq/vynMC
	 oy4oL0U7C7mA3guvhvoe+pk/tgkZlpUXEzm5A2WHmW35tJ06935t8zmi/xCxQLLCj8wlR
	 ylFG2Ba1Poo0Xb+P2KNXChLbz6TSKtr6QLBMCDEyf+jT67H9QpAUwA4M/bF5sbNOFEk2a
	 ZpAbWZJypRQFp/0cSmddr7bp2xzVHQ8vVqZNbXrwBLybMIn7qz/e22BbDoBprdwLi4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mBP6pSGNHgICxEEzwZvqPhFYoxdpGjTywawTPRgXIcQ=;
	b=WI/pYzWFsH5zMfa/yDiATQScQauqD3QvQ6HHKqGqsPlz3isJGRvLEF0PtZtfgR55L3aD
	 TH8iAy/iSg7puycwsSPfMGpu2Sqbf96NCO30W02QPF0dtcEBipk4d6mkULG2Z+DGy2HlG
	 Or5g/1cPAReZpVpeT1y/IdEMhdDkWUKXFf4QFvOUoeKdGcRYoj8R/sRIXMUJ2g8ULPJS8
	 xmTmoZdgHUdPmN3PfCjAk48AxPs01NYBjetSyISQ5eFTLx7MkMrfi7WY8RtE3NIf5w8Kv
	 3NJ1FQh5g5EN4c21x9ug7SyKMJPFmSDxC29LCP68v/hFAyv59cKLFEEnrhMw/4fp2bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHVFvi5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09D8606A6A0;
	Mon,  7 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHVFvi5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360231F00A17;
	Mon,  7 Dec 2026 11:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643603;
	bh=mBP6pSGNHgICxEEzwZvqPhFYoxdpGjTywawTPRgXIcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NHVFvi5ty15o7AauNmtdk98Eh4ZxJjJBCVFaGdcz5uaBhCwJ3SQEDGfZXQlSFur2c
	 3EnPDYGjl1Q4kvysFNq15Wp9XIoKzCr5RsR8vHjMj9HvZdvESmi4SaMTSuiTuPqvmj
	 7B+Wu+imOg5mTYOt1t+YxAb58s+ObwucjMeo2nrqJ7v6nONCNd8y302SZ5jQbqqaCO
	 vYoBPulqeh09Dji1PkdVqY7MOOP+foM8AxzuTqRWM7G7N3YI0pxFY8DrQ1y72BMPKU
	 eA686n8qJEXYY28u+QRCyA/d2YlMGd0V2o4WKoXUTdKQ0OanX88b+debhrcR8PY+wv
	 EChtUm6Eva8uQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/30] MIPS: SGI-IP27: lay out node memory in 1GB banks on Bedrock hubs
Date: Mon,  7 Dec 2026 12:39:19 +0100
Message-ID: <f32b671afffd64811af23aa9c27d14cba35d05a8.1796598827.git.kaloz@kernel.org>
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

Hub describes a node's memory as 128MB slots, four slots to a
klconfig bank entry. Bedrock gives each bank entry a 1GB slot of its
own and sizes it in megabytes. Take the slot shift, the slot count and
the bank size from the hub generation.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-memory.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/arch/mips/sgi-ip27/ip27-memory.c b/arch/mips/sgi-ip27/ip27-memory.c
index 4317f5ae1fd1..0204dc8bb1bb 100644
--- a/arch/mips/sgi-ip27/ip27-memory.c
+++ b/arch/mips/sgi-ip27/ip27-memory.c
@@ -31,9 +31,16 @@
 
 #include "ip27-common.h"
 
-#define SLOT_PFNSHIFT		(SLOT_SHIFT - PAGE_SHIFT)
 #define PFN_NASIDSHFT		(NASID_SHFT - PAGE_SHIFT)
 
+/* A Bedrock node's memory comes in 1GB banks. */
+#define BEDROCK_SLOT_SHIFT	30
+
+static unsigned int __init slot_shift(void)
+{
+	return system_is_ip35 ? BEDROCK_SLOT_SHIFT : SLOT_SHIFT;
+}
+
 struct node_data *__node_data[MAX_NUMNODES];
 EXPORT_SYMBOL(__node_data);
 
@@ -230,7 +237,8 @@ static void __init dump_topology(void)
 
 static unsigned long __init slot_getbasepfn(nasid_t nasid, int slot)
 {
-	return ((unsigned long)nasid << PFN_NASIDSHFT) | (slot << SLOT_PFNSHIFT);
+	return ((unsigned long)nasid << PFN_NASIDSHFT) |
+	       ((unsigned long)slot << (slot_shift() - PAGE_SHIFT));
 }
 
 static unsigned long __init slot_psize_compute(nasid_t nasid, int slot)
@@ -249,6 +257,12 @@ static unsigned long __init slot_psize_compute(nasid_t nasid, int slot)
 	if (!banks)
 		return 0;
 
+	/* Bedrock bank entry N sizes the 1GB slot N, in megabytes. */
+	if (system_is_ip35) {
+		size = (unsigned long)banks->membnk_bnksz[slot];
+		return (size << 20) >> PAGE_SHIFT;
+	}
+
 	/* Size in _Megabytes_ */
 	size = (unsigned long)banks->membnk_bnksz[slot/4];
 
@@ -315,12 +329,13 @@ static void __init mlreset(void)
 static void __init szmem(void)
 {
 	unsigned long slot_psize, slot0sz = 0, nodebytes;	/* Hack to detect problem configs */
+	int slots = system_is_ip35 ? MD_MEM_BANKS : MAX_MEM_SLOTS;
 	int slot;
 	nasid_t node;
 
 	for_each_online_node(node) {
 		nodebytes = 0;
-		for (slot = 0; slot < MAX_MEM_SLOTS; slot++) {
+		for (slot = 0; slot < slots; slot++) {
 			slot_psize = slot_psize_compute(node, slot);
 			if (slot == 0)
 				slot0sz = slot_psize;
@@ -328,7 +343,7 @@ static void __init szmem(void)
 			 * We need to refine the hack when we have replicated
 			 * kernel text.
 			 */
-			nodebytes += (1LL << SLOT_SHIFT);
+			nodebytes += (1LL << slot_shift());
 
 			if (!slot_psize)
 				continue;
@@ -337,7 +352,7 @@ static void __init szmem(void)
 						(slot0sz << PAGE_SHIFT)) {
 				pr_info("Ignoring slot %d onwards on node %d\n",
 								slot, node);
-				slot = MAX_MEM_SLOTS;
+				slot = slots;
 				continue;
 			}
 			memblock_add_node(PFN_PHYS(slot_getbasepfn(node, slot)),
-- 
2.47.3

