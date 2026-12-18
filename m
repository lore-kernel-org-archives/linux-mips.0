Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617871;
	b=o312jRlC0pHqvgW20Os9utIHiyp4+2XgjBt0al/PdTX5yMkQfJqMOlifAAKo7UvdZpTG
	 a8ZB5NQl9cWqudBuqcckISAmkXUa+A2ieDqCcUFgUFwFigKBLY5la0HmZkFJlZs2OZ2p5
	 nsTX/E3aJCi7vFCC+EH1qE4uYkK9DUFhE0kDA7Ygap6Lo5zmO0eT8MrnvNUJdPfnzsQZ7
	 iDruWgjgNyphNMxp+C4frgGs9jNLzqlqTvaIzNY8G2gWvk+Lo9+IFDRWLfz3Ozag3hSGH
	 jXg2p1UfGP3yByjvdVRJqP9GIYDcCY9dembWkfV4fWOz2skJkc7T9AD9/gXfhgJippA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QFOXErS+RoRwwfqXz9kmoe7HJzbcIfIjtUVVq6c00FE=;
	b=cdt2qMv2MJbuu8OQXBAXnd0f1eJxzPOHxIYHl9l3Sc0qFlqJp5QiWIO4AwlToWyRKbnd
	 B9NaERmXj3GG5a0QADsZK7O4rfgAyfgdf0euARbRP4pnAi1iVRVDJuuwMPi6Rc9dlL88S
	 v/2D68f4mPoLX5eaF3c7rmM0343F1KQYevt16QM0sNA6g304o34pFucNOjqC+T64tpefo
	 MHk84qJmdUboRUtpt22h1uXiWzgMMYW/ZHd2+7WhTLyqZSj+RH5QbHDCRUU0Jv8PEixum
	 9C6f3sLdL8J2m9v+yHfjNvskCJTHeOEGU/2U0HTdYFIfuhYFzHQyaWpsWx1vLUT8hBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVP5zRad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D690606A32D;
	Fri, 18 Dec 2026 18:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVP5zRad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73CEB1F000D9;
	Fri, 18 Dec 2026 18:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617871;
	bh=QFOXErS+RoRwwfqXz9kmoe7HJzbcIfIjtUVVq6c00FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVP5zRadKJhdyegfpdsSFEmF/ojjIiZHQ+/jIzSUp/sGDt1FAT8r/wwtjtv/3jS7T
	 PPvEOXLnsugqVLZ6d5NNWG72/iOfQxlUtvp8tLEH9nN6jZqE0SUByeqGUFAjtgcnCU
	 b1zaAcbImqFDpAsLkt/7BbqQoTbhQRIvhT2+VieucDOYdNc1P0iGI65/DyULaJ7vFl
	 +mLZoValTh2/5bJWFAJ2uwuTMp+9sD2Ls/2zhIMFwPgOZlWv/aIBQiuPMpgRRz0c8B
	 R00WYVtLiH1Bo7vko+DHlo2+eWXIpe/RykD9GIK3jdh9uYmvLCMStVLAkAh43hkmOq
	 jloXnFN04WwVg==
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
Subject: Re: [PATCH net-next v3 10/13] net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler
Date: Fri, 18 Dec 2026 19:17:23 +0100
Message-ID: <20261218181726.27496-7-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690361044.3148.3452389411679183371@kernel.org>
References: <20261207115005.32526-11-kaloz@kernel.org> <179690361044.3148.3452389411679183371@kernel.org>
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

> Does this fully close the race in the commit message? The concern is
> ioc3_rx() walking an RX ring that ioc3_timeout() has freed.

Yes. The handler reads EISR under ioc3_lock, so a call that waited on
the lock reads it after the reset in ioc3_timeout(). EMCR_RST clears
EISR, and after a failed reset EMCR and EIER stay off, so that call
sees 0, touches neither ring and now returns IRQ_NONE (14/14 in v4,
which returns IRQ_HANDLED only for the events enabled in EIER).
The oops fixed in 1/13 was the same handler call running ioc3_tx()
after ioc3_error(), with EISR read before the reset.


Thanks,
Imre
