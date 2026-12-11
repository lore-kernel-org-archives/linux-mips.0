Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987958;
	b=JkVVj13mrCzfrn1Tc1cTJsxCRJY+hTLTfUO8ppw1j73i48wq4yjHq+72s+aO5sG5+gkY
	 PJW/waHOlnTEhSayTU7XNzGuvte3MGdm7VV6v7oCvUTmqFfGWTMq2uCi7b/Mp8/mb9RFb
	 g5YVSy08sNleR8TcydhTWWpD0+PsTA4XbJdTUcCfb1fn7l1sfWwXRnkvMOphEh3DXcRPl
	 I3v6wZtB1HyKzIxf2evY9eIr1FVZRn5zLBki8gK3kjWoXvf9vFP1hBBYaPyECcvimiI5O
	 Im6gr3MXBm3s5Xwz8CYfYlWIs0u1/29mJx8AqiYJBKEV2tNFg7GGGjFMw9JiT0b8V+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987958;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L+Y0M3w8INSMfbA24MDi+eNd8bPRAgoO65TLPaMypJ4=;
	b=bDbU2Q0/4XGgJ+KOkfAAx/sK2xZVFxdh3RucDv7bc4heqQrsy1188979yicMWf7ZY+x8
	 02jbGcJUxxr78dQjIudLIizgkWEHAVgOJLsiQzNe1+r6X0oMlafO9FFHaxo1jrg51xek6
	 tL8pNIDVNypmN6pabLF+sAc37XhaKruFB98hjd1NwKP0xwit8tOX9ctW7yTBz+2U4e+M+
	 Cosc02HdC/AW5Esyb6rLjZPHWVfmpacOUHuDNOaQ9L1i37DbYx7UpJEnQ27w+cc10GtSL
	 nAoxRzPFt6PtOzf37binZnOPCn3jHzdExqJ8U/UpSpQgkVf2dHnrZSC/TiuYifhqiqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F351606A6A0;
	Fri, 11 Dec 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F351606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id E0AF310045A; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id F032BC0F31; Fri, 11 Dec 2026 12:17:07 +0100 (CET)
Date: Fri, 11 Dec 2026 12:17:07 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v6 1/2] MIPS: Octeon: flash: allocate the map per device
Message-ID: <axvbs4gEkbieu69r@alpha.franken.de>
References: <20261207192112.1839696-1-orgads@gmail.com>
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
In-Reply-To: <20261207192112.1839696-1-orgads@gmail.com>

On Mon, Dec 07, 2026 at 07:21:11PM +0000, Orgad Shaneh wrote:
> octeon_flash_probe() fills in one static map_info for every "cfi-flash"
> node it binds to, so a second chip select overwrites the phys, virt,
> size and bank width of the first while that MTD device still uses the
> map. A probe whose do_map_probe() finds no chip also keeps its
> ioremap() mapping and still returns success.
> 
> Allocate the map with devm_kzalloc(), map it with devm_ioremap() and
> fail the probe when no chip is found or the partitions cannot be
> registered, so the mapping goes away with the device. mymtd was never
> read; drop it.
> 
> The driver has no remove(), and the mapping is now device-managed: a
> sysfs unbind would unmap the flash while its MTD device stays
> registered. Set suppress_bind_attrs to rule that out.
> 
> Fixes: 7f481716bc90 ("MIPS: OCTEON: Use device tree to probe for flash chips.")
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
> v6: no change. Sent on its own for mips-next: Miquel took v5 1/4
>     and 2/4 into mtd/next (916a23c3ce2d, 4e5457fcbc14).
>     v5: https://lore.kernel.org/all/20261126085906.814373-1-orgads@gmail.com/
> v5: add the Fixes tag (sashiko); join the split pr_notice() string.
> v4: new. sashiko flagged the shared static flash_map against v2 and
>     v3 of the next patch; v3 left it as it is in mainline, this fixes
>     it first.
> 
> 
>  arch/mips/cavium-octeon/flash_setup.c | 51 ++++++++++++++++-----------
>  1 file changed, 31 insertions(+), 20 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
