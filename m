Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987957;
	b=LlvHuSV8ZyvQ7Iqj/QU+QKxR5PYzO8kvBWwA/GF8fvP4tafY4ukxURgcoAKDKWuaIVFT
	 wwhexqAFxFho8glG0wCzH3E1VKZI5aej4v5NRHAZyMc1HRlgl9smYQtgHsDEjAe7PM+eK
	 N1r6J05i3QLJgLo+gz0ZyF2TkwGXdV+cuxFNSusUP3EEIV6DpnK5y/jpjoyMI3xXHqjmU
	 CCheVQuh9Ymgvklxe8VrfTy48/n1utljDi0s247qd6fQXbhwuvlv2Z+Jcy+yRnsFL3i/O
	 AzAxiemqQRwyd4j/mdCLAn6tqM0z5eq8TgMWZ0yZcWCDhmKjG9fcokFuE8yTpoUEtGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987957;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=luVfM4lSjYJvzj1zIb4Su8NnkLg388PKvlMGhPPEms0=;
	b=zfWfFkCc7cXd03pl0Rk7pVZ5VCXwouTOpV0BhDevBJcLlU8KgtzOWA+lylYERl64o6mY
	 Y9qWrjXKRk4847+Znu98XNQdvCK2h+D+Hl6akG1IjV6JDfoj0/B2BJdmDALPWHsDq4GNP
	 JW++SZENSngaNk/7zHeCivN2aM9lUv6p+24MDafi6/FjK6FJ9Y4o6hH1gS6lT3+x8Awoj
	 /gkwXe7g2vBOPBHcn/xXjswi1QqW3dgyEdYTXLcSASGBunJCzKvAA3YYGlFXjwP0bYmSn
	 dI++bSfoRoSTdzp7SNKDbETgGPFs+VtCZ3elX2Gvmyh/g/atxT3CYrxvIHMf7fNW4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9014606A32D;
	Fri, 11 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9014606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id AFF8410042C; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 232D9C111B; Fri, 11 Dec 2026 12:17:34 +0100 (CET)
Date: Fri, 11 Dec 2026 12:17:34 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v6 2/2] MIPS: Octeon: flash: use the simple map accessors
 without a shared eMMC
Message-ID: <axvbzuLKIEPQNqj4@alpha.franken.de>
References: <20261207192112.1839696-1-orgads@gmail.com>
 <20261207192112.1839696-2-orgads@gmail.com>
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
In-Reply-To: <20261207192112.1839696-2-orgads@gmail.com>

On Mon, Dec 07, 2026 at 07:21:12PM +0000, Orgad Shaneh wrote:
> CAVIUM_OCTEON_SOC selects MTD_COMPLEX_MAPPINGS, and since
> commit 8c1e6b14e27d ("MIPS: OCTEON: Protect accesses to bootbus flash
> with octeon_bootbus_sem.") the flash map accessors take the semaphore
> around every access; that commit gives no reason beyond "Without this,
> we get bus errors." The semaphore's only other user is the eMMC host
> of the older parts ("cavium,octeon-6130-mmc" in
> drivers/mmc/host/cavium-octeon.c), which shares the boot bus; the CIU3
> parts serialize their eMMC with a lock of their own.
> 
> On boards without that host the semaphore guards nothing, but the
> custom accessors make the map non-simple, so MTD will not let jffs2
> point at it and its mount copies every used eraseblock. Use
> simple_map_init() there. The test is for the node, not the driver, so
> a disabled mmc node keeps the semaphore.
> 
> simple_map_init() BUG()s on an unsupported bank width; the old code
> warned and then hit the BUG() in the inline map accessors on the first
> probe command. Check the width before mapping anything and fail the
> probe instead.
> 
> On an Octeon CN6635 board (no eMMC) with a 100 MB jffs2 partition on
> an 8-bit NOR the mount drops from 15-30 s to under 1 s together with
> point() support in cfi_cmdset_0002.
> 
> A little-endian kernel keeps the semaphore accessors: the boot bus
> there needs the address swizzle of the I/O accessors, and a pointed
> address would be read with plain loads.
> 
> With the simple accessors the map also sets map->cached to its
> mapping, uncached XKPHYS, which plain loads may read: cfi_cmdset_0002
> points only through map->cached. mtd_read() then copies with memcpy()
> instead of the generic memcpy_fromio() loop; jffs2 already reads the
> flash with plain loads through point().
> 
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
> v6: set map->cached, which cfi_cmdset_0002 requires for point()
>     with this mtd fix (sashiko):
>     https://lore.kernel.org/all/20261207192032.1839464-1-orgads@gmail.com/
>     Works on mtd/next with or without that fix.
> v5: keep the old accessors on little-endian kernels (sashiko);
>     quote the reason 8c1e6b14e27d gives, and drop a duplicated
>     bank width comment.
> v4: rebased onto v7.4-rc1; the Assisted-by tag is dropped (an LLM
>     helped write this series).
>     On top of the new 3/4: simple_map_init() gets the per-device
>     map, and the bank width check runs before the allocation.
> v3: Assisted-by in the documented form.
> v2: check the bank width before ioremap() and drop the added
>     iounmap() calls: flash_map was one static instance, so they could
>     unmap a mapping that an earlier probe registered (sashiko).
> 
> 
>  arch/mips/cavium-octeon/flash_setup.c | 44 ++++++++++++++++++++++++---
>  1 file changed, 39 insertions(+), 5 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
