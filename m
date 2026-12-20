Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778572;
	b=zGoaM0CWrStW8QVOM2fmtSF/XM0RcjkoZPzGfVYchjLT8d2aUkDx2ePLSw+mzIRJe3yO
	 q9wT6ug2xWs19L4y2+oCPk2rWlvQSEV9+n5m6K/l2MwMKE/D3Ff8RWk+1gwB67nw997Iq
	 WSgbVOPKghTzTAQcRvNF3KQkOmRQcTrYItGcUar2H9baG53Kafk7DUSpADkKrrExw/xrq
	 AtZE1nAf46SGzpcZeGAzA0NgU0VDJxfrWwsJsT5JY2xS5qAKL4IrOZtEyu5WiLv4MAclm
	 QlfvsPUMCVG5WCTe7++IDJgd79g9GeCbNZhu9JY+iQ1kBreKxqx2An760Af0YvzUZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778572;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WGd1Retren9IOinlTVK0NYM9VbKqlx55igd07RsuRXI=;
	b=ZhKmXP0SGwsd+71h23khBVPSWnD5VvlZ4XCLBFc4VScXN4UcuM7ygiMziRYw/YQZ08Zw
	 Z6usMG5OVHQ4Z2z/GLIPyocL1feMMzFY7JsvjdypsayxgFSB7CAg6qv/WjKz4tHwKmSa/
	 Ik3Ybkg5bd30WVqKvVm98uofkByqB0vyxKCXx0XvTuBmmL3YpHETrUR8k4DqVjNg0O24p
	 t3SBN9wXAb694vbeg/LVZG7fnfTiWFBapqH9xKGpz6r3j32AQMZBr6NYWcGrXbQNPFHLQ
	 CjpoMM1OemuTYISH6Rv4jDgRdIM6PxTFPV87WvRRkEjtB3aRn4KaTPeFFqP3UeJVHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NUwNQ4SC;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC99606A31A;
	Sun, 20 Dec 2026 14:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NUwNQ4SC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=WGd1Retren9IOinlTVK0NYM9VbKqlx55igd07RsuRXI=; b=NUwNQ4SCpmO3DRF7OId8vsn+NI
	iEIE9kQDlH9iXRveDeaQMkxpNqk5TzrD/PxfJgmhkY/YJIohEMmCBJ81mcyXRlk70rC6gzy4ViEt7
	XY+beqOxqZSXG+V8FIMbeTspLxSwZA/q5OZ3qvgW0i+sZ5ML7EjdEtF+BVhFvPyLyt/U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfIKT-006Fal-2r; Sun, 20 Dec 2026 15:56:05 +0100
Date: Sun, 20 Dec 2026 15:56:05 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits,
 scan for the PHY only in probe
Message-ID: <2fdfc72a-469e-4cfe-8744-a49e6df14389@lunn.ch>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261218180147.6721-13-kaloz@kernel.org>
 <d08fad4b-3315-4d8c-b511-09ba52df352d@lunn.ch>
 <11038e80-dd14-4341-ad59-475ede310522@app.fastmail.com>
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
In-Reply-To: <11038e80-dd14-4341-ad59-475ede310522@app.fastmail.com>

On Sun, Dec 20, 2026 at 02:41:54PM +0100, Imre Kaloz wrote:
> Hi Andrew,
> 
> On Sun, Dec 20, 2026, at 14:05, Andrew Lunn wrote:
> > On Fri, Dec 18, 2026 at 07:01:45PM +0100, Imre Kaloz wrote:
> >> ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
> >> without this change, a reset spun with IRQs off for the 2 s an MII busy
> >> bit was forced, and with no PHY answering, phy_id -1 reached the link
> >> timer.
> >> 
> >> Keep the probe's PHY and bound the waits.
> >> 
> >> Discovered by an AI code review agent. The busy bit and the missing PHY
> >> were faked by a modified kernel; with this change, the longest MDIO
> >> spin was under 5 ms and the PHY was kept.
> >
> > Since you have the hardware, it might be better to port to
> > phylink. The very old mii code is deprecated.
> 
> Happy to do that, but  first I would like to get this series landed, though.
> Every round so far has turned up yet another old issue that has been sitting
> in this driver for many years, and I would rather get through those fixes before
> replacing the link handling underneath them. Once they have settled, the
> phylink conversion will follow as its own series.

I can understand that, but are you fixing code you will then throw
away when converting to phylink?

     Andrew
