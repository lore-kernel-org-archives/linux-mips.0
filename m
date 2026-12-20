Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771923;
	b=dhQkYZCU7Jg9GZJdkwcVJ/MkXm4cnLb/FmEPiJylzXy8NkyGkjQRKSVo9xY+2aBcqPxY
	 kMJCnkRWVew/c2uQ3VAU974r25LrKxO3z2/DpcoXL+MWsq0E1G+ei8NL+0BqbWtlmoKSw
	 bkmhJsHxeCniIkUOnwqXrKO718Y4t7lm0zyOm5SpBQgMoIo137i4i3Hl90M/BAgqNW9nH
	 WCki1RvyI983u6GuXeHBbuKDSzvncggn/3kJLMcDRFT7i8BHksGsmRqxyYVU1VJqxZbLe
	 HCyTxziZbyzm8YR5iO1o9WOLdBRhJSxrWUwfm0Td7BTVYDW97O1tLh0elVrN+1qNg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771923;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Qzyr3Kli4ltG80vdOInsJ9qZL1cnIa+BJtfx2hiYxeI=;
	b=pp0jJCAvDAoaaYl41nGj1W5Sts1ndy6+ssBA/lviRjOJj+WybeMxiI+VaBC6QVlanB5I
	 msEmYPclwPV0DdB4bvxf55ukGbjZ1REcBN4xgvifJz7x5WWaMbMxIQHwMueenmrJCinBJ
	 PrP3BtBDR4PvztRzga3uNLMYZmuA8THpJKGdEkJ/HjBpveeW4BmqdEd7o08XNK0UytqhS
	 9spyqcCOGKSeKHdXPx8NMAVF7sWH4AR4toEqBF9ffrAO5wCQ62JibvMTUu8c04siwDqfb
	 sAjiOVYH8R5vVPDg+k0W93OnNJNIkkkDX2pOmHzAW/8fhI8RoOQ5N9LGua9i7DYyqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MZLUkhVq;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12AB606A332;
	Sun, 20 Dec 2026 13:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12AB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MZLUkhVq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Qzyr3Kli4ltG80vdOInsJ9qZL1cnIa+BJtfx2hiYxeI=; b=MZLUkhVqQZLammZbrIAevKW0Jw
	F8orG2fAXetcbzAhELuIJevTzH1S1S4Kjg1cb07yeU/eeGVRlkMcuRWDkIaPJ+U6GludZrS1JUvCo
	E393mDzeBwg45kSTeXvvdLpHK3ayhWEgC3BxGzh0Nizo4s3ydcgE8/XCmhr/WUGVI6kA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfGb3-006Efz-56; Sun, 20 Dec 2026 14:05:05 +0100
Date: Sun, 20 Dec 2026 14:05:05 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits,
 scan for the PHY only in probe
Message-ID: <d08fad4b-3315-4d8c-b511-09ba52df352d@lunn.ch>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261218180147.6721-13-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218180147.6721-13-kaloz@kernel.org>

On Fri, Dec 18, 2026 at 07:01:45PM +0100, Imre Kaloz wrote:
> ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
> without this change, a reset spun with IRQs off for the 2 s an MII busy
> bit was forced, and with no PHY answering, phy_id -1 reached the link
> timer.
> 
> Keep the probe's PHY and bound the waits.
> 
> Discovered by an AI code review agent. The busy bit and the missing PHY
> were faked by a modified kernel; with this change, the longest MDIO
> spin was under 5 ms and the PHY was kept.

Since you have the hardware, it might be better to port to
phylink. The very old mii code is deprecated.

	 Andrew
