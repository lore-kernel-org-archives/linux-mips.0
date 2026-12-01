Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114925;
	b=SwxAmoyCqPYIIFpIUj1NBEemlaFCFUk/5cC63NPqeaxP+mRajPO5dd5okNBNGHGonxoj
	 Uv38HtTTQJDe5hS3mF6Nn7jn8Zz8LK2y4HgYwp5DqhnFtxdmOuTNimfmNG2BlbMFnOW51
	 tp3Ox8Q7KV2Eq4p8imzn11js41FH5wOVTJXr+JDIUmGwW7GYB/7+MZ49A+GyCC9EfhWlI
	 fVENHlxCmP6dslTghIGG9yOJnU2bevPCW+9RqsD4TmwALjC4XJc3wGf3Uqo9ksmTPRMQN
	 +CTXzSWYcQVGhHSRFCWqVnbJoGl+x9E6XAnfVQEsMVQABxzBtveAWMA+MNpBmJ+JMhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114925;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+ABmzA7ISige8zC9y60kLSwbKxWU+T1xatwty7hBH6c=;
	b=r1X+4Pwt2OVhz32hVzlR6q35ZXUieCF23ht96K8WzVcnks04MbKyZB+2GsnsOG/lGaRW
	 GhbZZeE1b1uxE6Xa53NhiutonuvYQLIQ6YLygjRJP75addHGsMCEd/xwDyKBjDNUkYvKX
	 T4kS23Ih5+f3TV5JB+uGr0rEX1aroNgSKWkAXqbXHNBFfQwlny0NBy7Knzt8pDZg9GIX0
	 IP5PwHOZmzMFDR/NQ1/vJNcFG15Z9MMCQ1GyHqrACVvavY9gjZulBC46jbtIbRkQmpcLM
	 dsx2lK66UhmH1+FQMx6sYt8hGRSGONwHdfimH4K/T3CKLarKk9swX0VxEdakUg1ckqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47E4606A337;
	Tue,  1 Dec 2026 08:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id A633A100417; Tue,  1 Dec 2026 09:48:35 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 581FDC0193; Tue,  1 Dec 2026 09:18:22 +0100 (CET)
Date: Tue, 1 Dec 2026 09:18:22 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: joseph@telaak.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
Message-ID: <aw6Czj8lEWbt6bOE@alpha.franken.de>
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>
 <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev>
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
In-Reply-To: <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev>

On Thu, Nov 26, 2026 at 02:21:29PM -0500, Joseph Telaak via B4 Relay wrote:
> From: Chuanhong Guo <gch981213@gmail.com>
> 
> Siflower MIPS SoCs like SF19A2890 use a dual-core MIPS InterAptiv
> processor, built-in GMAC, USB, dual-band WiFi and various other
> peripherals.
> 
> Notably, they use some ARM PLxxx peripherals, and ARM_AMBA is
> selected for the drivers.
> 
> Most devices on the market with this chip come with 64M or less
> DRAM, so a MACH_SIFLOWER_MIPS is created with reduced features
> instead of using the generic kernel.
> 
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
> [Joseph Telaak:
>   - rebase on v7.4-rc1 and use the "MIPS:" prefix
>   - longer Kconfig help
>   - commit message grammar and paragraphs
>   - move the kmalloc.h override to a patch of its own]
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  arch/mips/Kconfig | 33 +++++++++++++++++++++++++++++++++
>  1 file changed, 33 insertions(+)

this looks like the same patch as in your clk patch set. It would be
better to have it in just one of it... So how is your plan to get
this merged ?

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
