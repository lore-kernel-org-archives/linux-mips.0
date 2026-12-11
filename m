Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992547;
	b=yTFwjvR8WOWiVcI24Z7ezoJ+j7ulAC0iiyWLEJj/S0sW2nNWTiXdeneQRBp3Ge2ywURi
	 +x4ktTYb9RaR1hfDjlqNzmUtqPO9saDvnQ84MhL4ZWsSvc1nCGE8B4W1qATW8opO0fW3g
	 SWy7xvlkp0+GsDVVbWSo2rxLpqL/8+bN6aDq2pmh1GUH7ABEGknSCb78iGnYiG+P6H4MX
	 +12pQitOkj6x/tMR5VqCYAQAsoC628cXKNgYunr3yZp5Dp2/MzM5wyGEtua5g6bmN3zXa
	 aD9YL8c+ztWBa1Dss/1Zes2sc8vB/EDeKI7VowD/TtMVuyqj4JX5uIahxtmFnTBnNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992547;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZSuvHCRlgg7dVaFLp/ZMJ2I+rzNuXRDLanq++mcEqRU=;
	b=Y085XFzY3WsIcC8xMhz04siwQK7/1XLASlczHSq41iQlEb+pjKfgGFFidmqUk1uf2H9S
	 g0f7zu794FtTsWyRSgGm7JzLokOlADzAYrT+L9Zlj7PDbDXD4Y9ocInW9m246xZiUZmRa
	 T5eVM4EeYbLdYO0wUOjmKavRWKkNbH3ctFxluoAjw3v4iEqPBKW1/jVqFaJgGIzzxX+Gl
	 8GhiWHTlHCuCZWDc2LBCGG0/ZjTdwB7wakT69aZikGIzPwN4SY1Enn6R38KVgmY53i1ge
	 dBVAz8BESPNTQ7nqNkd96m9nyiFKUlKddU+5Mt/HG+Q912iERZ9Ftmru1K9Ly5k7EDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD7606A329;
	Fri, 11 Dec 2026 12:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 02FF6100492; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B22BAC0F7C; Fri, 11 Dec 2026 12:53:58 +0100 (CET)
Date: Fri, 11 Dec 2026 12:53:58 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 08/30] MIPS: SGI-IP27: address a CPU's own PI for NMI,
 IPI and RT counter
Message-ID: <axvkVhnaUqfmboqE@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <bb89b41a79ad1c998a6d48413cde9cd17da23331.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <bb89b41a79ad1c998a6d48413cde9cd17da23331.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:22PM +0100, Imre Kaloz wrote:
> REMOTE_HUB_SEND_INTR(), SEND_NMI() and nmi_dump_hub_irq() reach the first
> PI only; address a CPU's own PI. Call hub_rtc_init() once per PI; its
> LOCAL_HUB writes reach the calling CPU's own PI. Read the clocksource from
> the boot CPU's PI and enable the Bedrock NI reset for NMI.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/sn/intr.h        |  4 +--
>  arch/mips/include/asm/sn/kldir.h       |  1 +
>  arch/mips/include/asm/sn/sn1/bedrock.h | 13 +++++++++
>  arch/mips/include/asm/sn/sn1/kldir.h   | 14 ++++++++++
>  arch/mips/sgi-ip27/ip27-init.c         | 14 ++++++++--
>  arch/mips/sgi-ip27/ip27-nmi.c          | 38 ++++++++++++++++++--------
>  arch/mips/sgi-ip27/ip27-smp.c          |  4 +--
>  arch/mips/sgi-ip27/ip27-timer.c        |  8 ++++--
>  8 files changed, 75 insertions(+), 21 deletions(-)
>  create mode 100644 arch/mips/include/asm/sn/sn1/kldir.h

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
