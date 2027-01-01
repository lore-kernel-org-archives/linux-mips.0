Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798833671;
	b=cSKhjDYN/mhB1VAjG0nGBqbR+1ucnHzK5j1PuH8Sx79OeDOGsDyA/khaIF+9PaSeIkT1
	 ejUY8gbzLYzqIhneju4Ee9T2AJQThurjgAWta067EOvHxavrnVQ/jasgMYv4kIhDQiR5i
	 xUhSuJbWZc+c9C6b75wyb46YsmRvTW0hXq+gJ1ci2fZ48nssQFpInr9cEqIr4HJeTqF8w
	 NIOfOkjCwiUpw7uT0eaczp6kd5qm0xvyvBmJO6JoxHM5VkSZFj+TJ87tAiLaq5+98J5hb
	 uWOFjMHxzPWlRzOeVTq/i23LffV1jhMzLlOITRHy0gMx/VLZTKOV2FnPvdbsYB6TkNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
	b=i1LsdsiAnwMqCqDA9DgocRvp8NGP/6NHHkadqTGNNkWmczSctHh6cnK+uN/NDF0eLTzl
	 6ojKR6C8SXIWej32cM0i6c3ZfOXYO2iOSFxbI1K8IpkJWclKZ5Kn7LIpPa8gSFCvK6s4w
	 BGoRccqe4nwvN60DQZCPmfdHDXLi5rjKFVGz4akKJV31Et4pRI0y2TIVnPG8pDTz/h7qr
	 De1orFYxtTm6VNyTNhRETDLS9twpJ1oBXBzlL4/SzJ2NKp75T6oh8DTmnq+5yLI4ZUhP5
	 MBph7WYNA5paMoHDIW+tSr+767dUjBmFslOyfdgvkT03c3Qbo9LlB+NVFmg1tJvwEbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=Aqw3Mimq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE69F606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 20:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE69F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=Aqw3Mimq
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f362183363so192217e0c.0
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 12:01:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833670; cv=none;
        d=google.com; s=arc-20260327;
        b=HFSxkcbRzWvTgkSii5EUsiqsiVkAkSZyHdVbwqGAjlatSK9k9eSQvp0B9JsKEYKaRW
         XeeVZiEHNeXjG0a1ZB4F3q4YERlBSpMuKSWcAXUKor88dsw2rRW2aHlRM0guBz7A2jid
         V8LrtaDMNwZSAsxSKbxnpdNrv/Wcx+uCy/dJ1pTjaMMNFRAbDz+fmiGirEDv6YVw/xVr
         3libTtCdvTJrkelG7P1m286swvhX0v+y+M8U2rZg9j17oPF3CFhg70AaTqXOaRXkKLHR
         kFJ3N9ehh9vboM08TAnB6O1asXYEGLspwLggBTtHegNjNQZVK8U1FtwAW82sVIEq3owR
         Mc2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        fh=ERbkYrFQvrcX9UYQKIyCFD3+yhbWLSu42WDJq2Vx5go=;
        b=X03pquqH1l00b6kuifwhCsRKB+7sNAIwHzU9o97XE1Uh27qDYOuR5WMYHp8S6LAW8V
         Gk0g8BYZRNm2RKjfKQ4ZIc5IeVShZ9kFgKaBucZS9aTBG6FS9aSNcyzoCVE7M8BDO1WK
         5BzfPXPx97SrziTWTRJJwZjAQTNi6MS0GQBf9vDUEn0YmAMCJ7+bxynIJZo/5OOedaxt
         d8138t8b3xLkJsGYhaSxUaXZV94/TZ9u96pzCzQzQFCDANRM2d77yglNOLs3yj3IX0BF
         U3I27QwGX7YCs6BapioztjyyoScQ+9SlxL1FjmoVXloja1uARpEBAtpOtGy8foe6g5Ka
         2tlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833670; x=1799438470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        b=Aqw3Mimqgqu7ME7UkXoPvgVS9FZzGd4RJKS0HoEDdHEnjbLMxRRnZ8EjtLmvrUqlor
         yISQbg8jNuCPnPP7WCF9ogNDhOY68/q+tyxems3rXsTeyomyjpRjBGEVcKF7NxYKySmH
         79WSmCyKaz1JOLiB0zjTcpx5zUu7QxT2UnwqQHjqfw2Mw471s2YSOLtwdhoHLgndcQlr
         hCuhnwh3fCeE5lnozZO31C8zQLcYBQxx3IenSTM7OWLvunDNqj7ZonjrsR9qkn+T4AC+
         9UB3U3jV/C0Fk1lvA3Zs0auKVGu+GNf+Fwo1+e55rQevpVAGfVbOFXi1n7FyxxaTz8MB
         4bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833670; x=1799438470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+p037JoFkoBIyvQmJcgiCwJmuTXEFxBkeUNA/etrkc=;
        b=bLA0/GC+/qVYtG+xYbjWRNg0o63B8etr7vpCPwmGQJBwaskB9iq0NgxDgmkcALq5vh
         esJHk4EVBBMTsYRX4MgbzDGCYjO0nrDG5+agOYMQK7fTifsvPlaDsQ2Xe4VJjBiMOqRj
         Ov6xtV30qmlQG5RwwYhxZy0foxrwAMi0gM/ZQcn1pYIVdvqjNHGomUxUKEtzDumI6bDq
         yaidox9JBdGJkfODfj45mrUdu4kQdUGD0B7MY7h/NU2Xz5J7OoOMaY9IKfatAmVo+lVX
         nFE9VcY0ThgkQ+NKWia1/Cel3D3c7wuko0fFRqZSvvNGssWHMuLSyMSrWB6WjZ2HoyN2
         k9pQ==
X-Forwarded-Encrypted: i=1; AL+hErHSjgS3kAGwhH8mySm1D2N0oKMeUlJxvRdeSd0KLsqTjeyP5FdOT1Uq2Q2rFICgB7fE+7RNbwBsg/OY@vger.kernel.org
X-Gm-Message-State: AB4q+uFwP2QB3ENMB/cFVnu7DHmuJnrV00o6oCo+x46auLo8N7lm49cJ
	1bICYPw/mcenkFEJH1KxVZS0h+uH+xeRmmSNCRNiEc4ArrPoeTOVfdfa+HP2T3zVppGgPdQ+qqO
	cVIo0Y8fctrQz5+3y9FoR4I9NeYXdG3/25uPfxcKs4Q==
X-Gm-Gg: AZFdTZdDJ1dbusDwtsX48h8tAwYc+APuC5zT4LHL9VlJPbjMzw1Yra/RCtTInjMwI8Z
	YxvOFCFv5jTAnW+OIoKrRgXxg5iaw7hZWeNvw+L3oDcsa2/O5RknuEcUNYt/sIpPk7EQH3TPX/w
	QX2zn5xtobA2uybeOk+3ALZ88a2LZOduwOakRT+l8D7OTp38007dcS7Idu3PEbdl+lxOaFLzc+Q
	G8Jlw/o1qf48dH6Xj2McVsSwGdTPhXKqvY875g5u2zGZzKPac8P0slCbpJKwR/uW03qF0iHOuHb
	+HDZvsaA1ONKurNGnp5uDDCCjLucDzuDo/WYorBJFCZ5Q65jyextPXRBgC779O+3Md+pM/nLNe2
	rGTIOitaH4+xieuBGFkYgx0IwUXUcXu4wON7vO6N/SAL3pX5Gr108Hb5LJA==
X-Received: by 2002:a05:6122:6603:b0:5f3:5bf8:74f4 with SMTP id
 71dfb90a1353d-5f35bf8760cmr1447179e0c.23.1798833669941; Fri, 01 Jan 2027
 12:01:09 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-4-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:00:59 +0100
X-Gm-Features: Aa3M54pMFq_COLOFhvHDR881n8XoSbcoQ9J11en9JoOHHGRuCIIqH8J1tcWY9X8
Message-ID: <CAM1=_QSP_67tW-oAQ0ewU5KA9PMz08Zo0KX8K+t_Hk=tXW1ndw@mail.gmail.com>
Subject: Re: [PATCH bpf 3/3] bpf, mips: Do not write to HI/LO right after mfhi
 and mflo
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

On Mon, Dec 28, 2026 at 1:02=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:

> +/* Two instructions between a read of HI/LO and a write, if ISA mandates=
 it */
> +static inline void emit_hilo_delay(struct jit_context *ctx)
> +{
> +       if (!cpu_has_mips_r) {
> +               emit(ctx, nop);
> +               emit(ctx, nop);
> +       }
> +}
> +
>  /*
>   * Mark a BPF register as accessed, it needs to be
>   * initialized by the program if expected, e.g. FP.
> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 8f3c556c1252..94a8a34e5d1b 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -511,6 +511,7 @@ static void emit_mul_i64(struct jit_context *ctx, con=
st u8 dst[], s32 imm)
>                 } else {
>                         emit(ctx, multu, hi(dst), src);
>                         emit(ctx, mflo, hi(dst));
> +                       emit_hilo_delay(ctx);
>                 }
>
>                 /* hi(dst) =3D hi(dst) - lo(dst) */
> @@ -526,6 +527,7 @@ static void emit_mul_i64(struct jit_context *ctx, con=
st u8 dst[], s32 imm)
>                         emit(ctx, multu, lo(dst), src);
>                         emit(ctx, mflo, lo(dst));
>                         emit(ctx, mfhi, tmp);
> +                       emit_hilo_delay(ctx);

A single nop is sufficient here, since the addu before the next multu
fills one hazard slot.

The two-nop helper is correct, but perhaps emit_hilo_delay() could
emit a single nop. Then callers can invoke it as needed. This would
allow existing instructions to fill the hazard slots and save up to
two nops in each 64-bit multiply sequence.

>                 }
>
>                 /* hi(dst) +=3D tmp */
> @@ -548,6 +550,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>         } else {
>                 emit(ctx, multu, hi(dst), lo(src));
>                 emit(ctx, mflo, acc);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* tmp =3D lo(dst) * hi(src) */
> @@ -556,6 +559,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>         } else {
>                 emit(ctx, multu, lo(dst), hi(src));
>                 emit(ctx, mflo, tmp);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* acc +=3D tmp */
> @@ -570,6 +574,7 @@ static void emit_mul_r64(struct jit_context *ctx,
>                 emit(ctx, multu, lo(dst), lo(src));
>                 emit(ctx, mflo, lo(dst));
>                 emit(ctx, mfhi, tmp);
> +               emit_hilo_delay(ctx);
>         }
>
>         /* hi(dst) =3D acc + tmp */
