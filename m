Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264817;
	b=5nYAhTSHYILW2EQTdtuAm39UD0+YQEuxm1Q88mP61KBcgThtXJL855r8FVSVToSCHHWJ
	 AqoRRlX5Ebm6IfQOLZ+f/yS9INUkRfl4xXwbjxguarlaF4iyBtRiUt2UCTEtoPzI3VWaI
	 UoDvq/ovdZdkbFpEv7p8+s1tVUnEvtMQPQLzV/viPZHoTgx+V5+/Z/Y/uYQV9Nhk68xwn
	 7hXXs5wbotnCvb7Y0XSX/s59IWj0mCeO9Wqdz04lAg3g2wuWTkgTHq+vtdwiOlS/Gdcdc
	 rSRhx6veO0UolkNlugGJqnn+fNLys272qqgGjZqotLe//nHw4/IELVqnE4Ib6WEvxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=O3f6BVVV4raEyk/QmQPM/lOe9zIQrGd8EmvthlZSsiVk1O4Y2qufxqfO3yP7KNPD/jGd
	 8HW/u4brh1z3977ru31QS3AvL0hTVJYZz4j0/IU3rtYOOvj7OU4O2q89FSUiHNXVbBvqp
	 aiOWLRlp5hb1cSOc60Fujy/hbDhAdNc6sgEp0LWi6SDmzuHcV3Q59n2rW/Ca1FX8MpNaH
	 GUpHECF2YDCeRE/oQY9pfUrDBFPBgJCWfvu1h40+jJGBp4MhLlq3RjdxSn3+jpYgukMCR
	 kavHw8qHwl7mf/WCaCG3X7r9RC4Vatoh0dNjJxYJP/q85EumMQIwhVYVSdXN1Kq/S6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F99606A32C
	for <linux-mips@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a05b210703so6542159b3a.0
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=JOdqqlV4c+XX3/rfyS+frXvMavp/M9YdbvYhsbFNM2rJCpFXg+SBIUzxWRDw5F6fys
         sPS3CKMKibvvzsW3O7wtYEZs1S1jgcipO7w8WIKIRmYvVuCQAhhsuhImX6tW42rwIeLe
         LvdRpreasE7jFdkkfLop8XJAOwuN2pty58YWTzvo2DGawldf+en8MRiSjP4eTGLFVPuJ
         55OM0PU+U5X9DZfjfyGhX/B7tKD44W0ZH3bOe0s7y3Q+uMdhVq68XqylRITP1ZXh+8p0
         i8/NFlO+S4UqDy9pfgN0OPIZYVv27BdDtyx+bFtsx06Di7dR27gdVUyDVKnLXPUfLJ0i
         lKRQ==
X-Forwarded-Encrypted: i=1; AL+hErET9t282Okm/wv5wATYbChC1qwHDPk3YzGR9T6CQq1g4D6kbinUqhPcX+zRl+IwAQSiigSeoXkRht8z@vger.kernel.org
X-Gm-Message-State: APuU4Z8w+UyAoBExNzY6gdTite3IZiE1mikRtgH7MAGnEYDqTAx4dyRF
	srBxTZXOg4nxBPr0BgPvlgm9lELQ7ba703kzNDoWGxg+22ch93b1OPjR0kKkkRY/GQ==
X-Gm-Gg: AZFdTZcl0vGQ2Lyot7ZzLWUlvXRnrRN3mgg8j+BSxanibSVQKaNAT035FKZzyRzoc+6
	RxX4RG03gL7U2fkixMbFarRf6JKgV/n9/vKJFdg8lT7VFOdmQ5t9aBncRfXzeAssVEiDsge0LW/
	btTQARlcK/Ecs9j93HPtjpSWIPw2uS2rHSCdeNgwGky8M79qoAzvlh/u3TfwYBLLUFEd/89iqZB
	DlBnIcppuMomOFVML3eEfEoXXwLXEvEpFv+hQP/8vW4Hj1yEVxBmnNkoRvrOGRGzTATq39O137K
	NcPrlf546wMGWuznsUsHGu98IkBSH26KGFmETALjbCsCZ0YLaepVTUETyotXvdZjfBSR5shpptv
	SqF/P7/kcC6ZNM3dpQxXypzI88LqCG8+6QD3GrcKZx6uFfRH+z42XBQNd8QeDmseiwEzie1a7Va
	HQNsqufaHy+cUm1m9Fc/Nl1x8oimm/JZ8y8oLS3Hl1HIMw/C1//iEx2Biy8wB0i54pKt9C7wZku
	+PftbO3b2wIcbGDOgGijpWfHssnGon0SEuzxh5Dwc5L98g8rnRiY+xVqOjk10ceIrEMDYUeOreb
	Pm9fe1fi9OgMfhhkREEwlQOjuKEBIcrvBwJ6TzbK/mtxqrgHbaVhJ44+rahiGckHwwZOLA==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
