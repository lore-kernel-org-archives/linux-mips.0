Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912269;
	b=dRjPvjDj4eaFbBMudDdZTwfRLYBiqLzZ9lCbKzk86Oz+7ASvSRfW2jsxXPRCqAgnnd+7
	 4IjBtzWDARGXEtavgJosN16b45/+FDuEU2cqaWBhTPzYG+kTBrOb4X4UgNidDTUrbxqbf
	 K+oNMWHODzyJcwBfW2hBVwMd72o0GYVLo7PdP/18hGk9LLL+bs/xXtlkKGEBlHCmxZ9zX
	 yGEVMCJUmHqDoVKz5SdHUjbYCfFedPCwoVnvOHfSCBmCbL5Pw05+EQWnU0JGKk0RKWF+m
	 ajTa0Z91Qdfe7XE9jfU78Zdp02f9i0BdaMl1fqKccjZCMYfJPKn24x7Al3sB8N/TihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=6rgiZ1yx5ytfy8qFQkO8ADAGFuD3a5K9C+CdjCIb83w=;
	b=DkgzaCccIhNNQkEKJn4UCOLc91rGo+kVfcgd27g1PEaplqWy7D4EkOQOmg9nCDJUHCyr
	 Zf196lpOZYmMC6V557WS9v7D6Tks6LzVEqYjtNYedvvHT0BhwtXZxoB/BcXSmCz9PpK9n
	 7SsNA+/78GSo+xGNMwv+j7k6f0B5dMYMHekKhuM7yhe/FvAC0pRfdxrPkdmuYi3XE3cul
	 Q16MHFWqjwvTOWF+SJd1u0e+1GXiCY0DkuatQzGV9vYFUrcnx8sgAZxxv47h5O3f7jodn
	 J32oWZyfUHuh2/lVH9jvpHE33nIbDmefa3yAKxGCuTRQi1t2KglATdWnsc8CTCB3uMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzxPmuRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48621606A31F
	for <linux-mips@vger.kernel.org>; Sat,  2 Jan 2027 17:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzxPmuRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F000C4;
	Sat,  2 Jan 2027 17:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798912268;
	bh=6rgiZ1yx5ytfy8qFQkO8ADAGFuD3a5K9C+CdjCIb83w=;
	h=From:To:Cc:Subject:Date;
	b=EzxPmuRnCOYqZVjBe2UPwUcwqmrrZsWazu2bk1QfK5OYRv5rrcZDPPDnKYmTCri+Y
	 OCblvmH9NrxiQ042FA8XPK5ENa3EXFLlNEdvUR2gVjehx+MRpzhQLxntCALHKxPzs/
	 xmrV12/gq0WXZ6CGgp6NBxgVI9fVQ2xGF+XF212MSE1cBo/d9NJTYOi/gnonFNTOMG
	 fh68z+v70FYP2n0Pp0Vxq7+TbiRjtLBCDXZjo1v9WPePwosl19/BAlACG0whBeAXPV
	 0CtqoimFGzTInqLPTNWSWYZ2F8TvsweIuGIhT9H+S4DXXSYny1mnLLxPuiED94o86z
	 bB5+sQmTT+Ncw==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: r4k-bugs64: Remove unused header includes
Date: Sat,  2 Jan 2027 18:51:00 +0100
Message-ID: <20270102175101.248589-2-blum@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=805; i=blum@kernel.org; h=from:subject; bh=q1oj9QmzX/xxtqcRqsJulcpeSvkuTPFZO0ZXOea5pDE=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmWlqznbJZ8NWx8+ejCAtM5i/QPrjtwiu/a81WFsra+x Q/kdul+7ShlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICLfGJkmFPY9dYn/hNbZWxw 9J4X/ifPrOH60XCPjbfT8GVT+nsnDob/vk0v/Ssqe0/e2bZd4zBP8qsI/jutf+dzCWo0btm9RFi REQA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Include <asm/ptrace.h> directly for struct pt_regs and drop the unused
header includes.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/kernel/r4k-bugs64.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/mips/kernel/r4k-bugs64.c b/arch/mips/kernel/r4k-bugs64.c
index e43095169391..3d0d864cd59b 100644
--- a/arch/mips/kernel/r4k-bugs64.c
+++ b/arch/mips/kernel/r4k-bugs64.c
@@ -5,14 +5,10 @@
 #include <linux/context_tracking.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
-#include <linux/ptrace.h>
-#include <linux/stddef.h>
 
 #include <asm/bugs.h>
-#include <asm/compiler.h>
-#include <asm/cpu.h>
-#include <asm/fpu.h>
 #include <asm/mipsregs.h>
+#include <asm/ptrace.h>
 #include <asm/setup.h>
 #include <asm/traps.h>
 
