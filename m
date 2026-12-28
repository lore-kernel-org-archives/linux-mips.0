Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450394;
	b=S2MiYZeMfyQxgAdRup3utU5P9caBxCHMJwoz6jMubTQYpzYnEqbNSz8HS3vo/oRrNU7E
	 NEbPfbgeIHA1s+uJHYFtOh1Pgt6WibBLhLQaHVtZioP8O1jxHnEkFcio4wkMBb6VhLacR
	 /g/dVWugdDHIDG/PyMal90rqJ3ouYa9zqfiDIsA2tHOnOOFy1cO4qW+G7F17TAp52zaCn
	 JKH5H31boaiGx0lOUb6P/2pocmZomAai5h8btbVsuC2yyRWxDRqoKmQydFE44XmzwnXnS
	 VMDkzbvpELU3e/uQYhxwNgOxEI6e9rP9hR5i9/LmdRc+8Qz47xRaCewr2TUt+Qnb2mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=ec6WnpZKaD1Oj5IvRI468dT5poWdxOVkjjh4r/ycAtXh7gl475/88eeagf2DnWWQCXjz
	 I18zw3VaoVQoWSWeQmabL3EJ6Vk0fhKErlI47X/NqEH9meZFttimiUiwS1xIgicrWeSHu
	 7C71rPw8HA2IF8SkTsF+y5PbrRMOhsR6rnmKzXTAoZby4lmBPZ2nWy9xrA8hEC0YlAUe0
	 6nZpLJI96Wawcy/nEsSuxO9jMewCdEKQidyoYZiBZLC4TWE7RtfIC2kyZnC17FlCqkEX6
	 G+2YM/oqVr37/MoerNfxvWPMKOaWJVVHuFKbCqQYRe0lMkYkrzQtvW25X1sluDqn15g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB3E606A31F
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681e3bfaee2so4444241d50.0
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=Wwz7pKV+b6Ript6CK+5LrEJaPCqhaF0TeRzbnXZg4I1UhjXNqHFJ+KjpoyLcE0eU0z
         fF6rT2tEcAbGUMRYgFvN1wFZUnklNlTmgN8ymlmc7pPCYBTD+dOr7F0M0gKSIsenIHbe
         WSpvV449vjAPau+1iJ3fs8X1KbZe3LBAq/9GKvTnZaZLOUyv4ZkrywTPoImxgjIxGSPG
         sIFAesarPU00fH4uUpADOlmgRkAvlxVcGm+YOlHRmdu93E0ByHZvshQiQIvbSXomnbly
         xQUJb78hGnFRNdeAC2GkS8VIPT68G/HwIW6yKQjqgaF+1xhiXu0UeX/1+Elt/u5f/YMK
         3oDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=fecfhpSqzkna3y4OYTN3Fitf08zOJ0Cd6JvEpu9HJT4=;
        b=anqikIKZu7Ju4Povcx5K3XgrGRUxjqrLHGpz/5IdGUBkgCeSCySvofxvxtx+5iJu+s
         18lP8AwL9jnSE+Xo6XzFzvHRGbCLpCAmD6V6kj7pv7bxwtN5bRA/Y+Hc0hIomdcf9LO+
         EqDgcDcRBtisvqRLA3sfHUyqY8D7Rh5MDi0ev/2ME3wF/qVv5DanecgNSO9XXH6zWsl8
         AGJmN8FjJcwOaiLXj0t2V3gQTB1Jazj7tLtMGA7S0DE9oWUUN3whVIQgFNIab11KDbcp
         gZR59Wno8EewLdE2OOnaBda8g7skUPJV2ZLgWF5Dlav1fF8wz/wPY2RuGZuAjmotdnuW
         cveQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=fjO4U7xkC2x29GFfdQCq/vsIwG+tNzEidXrp45Cr0lsZR39QhJXzbhxgVboxo0coPd
         gUtP3vLh+UXQ57IsUVNzoSz4vJU5dyeWLPyhuCAf8YLTjZ9HrGwE+ihdSxRxU15NzFnw
         /IqfC7uW4hPDE2r4EHJNR3nU+MOU+QOBDKmmvujsbeGlROoPzd56+E+tRdKPWDzeBw/s
         yUoEpOzFFpgZaR/vre+K36mXrSADp2z4SP8ohK/fIP47q836og0Su3GVSfBNBisu3fe3
         cyr2aJ0QmtX6u7nQm3tsp6hLkOCq32je7dzlQJyJPtEZixcUaLfzXJlWRMrWGQhf7gRG
         Efrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=ROvi606LOFt9LOSIh08zNUpSKxElNY+Ia2L/XFj69ktuakpKTaHI6P41pakccm3HMF
         d+2BaiMXW9LV3jYLdjYSDKxMvRaFzYfQS3/a/LEYf0oRrA1hJERAU1UmJg2BCQI/GvqM
         zhzYKJ9ql/5ZAio6Axc9+NAxhU+chvNkEvxmxzFdaEZ+7/cx4szuzMKP7vhES/UOL2Y3
         TErGh24nfbwaQlq21munPaMNnti2yUMTQ7cLoChhlmsyfyU4fMic+UbEwEJFIAhiEXeO
         qiFXG5TqiG8d5mfiTfhTVkwXWFtvzJ+2vgcvrdlRK+QF0QVZTzLyDD/mhWG+WxDEPE8B
         Rf2w==
X-Forwarded-Encrypted: i=1; AL+hErFYZLF9Z0LV1F5UJ0P2oFaES8FTjWYGYzGdlzdVDUO4XPvmRqiGrV/R608XItyXWM4qvJ54sVZdiSrZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFUgqUqAywegE13bM+wo6QazbxdZyMK+vuFi9FAb/Sj8tn0+mUj
	rpmJhGratFArDna8zaWTkCkJdVfs5ScHtOnFctudBLJScGE+dCQ6bol+DxbHB1ZP5pZ70e6xdD8
	a+jgWcZG0lOKf5hMYGaor+Jur5J/3UJs=
X-Gm-Gg: AZFdTZeVNYpPh3fm0mFSy6qrqVvDpeNyOuU+Y9GBXfb/vC8/xrzw4LMKHVjP52arieq
	ld7Q5dYvEf9IZ2K4QL7zB9BzeVpZa3E89SegZhRjU/5RfjLPrdqqCjtM7AymNDSejTbw0J2cHb7
	25pQHSrQ5fofuSU/1XX6zmhvOZnve6dV4Wae7v0F9qDEi5SewrEMKwd5wg6WVLE+cxLn2Urhpco
	ctJjyrz4ifTlYGkB4bOBya9gxHCkA3srKIVmdg6kBu1ysRoUfKQdwUm0XwPmFDGjPfzhmiLZSly
	qFUIQKLvjUe+L6D3oPq4ysuMUnJVLaQvMnh5dv5uYkpTxkNcC/K4rmUzxTMYXHfxNk1kZVR1pmy
	/jbLWFO1hVHIHpcsWOq79vudhlpiHIkolTPrPO/94Xko57nhkbecNa/9t7i8ECSoAIZG9KRPBa+
	gEvsI2RLIpC45FESCyIW/mR6N897mmBjBf650TqmO0r9EEkFRok+MPYScpKWOcXSWG73x2yvD0f
	FTAhli+8KqlDyqh55UOdmeySmVoxfwSNVx0cX5QUhT8loEyTNiJjNcyfy7xDQ==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
