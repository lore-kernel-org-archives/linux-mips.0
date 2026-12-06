Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554831;
	b=iVCLsnu+Tj98S5u2HVOMd8zmxCEcWEXZSZ8ZpgYQDpGnR3/Q27TXjanB3nY2EET+PNEB
	 pr7bamJ5mu/g5Sinz6tDjCREJx1EuO3Hpx7xur3C83aHvetKW+HbXlMoZexv+1vZJOdR2
	 akKLblPYaVpXgVFoiaLL982irX4Zau7GKW8aIWH+QEK2ZpEgvqVPGnhJQ1+MsBc+jqKAs
	 f4IIni34+AN7uo6ykH2i3GFqPoc9SW+o6r8TiM6J4ttdrwXi2uCtaQj/Y4p23y8j15rjS
	 ldjkorXoqPzIQrVJ6Rig0zm+tB3z8pBzkiUlZCUgFWpGV70ZKQoeWRFyNF/ZQ+MJqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554831;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zpg5yyAhPXWNgtDGNgjusrldMjyAwlCIDP+BTHGPlVg=;
	b=CEumKy2rVF2DMJAajxPMAmQe50z7uBtNkdvmkAXfC0mIRf8g00HiuxhCIszFgr+UEk1o
	 rCrTEWobvyy0TJwObKsBC9i+P0a8axu92z5i0KI/s8bObVR/5R9hcfutif6zluq19Fxd2
	 zTiJQY60A6fJGgFOrAbxfmJUphaNR9XjQ+vbFe83S76WeZ39oYr2wJCgSxXybe1D8jwmG
	 YHaYuTualDWIb3h/rSPWrzK+6e5ODz0EB1QaYpsprHmLQiaQO6MBrScg6ZepOxROFJh4+
	 4J4frHp3gdy0VoK8fSExSYJIcsmHWUxOwKnRC/MiX4vGPbriwx0mX3WSc4KxAfeQUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97AC606A31F;
	Sun,  6 Dec 2026 11:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id F33E3100460; Sun,  6 Dec 2026 12:00:21 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B2AD3C0193; Sun,  6 Dec 2026 12:00:09 +0100 (CET)
Date: Sun, 6 Dec 2026 12:00:09 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 13/53] MIPS: SGI-IP27: add the Bedrock hub register
 windows
Message-ID: <axVAORrsIw-tIZFr@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <b7cfc6e2171c2fdbda2b37fb2b9d3816c297b42c.1791890466.git.kaloz@kernel.org>
 <axQRUmXg5T-dloVi@alpha.franken.de>
 <27fba7a5-0925-46f4-a522-f54f4108b4ca@app.fastmail.com>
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
In-Reply-To: <27fba7a5-0925-46f4-a522-f54f4108b4ca@app.fastmail.com>

On Sat, Dec 05, 2026 at 04:07:11PM +0100, Imre Kaloz wrote:
> Hi Thomas,
> 
> On Sat, Dec 5, 2026, at 14:27, Thomas Bogendoerfer wrote:
> 
> > why not the name file bedrock.h ? 
> 
> I named it after sn0/hub.h, which it sits next to in agent.h, and the
> old IP35 arm there already included sn1/hub.h.
> 
> I can rename it to bedrock.h in next round if it's preferred.

as everything talks about bedrock, please use bedrock.h. Maybe instead
of HUB*_IP35 using BEDR* defines would express the same. But I have
not hard feelings about that, so depends on the amount of work needed
for changing.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
