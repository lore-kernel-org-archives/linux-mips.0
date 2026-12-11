Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=PI483F1g7uP4gGoWFpTcEdLiA1AW3o+PLQ4cHcQ88+OuhLCpWHx+zJ32tGe3nOqyp97m
	 zKK9VDlKcU6/VbQj1DKx9QcewAh8YNYKSk6KssK/dS5tJ5y+WfqwDZAyTSbXBpJrdILBZ
	 sgB3dph/YIwFZNHxnHfkRDl7WHrUPRUOjLZfqqRk0P9NXnDSXn2gKLpNaTPB+2F6JtxiW
	 w8Ght1XyUzSir0wtMvpS8HuCtVoMPAJPJSIEYAtCKB286Nsot7hCGkjleoUXLuW/qobrk
	 +iazSUOd4DytRA/V43TrxdAUtgYuJ8fqBznyk7wdTyjIL2/qXWn1edTu2Qd9OMc2CUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w9brLgnlBjqt2D0ZmBff+r8fHkfEIfwXJbHdnJKIfz0=;
	b=NPaD40OonV9gRi3SzR38XbPr0PcFGgt/CHItFB2csaUAYcTUThwEK0ixCMqPmnOYm3Bu
	 oVGJnIJUkDdcYiWXfZzMdzbW7av0+kZXMI03z5OSlkkgo0F08jxPyr4PIpu2jt6GSlLcy
	 kfcv46bum2l6IumGQYnvN8D3fH1ovHWuCPhpgB2GrWp8byPYAygUyR3pXEXz/laIS1EHt
	 yV5JZHo2OKErMOREPCdNOi1ZOqJqtD+UV1XOxLvRet+3RCHvUg2d+13h9aKWVSlvRfGqT
	 t3Cd566iRYwF5w7ySjq0GG8pEKdCNQ6q/TpBAz05sAhgCFaqzuq6RhJY4F1yxMIhDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C2F606A6B1;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C2F606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 2A110100452; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 79A1DC0E8F; Fri, 11 Dec 2026 12:51:37 +0100 (CET)
Date: Fri, 11 Dec 2026 12:51:37 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 02/30] MIPS: PCI: xtalk-bridge: comment on
 multifunction slots
Message-ID: <axvjySc8DZ6Bm8Gi@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <9cdafa32c6fd53a316639c20eafb07c39591808b.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <9cdafa32c6fd53a316639c20eafb07c39591808b.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:16PM +0100, Imre Kaloz wrote:
> bridge_setup_slot() leaves a slot alone once any of its functions has a
> resource, so on a multifunction device the PROM configured only in
> part, the other functions stay unconfigured. Say so at the check.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/pci/pci-xtalk-bridge.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
> index 827007344493..2107c0f2e19b 100644
> --- a/arch/mips/pci/pci-xtalk-bridge.c
> +++ b/arch/mips/pci/pci-xtalk-bridge.c
> @@ -809,6 +809,10 @@ static void bridge_setup_slot(struct bridge_controller *bc,
>  	unsigned long flags = 0;
>  	int i;
>  
> +	/*
> +	 * A slot is left as the PROM set it up if any of its functions has a
> +	 * resource, so a function the PROM did not configure stays without one.
> +	 */
>  	list_for_each_entry(pdev, &bus->devices, bus_list) {
>  		if (PCI_SLOT(pdev->devfn) != slot)
>  			continue;
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
