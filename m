Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643635;
	b=1zq/vkEW6lrj3L0t1VwHP27KKK3dqzPYzjaQDITxt636JIfAG8gJ1U09B16j4XD26E13
	 TxQbD87Ru4TbmCOgHT01bbwMJtu99BVz8K/VI0dQIO4fKGcgNmeOq/q9KOzaGOdaZ2x+e
	 DMmSP2G/hH7hwbvJmh+JZjGCzfY0brhq5ASUWwYMzbzOixUfS598SKLF5DumidHM8WrP1
	 L9MzBbqQ5WQgkr+tozW8v0Y5XU+PbHYuHKVSmIgQUXHujFyjaRJ9ptUlyTRikbsk6OQfr
	 Vl3wVVoPqJbTYUMsAdAOuIeK+CqN1IvGntJN7Kg6i/ulx1+/vCeXsYyZWPP7m7SfoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=40OT2I6DGC0JZRPCZTRLW6C+ZZMiC8fk1NntPKqms80=;
	b=4bfxm8uK2JjU1vEPDTiyXxBhc+lX0IMLnDkj1hLmEy/LSgAhdCZqtRTC79yvGMDYo/Yw
	 KAscjZBuPCuK78cuymFm3PZVwyHA03fUznWt3iG2/C5sD+2wFwSIYKKhu8PwK54mMPvKd
	 4cQdb64FsOYP6BVN57zYwzpsNXvR97i0mGx3aFMceQBY3vUGFPFQ9IBuqIahTSly2FE8/
	 t0jpvhzGKAzVd0LQCCI1lrjbiCS/GeHNoActldaWebKcExfgKXZxj9u5mfqqXyYNU2Zuz
	 uN2vpfElbQt+SstYwKJB5luTFMQpK6IZiFfLsY/kuvbCS8WYawHFHgEfwjWc7ZQKW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVpc4MRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3009860A263C;
	Mon,  7 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVpc4MRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4C11F0093B;
	Mon,  7 Dec 2026 11:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643634;
	bh=40OT2I6DGC0JZRPCZTRLW6C+ZZMiC8fk1NntPKqms80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UVpc4MRip8JfM1HPVKUSYs0AR1pB5lz7WAXEDVwMb9Ff6u3AF9QjlLvPvuZoiphm3
	 juDNT1zTNl+3hW9IkfXc9aTjvt4Q5TgMkU9qnfhEp8WmxOhn98jdkGHhtd75ujmepq
	 veIYG0X/axQq+AWSZmQxE1BXgvPkzeVZAhBBnCM3nw35flVCvJab/T8wYVdsCVOkW3
	 KiG8M7Y55iUP25i50wpydtOy2oMN3dEaJxeQ9DHVWZILnRrcNuyM5lgPbcICoOBgUF
	 hMXVNwGGOY4R7/gtHCFQKoM+l4dPA2AQ53OEiF9y3aEC3/iMvuoHdDKz9yKpVccGDH
	 OuLYqhj4mLFbg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 23/30] MIPS: SGI-IP27: report a Bedrock machine as SGI IP35
Date: Mon,  7 Dec 2026 12:39:37 +0100
Message-ID: <762e100e94d763f2a910b95c0ded19775b2545db.1796598827.git.kaloz@kernel.org>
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

get_system_type() answers "SGI Origin" on either hub generation, but a
Fuel or Tezro is no Origin. Return "SGI IP35" on a Bedrock hub and in
the node banner.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-init.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index 1db4a74b8428..128739296b1d 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -111,7 +111,8 @@ void __init plat_mem_setup(void)
 	 * hub_rtc init and cpu clock intr enabled for later calibrate_delay.
 	 */
 	nid = get_nasid();
-	printk("IP27: Running on node %d.\n", nid);
+	pr_info("%s: Running on node %d.\n",
+		system_is_ip35 ? "IP35" : "IP27", nid);
 
 	p = LOCAL_HUB_L(PI_CPU_PRESENT_A) & 1;
 	e = LOCAL_HUB_L(PI_CPU_ENABLE_A) & 1;
@@ -150,7 +151,7 @@ void __init plat_mem_setup(void)
 
 const char *get_system_type(void)
 {
-	return "SGI Origin";
+	return system_is_ip35 ? "SGI IP35" : "SGI Origin";
 }
 
 static inline bool hub_is_bedrock(void)
-- 
2.47.3

