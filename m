Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034108;
	b=xliLGGyvNuWRBTZ0NW10X9zt9UfNy4WI0/Nycad9S8ohtXW18/FHuaaEjB5Cjzk4vktR
	 kgxSdtgh9V1SBAuwBEueR+CkUMBzhbvpWWNrZMH6n0IwRWoTL0rjuW0Wy/fM5n4XlzYO0
	 KU7RGQ8EHQWGd1NDUPB1dA2ITSLigZCCao876RCTDyYKOJjGw3EP7NQEHgRhsyi+cOT6I
	 7jSiTZZPcQKn/bD9SEdydNgDg4sIYkEceLyXXuyOZMPAb2PRRB3Ncc75/UXzEaSsX/f5s
	 z9JpQaqGY5hrtC6uqOF3aWtw0nGYRfABE8CukGjXUY6zGrUsn/fjfU8NO6D7zOqhGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034108;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K/Zxv16V7IjXEPKnjm/reysMmue9az4ysvHgw5Up1jg=;
	b=L0qHVM8kwnQCLgmGgw8BdeiKehJvxJjrXZcfrYOnEQblw32JdEjUQGmibWyAKPDYg068
	 G4zh/pArO4R4KE7wFe55shPO35GgySSvO6bh/3NsJLceT+QDNiq2mThkmX1I+o9Cr9oab
	 l443QH565LiZR/Zw6NsZv8Q8eUwsWLA7xzev2sXylZOSEYRRy9TgY2MSSVOYQhJoFBUbI
	 MpKmF0H5dgIjtTa9SB2kEyJQjNIgF+uSVv/LvqJfA1YGc/YH0cBOFT15bGUcgrbrI1MA1
	 yTvv8KnIj2iaFAAwR7EBWBKxKBpjWLrNg/y/Wx4T168emjbsAkKicdm2uBQKjMsBM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfLTzxUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C74A606A31A
	for <linux-mips@vger.kernel.org>; Wed, 23 Dec 2026 13:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfLTzxUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2FA11F000D9;
	Wed, 23 Dec 2026 13:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034107;
	bh=K/Zxv16V7IjXEPKnjm/reysMmue9az4ysvHgw5Up1jg=;
	h=From:To:Subject:Date;
	b=cfLTzxUQ+whupctu9dj9tkyTfZAX3LIwAqwDbTkWfeTytmcYV6aL3RkTW1N4P7AtB
	 pyK2QD4Qr2x0B1lS0bE1b7oj1vfDoL42UgreScESzESHNrD8VoKc4jfKp6e8niJGcn
	 UcFiRl48IK7mVHZdh7X5C5R1bZtzgGbaJckkeLaeI000XTAvbFVsuozkZkNc1u8UH+
	 uFtQQl2xrlPG2BB1Oj14ZfT1TVeQvX4RTzmsgU4667VDr2KgCLiWpCceGJVxtZrW/i
	 5aEJgQbB91X0L/3mdQQ3sKkVq+JKlLa8td7quM8vDLzWNwlYZ9JfuV4hspGfoMtyml
	 Kk5v87otzjefA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: OCTEON: smp: use a 64-bit mask for CIU_PP_RST
Date: Wed, 23 Dec 2026 14:55:04 +0100
Message-ID: <20261223135504.17124-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The CIU_PP_RST value is built from the int expression 1 << coreid.
For core 31, which CN68XX has, the 32-bit shift yields a negative int
that is sign-extended into the 64-bit CSR value, so the write also sets
bits 63:32, which are reserved on CN68XX.

Use BIT_ULL() for the reset masks, and for the CIU_NMI mask next to
them, which is 64 bits wide as well.

Fixes: 773cb77d0e32 ("MIPS: Cavium: Add CPU hotplugging code.")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/cavium-octeon/smp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/mips/cavium-octeon/smp.c b/arch/mips/cavium-octeon/smp.c
index 054e331b3202..3e91b0a35134 100644
--- a/arch/mips/cavium-octeon/smp.c
+++ b/arch/mips/cavium-octeon/smp.c
@@ -336,7 +336,7 @@ static void octeon_cpu_die(unsigned int cpu)
 
 	pr_info("Reset core %d. Available Coremask = 0x%x\n", coreid, new_mask);
 	mb();
-	cvmx_write_csr(CVMX_CIU_PP_RST, 1 << coreid);
+	cvmx_write_csr(CVMX_CIU_PP_RST, BIT_ULL(coreid));
 	cvmx_write_csr(CVMX_CIU_PP_RST, 0);
 }
 
@@ -385,7 +385,7 @@ static int octeon_update_boot_vector(unsigned int cpu)
 
 	if (!(avail_coremask & (1 << coreid))) {
 		/* core not available, assume, that caught by simple-executive */
-		cvmx_write_csr(CVMX_CIU_PP_RST, 1 << coreid);
+		cvmx_write_csr(CVMX_CIU_PP_RST, BIT_ULL(coreid));
 		cvmx_write_csr(CVMX_CIU_PP_RST, 0);
 	}
 
@@ -395,7 +395,7 @@ static int octeon_update_boot_vector(unsigned int cpu)
 
 	mb();
 
-	cvmx_write_csr(CVMX_CIU_NMI, (1 << coreid) & avail_coremask);
+	cvmx_write_csr(CVMX_CIU_NMI, BIT_ULL(coreid) & avail_coremask);
 
 	return 0;
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

