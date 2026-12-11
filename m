Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=AM4ixupuICpJiRlTDvMfpgrg7DcjPiwtdxgdroVteM2YJJ2n665etRrafviZ87shXp7N
	 dkFeNHUVoaYQYAuyBottQpSW67iDRwTMzhD3Nn+KCPTMhI01cm/5wXUD/r/MZPYtWBCAT
	 kXBd/0p68rgWA9VKtXXvB1LXoCUbpu6OcXAS5HVPPLPj6IMA5XJ6odDuOBkpvxsA8cIBt
	 xJFgUpnkF9jufsMS3WQdDRheeT7qkDjT8f/RdwerWNsyLV1d3Iab5dQaF309dRAFqdjOy
	 eP7eD1ll5/shC5wbslbkc7wLkHgCBrJEGrv3J6N2ipTEEpGqRdDLVv2vekTmywhRWkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y3ieoofcNKyGMbl0iNciXAz7M68xeKA4XjPATL/i2YA=;
	b=3CXifEZ9RNoUeHSbL7K4oMo89Q8YKR4wG6hSsr2I+KdqEPRdaojS4r50/UScAeAM2zW3
	 grcSCs/Pvw4KfN6FRV0141fifLQrnW0dOHZbyGMxLABPmoULn4Zo7aZEW0OqcDEp6TdnE
	 1hDTuJTIF6lc5ChIxAmoZobCGbhfeN9jfwT8l4V0851udki0hwg/j8pTIN5aUOPFIf+EB
	 Y0MLwi0nKCunSjUB5tF2fevEEXk8McZNAykSvAXuigGo1qY2tNh7w108Lh5UBTAWFU6ex
	 Jt/Ht8M28MaunHJ4puK0OAXfbINoptdYq1FOZ6RP0RQ8fVl4qWLtcDLtNELs/qSq8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CF4606A6B6;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CF4606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 35CD9100458; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 89DD4C11A5; Fri, 11 Dec 2026 12:57:29 +0100 (CET)
Date: Fri, 11 Dec 2026 12:57:29 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 18/30] MIPS: SGI-IP27: take the IP35 early console
 UART from uart_base
Message-ID: <axvlKVv2YO6BZWj-@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <4c1fac453a87b911dcd249278b805c5ebec6453e.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <4c1fac453a87b911dcd249278b805c5ebec6453e.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:32PM +0100, Imre Kaloz wrote:
> ip27-console.c finds the console UART through memory_base as an IOC3
> one, wrong for a Tezro's IOC4, whose UARTs sit at other offsets. An
> IP35 PROM points uart_base at the console UART on either chip, so use
> it when set. A Hub keeps the memory_base path.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-console.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
