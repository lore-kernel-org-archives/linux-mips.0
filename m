Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=tJKk90TyzfLnpJEaFVF5PXuDUIUglKXHP1eEkXEc7d03cWnZhFIJtKH5CXN9e93YVBVX
	 ezOxf2BCHM1ykxvH5FeMDx90wwN1zHjabR9gA8xOL8pZ8Dwy4Y8tQ7LC976UvwtRoRRof
	 8+oXhHYT0Q3HKPqx5ZP/dMJLJ1wyTKjSh1o2+qasBUCSxCeOjc+NM5RNjj1G1Eb97fezq
	 8yh49rNOSoK5Ah/vu61+FmoYO/x6C7ymWEICJ0P55Rim7wauOtkkZuVqspetPvBgPkvr1
	 RoBcsC4+1pr4qJ/L3LSoN/EAwgSUgJFWnAURNk/Ps2IE/ks37kNFEWMdTvn8kzBBaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=asukrlTg9vFVqvCsJxEkm5yfG8lmgJnvcILmw2vKjKY=;
	b=kZVOeglpwbo6HfRlLRrZuRvqyxH9plDA7GjmtkmS6qH7BKi4tlmSt0PXmuo31zeUtrt3
	 BoFV164U+ycamGbrUCPS6sjYghBxtgIbwkwQ0a+KE5qJJt9cMTk3P62dMDnsiFgld2L9H
	 /eHY3YWgEorrDs9sPc2HXp2DUSk6O3zshdY6K/rStFPYBPHRa/fPOxG1E5N4KY30TsvU5
	 75KqrL5wFmal4X1XoEtpxdhM6WMp0GdXPD1+j/DLjxlhl6jbkbLsalSdH6S+fk3JzzXUp
	 5hjshAWhKByDOUbB+IXdftLtzc9k5oa4jcLPaTgJ65iza4FhbrKw/xYszstxHMRllBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C17160A2636;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C17160A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 7C17410049C; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 15108C07CF; Fri, 11 Dec 2026 12:48:25 +0100 (CET)
Date: Fri, 11 Dec 2026 12:48:25 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize
 KLTYPE_PBRICK_XBOW
Message-ID: <axvjCb8zW73qAqNt@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:26PM +0100, Imre Kaloz wrote:
> An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
> rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
> xbow_probe() found no board record and never set up the crossbar. Fall
> back to the brick type when the midplane lookup misses, and warn when
> neither matches.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
> index 5519eeb3f339..0d47e361d943 100644
> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
> @@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
>  	 * need to probe xbow
>  	 */
>  	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
> -	if (!brd)
> -		return -ENODEV;

did you miss to include my suggested change or have you found a corner
case, where it doesn't work ?

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
