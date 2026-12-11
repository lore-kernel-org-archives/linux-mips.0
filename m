Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=uC1ddlW6Xkd8zSmWn3UwA2V8GE7vWsl4YbWTC4u7DsfrO7iT1P/TEvkbl003D5jC5pfq
	 eHBxlTINTvoDCDuNkHU1sq+3IHy1AEgZuVd1HUor1L4lQ74SgbrL2AjjkldUjC5vp7Naq
	 U64VMJvesPLp0DAkaGviolUaala3Qk0vrfK867ivSEexZRQW1YJHmhKMkdwwR7eLEi8cx
	 2+HxTNqoNJwpALA+Wv3rv5L7dILpyIscEI8R3yPP88px4GppmGpuSiMnxasPExKAc4vDO
	 Vw9ppFSLEn8cduGsaYs/dAx5MsvaMPW6xoBTOuM8oYKIHNSOFAXzvbnsB8EGdbpjo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J7Bqsvw6H0Q8iQGInJ7SRe1QaDYozd+7y9FrGZSKhuI=;
	b=v+9ilVHGlW1MdrLTVrmNFRxZKRpwmddtn2D3ASBqFRAMovvQLncF0UhAxvgjey/uVVFs
	 VLU3itPs53/qAIey6Upza4q5n2JkiZ3fHy0eWnITnvlr85M/IblU9XP3XMkOV/iyhbNPl
	 6lAbpSeCEsQQu2rJnwI5DZTAjI612Eaj7Ge2r0iVLwyeBLha+nuAlEyB+DbyiIPfSKzLT
	 Ezy8tt4E2WlA2m6vkzLQ3MD+aZkGM2ZXCWzEuEWSUYMt5Mf/C9hHIaPz5V2aVA1kkSGi/
	 TEIwIvpYGMnNQZwz5wnyxHTulxzm+l2FkFgFVDtQGYbQ/dr+v2e7I4Qa/ul0GW1rKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C11606A6B0;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C11606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 3F92010045C; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 9572AC112C; Fri, 11 Dec 2026 12:55:14 +0100 (CET)
Date: Fri, 11 Dec 2026 12:55:14 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 13/30] MIPS: ip27_defconfig: enable the IOC3 MFD, its
 cell drivers and tg3
Message-ID: <axvkoiZp_DujDW7R@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <39294b17ea2ca313748813e584277d3016554fea.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <39294b17ea2ca313748813e584277d3016554fea.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:27PM +0100, Imre Kaloz wrote:
> CONFIG_SGI_MFD_IOC3 was unset, leaving the MFD core out of the built
> kernel and the existing CONFIG_SGI_IOC3_ETH=y line unsatisfiable, since
> that driver depends on it. Enable it with the 8250 and PS/2 cell
> drivers, and enable tg3, which drives the Tezro's Gigabit Ethernet.
> 
> On IP27 the IOC3 sits behind a Bridge whose probe defers until its
> 1-wire PROM is readable, so also enable the SGI 1-wire master and the
> DS250x slave.
> 
> Fixes: 0ce5ebd24d25 ("mfd: ioc3: Add driver for SGI IOC3 chip")
> Fixes: 5dc76a96e95a ("MIPS: PCI: use information from 1-wire PROM for IOC3 detection")
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/configs/ip27_defconfig | 7 +++++++
>  1 file changed, 7 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
