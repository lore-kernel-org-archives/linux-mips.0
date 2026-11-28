Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880998;
	b=CMBROQ6No89f9wE+GybDZeS5voUslwmNnjkwdsY5BbIsciGxo5JOm7bOGXvEob69cg/E
	 LyV3B69KONfznayX9ZDz43OuOOQnRhH4scMP3UfnHBh+wQMIL/Iz0D6YD1NSU8kibxW6X
	 pWlmtnfwiq6uKV0ysaqjTCRRBlbfsSzRbJntUxZKe4bOIcwpOvs1lyJDcAeS3TD+U6BuD
	 MMNC7AMVx4MOEXMaY5y8koYaG+q4jtqpUhVWAQi8lms2JC/SSxAaWtxrGHYxLCKgZ5UvF
	 eojz2600iFZkAfS76seMHC5oIvx43YzNc9+YruVRqV3VsyAqLEzg4BrvlB4iLlqV7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kiYeV6T5Y7atJ4jypDAZzW05rLGe51RVENHjWZM7Hls=;
	b=ZxiSXD4wAyETaBFBEggtgcfY4gIBOLE4bXSI52vcpix0uNASB9j4E5R8AamxqRHBgq5D
	 /gMPVUyGJ9bg5n7uEFUGLgZOoOAx5XGZ0PSwlnb8Ih7NGo7jBD7fkx8fquUFBMe+vCXmn
	 YOtkGI4iH5ihgwTgtGzlHh6X9SylHTmQkeFFgb3X6i7AMEZEXeCTGn0OEO4DzluBfd+PS
	 eFUtwArGNmSUI1Xnczs95WJtCy2UzHuzC3D2Fq7ZAwdL8EZCPQXraibWlI2LiKgThjZjz
	 L9fPgMTuFBGETkx3n+IJeFzD71R7syQacSiNmB4zijViVQcvG6g79g5xi1W0qcCuDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KF8t/zKr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29613606A321;
	Sat, 28 Nov 2026 15:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF8t/zKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43FD1F00897;
	Sat, 28 Nov 2026 15:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795880997;
	bh=kiYeV6T5Y7atJ4jypDAZzW05rLGe51RVENHjWZM7Hls=;
	h=From:To:Cc:Subject:Date;
	b=KF8t/zKrXFnY2ms8fOMxv70oLYsyGKg9LFJ+ICBls0UTRnYtNY8gdsZ0KeIK8PXJH
	 amoJNlR6Nd//yuQerPp4uXfX0i3BO/wNh0S5x+TIg7wndh12iULQGtOOFqt9L1QtiB
	 n6lREYfpAhfnKtlMOJy5kmAXSFthhHSXzMNxQJl3LuY19XCCxnm1D+BTtsf72DHQqz
	 olfvrDNvOhIqv6gjn0r7rMQzn7GxkmfvDtTZlMCHRZrXsGUip4jZM0LdaLDqEsCFYV
	 ZISuy6KtFhaxOfXqKzfpeyF2gJs45/uf34JjrW9XyPtYFxCWVtXVukfhjg3KKQ1ZEt
	 vGNbpRC4qgxfw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v2 0/2] net: sgi: ioc3-eth: IRQ and link timer fixes
Date: Sat, 28 Nov 2026 16:49:51 +0100
Message-ID: <20261128154953.2664-1-kaloz@kernel.org>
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

Two fixes for ioc3-eth: the shared IRQ is requested in probe before
the state its handler uses exists and outlives free_netdev(), and
ioc3_init() waits for the link timer in hardirq context.

v1 was posted for net. Its patch 1 was applied to net-next as
944841b8af49 ("net: sgi: ioc3-eth: set platform drvdata in probe"),
so this version goes to net-next as well.

Tested on an SGI Fuel.

---
Changes in v2:
- Patch 1 replaces v1 patch 2 ("fix IRQ lifetime against netdev
  teardown"): the IRQ is requested in ndo_open and freed in ndo_stop
  instead of being reordered in probe.
- Patch 2 is new, for the link timer wait reported in the review of
  v1 patch 2.
- Both messages say how the bug was reproduced and how the fix was
  tested.

v1: https://lore.kernel.org/r/20261116101934.25910-1-kaloz@kernel.org

Imre Kaloz (2):
  net: sgi: ioc3-eth: request the IRQ in open, not probe
  net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init

 drivers/net/ethernet/sgi/ioc3-eth.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.47.3

