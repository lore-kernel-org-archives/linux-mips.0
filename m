Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987958;
	b=oGEMEV11o41OHqDNmt1QOnR+g8Dd/rRjT5Ghpc88XaGTaz1X6c9RAghxe6ZCbF1d9b4L
	 yWHpjQD13xe2nWH5lneW3cUFdeAXy2BhOxLqVyZpOJ2KEx5NjS32ht3Ksw+o3KIHMl+GC
	 6jfVbMI7Y2THeZiOleRx7aSbFYapsgA7PocpYyL7tPfTu1UKKawaLRaY480vjmowPAUTD
	 uDJ2P/JRtnuz6pI+M96t8mGP8hWutMP1LDqHzdlllEFNxniZtul+MmVm+AJ9DakKWXbnQ
	 88fYc6tC+bbEpwtvlCArGOFy2fPGJJzT28A4sh0A/rnb4UexBGFAFYRtdSpyJ5njlLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987958;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8zj9o/8p33Q71vCRHeiwfBAksNGCQhVxRhtIFF6r5kE=;
	b=4/uaLYL3Urb+0niB4VT3TdjMlo3Kdu9OzfdnoI43lbjsPGbHRxF/hvJkOWi29S/kKolp
	 wfF+QYfLqzh/mJy03+m9F5QUKQArOkCOflnoJXhqxULuzwaF90q4QpE1re7ElyNd8UUKq
	 jtKWvJb4yYuvt2W5Bmfbo/+DxWiqmEnwlF98+UXO5FpiIWuewspgXBDFa9tZtyRITsBnr
	 Qriz1D4CHDIJLt6zowV007mQ2YIRtsSjZgRMSCIpD1kcwatA8Bs/qCrJvuBJoafnCMCr4
	 RQ6zgq8uzEX1cragAaatHLhVz4JQTgOuUjwgiEUomTc0X7Wrr9I5EKK8h6ufLNJUANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65349606A6A8
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65349606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id EC6BC10045D; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id A592FC0E24; Fri, 11 Dec 2026 12:02:57 +0100 (CET)
Date: Fri, 11 Dec 2026 12:02:57 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: decompress: Mark error() and __stack_chk_fail() as
 __noreturn
Message-ID: <axvYYXhiggMeFLV1@alpha.franken.de>
References: <20261207130646.357767-2-blum@kernel.org>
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
In-Reply-To: <20261207130646.357767-2-blum@kernel.org>

On Mon, Dec 07, 2026 at 02:06:43PM +0100, Thorsten Blum wrote:
> Since neither error() nor __stack_chk_fail() return, mark both as
> __noreturn to document this behavior and to potentially improve compiler
> optimizations.
> 
> Also make error() static since all references are in decompress.c and
> remove its declaration.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  arch/mips/boot/compressed/decompress.c | 4 ++--
>  arch/mips/boot/compressed/decompress.h | 1 -
>  2 files changed, 2 insertions(+), 3 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
