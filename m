Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082131;
	b=kFIeklo/xGPKl5g1UVYOdfJg0HefMbv/+uuN9o9YWqYRUXMB0UkvZnMzfdzNkyMHWIF7
	 pxwoSmnLtE1kg/ZSS8JJM/v5Rdita04P5hwxKGpEBrvrNIfi4l0QKzw5hJgHMMlVEkSJd
	 NpZGagMKGdu5XktXF9y9ujYkeTGFtA99RV3+0WozuC9a4QPKVPOHqyZERmnuHloxAh8Rm
	 T5816kCDNBLnY4+J5AmXei6KahUxl71vCpepmuD/U2b4kylJukqTWGgVVUKnkHQntHA7t
	 igMa0rCY5dKTh6ENlqN+AL+M5UlUUhDXWXeSCd6e6/ZdyCTC3dlntb2qwhGFiHZD1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bT4vfMGgIvjUdlWKWy5ql9EZI4ilsZGOMfuC1Noy+yY=;
	b=4zsCbifUhrpw7y+EMRn1Pt2saaFwfB0f49tGqx8dIK06Mgm9QT0ckxtL/GCzlemFwM+c
	 iAXjMAky52/8ESSbBza4+n8Zjw9ewxa9xgnaHiFExJ6W+NUTwItc6YnXN1KD1sGrvVgJ/
	 jsVMxpNUy3IwxIIk70as46NzVNH7n5rgarQOm5HqKn8tiJ8sSfN8DRMvGwiiJAOQCZE9P
	 Cmrcsp7SfYH5+BizhsQiWhtB3vIpd67fP5iBlVCcVjrtidAGbp4H8bdg3P5eXd56wgjon
	 TAbB5ieVCRdTWGOVo2pZ6+IJjD3tKG6rnPGvMS4WigjKJK96nOxE3mBvrv27juowPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpvTkHWz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B875606A31A
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpvTkHWz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944181F00936;
	Sat, 12 Dec 2026 13:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082130;
	bh=bT4vfMGgIvjUdlWKWy5ql9EZI4ilsZGOMfuC1Noy+yY=;
	h=From:To:Cc:Subject:Date;
	b=VpvTkHWzJiiwoyVGYJ0/BfDNpWO1KI4k1591eMQ+RJbegOMs65lIVhXrs8cXuTLwo
	 79uVWX8q668IKXPW8FEKcTfuyq7BP9UuWaax3kXhRpBGegGg6PZ977kzQ3gvDqwXea
	 GPmmD6B/lkWsEN1XE0jUTzmppVuw6gcyckK8n5AM424ajRBzQrGAsk65tpDHgtUQ6O
	 pzIGPLYX4HmuuBSKikV8uYhb8q8jHYlUEDYBn0lUwNPQKHvbHxjYb9SaQSTlSNkjZB
	 EOV7pzVk0yYUSmaUyJIQifzX3KY+e5rHfF0OoNqFWvGvFdR41CdBgqnsIAmv3kVWLH
	 26/fs2KOhLF7Q==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: r4k-bugs64: Mark read-only panic strings as __initconst
Date: Sat, 12 Dec 2026 14:28:29 +0100
Message-ID: <20261212132831.288410-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086; i=blum@kernel.org; h=from:subject; bh=h09JTt36nT9EvJyfKFMw9il3BYB7wo/Ounr3ltn1PL0=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmy3v855Ka9KzrFfKxG9NOL1G0C0S6OR5UTP9SYNh77Y npJvTejo5SFQYyLQVZMkeXBrB8zfEtrKjeZROyEmcPKBDKEgYtTACYSm8LwP+2b48btcy4URRq9 UvLneHx12qkPJycnaC1MWPNxfj9fijsjw4LnWkpTTqVVZsjOla6c8Ke4R6vukd/qLWElhTNUjrN M4gMA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Declare the read-only panic strings as const and mark them as
__initconst since they are only used during initialization.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/kernel/r4k-bugs64.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/mips/kernel/r4k-bugs64.c b/arch/mips/kernel/r4k-bugs64.c
index 83970ac7e901..e43095169391 100644
--- a/arch/mips/kernel/r4k-bugs64.c
+++ b/arch/mips/kernel/r4k-bugs64.c
@@ -16,13 +16,13 @@
 #include <asm/setup.h>
 #include <asm/traps.h>
 
-static char bug64hit[] __initdata =
+static const char bug64hit[] __initconst =
 	"reliable operation impossible!\n%s";
-static char nowar[] __initdata =
+static const char nowar[] __initconst =
 	"Please report to <linux-mips@vger.kernel.org>.";
-static char r4kwar[] __initdata =
+static const char r4kwar[] __initconst =
 	"Enable CPU_R4000_WORKAROUNDS to rectify.";
-static char daddiwar[] __initdata =
+static const char daddiwar[] __initconst =
 	"Enable CPU_DADDI_WORKAROUNDS to rectify.";
 
 static __always_inline __init
