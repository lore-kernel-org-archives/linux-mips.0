Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992551;
	b=HCBolVFnqKcQdiQdRsvYzpFq2/nYHo6NdzX9atUjiFy2bfnHyncvyLIRQzlv7F6oCh8x
	 2JHxhmyS5g7f2VSxlDYmV3drjhQF71nIbp+AC2ZETuzyk1fHWn75bg9lvIn46uMf2OXxg
	 VGgoQbUFeLQA/OAxCAomAR6OsnXFOIR5acRrSWj51eX/luG5kzuhMjRu0xGrkxXCmyzJ3
	 A/rqrDCkWcRhFUzRq8vfwUS9vC7LGeCGq8emO07HkysbU+N/5+qxICJU9+cgGyVDxjNFy
	 vtqbgAKFNkx7vN7nBxrZfZmxfvWIo9bnscpo6jb+UHfRMgbe0+/pR3MBMeWhl6z2Aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992551;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pDimvt4SVFpNHWcjnn/lLSRDl1IflS/foumd3VxfRr4=;
	b=mIhwisGind3Yse7YLBSfa7cyFqhYLFOinGE8kiPDkiaOyv3CSpntq5opszt9VG8Y+DkS
	 fnSKBqudj8/PgKc0kmcJGrjQ9AklyG19RS9DHLwERrqGmniWksw+qta9nWBGJMpXFfTVZ
	 I022Oluqe88Q82LRhVxU+OVOILrjo3yUWbowPxrkHYwWwNXEH5DzOxZzDpYg79+h6+zV6
	 dIixo+k/Hmb4bVBQfb29CAR8WEQdJSl6ABCYNqdi3LmG1KBQGxDUL5Zpem4TeCckpd6F8
	 BvIex6EcZ+MESRa8zMEk2ugvLX81Kztv/jXb9O0diBwN7LQuvx1C8+BNsnX2ARRIvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C58606A6B2;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C58606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 1E5A110045A; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 47EA7C11DA; Fri, 11 Dec 2026 13:33:43 +0100 (CET)
Date: Fri, 11 Dec 2026 13:33:43 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Paul Cercueil <paul@crapouillou.net>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MIPS: Ingenic: Allow assembler reordering in the XBurst
 secondary entry
Message-ID: <axvtpzUvdbrHKpAj@alpha.franken.de>
References: <20261120050827.804767-1-f.fainelli@gmail.com>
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
In-Reply-To: <20261120050827.804767-1-f.fainelli@gmail.com>

On Thu, Nov 19, 2026 at 09:08:26PM -0800, Florian Fainelli wrote:
> Remove .set noreorder and the two explicit delay-slot nops from the
> XBurst secondary CPU reset entry. GNU as emits identical reset-entry
> instructions with reordering enabled in both the CI20 and generic
> MIPS64r2 Ingenic SMP builds.
> 
> On CI20, two baseline and three updated cold boots brought both CPUs
> online. Each boot passed the CPU affinity check and 100 cross-core
> idle-wakeup round trips in each direction. Codex assisted with the
> assembly comparison and hardware test campaign.
> 
> Suggested-by: Maciej W. Rozycki <macro@orcam.me.uk>
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> ---
> Thomas, feel free to fixup into "MIPS: Ingenic: Add XBurst SMP support"
> if that is simpler. Thanks!
> 
>  arch/mips/ingenic/ingenic-smp-entry.S | 3 ---
>  1 file changed, 3 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
