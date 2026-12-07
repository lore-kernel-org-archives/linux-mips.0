Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643596;
	b=gJ7aqVBZ5fLc6xZvzg2Kkt0wzW+VZXoknekuDIoXM/kvuxvS6Oh4dcglyLcbstdHHHxl
	 bCmPlo/C8/MjIE6eAc64qdFrH5fWY6IbdsNUEOtlF5v0Q1pIlmdCIj5aIXigSxTapjDoa
	 Z9S6UBP6Ll9AUscQHU5YS4Vko/Tq92WN2ISGXtYfD5IbllSv2lJW9cplhc7ozNU5nr0Pk
	 EVBoK3IporycPLbab2OsVskgjInKIQ1t9/nRfKcg6DdsGznRJ3Wcq9YcmVSlWTLUjl+Yq
	 glkYqUc7c7QkTm601ei/y8Tl9w93+2W7lXkw+lOCWc334wsVJw2+0+zbqxKkWOz2lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dsIEnnN1F05DbTaMJv9QYFnegzoEVc94V1HYtLk6ls8=;
	b=PyJw/IjvAGeftLpQFNjH8WBgwTD0yYK4mhsEcYOxG3Z4WDg5+ZL5ppXDIDIbC5qgmO0J
	 BqHAhvqllMRv2IfeFKT8jmfHbZWdqxNjy6Nnv7WOinlbApeeVBw3olW9ykSnMGqsyL16M
	 1YHmcemIbAgdHUE60LzoIDELL3V9VjZ3vuc9TpF8U7Bw8O3yYE8S9rHXn6zskZ69VJimp
	 U+pT2rNS3Le5Lw2bqAOY9WGMBMYrXYvVKrzE0lXxx/c2RMnKOOlVEaOyCFdBf/0X5T7pB
	 RdfVVavfDvocRJoxoQ4ws4gzEkOFbXnymJz4qifvDyai8vy5hiMv1jZ4ra113MiLIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XYP/6kte";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAD5606A686;
	Mon,  7 Dec 2026 11:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYP/6kte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2531F00A14;
	Mon,  7 Dec 2026 11:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643596;
	bh=dsIEnnN1F05DbTaMJv9QYFnegzoEVc94V1HYtLk6ls8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XYP/6kteyXstU2dR8mxlOYxuFoxH78Je59SnJiWg5NKN9aIde4RG/MyIGxTiQvz7t
	 XVGu5/yeDrriZybynGPhEvBWhFgSf0EQot8xnnMQlRQFWlxP+wkVeMj3h7ndaT/o9U
	 CP6qhqwzrWHqE3HppGYcZLQxDlrGYVhgGLxT+uGXaXiK3XJ7zMgAW8OLV+UgRdAfdH
	 tCCOejSd/Lms5DYIW1/fecBWacvcpeNqJj1GKg/lw1qrU+Es6qJT3wjtGDa6dsIUrX
	 apg9hc9D2kJMP69W4hs0fwy5NdmKGaT2UQgj6Uq5pDZ1HuknR7bbKT3vwubhJPVux0
	 QnnX5ZK/I1+rA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/30] MIPS: SGI-IP27: mark system_is_ip35 __ro_after_init
Date: Mon,  7 Dec 2026 12:39:15 +0100
Message-ID: <98f52e5e2f1ff5c4676644dffa75635a2d953890.1796598827.git.kaloz@kernel.org>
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

prom_init() sets system_is_ip35 once during early boot and nothing
writes it afterwards.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index 6394c2076041..3cb3e3bc8a81 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -39,7 +39,7 @@
 
 static DECLARE_BITMAP(hub_init_mask, MAX_NUMNODES);
 nasid_t master_nasid = INVALID_NASID;
-bool system_is_ip35;
+bool system_is_ip35 __ro_after_init;
 
 struct cpuinfo_ip27 sn_cpu_info[NR_CPUS];
 EXPORT_SYMBOL_GPL(sn_cpu_info);
-- 
2.47.3

