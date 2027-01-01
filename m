Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798833942;
	b=WXzFurdDmZyrSMQk07Q46JxoDfgjd33nJrW0PTgr/ZWigIb175lDTf8wJ+xy79cKv14/
	 Kl1FdDR3FavICx19JC3YK7280HXsn7lqK3QsBmQyZyLvMbfQN131HPTNQCD3YA59SXh4/
	 mh3BDIRfyT5Ks/5qHyGGcm/TChVMAzszInm/gWzdJ+L8I0OS2nKX45W49wMG1J0R6cL+8
	 PeKYxL/Xy8yLqRbC2un6H7CGfXTbmnAb1EwwxSlCyn+76Lioy+MEhG2UhfJxFKCQ9eJ//
	 Plkv3IHkVKFbX52u9+i3VQA+wDvUB1Bgr8zOBPxS+Y5bqNF/ODvMuo0fORppTbJbVOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
	b=Dvi10u7e/Pdit3/+Omy51FcPZD31T79J+5PNaiezmnTGEyCElTYceSG1wrzlv3w/9CxJ
	 Y1E2f0aRALVlLNaDK05BkIwL83FQ6JquVVr+p5wQ1gQr++wImA27B1UEN4ZjkgkUGMYpz
	 p6GOprbcv94joVPA3Z6WmGQ6LEvL6xwuCWZL3Gk6A6fQtySbdtnH/gt6jgUs7xVfX5OMk
	 AxvOmFa2a7bSpTGHwvPchCyC/UW3XQGKIIcuHIfCY8v0zhY5tJ5hUAMoI2IRHjbOJLq8h
	 n4tojx3xkSV2UZwd4+EyJ+yidNCXZz/8eAjeNZEYZFfeu5RO4HTpnL6jIXhyRCQmChQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=l21bBTaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96B3606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=l21bBTaV
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9906870a9baso4409708241.0
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 12:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833941; cv=none;
        d=google.com; s=arc-20260327;
        b=SyJL8XWbETKSvTr5dP1cFjxn/3w42++hgihWyBIBCHLc+oFXS93xs3yMoExb7TJeRG
         Jl6wn50aSOSM2lOPyNz7/BDlfbuOQ1OaFIMJSFnehZkGqNUt06DbLWKkrs6Wsw0QtDcA
         DMJkeXTduLcgnW+w+KvgQNiqyjki3v1a6viid2vLeHPbrmQG8f0L0DeHCg3cIPBVf4RF
         U+lErzMetJDAQitKHLwz+0WmPdKHf/ePym7NYrqQdGyKcq2W/KIvfA8Bp+0VIAJfAFJA
         I0Eit4Zo+2gP2P51xXEmnnro2ecja446j9111PFkUMQyMtIE1dz9krg/HmRvmgXhcIaT
         vPQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        fh=R7nGLtfGOofh8gz16zvYjQy/OdOWERMvnvDE3S926fQ=;
        b=semnY2WbE3BJ2f+A+9AApxsDNH3X71y40sQQKNu2FbnulzEmsBLFpuVItSKYDtuvI4
         l33hGTE9CGomsJ6OfZD3qTXHa1POfG/7WS0nw5e/DEyKzB0HRAabYjsiOSXJQ/HAjvxU
         nbWKMbG54YJnRKtrPbe/vsnJfQtdku4tj5SWVQlsfrvAZ7nu/7zhBENacrBbbQwsmdm2
         zviL9ZsYKZfRy7hreA4PuqnDFxWQj+ktN1TxhabwVscElTNm+PxHxReWhZiGgPh7t8o2
         h1cw7JB+3M3SrLnoRvXuy2egVH63lUrXv2pu7KpUrE9obmLob+SNB4/4xgaXP4S0dcGj
         GRDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833941; x=1799438741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        b=l21bBTaVCIVzfoo6PqQ7vxHQqVfGPculDOfjs42yOyHS2mZkZQNAUvh5Na0YXkwFuS
         U/4XW9MluR09L2tUuKY4TI5D9Vid1rKio+jh/olwjTB1JNG5RpXm5U8vLYmTABL4plb5
         uol/3doaNpZaOQDrLXKKFvzzAIakVIC+j/xD8xTatyk9dvJQPzpwS+N90pno8c3HSJz2
         aU1O2humIs8jiYwbXiuCMi0jHkWRu6XnB0LyYXnHHQL/nOP7RyCnRAZGMQ/XxTupgPoc
         Wy3J65jIvNojccHUZwrzudJxysezpmVtag5C+Z140LHPJMNvtw4huymFSLBXkqJ5qkYt
         BQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833941; x=1799438741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        b=GGX0GD3Y8l5j5mccK4BwJRivmb4c9t73fx0Tf8kKXo4Lhwl2j/pVoGYJ21NIBP2Lm9
         NZbwAoFhA7onYBYVSMfguf8K3sC0ssARbATdimWj2KlJNvZY1p4UmKW3AZsJy2CbmhdB
         3+v1dVCvqncsni5F0pBY4YV5QGlQ7YSvvNMQqkED3+rVr9QoiZJiSTCAt1QGu8Xz3ha8
         pTp8Uhvls2b5NUFwpRViCycUx4RujxRoZb58J34FbTVepE3bd1auuWXDed069NULZoZy
         3lK2Xb+VFpy+8Fy4hzdHHk+ZxoFer3RgfefcK+j+zYGXxXVqt6XsCNsfTTSUkgGykJFv
         jj9w==
X-Forwarded-Encrypted: i=1; AL+hErHjLIO74EdehD1w7AsQ1KGqfA1U17qqj90HWBTJUye9lMiv06xVk6MXLDyX3CpttnPJAZLxm5z8RkPT@vger.kernel.org
X-Gm-Message-State: AB4q+uFn0uQl+eoz1LhcXj4nDOKJ0Fyeig7hoAL3qFQURNuPGoR0xzEK
	Rk7GGOvQA87qhDBB71pxi+Andg6b9OTkBdo99Q2lpC9/9Bwi1MHAC8f6EKMJriYV879LzqcxzJC
	W+i8RVPhO7LNOi0VperIWMBuWg63Ay54uztmygIUiRA==
X-Gm-Gg: AZFdTZchF4X4yhKJpAuokMHupRl/hWp0ZiYhggWhmOuw4Vt/MIOh56Zh/y6ZsTIsnpK
	DfySxWiuRJnwkzoA8/TNOXcTD81VcdesAWVfGclFfHEpIvQGAb86OWLr2+Q42a0+fJtQys845m7
	lhWnc7w7gQIzQ3X6Yco9g2funz3SAIyBu7NFoTVkukR8rNSdnrquSMlX4LKVVNowBoPuakd3/Oe
	9Z3Kar76lIHSIEXYUHE1iYu3eG2DI5rGgT3CqFFFRtwKVZShA2is7g5bRKB0ed9I+PVCHayI/Nm
	GaG0pVgvREKSJFgK0dgMZl1c81zfdw9BpV+Pp/m0g6Ggia313J6Hiof2yagiNgowUoZ0cF8/gcV
	hdmDstJuP5/Zfm5gydYi83xGHUMUnoPemyhiscf2g+5wmJMXr9p92a1bHRA==
X-Received: by 2002:a05:6102:148a:b0:7db:28b6:e5be with SMTP id
 ada2fe7eead31-7ddc000d72emr10853535137.14.1798833940804; Fri, 01 Jan 2027
 12:05:40 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:05:29 +0100
X-Gm-Features: Aa3M54ouXqi17u91QjcPcphD2-toARgobpV1vuZ1uHq3AgtXDZjrFTPN17eThlI
Message-ID: <CAM1=_QQXJiJp_4B9r3LGh0Yt_9OoFNkuf9ThE6Lx5qtdvqCO_A@mail.gmail.com>
Subject: Re: [PATCH bpf 0/3] bpf, mips: Fix the use of gp and two hazards in
 the JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:01=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> The 32-bit MIPS JIT uses the gp register for one half of BPF_REG_AX, but
> the kernel keeps the pointer to the current thread_info there. When an
> interrupt comes at the wrong time, the kernel hangs. This happens with
> constant blinding, but also in normal programs, for example with signed
> divisions by a register. Patch 2 fixes that.
>
> Patches 1 and 3 are only for CPUs older than MIPS32. The JIT ignores two
> of their pipeline hazards. Patch 1 has to go first, because with patch 2
> more programs restore ra in the epilogue. I do not have such a CPU, so I
> made the JIT generate code for it and checked the instructions of all
> test_bpf programs.

Thanks for the series. I have one correctness concern regarding the
use of $ra for BPF_REG_AX (see inline comment). I think this needs to
be addressed before the series is merged.

I would also appreciate a selftest covering the use of $ra for AX. One
approach could be a BPF program that assigns a value to AX, exercises
all BPF ISA instructions and then checks that AX still has its
expected value.

I have one minor optimization suggestion regarding the hi/lo delay
handling, also noted inline. This is non-blocking.

With the $ra issue addressed and a corresponding test added, I'm happy
to ack the series.

Thanks,
Johan
