Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845830;
	b=cozZ/O8tnD+RhwR0oEkyfpo0FFOoMO+St9HqgVGTdl5PbkwdsM6Pr02v0CbNIOaTn/fB
	 gJmZ15wvceWO9+UgpqR64t1YiRTlm54RAUGRKfGsu/ZUk7NMqi2Za9u3JHKznpj83MCgx
	 hddzkZfSS2ZDTRNVCmK3UhQtz3sqFXU8HUuQ5fWIbo8K9Vsdx8N+pZPIytWNqXqWdBkKG
	 QIFpwDL7ZR57Q57N26VTm5D9DpCOCA2b2UdzTyBBP1sAcW3dqwRqGJe3JHJJEQDgIARRi
	 D7aK/i91OtaPZjxzYtnXlBvCrTKCtedBL7SH4OYok3991SZ5VwifD+DUvsJU+ycFwGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
	b=zhBK363hZzuHnUojUPa96tK351mCn24pbAgZ18FQ+lLuZLnHL7NyiowY4B5L8yVuA3A0
	 Ws5Dk31vceM0E1oWyek2/8GLrtTIRU8fA/BdleTwAsZzxdwjYS9V28NqGGGlorrhjUwpC
	 QEZxUPCZxqEd+Ela/9cdiq5GW4nU5hYDqZ0rDfTcB3y21wEPW9swOTX7uT3m5qd9+nOzC
	 JoyFOZh8QcAkKg4WCzVnS5C6gHs9r5feX1vGxPOt5Mcbp4Jut5rTQkr0GcR6x0NKKg+Su
	 tF6ME7qSq/SdPRHZGCRqi4GEnHLK8WGfDziuav6sTLnqRuBOmAsF3NBz8FOsiXi7OwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226FB606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 23:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f21cc38703so1463587e0c.3
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 15:23:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845828; cv=none;
        d=google.com; s=arc-20260327;
        b=VM3B36+h2U+L2khTCzEIpwQTXEBkUYwtN2Qe3x5sNFJPcjfNOy5Dwr+v32VbToJM7F
         yOYBBt4KQpoFg7VGKiEmQz8jwSLFhS95jsfRWpEEahyDmMjFycLV6g3OvppNAo2n2zjd
         X+k5asiSLb8VuHkAr/PEpMxE08j3fUhstQh4rHLPev5oItcglhSGh/BCWe3nQUUvEz2N
         5U4p6MyWhYyS3UDdGlgC4J7gBPne/98wPKI6ehy0Yww3SIT1ynH+R8JDzaQDaxZLNHgQ
         qP14JBWmeDXe++0BYsjMZwqsL5eHzoMv4Z90dzOcbXXKhk7YVXMbsuNzszS7rJKKgYAz
         DDXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        fh=Ka9mXKRveCx9vEkL0H5XFqAm0PfTWOAOKXRBVXSXzt4=;
        b=WgCi5Cyw1/ZCUd2sfyKZeGqJ61TuzkVJ/cyr6Pu5KOxbGNuUa4etKKrAYGo4O5hsaf
         ebWwY4pn3f7gpNZnQgI/yyCfrK9xTcGVQJ+P1Q04JcAJ/kBzTiLosmg/V9m5zWAtZgVy
         ebcOabyZ8w5NFqOWfc6lGHCEVS0EQJFMHjSC+U8lkFQAU6Tauv1qCIfSLn/txUrjJSQj
         tOf4I3nyF3M6HXGrCKyMycT3AG2nXFx3POILjpbuk/JB0CVf3FfJSv/UwaaCdNCBkv/+
         +JsKOI2zMWXh6LtqxVE8CTfv0dIDOHqxMzt8EifO2qe4DadIiXQf1YHi/M6eNH0A8lXB
         8CRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845828; x=1799450628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=mnI8UYEg0kfba5CxykGt+V5OYBT6A0zTGahkeTaKJPIqiHZIc1peZVmmoKYS4TTlYu
         OkZK5K67KzwlLrNulwwE0ju6Xq6NHOI6fyVM8ZzVt+uG84qtXYxE3opNxQ2zyWmTRfvM
         jMPYEmOy7roWXmYcYYkrkScSXGyV6wUVhVQtFITAUttSLf3e7CsBnywa9zvpy2PUWBll
         mXn3vyZOQxPPsjryOBptbZOeOUwQGlp+RnwwzFPwRiKnjPjYyNEVL6JK2NXwyU6rPmXE
         DCM1j2V/7MwJm8kXjqFOuMo06iR/AbFweE4kUES6GYgTK+zJa+7Jg95ExDlcEp7Qd+lV
         MFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845828; x=1799450628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=Vm4ymFIhCyGWH9uUISji9K9WIRqDQK8ITcfzEAMmn7ZNd/OWukMDSlGrCnHneFXRiL
         r6xIYCCRdR4bXOD8E+Om3h3BlOtyUjq38fAwH5inba1Pa83wytGUEeD3gOw02Si83Lh6
         hJINpQFi6BPxeds7Vlx3JwfmY3A4gEVmLHGr8QDM45A3gcfONoNpXvU9RCYkuKBhxX/v
         EHtOpaqYDEpIOGgQ94rVQcThrLFPRtTne15TXaEgy+wCjwhxmJmb56RjXlXtk/YzaThP
         nrm+/lY9dv8CZ9gXAupOKkO9wrYwT97PvGGcZYi1ifPTOiEQXBaMSg+nK7N5u3uclKAU
         qwwQ==
X-Forwarded-Encrypted: i=1; AL+hErFQlDAQZ7NHvVaqj4vu/JMMWVESpAf68gh8+Xc5m++J4q/AU8aJo7/U9SRzzU+gIrl0yWYRPiyqrgCA@vger.kernel.org
X-Gm-Message-State: AB4q+uFsttktwswuM50DMsfh0gE/qmRB6YqvUTmd27EPpzeCzjMiaiO+
	TJPxK4w44fMt/vAt8kk0SfHbRGR1+QFliw9Up9f/lUoJ9wSQ3oecTZcLCX2/8cJfF4GH/r9OEOg
	VZdeTy7AM5z1e9pCc9Opk4GGa4Qp95nHsaGR/J5kRWQ==
X-Gm-Gg: AZFdTZfFpmvppYkbm9+Rtp6VuNJBQ8CvoAS4Y2qAtVrdIP5BrxdB10N86nxYuU2cd4K
	OSLIFSmmZfSP8a5Tex2OUpdT5bjW1x9EHuR9sGbXd3RN7eAKEUiY2OFl+COTw2pFKjkzlNQlVAd
	mdqvXuCo0CRLjbMSzp/7dk4Udqrqm8gKySwY31+MJH1xq54hheEAZSMEydN2okvpPd1fWY4WxoD
	A1EQobbTKfXv690CiXAk8pYdw2z6lwgl/RPqjS82WnAGukLlJds+bGmJyLUI5nH3+dLklruEqYW
	uz1ws3WQbnJjwc3FVCtN2jVHaRzPBd5jIjgzaKmr1vlHyInxA7TFaPjkVO3z7vfK8q6lzTJ0tF2
	e8mpOJFVqnv00NgoW9q5hCUBhFykB9CqNJhtuRV6nYQZt0DIrJNpLj4Vh+w==
X-Received: by 2002:a05:6102:2909:b0:7db:2009:e9c7 with SMTP id
 ada2fe7eead31-7ddbffe48a4mr8827593137.9.1798845827944; Fri, 01 Jan 2027
 15:23:47 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-2-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-2-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:23:37 +0100
X-Gm-Features: Aa3M54pnMMp0jl4exeVlQyoF7nYUs8-s5FnC3AlqhYcZkL9cuqi7HSfbxlb-oyk
Message-ID: <CAM1=_QQTkysHVjj5mtc08uYRKc8CNMNHbmqikp+70ue5FMT_ww@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register
 on MIPS32
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_shift_r64() writes the low word of dst before the last use of the
> shift count. When dst and src are the same register and the count is less
> than 32, the count is overwritten and the high word is shifted by a wrong
> amount. For example, r1 >>=3D r1 with r1 =3D 0xffffffff80000001 gives
> 0xffffffffc0000000 instead of 0x7fffffffc0000000.
>
> Copy the count to a temporary register in that case.

The example involving r1 is confusing. What exactly is count? I assume
you mean that (r1 & 63) < 32, rather than that r1 itself less than 32.
Please clarify this in the commit message.

>
> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mipsel
> (malta, 24Kf) with BPF_JIT_ALWAYS_ON=3Dn: 55 test cases gave a different
> result than the interpreter before, and none after.

What are the 55 test cases mentioned here, and which test suite do
they belong to? What does "different result" mean in this context? Did
the tests fail before the fix and pass afterwards?

There have been several bugs involving register aliasing in different
JIT implementations. Please add a selftest covering this case, if one
doesn't already exist.

>
> Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
> Cc: stable@vger.kernel.org
> Signed-off-by: Utku Erol <utkuerol71@gmail.com>
> ---
>  arch/mips/net/bpf_jit_comp32.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 01f1fec7d9b7..49b74c28b93a 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
>         u8 t1 =3D MIPS_R_T8;
>         u8 t2 =3D MIPS_R_T9;
>
> +       /* lo(dst) is written before the last use of src */
> +       if (src =3D=3D lo(dst)) {
> +               emit(ctx, move, MIPS_R_T6, src);
> +               src =3D MIPS_R_T6;
> +       }
> +

This can be fixed by reordering the emitted instructions instead. The
src register may alias either lo(dst) or hi(dst). Only the cases where
shift < 32 is affected. Emit the shift operation for the non-aliased
half first. This will save one one move instruction and reduce
temporary register usage.


>         emit(ctx, andi, t1, src, 32);              /* t1 =3D src & 32    =
      */
>         emit(ctx, beqz, t1, 16);                   /* PC +=3D 16 if t1 =
=3D=3D 0    */
>         emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 =3D ~src (delay =
slot) */
> --
> 2.34.1
>
>
