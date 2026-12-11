Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001829;
	b=fe9MO1kSLW/KnYVsDciUxGQNDSJMpSq/SzOZuO0gw4xBlwU0NMpE//cwoU83sK7lABFM
	 2YgM/vkSVem6bZBK2QsEdPGhuw+Ng1HvPNfN5uDlVy9/Hh+BB5I7Je++t2d6+KK+6nli+
	 vGZeTEKy/dddnYuKNEnyJsDwzYyuXYOSOohnu3zFKtYjyunFkQd7FxQ7uCMFJ+hSTp4MN
	 noEX7Ht+RZqrFZVn639p5Z4nNL/2QLtYkGjxawkXeiZr0aPzHWyH8z4bBgkclYOc3rWHk
	 AJwpMlHQAHm5xG/7sKgKsYc2y/dD4cXaqn/Xtm1YEs9SsrmikMaXGRhrR8l9ymrLEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001829;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j4PVCJSTCJo7CzwkpXRDHGjbKR/0l1L7qiLsOd1gvzc=;
	b=ZuC33uzGstp/8WzH6p0gYsiZ0W/l8WF4tQANrzA+VkMf5Cch9gp+gkqwDMrdMOghy3t+
	 Wphp8ovrxoryIpn7sKQqxB4eLLZ3+hUATqjSjli3dvS3wDKu3pm+I7liahJs9H46V8vdi
	 mTd1Mn8K908Q9C7qnQj51RqjDjiM2d1f6/GchLTQtbwRI4x0R8Ow4beW/Bbf9TjgEXVbm
	 qR82bqTxO6yP4hFmJJQtaolBJUZ3212NCuFrYvjTmrxMawzi0vojyiXE9FfZjdyd4F3hV
	 R1fQhOB6wxUoWCPCsM7r/6XMMfqCaD0K8XZfYr86V97qqG5qrRNRqEycJY2NacZclQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F417D606A327;
	Fri, 11 Dec 2026 15:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F417D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 13C5710042C; Fri, 11 Dec 2026 16:10:26 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 0FA5CC07CF; Fri, 11 Dec 2026 16:10:15 +0100 (CET)
Date: Fri, 11 Dec 2026 16:10:15 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize
 KLTYPE_PBRICK_XBOW
Message-ID: <axwSV8RZ_QdsOyhJ@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
 <axvjCb8zW73qAqNt@alpha.franken.de>
 <48e11577-c5df-4b18-a34b-6ce02fb6069d@app.fastmail.com>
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
In-Reply-To: <48e11577-c5df-4b18-a34b-6ce02fb6069d@app.fastmail.com>

On Fri, Dec 11, 2026 at 03:59:54PM +0100, Imre Kaloz wrote:
> On Fri, Dec 11, 2026, at 12:48, Thomas Bogendoerfer wrote:
> > On Mon, Dec 07, 2026 at 12:39:26PM +0100, Imre Kaloz wrote:
> >> An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
> >> rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
> >> xbow_probe() found no board record and never set up the crossbar. Fall
> >> back to the brick type when the midplane lookup misses, and warn when
> >> neither matches.
> >> 
> >> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> >> ---
> >>  arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
> >>  1 file changed, 13 insertions(+), 2 deletions(-)
> >> 
> >> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
> >> index 5519eeb3f339..0d47e361d943 100644
> >> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
> >> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
> >> @@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
> >>  	 * need to probe xbow
> >>  	 */
> >>  	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
> >> -	if (!brd)
> >> -		return -ENODEV;
> >
> > did you miss to include my suggested change or have you found a corner
> > case, where it doesn't work ?
> 
> I missed it, sorry. I'll send a v4 of just this patch using your suggestion, and thanks for applying the rest.

np, I stopped at the L1 part, because I'm not sure whether a polling
driver is the right way. My L1 driver is already using interrupts and
supports console over L1. But I need to look closer, if combining both
is feasable/usefull.

So just sending an updated version of this patch would be enough.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
