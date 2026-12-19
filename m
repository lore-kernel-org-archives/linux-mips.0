Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689953;
	b=mkVoHVOsY7RLY/2dTS+awy9CaxZVHr0x4lTLx3UBcuen0av7aFWCOM8r0qy/5438XvYF
	 mEepa78Bs81g/xFugMwaSW1P1v3BuK22DZJK1NgkiKRbPl3Lf1CwG7S6H23YDgAe5TwS+
	 AK8hn7esuDqez2OXm5QBXs8c142lqtp/abWqVNkCq620h/NrVWd7HJI139FhPW6+rWl3k
	 z/PkRbQGUk1SZCTXdYLGyp3Gr803yMlDqHEtGQryFlwKwv+AKMNTwwB3e1LAeFqWIkm3h
	 sc7HjVpKqRBIqavuo/VmPqvd1G/L7kux0/Hqy0ZHd22SeWoI1sENoeISKFDS36MK7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689953;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6H+26dKhyU2O1LdKtBjYTzgINMZkFFZgj2Bdfx3QmWc=;
	b=kKwNHghfBvKUnvAC0KYWYLmwKBEKffB1lBeGi9ngJrGto5+wPoNBar2WqyzPy+J07moZ
	 OXdctqFvlR6Oc09wx80ItsmVMdMoz1IxeJkFfeskt9NsI7YupmaaDMserhNWmZTq4760l
	 whU4T5bEiX/Bzz6Gg38YLMV9bxE4+asLuGxGlMJJ77XK9LjumUNqQAL62rxBKAzmDUyrl
	 SPXao0E9feruFrFKDxD7usj+XTk2m6rcZHeW2unfHVn+m/qPOVR5hF7gYZj7YA2B95n38
	 iK1nUSRIje1r9N+nX1XfgJw6ouCigU3DpxGxW3snuMl5SbQPBdNhIYTUEO/B3w5nphg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514AD606A68D;
	Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514AD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 8AC2F100495; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 84075C0710; Sat, 19 Dec 2026 15:12:07 +0100 (CET)
Date: Sat, 19 Dec 2026 15:12:07 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] MIPS: SGI-IP27: find the xbow board by midplane class
Message-ID: <ayaQt8qpEh9fVgfT@alpha.franken.de>
References: <axwSV8RZ_QdsOyhJ@alpha.franken.de>
 <20261211202819.6310-1-kaloz@kernel.org>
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
In-Reply-To: <20261211202819.6310-1-kaloz@kernel.org>

On Fri, Dec 11, 2026 at 09:28:19PM +0100, Imre Kaloz wrote:
> An IP35-family chassis records its crossbar board as
> KLTYPE_PBRICK_XBOW rather than the KLTYPE_MIDPLANE8 of an Origin
> 200/2000 midplane, so xbow_probe() found no board record and never set
> up the crossbar. Both types are in KLCLASS_MIDPLANE; look the board up
> by class.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
> Changes in v4:
> - Use find_lboard_class(..., KLCLASS_MIDPLANE) as suggested by Thomas,
>   drop the fallback and the warning, and retitle the patch to match.
> 
> v3: https://lore.kernel.org/r/aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org
> v2: https://lore.kernel.org/r/052c08ad27b1b882b27b3ced51f56194ed670637.1791890466.git.kaloz@kernel.org
> v1: https://lore.kernel.org/r/ffd72498aac1c0da37e569952ccfb219880d0860.1790857966.git.kaloz@kernel.org
> 
>  arch/mips/sgi-ip27/ip27-xtalk.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
> index c215bc7363c3..7d7809c61d07 100644
> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
> @@ -197,7 +197,8 @@ static int xbow_probe(nasid_t nasid)
>  	 * found xbow, so may have multiple bridges
>  	 * need to probe xbow
>  	 */
> -	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
> +	brd = find_lboard_class((lboard_t *)KL_CONFIG_INFO(nasid),
> +				KLCLASS_MIDPLANE);
>  	if (!brd)
>  		return -ENODEV;
>  
> 
> base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
