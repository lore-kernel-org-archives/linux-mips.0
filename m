Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612292;
	b=oBtgVglAU+Cce+Xb7667FAyIrZdQftdaud5F2Msl6sTeMBSGCBZ+ebClYyJ9NM0aXMmW
	 ciMGlbLFxNVc9du/dyRjguw+QkTunGG44sXVhBxYfb6Vk6nGm4oigGRHDggIrwwIeV7rp
	 MRVZp36ZM9rg6paCoKYQrJ1DIt4wkIZiuSTWASvaIVs7Zeo8UlVEBBbwT28n5PjSjQvio
	 XJ3NGfrdvfE0pNzExbNZ+lTGREbglOEh6Di1bZ6VOG2vZXNJ778/klRDEmd4N+vyqiOJ0
	 Rmuw1i1nrhS+zAwiszpEgmWNJMgkMMEgX8gVvKQ+5VV/s3LZAdMb04zv/wg0Ncca+sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=kxzUDoWI/qDb2hM7VwDCkKmH2C7b7As3+OuDDRc4ekQ5L7VQDfaIF/cZsp8/0oC11Izr
	 Uek4PdnHHVKRIFL4llonG42UO3QCa+KjCgG5AJsajf6uEQr9hoSN6U2Sm3Hc/uo/BRznR
	 ztnxFwVrfC9iAjqPwlEplC25iE25luJMQvK605tdWsr1tVkSP4rKkVdJZbfiJB69AR/JQ
	 uc1tBCAgBUZ9e1nLjCFBnK1IWHKJNSJbk9HFQxmsVDLrBgSlrRmAJjO4ZjshkDQtRYtvO
	 yz2n8G+k9cqz4An09SFwoy76Iyaft7mO7o/LVoayMSp/CffW+7SgLJQhW/Mk0YWpjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BBC606A336
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BBC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so6536567c88.1
        for <linux-mips@vger.kernel.org>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=JlQiSnFg47loE7XOhEBTjf0AjYb/s5/57FgJcBigIy1WBoaFgls6T8iszOqZWG0gpi
         kT8EWDhV5b+ktNDKEZb3xquLOI5nqRzlFretf4Qs1670cd1LAQByhZhB0ok7J37UAyn0
         zwv5SSDuRv4QJqypI27ODlOIJNETevWX+Khh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=14rnGYTd3+HhnA6P8bsgu3Iyx3mPn0eDma+WkasiPmtTsgAYlyc5CSpVPokREoL0+S
         bYsi39THp1ELBm+eKVm15c6xrE0jR++tEnUWy4EDaVoSOCQMIYTIhD7FgWShLGWT83S1
         MIGisI1Rv0HMrOsXkEEAM3wam2EoXz0BxgNsN236KTRNMFATorS6ntsPaPMc6DwGRzqW
         2ArJdDmu6yoXjkNBhVblGcqmtlk6ctoK1WTbLXXW9Du9zhmFqzZEwbY/6tv4fe9HNsfw
         YaijZWbQtCUFyaBBBCjGkP+OsrM9laISi4bPzKDNfuesLnpaal0X6c4MeuAer7HF2WuV
         vgog==
X-Forwarded-Encrypted: i=1; AL+hErFyr4WehwhxKdCnKC4qduiDHWeKv6JYGVwQHND4g4c7aOKuyI/EXL1DrMuOeradY1uPIgjcW+d2c9N6@vger.kernel.org
X-Gm-Message-State: APuU4Z8kH7HvTPu9k/FEjHm/ULDN81bQXO5YFgcalO7b7dEJbg8mEjVU
	rI7NWDLwtYKz1v9uUiUWkAuqDb9M4CrRYRVLzMn98kJQJ/EpX/xq24ZAn4QwXy2Tkw==
X-Gm-Gg: AZFdTZePzPNQGKeowltsCaAnN3J3pLqRWP6fvgHkyhhXOxrTE9oAsM7XIsDQhY1LteI
	+rKsRW2g1+bWg6hVzPb1e1EtlMx0onS6+tRYP05dIstRen47U0H+AY5SI+ifVBShCH7ayNeRWbg
	/Q95dAlUbujYH8rBxt0VK13U6WX007hGyCGfk8MU3DUAExltIiqDW6BCz/ymmqIC6KiV+v5p5xx
	e0ihTpdEyfwvx5nSfxaAogeGQfJaje5D9clVxsUlCy1eOsmP/W3JJJlSmm1FmFWtOTfBj1MXhS7
	I12sBIskACkdMOZW8vvLM//osH4rpTU92tCPbDNd5baGeYD0HyMepn19/fNnRFpAz+DXGlkdlZv
	28PkNMM5H76P7Z2gCpw+uYLAhYBtoDJNn+lxn3+uCv0KRobXsZ9RRvIao4HrTCboj2bZ/3frZew
	sYQXyjSmCfkVckUStzulHU2jyV1itCOcTSNeSHeeLXUSfuh/6z/nyK975ndz8vuwjplFB9olxvm
	QfUIGgubSgzeHaB0pKWN6JAjStIuSBP0uOFhHj8xb5PUH6DIxyAjFe9SHCpRF+fysUyVX1e5+Yo
	J3/h2KriFx/08GVg/03MSqa1wza66xI2wddCAwUQvmIGTT2Bc2A/4N3Q6O56VkX6EDNn
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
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
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?
