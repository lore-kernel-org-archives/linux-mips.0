Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466211;
	b=RyThxcGrFQ/3hWr8hPeQeQJop38OJ/nveKzC27MthOMYV6QBvnElkCyTThsT5kX7Pjiy
	 ldteU2uKB9kd1aoKN2HztgiaSL9+jPIcfeFH/bBiHafDt7z+/mx53yA+MahfoA8lqcHz+
	 Cs4xUOU1g4JP1tf80E1epuPKQVkNlpmipmuLP1j4jF93a2A7e9EHk2C3xgbnwAgC+fTVg
	 b5UJM2f5PZv6EAnJT0I7WneZ+IOkcOYnjlHsL57iWEMG+AS+aTNX9if+53Cf1BLh002AG
	 8kYtNIxwuf2b4dgEmX/EMYNpfZWLY4TF7RnSL+8dp/JRZ7Z5NHPb1uoK+8hNSy5Hv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466211;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f0KX5fBhxwJPI4RpB7P+WMKnEt74H1Jo7YM84nYUkcI=;
	b=pkQas7xdngq/p7KuHdrrzVVcdAhlihGSS0Zs+iTGBq6pRxAYT+vfRWovU6grTXxjdLeX
	 JcX3ieFspYqb9JHmoeNztR/XQl2vBEWhtAm0OxqPa2vqquZHC2LFlDE4sLyDWMA7daZyL
	 PARfHDEgaNukWjYi82MigXDdUyBamDSuf+e/nt6w+JU/ezjn3NUFwPmfnZjr1ti0o3w86
	 tC0INYySEX5COHM48FDtWZzMeCbD5GEOiST03gjm7WGQnFiuNy/c07eMKD4d/MiI1PprD
	 5kShLWEDeXW+/810euwMLUxFfLt/EY5NkSouBwk9aE1FY5X8iz3J556mM+trgqeaTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B72D606A332;
	Sat,  5 Dec 2026 10:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B72D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 4F39B100424; Sat,  5 Dec 2026 11:23:21 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 287F6C081A; Sat,  5 Dec 2026 10:36:07 +0100 (CET)
Date: Sat, 5 Dec 2026 10:36:07 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] MIPS: OCTEON: PKO_REG_QUEUE_MODE on CN63XX and
 CN66XX
Message-ID: <axPbB_BVNxf4ITnc@alpha.franken.de>
References: <20261202131515.3630964-1-orgads@gmail.com>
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
In-Reply-To: <20261202131515.3630964-1-orgads@gmail.com>

On Wed, Dec 02, 2026 at 01:15:13PM +0000, Orgad Shaneh wrote:
> cvmx_pko_initialize_global() sizes the PKO's local command storage from
> the number of queues in use. It leaves CN63XX and CN66XX out, and it
> counts the queues before the interfaces are probed.
> 
> 1/2 takes the count from the fixed queue map, which does not depend on
> the probe.
> 
> 2/2 adds CN63XX and CN66XX. Without it, the PKO on a CN6635 (CN66XX)
> stopped sending under heavy load.
> 
> Changes since v1:
> https://lore.kernel.org/r/20261201042313.3010724-1-orgads@gmail.com
> - v1 1/2 is now two patches; the count fix (1/2) is new.
> - v1 2/2, the device-tree prune fix, is unrelated and is sent on its
>   own.
> 
> Applies to torvalds/master and mips-next, where this file is unchanged.
> An LLM helped write these patches.
> 
> Orgad Shaneh (2):
>   MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
>   MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
> 
>  arch/mips/cavium-octeon/executive/cvmx-pko.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
