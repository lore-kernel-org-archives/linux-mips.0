Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643610;
	b=4IkMjN3Rq6bxfpKyq7VJEd0frgzdkpbmjARCe88T4y2gyoGKEFAuc5DiCpda4+jVXItW
	 Q/RohEsjKbe0dS1s+dZb32x8kkvZWi95Q+GxVl6AbrRzrOty7tajWDhYdVEYW0gHLzmQl
	 SKwo4UJXMMv2v20U9ttP82D7coavG4cPGrEhnkJwo0y6Gq//LA5gmMeRQKrfF2NoRrAwW
	 RqRHjWQbeJe2V1p4Wsjw290g0NduZfqToSL70YcASrQmonsz+noitTKdTRLOwtEUKByKZ
	 qoUv5vPQbc3lHkKNwlg50Thm1QP15D9TBmni38fwTofcjSf1uHAO7vlsXCG0NXAmPEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jUOhm+6ZVk/kxLkhQeKEj0OxbOdDoq78ASWF9gjS3H4=;
	b=HdbaeKwtFHQePOzETr586NwdCv7Ldtl/OV0dR5TFxCuix0wrVsC7PCi40mZhLAeEdAOt
	 A5TvnfQRUAnmf1zfzJOun8/SNgs36/IjM9YJraJRl3B2JTd83xnC4CeEAhfAojEb4Jwn+
	 SnQd05z0R5+1V+LNgCaVQqKtcy8Yi5I/YXLArJRDkg/fhiPicGbwIaeQhKomLgR5Ylpgz
	 JG4JH9MUftNcBuwTFzH+goT+h/14o9kkVhfj6OuxHfPeShH8o2KZLemiWrqp/q0OQCB1L
	 YDgWCZNvmvtBFn5X8ZtX/dN17HcE+7FTu6WEYmCwbkmp1QNdIb1SD6PUrlQO3q3DYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1GSCgwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DBF606A6A9;
	Mon,  7 Dec 2026 11:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1GSCgwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6178D1F00A18;
	Mon,  7 Dec 2026 11:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643610;
	bh=jUOhm+6ZVk/kxLkhQeKEj0OxbOdDoq78ASWF9gjS3H4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1GSCgwvuWwuTPA4F3kRZnzN6HeQGFA4o1tCjR8FZJOyNcEDe4gnM6uWTLxYmU1RS
	 cOHQRWCWW2Y2agz0B+UnsTSJAytkfrhr/i4AWkckQ/GYmMkoyrz9bECImsHQlhp6li
	 Dk5RrQ+RcrjbcQwLs5lxRzVVmY01HuXopaYuWktsoQKvUXW9aBWqtxXu3OXrtisVco
	 GKblAlwuCBbOfymnhCgWIODeoulYLGWrAQ5X9QZKTronz+HQpi1hDQlzDca9Hq16/I
	 XVjiWZh9yILPRkJm0jcUGEmOl8B+zrgnnW0ApDWRHxve9jLxzNvgcgr/zURKYXpLcM
	 CCDRDortKZDAQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/30] MIPS: SGI-IP27: take a CPU's node from the CPU table in per_cpu_init()
Date: Mon,  7 Dec 2026 12:39:23 +0100
Message-ID: <a344f6109ab4bde26d593b615f1775effe612847.1796598827.git.kaloz@kernel.org>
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

mlreset() sets master_nasid and then runs cpu_node_probe(), which
records every CPU's node before the first secondary launches. Take the
node from there, so a CPU coming up inherits it from the boot CPU's
scan instead of reading the hub again.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index fab4fd1a77d2..1db4a74b8428 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -81,7 +81,7 @@ static void per_hub_init(nasid_t nasid)
 void per_cpu_init(void)
 {
 	int cpu = smp_processor_id();
-	nasid_t nasid = get_nasid();
+	nasid_t nasid = cputonasid(cpu);
 
 	clear_c0_status(ST0_IM);
 
-- 
2.47.3

