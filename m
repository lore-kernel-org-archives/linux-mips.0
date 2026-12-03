Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=oiH3izjVy5fS6rWKB0ZJojQbZh61S923/cH1hQl9A1z+xaweXW1iZTy/U/VQ+57Y4ibC
	 3upjwwNMn56gmBkfn/TOIstklIHE64aK/STSf9wvfW81V82+KTFPq7S2F8S6HQ1aaaEyJ
	 f3ip1uFpcVtOgpFMJrKafq36ZA7giDL+ScmsfAbVOflwqlbV4dLL9zVml6YzCZ/E906bC
	 7U6vS36cvGgbGbdJUMTVq/ISE8V/YVanGT5deEAg+SZjFjZhAPrOUFBfez8oMlbBtJcaN
	 KpGJnousLlV4WFpYg+l4JtTIMtdFjg+URmT+BP8e8u7AEnuJxngHZT/dx7ZIRdOTjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=LhDfzrw2TUEFlGHfNZWAkuDicR2FMOA3rQehERVizCkbI2AvOUqvp0mT4GWCnPT0mdnY
	 Vh83vf0eO9Cj+R4zI5TLppy6laEJEvJGqyXjUFW8DOd4nCP0Y9DJ2w7kRlgLSnWivqVuF
	 9C9RfTJkaIaWkUVwDItjC3uxDZ34b99nAgpykx1J59WVO4+em4h607WEB8rtxqnV8hrLR
	 p/5Il4Ruth50qdx7FhxTWSnh5yOiub+eh9G6BFHSsNE08HXE6X2CSN/LwJSlSu5EN1cSv
	 mB0MzILQP0YtMjq3/USMOTP6SDwfWlCwISzfMyyiw+uedmw14+BwsCXhmPp6EfDU7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F283A606A337
	for <linux-mips@vger.kernel.org>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F283A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso11826647eec.0
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=CheIBSiYEzGHXgAklL1J2Lh1hd9EwOZ3lKXDO7xlBVfQu3r4e79EzTkPAfLc1Jywpx
         wPQKbsd1l3bY6l9OMxNdq+Pcqzya5155KYmeuhqxYkcE7/hx+QsgO+vu67vEJ6xH/2ET
         imjdxp/ZPktaXMwp6j2bd6CBYLKE3hTG4IWQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=hOCLUTsBbHNXcf1nv7UXWWS5ncSlC0D6ojm63zS63bvJ9nX83FXq7doYbRHk5qoU3V
         6DmIj0MQ0dkteZIt3loptBHagfwdllDdDHLHeyzqTUwX8PweOvfe5OtARNLpsJnJVL28
         euOqVS5fLGoJ0yK8l8wN2yt4XWrjiAcRRf06B5jhQBB6FmUlq1BDhZhaLbFx4tOZSztR
         as1L1oHtfmK77lox6Z9iyxhJiRXRjoQv1KaOdfMZkoZTjDGSkMuQi65PZtFgYAnxksHn
         x7Z34VpsqXG9tUerCNcj3IEi+FIPJt/X+4gsQDs0BOuGIygs2hSTkQ2En2QgFZHYOEHd
         I6ew==
X-Forwarded-Encrypted: i=1; AL+hErHrlh7Q83UelKU61NGk4dnOitq/1KsNJp9lsjoWfqJXkknAQu8zqSqvRBEWwGEOEXH5LLNjFCktUlxM@vger.kernel.org
X-Gm-Message-State: APuU4Z9+OkU12J35a5WbnlLHNfx32u69qZky6klTmmHASJ5N3qgjEQvA
	ieMKKyqzfMxHmEl649TXvRlMdv8kiDSOW8y8y/3wf69FI5br5pDrlEFuPkg5erWk8A==
X-Gm-Gg: AZFdTZcVbnd3bqD7eQU44YYDyGyPZd9uhSbBB/N/1HfkkBTUfpO0w9G8KSmTVQ7xH0U
	WAja/nSY6hS937/KCQFUESEJncYTgcSHKBKEfb+sRVBvafH7JBFKGaxA2L3ULMn71qenWIlVvQO
	AvwSaZPINT7S+FCuVZMmtAMXMwFtLL6/Yx3OpVbCRbHM+Fn2dHH/v6VmXI/9R0M5u/LKVdEoBcj
	9XjKE48hKLafbMucVozLJywfLF0VgPSookp/E7KHZNCL7lU62SRKvMMgV7YcwsnEqv0jktPo8aI
	8mvvgztg9bTy9PylJFmuHw7IST/OlPFU+5oMkAg9tB5bsZSMo1Q6WEgtsNUVyLQ1J2eV8WH1azr
	HznAdsjIS1ymSjA6M9+ysftuQSC7Q4F91G9qQUR8PuZNa5npWScv5PCWUPygPVSioscdAvJdv6M
	I3YimhEuoW10C6kiLAuKXhtSi7eFtbrlIYOImJHwr+rDxnLbUq5Pi+5atWFDiHmDIgNpWlzC4Pi
	RV0cUY0zIqMIXYdIi8lnPS73yTt8l9yty3iU0Rc6Ef7UMQJ4nrRaM+ervDeN6eTQzISVLmUdkjl
	dYB8A4dFfYWm1tTOSt0//fm7Ofe51umo36LOQorJZZezskxTR8Y9P0DhDopudtb8fjKSwXJZzza
	kEXegRhJsbqRvDg==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
