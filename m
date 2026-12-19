Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689950;
	b=pxAsoht7+fE7L8n0VXUmFdI7iwc6mlnOgemcJom4F6jm2nfTYVGlKMYcoJjPJ5Gy/ZKT
	 b5e3APFb0F8WX9NotkKdsJKgBWcJFfwzmb76iIF/Pc4+ItZHFd65MFflMfOLBbd3cswgl
	 P7jIqivHFsN/H77IEPLXqug0pcV4Hrix7vwAPMkUN7XRlt8jjRLXPpM7dp1BI27eNPaGR
	 /XukqrIGzG3AyVf/zaE5ro1H7Bvj7HtvHUG9AB7XIbnoexfk+ex8zGsro+TxSj1/PThh4
	 4hg7MIiQAI2T9+kwN2F5M1oTZWA8r3G4aLjgboewpaQzChkf6z53AUFw9auCRtc8UYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689950;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y3++/0wAs0x/vFx0+NGICg+l6CBfAqQ3Rn8Cm1OCv5M=;
	b=bCqJCl99Iax29OWHu9KzfdC8+sZn9v4R3qRu69HB6P+pX1AxhERTICOm3uAenBHRK6bI
	 uuGUUW73XtuatzjjndZprWy3b2mlT0BwVJg4xrFfl4OlJrEys8/nKTJHmOrhYMSbfa023
	 VRtcRjTdMplzbXY0ifG+MoGYDGuH5AGmqNukfk7l7pGlfRkZ2tAPXY7BeTz0aO26rpYeG
	 1FBn30dk9OnhfQxCM2FBMtVRLlWloJeNDkupxlOZwrQQ+W+au55GvZgdDqaEl8FX1pZW3
	 kS+nOLBHLV4p8uRRrT6J8+QgfK1r/y9U/wW4LZ5KP50fa79OyCxrP+S5pMRqbZiVyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76166606A334
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76166606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 6C78210048E; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id EB0A4C112C; Sat, 19 Dec 2026 15:14:47 +0100 (CET)
Date: Sat, 19 Dec 2026 15:14:47 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Imre Kaloz <kaloz@kernel.org>, Paul Cercueil <paul@crapouillou.net>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: smp: Stop sibling search early in
 calculate_cpu_foreign_map()
Message-ID: <ayaRV8GGe1QU0osn@alpha.franken.de>
References: <20261215132333.90813-2-blum@kernel.org>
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
In-Reply-To: <20261215132333.90813-2-blum@kernel.org>

On Tue, Dec 15, 2026 at 02:23:32PM +0100, Thorsten Blum wrote:
> Stop searching for a sibling CPU after the first match and use bool for
> core_present.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  arch/mips/kernel/smp.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/mips/kernel/smp.c b/arch/mips/kernel/smp.c
> index 0f28b4a62e72..d6c57a6bfc88 100644
> --- a/arch/mips/kernel/smp.c
> +++ b/arch/mips/kernel/smp.c
> @@ -139,16 +139,19 @@ static inline void set_cpu_core_map(int cpu)
>   */
>  void calculate_cpu_foreign_map(void)
>  {
> -	int i, k, core_present;
> +	int i, k;
> +	bool core_present;
>  	cpumask_t temp_foreign_map;
>  
>  	/* Re-calculate the mask */
>  	cpumask_clear(&temp_foreign_map);
>  	for_each_online_cpu(i) {
> -		core_present = 0;
> +		core_present = false;
>  		for_each_cpu(k, &temp_foreign_map)
> -			if (cpus_are_siblings(i, k))
> -				core_present = 1;
> +			if (cpus_are_siblings(i, k)) {
> +				core_present = true;
> +				break;
> +			}
>  		if (!core_present)
>  			cpumask_set_cpu(i, &temp_foreign_map);
>  	}

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
