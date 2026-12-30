Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798662122;
	b=A8rdndgsdsXJlKz6l49XhzTOM+JViR9lSe5w8rsIgBY8A35/powUczQUT+fRFotlu4su
	 +olVIWH1FTJSQJfy3Hk1uK8ymTl/cl/ThulXGfkAPNn2gloooqmbpKbzIhTkO4o8/jVpC
	 Z7bM/WqWXGhuA7hjHiK2LP0y3ktik1dVxrLuNMZiRMdoP7V+tOShUF35o3xPcm78mhrV0
	 IFgBmxLpr4OsrGAnb4tLqSJu4ogLsLtubheuhkqJqR3mJOGjeu9qr/78+bHaDqNhWT+HP
	 y+ZYjnOsxWjU7C9jLZyvpgVXNZ+pC0NbiwHMOmQxVXHiVSlbG0LcggGs+/FNTra/rew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
	b=u9p+iuYGMpVgsbBXlBieRqTm7U3vBXMAkIZxtdwaEHxvnT5mIIK8ZoqTRFN/+5yUrfZt
	 kHAoYOpq3saTDi0nk6WhXhvT8DcvOEsphCJJCN3w7rFbttyxvKFsjP8dIj40oX19CyoeD
	 +S9dymmCcnO1Cwif9r2BVXg2NfjJriKT+dRNXXKm4B9/kFepam/6O4ikjkNpBBcapfQgM
	 hHS2obZ/d9U/sruaznkCocAvYXVD3xQwtBnkWc2lm6AuUdkabDS8AwG3ERux5Y9CjBbbb
	 BZoHGwMqGp+rD0UAQuZ51Wmg+VjnJ091VJTd73lBQIxdq+EY8QiDyiWNeeFObbpTJYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC45606A684
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 20:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC45606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598f0c533fso1049790466b.0
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 12:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798662121; cv=none;
        d=google.com; s=arc-20260327;
        b=Lvh0Wu4ixa1UnbCrs6H5isyzlrIt7IbmbGSA1jKDQ4eX61S74211plzL2EtW8iqoxU
         KTAJi+9FMhQtsKQDMKaGkssX3JcfpQenl4nfleXLn5x2m7SZ0/ohsw15fVVx6z6HhJ6C
         3TOitfHZDAL7xpe1Qw4AYDnoo+rMzqpCws8oScmoRQqsr1LXsxfJ0mi1pnsk447rmq8+
         jze/3z68W7ct/Us9opXOBfe1FUK43/8hm840XUJ8SveOSyYmLO1EU/eYy/isqDewjq6E
         Thdkp23B2l4oHJ3F/8qtpb/ZPnBqBteHZsY62CpPW4Ib+GZuOTtn6L+zrJ0Zj+F/zmpd
         r7kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        fh=5ZZk9i0tJ9olJRr+ld/MrAmlqvcCEXnB3hijIQSIUvI=;
        b=Dc9YfZqNaoc6v0OYUpB3wdUysmEsQbeJAQ0/X5shacCqfMe8hj15D4D22DUrOlmMU7
         DYCjXaggbkydl2P9bCwc/pjkF3IGrBtxEwIRoU5O/dgiJInlzK/Ep3KvD71OpIvqfEJ+
         cV5ecbhcbxU80HpnkVcZugl/4rVD9Fd/XA9hzdMNpyT1f1xSKNH8XyUIXIzC+YVc71l4
         fxcoK3jsdkJHp8vGQFArzJm3dAYXAZCQidbvdh/1dkg7xJyhYTWWN1iR+D0dpiSEXTAh
         CawPo76Nvt1IKenOgynU/5MSlnbazfwmz8sh4v592oleN3cwzpfB5SW4o1ljArYJVj2Q
         XkGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662121; x=1799266921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=YXVmb6DgwLFpuF70tdq7oJEfFIUpma3rOftszQLBV8aDR/4idOxSXMgG9uSi9YxT8k
         r4mhUddDiIZIGEX3zz+TVWRuydcOK7UBNdN2NexvNnjZSI5pl3QG+guB4qS6RsQsq9mX
         v1UlWeVdJOfhBkbo0ebdtZmqdKgxyVQqPjOSvDZwY7mrHERLVC9HYQTEC7eszKadQ5nF
         UuI5ZVFFz21l7WDdJGExtEg+8f1xIk5vY2anGQzvyQB9vr1U0qPNCFcpMu/nfs9eO61l
         NT5+uj0unsaYGHYRlaGc2KsDZ/SXEKrR8UCGzwlYhvopbSAOHTKRbzbQdSNg3RHqaiRY
         EtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662121; x=1799266921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=NL//qv5FhQ8am9hU7YyqwZ6Pm2eV7QNlhvQpRhgZ+YdDxkX+wVJNcLmVil90//MQld
         F+3Sg3OIPO0WWGFvRzJRkHUdsibIwqDmUdMfXOytWe0sPmvxp+1n7W3yrlKrLEnIl0M1
         mLV4YReCZAkXMqGQjuYjHcH8VR6zjbtbhPUXd75+9cmX6PmLwL9+COekE8rKu1P732VF
         2IcsCzLJZVvSTHqkjx7aJZ8V5AJWZ05D7c1y+J2OYPB1w+75xxGxradC0tLdQJmHmBEg
         TVHSXiAJBzVKYlYlcAvuEntOcIKzOE8UDX/Ke5k5Lv7BBJnOPILWz9IDv+/EG0BUjmJ3
         R+ag==
X-Forwarded-Encrypted: i=1; AL+hErEQT+Jr8+mfr2xe7VW26NUyZCVxX81m87YI3qd3B2cV99zqpcamukzmYF1UWK7CxdZj1l9Hzp1TGuok@vger.kernel.org
X-Gm-Message-State: AB4q+uEuL0/qsf/UQKBgmQNR4SUTPRE8JYxk6HXq8rLP8X4OqY8Y9plE
	PEb9xFtqetQ8w0bN8kRHOnsEb05FUE62L3wovV7Huto1RhNbOIYwW4lqeOo3DfzP/0hWjHBmgtN
	fPMT8cZa7ngcBTK2hYRq1T+p3vqm3bYI=
X-Gm-Gg: AZFdTZcC5segKHsnMJNrAsFOl7fLNYMN+v+hHFW4YHsiDSpzDoHEWvAJZfemVcxwqtB
	g7FkHIgpIpJP13Wvi5M7dRrWVsRDhW0Msxaf3eGVvZsAhecAWKlOgU+OoOGpx7yd2nFxmnNa5D1
	CH4aJcC72/hJIJ3BYSaJ0R2ZE09MY8OQNSeQXX47moTI8mX0Lp1eJRJML/rTiTvW5uGZxa5qWuf
	8Q7707CkE0qn1SL5O60yUSDf5W5LYT9jWHybAiOgLTZq7tG50kWYs1ZJ4eLx+YD1Ke6mQT6G2yO
	SoI/YBAIN8WsC7SroeOdD7p513ZB9Lgku98i9ItD3CLty1DB1vbvi97Yi0NGvqBORE11IZghSsJ
	Hz3VT2tMffHfAeDRJwEzE3C7yNYRI/I0D7ULFE3wQYFR5fMEtQbmlm3+eqA==
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c59ea937367mr1580471566b.39.1798662120640; Wed, 30 Dec 2026
 12:22:00 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 15:21:48 -0500
X-Gm-Features: Aa3M54pqomoVTEjQuPaMynsqzi_53YsB8sAbwIxRGrb1_q0t173a14m98o04ARs
Message-ID: <CAJZwKki9zPOJOxJPaf9pa0aoHb-fgrG-WK6hST7dNzm+A_+3_A@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Johan Almbladh <johan.almbladh@anyfinetworks.com>, 
	Paul Burton <paulburton@kernel.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, bpf@vger.kernel.org, linux-mips@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 13:01:54 +0100, Josef Schlehofer wrote:
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp.
[...]
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

I tested this patch on its own, on the bpf tree at 204d9a62039b, with
./test_progs -t jit_insns under QEMU 10.0.13 (-M malta -cpu 24Kf), on
32-bit little-endian and big-endian kernels with
CONFIG_BPF_JIT_ALWAYS_ON.

Without it (7.4.0-g204d9a62039b), both guests stop in jit_insns/alu_reg.
The last console lines are:

  batch_flush:PASS:alu64_mod_x magnitudes 0 nsec
  load_prog:PASS:alu64_sdiv_x magnitudes: load 512 cases 0 nsec

With the stalling subtests skipped, they stop again at the start of
jit_insns_blinded.

With it (7.4.0-g5dcb88ff3df8), nothing is skipped and both guests run to
the end:

  #204/5   jit_insns/alu_reg:OK
  #204/8   jit_insns/alu_reg_pairs:OK
  #204/9   jit_insns/alu_edges:OK
  #204/14  jit_insns/xadd_chain:OK
  #205/3   jit_insns_blinded/alu_edges:OK
  #205/6   jit_insns_blinded/xadd_chain:OK

The same 11 jit_insns subtests fail with and without the patch (arena,
calls, tail calls, atomics, sign-extending loads), so the test as a
whole still reports FAIL.

Patches 1/3 and 3/3 only affect CPUs older than MIPS32, so the tag is
for this patch only.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # QEMU Malta, 32-bit
