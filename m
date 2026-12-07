Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=kKeMZ87A9ipsgmDKIZq0r4sshaLvOEBvn/mR6wPXcvmXVqQDuA9U3IQ24qBw8CwPfg4t
	 ALGyfiROaIxs4v67t6AEu5k5NYWbnrjMPgXPguoecpqBQ2qVVDUTwcpGldHIc3PHfIyc3
	 kP7BFcyQfM4q9r6iNgTm1Nu1FQgVj15t99N7/hSPeq1WR4edkVd3nFMGLXRotjIquHcWn
	 rxDMpWiRNEc4aFtjrMat7/FFXus/AHuPf/snYPVk4rbCiHF1umro7agWL2fvqVmWmU5oV
	 It+c0L6FSWEtEC4LgPFnn4q08ECBJLzyS0YKRKN8KBTkavLKKYRKQw5Jg3+7wb0MviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=YKXeIk42KWY295rETJL5hE7XCfDuHTsAYjjVu1SGhkeaNfc4SS5Kwt+om3M58lA684HX
	 2C7WNVXpO2lWCVUI3bVJfUmeGpMb7cTV52k6ebkEt6Wb3cPmnj5/u40FkIhz05bkZ8YAo
	 rZN2zvud8B2LQOLbfoDwdGFu9/BqQXpuR6dJM5uNFSeAqxzcv5ezMLxshNguVOENK53//
	 4/aNHymsguHZc4zWbtuio7Vor5s+OhWJJjYBWXv0/kwonuLKPGmm35yYcRw4jQZ/fKCtR
	 EolqQTqbDxloLDGVseCDcL3RGiIWaae9dS/JBMD6gJUuZUnmhepu092RQz/3kktjAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C02606A686
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C02606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so3308783c88.1
        for <linux-mips@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=tfg14ggIpswc0IqaNx+89JzUNE5DUonaSI8nF6tGgCMIUXacqrCevROGeRSPsKWlH/
         vdkFhNNgZ+KQZoY3hHL7rHdLz9RAwUtnK2rZx9RCHmuTUf4Yl13gnFtGgucMh1Hj1eJT
         xWDEF+kzlSOZJd0m8578TnNqciR8ZKSvWM5N0gDkVlv2kn6FIaBjxA/Y8/71VfurbRgF
         F/I7GH8Ncgicr3MDyTWtw7w8TI4x0aakvGYMT7gbhwJaP4EjR1P0AtMq2CBed/RmLYTS
         sKLz7/EF/kvDEFGve4YRgbgQSTKP79mmK30G9D8NGMlhCTqxNNj9AhSJYscdUoVv8ppX
         9hWw==
X-Forwarded-Encrypted: i=1; AL+hErEsXzyuMUHKBM0Ka0Qf0XU895k1F3LCsLkKcY1VBnVrAlF3gBvDhuRY9XAXc+HQ9O8nAxyajIadXTVq@vger.kernel.org
X-Gm-Message-State: AB4q+uHlhBAum59aGJ4z6pfEfzN4rFv9XDU7aSaZP8Q4XbPoA9NmcLrB
	aZ9E+TXueKOt9FVUfWDJFuqI8exmgNWBuMFK8k0dkR9irDINULAMc5kxtAE3o4t2qQ==
X-Gm-Gg: AZFdTZctRO9gjIAUYxCIgxs3DBHhnTn1yr8Y4gYgvkkgAM4nM8pt1qvYrp3WWSlO5uk
	bhr+aF4cvV2EkMhOwgY0aG5dc3/yj4HVDk0D3pCJGLb1r4Uxb1J3R6iNqA4Hkxalak3aML5OFq3
	ODgHYCmHsDZWmwJba4LH+cNzDccuFH0dSFzkLOSP/AKsg34tzKq6p2dgDXfTaDMPwnPiUcvX5Ju
	eV3wMq9WmqsvpSuiiFIDp8klDCsTzLHjvJysRKA0MeKZohIK1wcXnvPVTYRLr6KBnclS3XNbSjR
	PWoF/TM/nUfzMSvGG0zqW/4sPrj9gfUebtof0pWZOxJEDDfs3Uol5rH8Z2lUPud1Fm0SuN2zDyT
	mTR2f8ylv+DzyHvAfUucLiub4F9311Qdd67a8/++O5AjKpxz5PSsxs1ZfJzdPVvgxJ8AQJUqxpB
	Hkx42wXWJH/z7HxF8tF2qyceKRxs94Ez+NIUEsOrloXZRxpye/O4dhbTNu3Z0aiDAh40rt0bchS
	qb4si3hLwldZtTL2FDC8vY3qLV7YmYuEhZgiB6DY3YdVLhxWrRnC0CIhdBY289pCy9jYUMXeBy6
	tNNW8yFm/kgdfHrQZcfCwT51xqhYMN2Gs9mqVDRsqf/uakZaPxJ60WIvDqRv8jd7jggV1T4bjyb
	tFRdaTzaHF8m0jw==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
