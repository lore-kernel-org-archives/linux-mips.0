Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477617;
	b=e9MTPNSYNcCEdOBDjbPEbNZA1FNBDHz05pb73m2GRO0Q2HmrTtrkFCembKtPP4CPVeA0
	 hSJsKkog63eCcy5SQUNJnpf7unDC2M/rumpK2zxg3PvZSReTwDUPUmzCxpziKH79S7TF0
	 HVYi6BvRfB2S6EzjEOJFnUc3pWgAOmm74+znzc7oagD9BXk1HHNSdo38EK0Z11rgdgJXN
	 mZ3GhIIDxTIjRgl+sk8C+lqi3e7pC+j1X4VpFJ3X12q3UB45Trglx3z2/blPhNIUDgVvT
	 0Ndj7uvNaQnn2hsEcr7lOkROSEYG16K/UPWWe3ZWSFssJMiDTHJxOR0llv2T1z+iXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477617;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p4QrPq23AlUCYyddpgOT6IRf/k/8p2qHxPLtQZwCt+w=;
	b=13R6QSION4LFban5dE22xLOQiGxe9C5xuEzz6Yd2Em4zNlDYlSuWZeCUnIoDqygYhiW+
	 Fkv8btwrf89XrL1lXyxzEOPu30cFSDxPn26de+ZNQsq+N16IG1dMAL7udZlNAqrwiFqyv
	 Mv+F2ELP7qkr4cDFaMdgW/4CS69IOxRCJB+Xp4Ma3wXubvxFXcQB4vpf4sns3PZ+ryjTX
	 E5lb6e1oDZCGWfiQelIbk2TlUe1XfcwQicNMUAi8c+XKYtwsm7p33ZAbYbMdr/vaMsVh2
	 mPurhI5+PshYR7F7t7vvkVp7evdmeAGR1hjLmvDEi6seEU0Bd2fUV3hwwMN4xSmS2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2D4606A336;
	Sat,  5 Dec 2026 13:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id A8338100492; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 01144C0D78; Sat,  5 Dec 2026 14:32:37 +0100 (CET)
Date: Sat, 5 Dec 2026 14:32:37 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 12/53] MIPS: SGI-IP27: choose the node address layout
 at runtime
Message-ID: <axQSdcFwBx3ToTYD@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <1e1fece5f99e35fa13de2b4a241e66b807171e3f.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <1e1fece5f99e35fa13de2b4a241e66b807171e3f.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:32PM +0200, Imre Kaloz wrote:
> A Bedrock node owns twice the address space a Hub node does, putting
> the nasid one bit higher. Take the shift and the node size from the
> generation detected at boot; head.S runs before that and keeps Hub's
> values.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/sn/addrs.h     | 12 +++++++++++-
>  arch/mips/include/asm/sn/sn0/addrs.h |  8 ++++----
>  arch/mips/include/asm/sn/sn1/addrs.h | 22 ++++++++++++++++++++++
>  3 files changed, 37 insertions(+), 5 deletions(-)
>  create mode 100644 arch/mips/include/asm/sn/sn1/addrs.h

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
