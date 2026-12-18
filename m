Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617874;
	b=yg2cQaADVJLzYLdlB5YiT03fBh2ATE5V+WzsLc/3sB3HXg0cFsHYOagKmMUVaMvCe7GD
	 ajT2Sx0+nel5LW5hdSxVZA0AWrnK7tIf0DenfpypxO5ySdDb6iRkFHwbujx2KFuSx7Uq/
	 ze/7RKftJmakLOxeYgaThjngOkJJR+4LfJLTlr/q/ec0qrwlucqq0EAEivK47V7cKqVGf
	 zP2ntiLI75gFeXlRYtq3tX1DEYnM0djg4yBR9v9+azuto6K0kQC2Z2mDMqU7qYvnN02iX
	 /hOYQ+fUoplNfhT+IXr08jzJd5JqwHifQMCeVg0SKov2h7XgLAE23B/VRrRywXk92SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uhUKXZO/TN0Jxz449BnyqfK73mMVbG9Da+NgGPqwlgo=;
	b=VZHnwktA77jXEbsZVVzvbP9dmqOND2kwNHLWKmmNHoAapIGo9722H29K31/xmQzygdHx
	 22JvI0kLDD/MNx6Ehexdefpg2Mu46Ldh+Wc70gntQRfsy0cZfIDB6qn2aVOmCPRocigw+
	 0gzJvGgSmBUgl1D+9+qzhRP8YNyy2RotCu/XswhRzcJ/0FVh7Lafg4/wezGXoV27mrue1
	 /sLE8ByFl3M6cXfqCR95YQ2YLZEEaoFQpIZw4JGQ2IitOfdfgCgVRiLxqnS21Gh5fPyB/
	 0uSk3o1HAbcIL58Chaob3s8+u1UkPn6ZVRpKWYbLmnWuTN1xELqM7ShPaV4eP9OCOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd60+HiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50034606A32D;
	Fri, 18 Dec 2026 18:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd60+HiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A49A1F000D9;
	Fri, 18 Dec 2026 18:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617874;
	bh=uhUKXZO/TN0Jxz449BnyqfK73mMVbG9Da+NgGPqwlgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nd60+HiZaDjOG4Z1qtPKcGQQd3Pz/K2YgAPPvXUqqB1gNqFsazUhT+jH7b9G4hTPF
	 qkmUB1myD39PseM6iXlgTOxQje/ko9+QxA0hEpkxYmiunRZb73/rEUmzrTzaRQdIl3
	 sgaJWNDkim0s1SGiauqDUBaNZNpIMiHK0GZ5P1vKfScp3KbbNkaSE0BtqRUVy573GX
	 BTuiigL7ovdH8w/4TEXZU5a0ifgJ5LkIW6QfpxkqZNoNxVCOeftYfZNkZt+XV3Ztrg
	 VfYBgzSQffLjFqeOTV+QMMir49FkA62pTa//d6hvwqpZwgV2nf5bU16UM+OS5EYLCN
	 rqpbzU9MO2oBg==
From: Imre Kaloz <kaloz@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 12/13] net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe
Date: Fri, 18 Dec 2026 19:17:24 +0100
Message-ID: <20261218181726.27496-8-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690361146.3148.4136238616844925363@kernel.org>
References: <20261207115005.32526-13-kaloz@kernel.org> <179690361146.3148.4136238616844925363@kernel.org>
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

> On a timeout, ioc3_mdio_read() returns 0 and logs nothing. The mii
> library can't tell that 0 apart from real register content.

A timeout here means a hung MII interface. Every MII access runs under
ioc3_lock, so MICR_BUSY is never held by a second user, and on a Fuel a
transaction completes in under 70 us, far inside the 1 ms bound. In
the hung state BMSR reads 0 as well, so the link is reported down and
mii_check_media() returns before it reads MII_LPA. No value is right
for a register that cannot be read, and 0xffff would read as link up.
Before this patch the same condition spun forever with interrupts off.

> If the first wait times out, ioc3_mdio_write() returns without
> writing MIDR_W or MICR.

The write can likewise only be dropped when the interface is hung. I
am leaving both as they are in v4.


Thanks,
Imre
