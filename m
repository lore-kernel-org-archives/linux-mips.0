Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643601;
	b=J/3TIaluXEtuYWnNr45U1F5TSH7H/h1X6jIoWrn+F7azu/wH6mIwQ6tNMN/bthtk5zm4
	 NSzEM13PwupZBe4EcTVEGhhwOXt+jBzWwT3riYyGAxW89e50Ayrvz3w3JtU0eXcCPXGbN
	 4g5e0waNojlTmMf0LVCtioHto06m76P0sYqXegAZnVENTap0JbNUsije/JstzGmrTDBmb
	 v/ciiY/wLA2XCJgMPjlD34iVN67lHTrP8WzhdI4oNFTaQ6cfWr+3M1knaf5tfxBEZGkNl
	 a6YWGULwh6pkTE8TQWFa6pgZfSSa4Ae6KAc/fX9I/HI7fSDkfxUIVmxtomCPaiGzn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qjQarIKAQYfsZjBLz8qSafArCSM0BgH2iGJmi8Q/a2I=;
	b=MAGoNyCw3CGYV3bWr7Wsj0LxutTdne+szEsCrbsNe54d11IMBNvD3ZUBxZ1pVaFH40tW
	 1mV+/WHtK29PnQeWF7jAsJPVd0VHDvSa1+db+TF7Phans6K2bKVRAR45nDSk4HkHqslNV
	 JQjsgslABa7rMr/LvZ9Mi4nCVKrfrIfNc7a+JNRtOQ/BSyt8X8F7GNJKTXbU3UMNuNJ8t
	 cvaSfqjv0+el3+DjLNd3n/+6dsi02kOu1GCvoD/aorOJB0pD+RzzKqmHbwSN7YdqedyfA
	 sYJW1/OFr02Gg7dwBMRAs03cTm2HiGPpY3osEacPp2yVRsXo9e0EL/JuQypG22Vyemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPJeFf2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BFE606A33D;
	Mon,  7 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPJeFf2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC381F00A15;
	Mon,  7 Dec 2026 11:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643601;
	bh=qjQarIKAQYfsZjBLz8qSafArCSM0BgH2iGJmi8Q/a2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPJeFf2xOlAt2kU3Jaz9zoJoOnpYZy2ZdC2uZzMKKoBIZsB7XHQnanll3pHkL+Puk
	 tG240joPU7YwysDxnQF9FnaBgMU4KLYRaJijtTvaSu4rJtkXzPUHSy1r3yw7M82EsC
	 7gwLMqBICKbOGRnpr0/6wkoJEYzHnUHAJc9ErCo1c5mvSvkGiqtey/OO5XtKfD5j6+
	 o00ph7EYgmYKMciNbqXxAlveQZw0y54pVmQAMsS/hMfH1WTXas6La+RDs0NvEL8evN
	 JmsmkkSovfgmn1TDFMuKTFEGFz+Xhej2FQ0nucz4gKquZnSdeuPh491+ahgKHX8ZYG
	 ejcPIDcsfcKwg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/30] MIPS: SGI-IP27: put a Bedrock hub's boot CPU in slot 0
Date: Mon,  7 Dec 2026 12:39:18 +0100
Message-ID: <dba9aeb83ed5bfe6c77f622ed60d41685282af48.1796598827.git.kaloz@kernel.org>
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

ip27_smp_setup() takes CPU 0 to be the boot CPU. On a Bedrock hub, swap
the boot CPU's sn_cpu_info[] entry, found by nasid and PI_CPU_NUM slice,
into slot 0, and give slot 0 master_nasid. The PROM's virtids run
densely from 0 in board-list order and so match the table's slots.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-smp.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/mips/sgi-ip27/ip27-smp.c b/arch/mips/sgi-ip27/ip27-smp.c
index 4c9a0d9b4417..0b2a842ef6a6 100644
--- a/arch/mips/sgi-ip27/ip27-smp.c
+++ b/arch/mips/sgi-ip27/ip27-smp.c
@@ -82,6 +82,17 @@ void cpu_node_probe(void)
 		highest = node_scan_cpus(nasid, highest);
 	}
 
+	/* The boot CPU must be CPU 0 wherever the board list puts it. */
+	if (system_is_ip35) {
+		for (i = 1; i <= highest; i++) {
+			if (cputonasid(i) == master_nasid &&
+			    cputoslice(i) == LOCAL_HUB_L(PI_CPU_NUM)) {
+				swap(sn_cpu_info[0], sn_cpu_info[i]);
+				break;
+			}
+		}
+	}
+
 	printk("Discovered %d cpus on %d nodes\n", highest + 1, num_online_nodes());
 }
 
@@ -184,9 +195,9 @@ static void __init ip27_smp_setup(void)
 	replicate_kernel_text();
 
 	/*
-	 * PROM sets up system, that boot cpu is always first CPU on nasid 0
+	 * The boot CPU is CPU 0, on the node it booted from
 	 */
-	cputonasid(0) = 0;
+	cputonasid(0) = master_nasid;
 	cputoslice(0) = LOCAL_HUB_L(PI_CPU_NUM);
 }
 
-- 
2.47.3

