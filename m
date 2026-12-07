Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643641;
	b=g0iqGDYOHGkIcoDaINolSVrNucy5k2C40B+4MuGN1jlvoG3ds2+os6wvX5lkB6ZXOZiV
	 cYgtg9wVIV/UHL6Ew4V+7ijd4zqob2CcSOT2exAFZdFKZQYqdEn7shyVRBDHUlXgjcrMR
	 GRSrzAc4s2I14fyiUMj/r7O9/CdPXOQyTQJr48k7beaFYMHLc5XcGiWFGPFHxTjesbWVH
	 346Z5zeHFQ2K8O8L4v0kOu68GbSyXkcF/ZWWvc7LTlsajzmGUCEkpmGYzEsbTEmR5de4c
	 BJdgxBnLUIrEPV0ub8y8CSBOACFzBwDLjVkZOmmJu+oj5c4eMwKGZYhTtbsQ4TWp9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UAhMLzhPuboeZ1g2JcHTOXtISNHdjqhwy2dZrEFa660=;
	b=fQatMudJ/v8lJUXaOTRBgOKlx1uXTSpfm1RqqAxrCZsmCQ3ijA/49OL44nE0vcUSp/tE
	 9MHOs4NmpQVxrz97uOx96OK2TRE3iTsB3QrB08zS0YFf80sneizsvhpX2KiV2C/8ObtRb
	 H3n/DyKM+3atXgZDEVskF37it7xyLkhEgLOpKVqpoMMIwmTyDvQ2gIiV10YmKlO2gpyWv
	 kLNOzShwnzCYQSskm2sWW69BJmaXgmYbKCYXy1ideCSENWLon9R+B9guHHhB2wq5bF+En
	 tmN3roy1i5fm1dDtzj1suGqXh7QipH3aLbxMpBs9PJGlW+CGszLfgHPXb9JcSRixbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVqXiRwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45EC60A2626;
	Mon,  7 Dec 2026 11:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVqXiRwV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8081F00A11;
	Mon,  7 Dec 2026 11:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643641;
	bh=UAhMLzhPuboeZ1g2JcHTOXtISNHdjqhwy2dZrEFa660=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVqXiRwVi1oB7BGntFJYtUhT6Ik3RuAecWvkYGhtBqZl4MAkoGvnpRVsuOyh4k28B
	 q/LEEGa7vUx8tPSAoisALQxmkGRv64yC+yClLB8W+xcBkQj+/TtoQDRNZ0Ic9cu8DB
	 Aqg1TluFDZpqxswadmbaOgPMMIRNtAUCShNf8MGaTkK5j7SJNRTDT05EfQdWNIJeUs
	 bOAEuQRvsvdJO++2gPQHr4+lyf5Mg9gALglRZkxbPi2xucVVjJACNxcZNLccNjlmpn
	 9CzB1HmExFLlYo0+9BQYsPcsuuocixzrB/OaLn9shGbeeMN/y4CP2ugmTM6DWRN0Ee
	 9IN+6gWAl/wZw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 27/30] MIPS: SGI-IP27: give each CPU its own topology package id
Date: Mon,  7 Dec 2026 12:39:41 +0100
Message-ID: <a1e52b25bee5d4e1cad50818e1ed3dd8090b5691.1796598827.git.kaloz@kernel.org>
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

cpu_data[].package is left at zero, so /proc/cpuinfo and cpu_core_map
treat every CPU as one package, and cpus_are_siblings() holds for any
pair, leaving r4k_on_each_cpu() no foreign CPU to send an IPI to. Each
PI slice is a separate processor; derive its package from the klconfig
nasid and physid node_scan_cpus() records for it.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-smp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/mips/sgi-ip27/ip27-smp.c b/arch/mips/sgi-ip27/ip27-smp.c
index 8fce079aafca..1c2a378412d8 100644
--- a/arch/mips/sgi-ip27/ip27-smp.c
+++ b/arch/mips/sgi-ip27/ip27-smp.c
@@ -49,6 +49,13 @@ static int node_scan_cpus(nasid_t nasid, int highest)
 				set_cpu_possible(cpuid, true);
 				cputonasid(cpus_found) = nasid;
 				cputoslice(cpus_found) = acpu->cpu_info.physid;
+				/*
+				 * Each PI slice is a separate physical CPU
+				 * package; these processors have no on-die
+				 * multiprocessing, so core is 0.
+				 */
+				cpu_data[cpus_found].package =
+					(nasid << 2) | acpu->cpu_info.physid;
 				sn_cpu_info[cpus_found].p_speed =
 							acpu->cpu_speed;
 				cpus_found++;
@@ -88,6 +95,7 @@ void cpu_node_probe(void)
 			if (cputonasid(i) == master_nasid &&
 			    cputoslice(i) == LOCAL_HUB_L(PI_CPU_NUM)) {
 				swap(sn_cpu_info[0], sn_cpu_info[i]);
+				swap(cpu_data[0].package, cpu_data[i].package);
 				break;
 			}
 		}
-- 
2.47.3

