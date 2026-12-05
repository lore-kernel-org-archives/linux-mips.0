Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477620;
	b=PY+o1uWqbRulS2s7zGQqTyUBEa7jDCc+UEgCHn9TIvhvWUa43l1aOC2RnVhkUgDJMJtX
	 +4Fkj1huUc2phrRszs97kV4owyRs7J7wg+NBmfqu+IOU4A46jzfWTG7MUF7sSxPHmsgIy
	 BJg95xnTo5t87A3trBKbRL9Kb6jRfrOxzt10e5a7gUmK2A/ZOpG7V7O0MP32BY0u1eCdo
	 WmpOazIZvwu9umALl6zF+sRYc0CCbvH/rebANN2qehS7YAMmcYLWG5UAhSc4UKQLBZDba
	 LlOJHkPJx5/WKAk1QO1AyZhJus87QeBDaS6hfTiLThJastx60GEr8OPHyExqBkHyE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477620;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PC+fyr8iCcWeZcWOXZ3qsaJdGBZUuNebKrFQ7VTOP54=;
	b=CiAiwS5easwrBi35JNppCWOfoMhDbXNT+WsU4YrXll3fjN4GngqmkJYO7BKM85MBGFm9
	 DvQ2AAO+BxLCSkQ80/ErSSqK0cVtLSNthqgj7IHUPK4dzk4L1RDnTXn8cdE6VGgcyRVb/
	 KbMni7iJ3a9qm2qpHQ54rpEDAsX9ItDQ+0t+d0aPmjnBVO2uIfXPTodTYBIsX7C9XM82e
	 ukLGbaui2iae6iKvkCxEUIIFujcKl5dIaMYJGe/TgQwYGj5cu2PGR3AAJbSUBlNrZXoN6
	 FPZxqRNLNIb4hn+RonSDTkm8xscw1WrsnVas2Q4KFv9ignoEM+W+VECzOcpG0tCXNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25036606A6BE;
	Sat,  5 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25036606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id C3684100493; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 70C45C0C81; Sat,  5 Dec 2026 14:31:15 +0100 (CET)
Date: Sat, 5 Dec 2026 14:31:15 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 08/53] MIPS: SGI-IP27: add
 REMOTE_HUB_PI_S()/REMOTE_HUB_PI_L()
Message-ID: <axQSI6Zr1hJOhqXm@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <387a07b160b11e5f449d4d588a58efcfe96d9830.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <387a07b160b11e5f449d4d588a58efcfe96d9830.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:28PM +0200, Imre Kaloz wrote:
> Some hub generations split each hub's PI registers across two
> subnode blocks instead of one, so a remote access needs a subnode
> selector on top of REMOTE_HUB_ADDR()'s node selector. Passing
> subnode 0 reduces the new form to plain REMOTE_HUB_L()/REMOTE_HUB_S().
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/sn/addrs.h | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/arch/mips/include/asm/sn/addrs.h b/arch/mips/include/asm/sn/addrs.h
> index 7c675fecbf9a..d5c7cfea7761 100644
> --- a/arch/mips/include/asm/sn/addrs.h
> +++ b/arch/mips/include/asm/sn/addrs.h
> @@ -267,6 +267,27 @@
>  
>  #endif /* !__ASSEMBLER__ */
>  
> +/*
> + * Some hub generations split each hub's PI registers across two subnode
> + * blocks HUBPI_OFFSET apart; REMOTE_HUB_ADDR() always targets subnode 0.
> + */
> +#define HUBPI_OFFSET		0x00200000
> +
> +#define REMOTE_HUB_PI_ADDR(_n, _sn, _x) \
> +	(REMOTE_HUB_ADDR((_n), (_x)) + ((_sn) ? HUBPI_OFFSET : 0))
> +
> +#ifndef __ASSEMBLER__
> +
> +#define REMOTE_HUB_PI_PTR(_n, _sn, _x)	\
> +	((u64 *)REMOTE_HUB_PI_ADDR((_n), (_sn), (_x)))
> +
> +#define REMOTE_HUB_PI_L(_n, _sn, _r)		\
> +	__raw_readq(REMOTE_HUB_PI_PTR((_n), (_sn), (_r)))
> +#define REMOTE_HUB_PI_S(_n, _sn, _r, _d)	\
> +	__raw_writeq((_d), REMOTE_HUB_PI_PTR((_n), (_sn), (_r)))
> +
> +#endif /* !__ASSEMBLER__ */
> +
>  /*
>   * Software structure locations -- permanently fixed
>   *    See diagram in kldir.h
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
