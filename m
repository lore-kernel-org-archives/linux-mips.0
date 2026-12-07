Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612493;
	b=EUor1yq7HiRQedH42D2g+mR6+DdZ+CYQ7Smtp682BnD2vXr5a3KOfjtWF9xzWx6pE0Gk
	 83CNYnN616UWspKSk1MOAyyoG1BzMc9sJGNI8ChYWG9wBYdE5vhIuRyBqaqRhM0dbu2Hs
	 2rxOqMc+BSHrus0Hh9+/6U+h1710H8lfipXiQe2kBrnyQNgtNH46YVFBEKSDnkZYk0LrS
	 PAfS1akuT2BmGsCON2o1svMPeEU6zJrugs7/yzMYR51YZ2MWC0Dg/6AEMfm2VRwZGXGen
	 lYfYSfMjanAYIgU2PyBmjhXo1pcteU4XJR1VkCEb+8DfOx0Rqd8uKAuEeHpVX8abjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=BPpnB8/GG7UodbWF37OtvVLq4Pty3c9AebVU4uM8xH9QbKeXTiQerHBswrH08mi1mRHD
	 6+4qPcZDqyAOHxLoU+QOQaiQJ1YGclcA3FIlPd1jvcr2IxoeVZAzRfJgoeNbOLRJ+zMVZ
	 SQhAhQrwUYXX6NXFpiZcgFzGPoAX2p3XEYOiHNYlKIHU3plY30WLhWG2DtFYnDbLJOL7N
	 2JpBOzuM+Mtq6NXSBxlkURJ4aUv/17EW3MmoBYojYgukZ7HaLO/rSE2koiPp+eZw+TMVr
	 WWrVsWwms0Ug3Ic+hEkSaiibLq9V6ih/Sl4yVf3fQ5VVaq7gwmKxXFNng4LTszAy0Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A77606A326
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A77606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso4350274eec.1
        for <linux-mips@vger.kernel.org>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=UuJlI6eE1UbFERyvhAL/VZzuzqfm2Ei2461t5izRpGnDdmrkkc4o2qM/evaHOeYgkH
         C/NFuCKVfKaJ1qCuYkpgaGS11ZqBaOa7NkMGxgP0XwkvPZ12bgTp+yWiaI/KcEOFLJvT
         qsG/uIdv2lVtRbybc/zqY5smeAImizJgixfKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=eX3dL/cbgX4B9ncsygof89Bx6rLoniYtpeaYoaGDd6XjLOxxwKWsXJVPY6gQXEDALe
         kWdAAsXb46ow1Y6bIWZeGfw9aM34ccbA608sBghsNAnmbEmEgm45Ds38owxTBJ9aK4zg
         l2OenUf4ieqymp7GpzwRH94VrxLlt8cm4MSxMthcJxGa8jYYi1ALG8GHWyd6PRp/0/QA
         uEeb5NcZReGFBN0C9r6pZzZiFXyvwN0Vm46PjTeA8DHJqCPSlOjn301wqXU+70zI4y7B
         owxju5vxHGeAIOnnHFMbE8LAferitOQRHKKQJGyxE2Ea4Zy3PH709Jr70m0Hr6959eyu
         oV5Q==
X-Forwarded-Encrypted: i=1; AL+hErHznTvypnlsLP6IXbUXwO4mmsJow5fZu8H5xrKxbNtdI7udSXq3Ii3aofpBNGWawLgjY+n4UMAsFGyV@vger.kernel.org
X-Gm-Message-State: AB4q+uFNuswEf3KMqlP5iHKiyydobNYCaol7s+Ykh8pW9vu7FGFX7L1B
	PJKvItVEzFujg2H+G27Oohl+sjQDbAU6QD7d7mwS+h5xdkygxhjYgs28GHBg3Ugn2w==
X-Gm-Gg: AZFdTZeMR6T1F3D7orJ5SSHaLLKSK7Oo72JZjM+82Mjodmrt+dDSSYktMhs6t9NWZcX
	qR8uh+XIAv1b1lPcW7Z0MRrRPAyp/YwK8T63lGW6Dqcw/4VMpoYIF7LvbmsWHqPK9UFGJVhwc1b
	rgVGoZ4CwEG3f4kx4pId5xfwHrtW/bpNqLCjR2Uqt5qoCAE+8UdAyo7ccKt22oNRbTQK7Y4vI/s
	W8zubxtbVAA5YEfNtWLZmzfM/y7409L2Tnj/Ybl7UphvcB1VbDMgyNTJzwQKqPFoliKOwdQIF4x
	kmn3J0UNctbSpMDAI5qiG7UXXM8OfW/jMA5S+VVpRfgtJMerqzC6Fjt9DLL2FiqoDTeOXLHq6Fj
	V9A+cjXf+h1iGJ9xQTpm5AcrvmZZJBZn6x8+82Kxijv4+3J8DV7iFbX0Vvys6UfIDcm+B8KkS6T
	sgTlYERDoQHQkefytr2x5s4avuRmokau4a69Ork4IPCTbANTpVxuwBHX+AhcKfoA/Zd7XCLhqa+
	uX39dZS+KkcuOitY4UDT46HneJHL1f6HnO3/c2RMzEyAXNJ0cD0pgZGjdSkgWQGzGvvMOCroEHY
	JNyQHKwdXD5Yht1bdBUeeF2VJbxP97++u3AoHgzq8dfVCAdm2kp8TOorVcaZQzeCwq3FjR3kAG3
	iFx/ijc2JpY/xbg==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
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
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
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
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).
