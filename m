Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477619;
	b=nj3e/VmdUiJ0u7L9z69/QU1jVVdGCdqNGicDPpkNr1QZx2qD+vI/z1l7VsIcda9zqx05
	 DQbFuRXvixLUY7jp0kuWXeDLryep7k1G+zAZE8rWij1G9cBCNh8J3k7qCXmXFx7UhktuT
	 A2yp2YqtIXk68qEaufpJuufvpBIMVcl2aCHf4tfa2EXSuRq5savHJAIPmk4GCU4OU6Pyj
	 vR9/tT9fNwl1zfYb33AGvhbPIdfSjw3K/VBcKbOryjPu5o665545keFFO8CtG8FsHYJ7t
	 rkbsNIzgIFE99Up+cRPI988sK6FkX05Kc4b67J7cK1ZTwHDNL6PibeLrzOa+6ptJBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477619;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QglJtXGIgKMXdmk92/GaKZKYgRsfbvvcEbYCIPpfrmA=;
	b=K0rX6SBSqsnsLtCercaVcJ6Tsq3tmebyMz5GnnUZeSbZX8L7cT7bGJkXujK7SbYYM2SU
	 g/A8Gjk85qP8C9rlByBmSrWwjSSuflT3RW30qb8Qi6wZIeRAgJVp4jRkZzc4SYczlEpiZ
	 NR0FBDY6T5P84oB36ZLR7AroAE0aypdAtugkNLOpvQDGVGlxfKaQlRaoakxDxNHwoxueq
	 b4VHulAAXH67LuL8XeeNPU+pAOb4z5nltkBd4MuBh/MPgBbHHjFgSvaCDzmUSRxVJbimn
	 mLTyylcbyRSwKHtrO+NoGrqUzWYC1zQ+7M0jS5+KYd0u+SHjvm262lCjrR25deema6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251CC60A2605;
	Sat,  5 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251CC60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id D017D100495; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id C3671C0D42; Sat,  5 Dec 2026 14:32:00 +0100 (CET)
Date: Sat, 5 Dec 2026 14:32:00 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 10/53] MIPS: SGI-IP27: widen Kconfig for the
 Bedrock-based machines
Message-ID: <axQSUNuo0BH9vjnH@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <9a7734dd63682d2b322c48b705414721050aa37f.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <9a7734dd63682d2b322c48b705414721050aa37f.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:30PM +0200, Imre Kaloz wrote:
> CONFIG_SGI_IP27 now also covers the Bedrock-based IP35 machines such as
> Fuel and Tezro, told apart from Origin 200/2000 at runtime rather than by
> a separate config symbol. Update the prompt and help text.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/Kconfig | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index d7c67cebe065..b64f1a8ebf41 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -755,7 +755,7 @@ config SGI_IP22
>  	  that runs on these, say Y here.
>  
>  config SGI_IP27
> -	bool "SGI IP27 (Origin200/2000)"
> +	bool "SGI IP27 (Origin200/2000) and IP35 (Fuel, Tezro)"
>  	select ARCH_HAS_PHYS_TO_DMA
>  	select ARCH_SPARSEMEM_ENABLE
>  	select FW_ARC
> @@ -780,9 +780,10 @@ config SGI_IP27
>  	select MIPS_L1_CACHE_SHIFT_7
>  	select NUMA
>  	help
> -	  This are the SGI Origin 200, Origin 2000 and Onyx 2 Graphics
> -	  workstations.  To compile a Linux kernel that runs on these, say Y
> -	  here.
> +	  These are the SGI Origin 200, Origin 2000 and Onyx 2 Graphics
> +	  workstations, and the IP35 machines built around the Bedrock hub
> +	  ASIC, such as Fuel and Tezro.  To compile a Linux kernel that runs
> +	  on these, say Y here.
>  
>  config SGI_IP28
>  	bool "SGI IP28 (Indigo2 R10k)"
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
