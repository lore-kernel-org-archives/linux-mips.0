Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034216;
	b=FH/YSArTO9a+8c3pIe9I+3wxmVf7tkOIOK9YZ2m7Eax/KaE1gPQIYCz7E+qzlW2t0Sc4
	 0a2NTT4Clp3LajujFXJZl4oKl9X5YpygrJ3nfn3Dj1/wsymINNPfIXVTWzrodkWOP/DQP
	 X8NNOkkZGubFm17bf6CVxLbq1NHKqJpPQKNGlZK7UMbv/62BpUJXTtYjpHP7zwGKjt2Vb
	 R2QsMmofmlh03nE7NgH11kInCmmkkjJsMY501Aaxkdeg8Zm4LdpDZhgkmwwo1HxhreCIg
	 CoUbwy8t230HTp1kmb5m1rdhnS8wRUaSsYdVlXlzKJMJThe5mbkyN713fL4Li/i1xSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wCWgUjho/TYquGWE8f+Di84YvYQiWunkhTTYQ7+H8ew=;
	b=A6HMODXHMsdhyfvDw78W6+6W8g1YM1ewVwQWbV/DDb1udMH8qKkFKrn5vdkapweaM02q
	 bjpX+19W42awjXh5k/t5NJZu0EoqwF7HcBlN7vSBHfZWsEiuJ4IciL/+T4XBi6AQ2Zr8t
	 hz0b6rCEWe53dBv2es8e4WM599uRT8YFb0UViqQ/GMkWrIKBoddYURPb4qi9B2izNy2qf
	 Ft7BXWxXRL504RhXbrN3VSdQGkhuSUU7iOBmTHpRpM/d3QXWt3wHldqIspKxmuLc18LnF
	 tD2uYNXoRQsu863u4yQB9baS3iQ9GGRON21Pg8101Xr9NntGTl2vPr3xIFg+JD48ASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnAwjOaM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B45606A31A
	for <linux-mips@vger.kernel.org>; Wed, 23 Dec 2026 13:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnAwjOaM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69811F000D9;
	Wed, 23 Dec 2026 13:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034215;
	bh=wCWgUjho/TYquGWE8f+Di84YvYQiWunkhTTYQ7+H8ew=;
	h=From:To:Cc:Subject:Date;
	b=HnAwjOaML4BFwe5D8XitrTuh495REyCjsR6SOP2jZsjHkFWuzeeCyyuU2spvRotuF
	 MXIsfNySLGhFBsVcr7WaGGGZLcrtvFCoEQIGL0efS86foWwdSLnXgolB/GqFUNpjdR
	 A2XIAwO+4thiCzLsSPt4kAkIm8Lv7Mq4JSMWB1qyvIs72Y/zHHI+3nRftzi5VsKKx5
	 +lN1yUFOBjKnlVnHNas0MI9J9kFJ23W6YVugETx84uFvT65aYW619PMe+dxkOg5gy4
	 DWcBK5Nmqp9qkjVqcm2XLIrBhBVw9u+o0zZzDmuAbiyizBgUmk1RVvOBr7XN5oPn8o
	 xWJBrtU4yH75w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Subject: [PATCH] MIPS: Octeon: Read per-pknd PIP statistics on CN68XX
Date: Wed, 23 Dec 2026 14:56:52 +0100
Message-ID: <20261223135652.18600-1-kaloz@kernel.org>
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

CN68XX has no PIP_STAT*_PRTX or PIP_STAT_INB_*X registers; its counters
are indexed by port kind. Read those instead, so that the staging
octeon-ethernet driver reports RX statistics.

Fixes: f8023da8ae40 ("STAGING: Octeon: Support CN68XX style WQE")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/octeon/cvmx-pip.h | 55 ++++++++++++++++++-------
 1 file changed, 39 insertions(+), 16 deletions(-)

diff --git a/arch/mips/include/asm/octeon/cvmx-pip.h b/arch/mips/include/asm/octeon/cvmx-pip.h
index 911276ee90c2..1326e00e78e3 100644
--- a/arch/mips/include/asm/octeon/cvmx-pip.h
+++ b/arch/mips/include/asm/octeon/cvmx-pip.h
@@ -386,22 +386,45 @@ static inline void cvmx_pip_get_port_status(uint64_t port_num, uint64_t clear,
 	pip_stat_ctl.s.rdclr = clear;
 	cvmx_write_csr(CVMX_PIP_STAT_CTL, pip_stat_ctl.u64);
 
-	stat0.u64 = cvmx_read_csr(CVMX_PIP_STAT0_PRTX(port_num));
-	stat1.u64 = cvmx_read_csr(CVMX_PIP_STAT1_PRTX(port_num));
-	stat2.u64 = cvmx_read_csr(CVMX_PIP_STAT2_PRTX(port_num));
-	stat3.u64 = cvmx_read_csr(CVMX_PIP_STAT3_PRTX(port_num));
-	stat4.u64 = cvmx_read_csr(CVMX_PIP_STAT4_PRTX(port_num));
-	stat5.u64 = cvmx_read_csr(CVMX_PIP_STAT5_PRTX(port_num));
-	stat6.u64 = cvmx_read_csr(CVMX_PIP_STAT6_PRTX(port_num));
-	stat7.u64 = cvmx_read_csr(CVMX_PIP_STAT7_PRTX(port_num));
-	stat8.u64 = cvmx_read_csr(CVMX_PIP_STAT8_PRTX(port_num));
-	stat9.u64 = cvmx_read_csr(CVMX_PIP_STAT9_PRTX(port_num));
-	pip_stat_inb_pktsx.u64 =
-	    cvmx_read_csr(CVMX_PIP_STAT_INB_PKTSX(port_num));
-	pip_stat_inb_octsx.u64 =
-	    cvmx_read_csr(CVMX_PIP_STAT_INB_OCTSX(port_num));
-	pip_stat_inb_errsx.u64 =
-	    cvmx_read_csr(CVMX_PIP_STAT_INB_ERRSX(port_num));
+	/*
+	 * CN68XX counts per port kind, not per port. The pknd is the port
+	 * number and PIP_STAT_CTL[MODE] stays 0 (port kind).
+	 */
+	if (octeon_has_feature(OCTEON_FEATURE_PKND)) {
+		stat0.u64 = cvmx_read_csr(CVMX_PIP_STAT0_X(port_num));
+		stat1.u64 = cvmx_read_csr(CVMX_PIP_STAT1_X(port_num));
+		stat2.u64 = cvmx_read_csr(CVMX_PIP_STAT2_X(port_num));
+		stat3.u64 = cvmx_read_csr(CVMX_PIP_STAT3_X(port_num));
+		stat4.u64 = cvmx_read_csr(CVMX_PIP_STAT4_X(port_num));
+		stat5.u64 = cvmx_read_csr(CVMX_PIP_STAT5_X(port_num));
+		stat6.u64 = cvmx_read_csr(CVMX_PIP_STAT6_X(port_num));
+		stat7.u64 = cvmx_read_csr(CVMX_PIP_STAT7_X(port_num));
+		stat8.u64 = cvmx_read_csr(CVMX_PIP_STAT8_X(port_num));
+		stat9.u64 = cvmx_read_csr(CVMX_PIP_STAT9_X(port_num));
+		pip_stat_inb_pktsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_PKTS_PKNDX(port_num));
+		pip_stat_inb_octsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_OCTS_PKNDX(port_num));
+		pip_stat_inb_errsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_ERRS_PKNDX(port_num));
+	} else {
+		stat0.u64 = cvmx_read_csr(CVMX_PIP_STAT0_PRTX(port_num));
+		stat1.u64 = cvmx_read_csr(CVMX_PIP_STAT1_PRTX(port_num));
+		stat2.u64 = cvmx_read_csr(CVMX_PIP_STAT2_PRTX(port_num));
+		stat3.u64 = cvmx_read_csr(CVMX_PIP_STAT3_PRTX(port_num));
+		stat4.u64 = cvmx_read_csr(CVMX_PIP_STAT4_PRTX(port_num));
+		stat5.u64 = cvmx_read_csr(CVMX_PIP_STAT5_PRTX(port_num));
+		stat6.u64 = cvmx_read_csr(CVMX_PIP_STAT6_PRTX(port_num));
+		stat7.u64 = cvmx_read_csr(CVMX_PIP_STAT7_PRTX(port_num));
+		stat8.u64 = cvmx_read_csr(CVMX_PIP_STAT8_PRTX(port_num));
+		stat9.u64 = cvmx_read_csr(CVMX_PIP_STAT9_PRTX(port_num));
+		pip_stat_inb_pktsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_PKTSX(port_num));
+		pip_stat_inb_octsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_OCTSX(port_num));
+		pip_stat_inb_errsx.u64 =
+		    cvmx_read_csr(CVMX_PIP_STAT_INB_ERRSX(port_num));
+	}
 
 	status->dropped_octets = stat0.s.drp_octs;
 	status->dropped_packets = stat0.s.drp_pkts;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

