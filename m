Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=m0awbmdfh+eNTi176AH6nMqr2xkihDKxYqotAdczWqRrnCZi55C3otRfWFoAU6IgjrZ8
	 Se0f0ump2yD1T06tZlDUv6zINCbNcPi7k0JzJmFYlQP9vZh1HDVhdbtTCTFDs60v/qQgg
	 rBJt1D6idNxdm1yALLA8og8q1dASrHg+hNqbHiO72Mqpnolr2eTOtArHGZKFh5Bu/p9c3
	 0dz89zPrmTPZ1UopFIc46iUFnSFbUiJ1kirCxBNJayy/7AY0PhjiJNW3ABE2y/8DGKlcf
	 qxpL7jStVyR+YYLNKH7Whg/bqdd9aDxUBImDetGwoYq0R3KcEXndrEGmlwx2dWPgOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=paxBJMmo3UQElnEz38W6v30qEsbTnRuzSHAvyi+K0Pc=;
	b=2OLHURmng9S3h0nfpEuXl0dJUe9QmcTMbfC/t6orCwtfAbA86C3NS7g6WFNDmpNfnfhF
	 w2vG4FofmqxbKAzlwHrcsMraKya0fD7E5cewqx5FG5ONGpTt+mBIJVenlnCIQZDnVv/tB
	 QeFoqh/587oNMHWfOdkWfjYVhWWkExSceZF2epE+ug0s/lQ2V3CCdDb7P9BVWjkwl5DFa
	 l57Td2mjg47+Pc6Edhhn6aUY6sp/oZiiZjCu0fqCHlp8NikeNb4PKcZV9uva/tGlTCt6F
	 UlxVVdYstUV070uk8VwjwWlJ01vQU2RBD+UlA0qqnNdat8C3LsflH5sQ0Zfxrl2yXaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0FC60A2633;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0FC60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 8BC2310049D; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id BCEBEC0EB6; Fri, 11 Dec 2026 12:52:43 +0100 (CET)
Date: Fri, 11 Dec 2026 12:52:43 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 05/30] MIPS: SGI-IP27: lay out node memory in 1GB
 banks on Bedrock hubs
Message-ID: <axvkC5Og5T5OK4Tz@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <f32b671afffd64811af23aa9c27d14cba35d05a8.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <f32b671afffd64811af23aa9c27d14cba35d05a8.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:19PM +0100, Imre Kaloz wrote:
> Hub describes a node's memory as 128MB slots, four slots to a
> klconfig bank entry. Bedrock gives each bank entry a 1GB slot of its
> own and sizes it in megabytes. Take the slot shift, the slot count and
> the bank size from the hub generation.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-memory.c | 25 ++++++++++++++++++++-----
>  1 file changed, 20 insertions(+), 5 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
