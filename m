Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987370;
	b=3hJ92VlZxRM1gv9065zBa7cKYkj0KcyDYgAH/DwUQS1TCwGqEwiP/Vm3BMTwwWua/WSU
	 924HuWo39FiNO5MliXGSvvnZk0RWKSsjtvrWDfOb7ZHFLf6KtK3iTDKLcEYDRP/GfzPrM
	 qa7RR+b4kyIqAu6/owEHUswVzpIp8UTCPayQ8rtom6B4vPKJ8vO8hLeWqqXsFVcai/PV3
	 kgoigfoy8iyjU9GHa61UslVfX1L1qz5uT2MbI3zx2nxi+97elabX2PIMzZ7dKJ2R8CGap
	 06dj5xi3SY60Ks++fPEMSWS1XhubBpYWmk1f9I9uviINQgEAFUYiTY+XFduHa4/t2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987370;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=n6U1KC3bW23dysNGfbvhk9HreFYKLpc+SdoP+joMYvk=;
	b=T0dsgT8k6yo7ZO2Y5w/KVBjCbZ+dNzrlOYJt97kDayVxgGr+MkxBhrZ+JL21dgc+ENL6
	 lBAKHSc3t/IR8uwStp5V8EJ4Tx+QcId8U44tZKLpaxb9kJOMsDeKA5UdL8r8knQmcZBOd
	 cy70qc9i/23AsZ2Qu3OB3hoa7V4feBv9TcdRFPLwckYThQsSPppbnyM8mO/go4hGLNvl9
	 IZ2vBcIAKJGwJ/54DoIL/nFtmq+b/Qg4LoLbh1wKD+eTBfMM/ZKWu5/dnW2aXNLGF51S1
	 mBfhVLFacXQcusFmQ+z2aAPk0t+Yhp0/Bkhiq7XNI3nSYONxNwjGk5z3wSLxY6tllWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8E3lNnk;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D71A606A325;
	Fri, 11 Dec 2026 11:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D71A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8E3lNnk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796987370; x=1828523370;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=n6U1KC3bW23dysNGfbvhk9HreFYKLpc+SdoP+joMYvk=;
  b=X8E3lNnkFGgr9N8QiHm0NKX+snF/nC8sP0CW0yuBJe68s+koc6Za/dxp
   DHolJC+wn4yhMtGMmP/xcorWisWtoMX+hTYuctPq45EWW7U+UatlUFRJh
   Yrb1c8gpZc9gQsiq1WG8lBGssTMrD5mheMFCliJKl7/06fWDbjeGbPShL
   gMDLmZFxBS62SR8onHkFTDv7bKn/aH1sbJEnjInbVh3Gv1+Tnu7rB9sZq
   wa4VoNh5atf/yQXYsjlWlA8GU5ftmW1LjMaiglnQigks5cBArAk1Qt4wh
   Wl8MsYCYMpWtqN+FCoWxwpuhH8yjbFOQ3KLpz7C/8Lil4s0kskDOa7Ta1
   w==;
X-CSE-ConnectionGUID: 4yYVEw+aQqqONq+nPmDHSA==
X-CSE-MsgGUID: ptudto3RT96+be6yG4T7AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5931392"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5931392"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:09:30 -0800
X-CSE-ConnectionGUID: +PaONrjPSqOoS+D1F1q5vQ==
X-CSE-MsgGUID: DhzUXaQCT6O+8XV9wQMtbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16387356"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 03:09:29 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@bisdn.de>,
	Kris Pan <kris.pan@intel.com>
Subject: [PATCH] MIPS: bcm63xx: Do not consult IRQD_AFFINITY_SET when unmasking
Date: Fri, 11 Dec 2026 19:06:40 +0800
Message-ID: <20261211110640.3338948-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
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

When m is NULL, enable_irq_for_cpu() only applies the recorded affinity
mask if irqd_affinity_was_set() is true and enables the interrupt on all
online CPUs otherwise. Because irq_setup_affinity() records the initial
mask without setting IRQD_AFFINITY_SET, a subsequent plain unmask
clobbers the default affinity.

Always fall back to irq_data_get_affinity_mask(d) when m is NULL, which
also drops the only user of irqd_affinity_was_set().

Fixes: b37f0f691e69 ("MIPS: BCM63xx: Allow setting affinity for IPIC")
Signed-off-by: Kris Pan <kris.pan@intel.com>
---
Build-tested on MIPS bcm63xx (UP and SMP).

Note: Routing this via tip/irq/core with a MIPS maintainer Ack would be
appreciated, as a follow-up genirq series removes irqd_affinity_was_set()
and IRQD_AFFINITY_SET.

 arch/mips/bcm63xx/irq.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/mips/bcm63xx/irq.c b/arch/mips/bcm63xx/irq.c
index 6240a8f88ea36..cb568301fddf8 100644
--- a/arch/mips/bcm63xx/irq.c
+++ b/arch/mips/bcm63xx/irq.c
@@ -56,10 +56,7 @@ static inline int enable_irq_for_cpu(int cpu, struct irq_data *d,
 	bool enable = cpu_online(cpu);
 
 #ifdef CONFIG_SMP
-	if (m)
-		enable &= cpumask_test_cpu(cpu, m);
-	else if (irqd_affinity_was_set(d))
-		enable &= cpumask_test_cpu(cpu, irq_data_get_affinity_mask(d));
+	enable &= cpumask_test_cpu(cpu, m ?: irq_data_get_affinity_mask(d));
 #endif
 	return enable;
 }
-- 
2.43.0

