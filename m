Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795881110;
	b=B1nEm2ZKByiWp94Xa27oqUQqpZmgeqG/QRaP9VUWuzgCuehCAl5EFDNlb4trPk2KWVEx
	 iNHPk5gbQXTc+aHJE0JkIGPruHCkDxbuI4T/bCPzuPoPjtavaqwQsXsIA/+u1/FIZaYKG
	 y39aB3JQDbUnfwKkzOGKiirqMHwRt+dCWFK4/df8MX9t6FsN2cApu2UoBy+//nSpouiMg
	 8KAhCEUbdA5bFnUZUauNQY6Z8/22v8XIVhbJg7ai+POxJvFCm3mKZwAjqUgC8IAgWfcfO
	 FJWLXv0jeJDn5NEDwglOCb/Gc7XszptFv8NCb/qwHLBg8KmkPHvGthRqGeQvJd5I41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795881110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p64RnJpQ7nEBNDW/fvwdM6ho4Zvte+TOaAbEC6Qfp9Y=;
	b=Ya+YlIx5olCgmoa7JS3Mu6NtzqsbZKfGxXNXxJw/Ya7NJ2o3cCgfViXLJtoxRyW1c+hw
	 17wHt/0KxtIyGGmnBYMiBtqbO3Qdn8OoViXglreNfBfds7OJn5+mUA9bsFlVEMjUStzWi
	 GeJmTlSbd7xWwQ9GjNyRw4Qu7InmJlcjJZQqaHBzl+jJOLrH8TNU5Sf2GP0m1WUd4mxtp
	 hz8ZTheIN2YeSUi8eUgnzWYKajxnIXkHLgvqphS+IDJdxLupN7Oh3Q2xAp+RuO6R+ei2e
	 c9EXUinZ47QZg4mHDOinUkW99B6I859U0pQlIEclTHGadD7tgFTrAnGQU7e0ufjHN8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dabhxF1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B19606A31C;
	Sat, 28 Nov 2026 15:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dabhxF1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FB21F00893;
	Sat, 28 Nov 2026 15:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795881110;
	bh=p64RnJpQ7nEBNDW/fvwdM6ho4Zvte+TOaAbEC6Qfp9Y=;
	h=From:To:Cc:Subject:Date;
	b=dabhxF1MVU/oTrqKvQTd5wQywzmkwB2wnLjpPxsiON7JKIU36tbiBcIPvofd+x+Rx
	 4pwdP2h7oevlTD9sF/N+wLDNbwN5+vyV3b2BoNzcimRQJY99OUc4ZS4oHIB3cbhHp3
	 ElACRN/22xpVMxWfM0GWPHaCu132jH+cAOngYOY1uq/Ng7qyFuMaTFBboAO+/tCoUL
	 XjZnIXhOs6cVyewvGeMV+b4Qkng81hiS1jubHNSPnnhOh3YUlIP/J5kkKvXtpvBlz8
	 a0shFYdbD7YwnMadEqRLkd+aZ/iTm1OTpgPg/HnNBIno2olvqWB7QSR6x0S5FjQ8gQ
	 QBckOa+k3OBKA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: sgi: ioc3-eth: two changes for the IOC3 on SGI IP35 machines
Date: Sat, 28 Nov 2026 16:51:44 +0100
Message-ID: <20261128155146.2836-1-kaloz@kernel.org>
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

These two changes prepare ioc3-eth for the IOC3 of the SGI Fuel,
which sits behind an XBridge and has no MAC PROM. They were part of
the IP35 support series, which hands the IOC3 window addresses; its
next version attaches the MAC property. Neither side has a build
dependency on the other.

v2 was tested on an SGI Fuel with the IP35 support, where the address
comes only from the property, so the new order in patch 2 is not
exercised there.

---
Changes in v3:
- Patch 1: message only; it now says that window DMA takes its
  attributes and RX barrier from Device(x), where no in-tree code sets
  them, and why ERBAR stays 0.
- Patch 2 reads the device property before the 1-wire PROM, and its
  message names the board.

v2: https://lore.kernel.org/r/20261116102115.27574-1-kaloz@kernel.org

Imre Kaloz (2):
  net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
  net: sgi: ioc3-eth: take the MAC address from a device property

 drivers/net/ethernet/sgi/ioc3-eth.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.47.3

