Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=cahqa/h6SdK0VpZiIZuC7VfPHQ4D4HvzZ1Ta+0FKHiuMiqC5mSuinGtbTlDxJ9ynMC/m
	 jg101aAeYgArlLanWJ/217KsqWW3bKlgmpNq9e7eNoMZrfQD0RA9BkujVQRnvbJbB3iTr
	 JvDBzVJp65k+4zCinI8FBGOYgxAljv+/xLIy1xNe1aMeU5ectzdvxJpFwpgFHKltmX41J
	 hxVbJAlfEojn1zRQ874hONN9kqmv++EjEAuITinwt9+oWYF3QV1j7J5+0e6xeqWMXO+x6
	 4cip8cg0P8gJMiripnSmHpzXNj03UR/v7MuIjGHYugJMkyau8ETBba3EWdczgUQoTMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=ju6/Go/V+X7gPJ8QXm9oD89FFoh4533/GLMpFfmO3QB8uvKCp0MSaaS/lSCSSSbnutD4
	 RDh0fRkt1skThtlMTwHT1k7KYNAxHrwmdRNyeOoBJ0nbiSOqXFveQ2KKVhtXLctgqc7sL
	 3uPVYNud9s2OSstxC3Nlf3uxzprzWnLZ2py+kX0kf6R29FLgOjW4EiNEHPJFeIMCmq6WB
	 p+hpsMA1bO+ZtfmvOypHFiQJKHDm/dvkOsPYxkVnIkv00FUQop3ePhCdSxYy8Np72j+Ph
	 VmTLirDCQcTlnlmmP68V+llV3c9aJWrVQ8I55RofOH/HnFFBP5Ct6AKlHGS4VSJKoxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C140C606A32F
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C140C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so941908a12.2
        for <linux-mips@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=b1t25JhweFUHVURnASW/W2Fu9ljVjczdzBy9loqfbT6oY9MRBn5uXH4w+aawJC7pW1
         qFpsLUDZ7qFk/tMXSnOTNsmwOofDsFtoqPuo0PRnVrcQqRBvxG8pc3trNyPCT1T5gn0t
         kwfoZ2MlXZdYTCgFWTCv85ynHZI5aqqf0mlvVmmg5T6m6VOSLCOPGSJoUPr5QhrV4IbY
         3t3J2qpQ6aDyzrnmQGUHJgJJayhhafTpwfdCoZMLPTzTooeZ6wbiK9T3+iIZWy9SRkbL
         2FGxIwmsw9v7/WNLwDHzUvzXzC3Q8XhbTpCQgxivjdg52TeWvGQapC4T+UXfUlF45j3k
         RE+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=EFb2Tq1VTbuzwE86mYCzxOmk018C7Q0vkh8jqZJrq7k=;
        b=SFDqL0Eh1X/EDKiHQlF+Bmd1GezSTlqgS/RG235OxjGovHjp9ce69xTfFc/jww+qfW
         a30X4NL1GxKmuBULKxMhDrE9QSYxIvh51oaN256ERxjV3R1hEP9WbaOlb6Wgdy+gUE2s
         Bi5Baeaij3lbyy5BkDD4z9EE79BY1iiyu8NDJEz4avY7JmlfN/lIdXtBIZjLcMsa4uh8
         4tFkUwVmtl30IpOny04uNH5y2Y3oWHR/4yguCfkmnq6COcVkP5n2m/cXmv05DiaBC0Gw
         K7MPmRW27HPHbpZ3iloUIblEnm3kUjlTd4JnLnu2QtQD0+ogYRK6Hga0QvW+NN9Oisjb
         TXaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=oSoFN5IZsDQqkGRCYOOowjjh0Sg1nYgcxBEpxVyOx64DqlCEHDb+68uR+rYSfOXJQi
         sqXBAO9N47Dhxre9rmePjDpRWSS6XGweWLfBdp1S3J5giTgN3WIwzFcGvWNHAsFQTKtl
         YGvnGSeWWRAHgxaR12OFL1fmh+VTDUVZ0DfZBVAUEdAnJ2ZvhVkp/XJ0zwUjCFnce+aG
         L8/XYxG2jaxYAWNQUlu7qZoOgE/Y2QtNG2XrKV0FNE7an6kFRS7XJ2qdbsRl80gMLPGF
         tChb6fnFNfly1FfmbKRujwOvZleTOPTOwRPJWtT7xYpOpkDw8/i0LU8KryoEORzMOgbf
         g2vg==
X-Forwarded-Encrypted: i=1; AL+hErGnLpiZnkOsHCobD6vp9nIDrM1JgM1b8epUW30oge9mthL+jWLOlRkaPwx5Y7ZbGMM1XGBXGEx++4BA@vger.kernel.org
X-Gm-Message-State: AB4q+uE+3bauKhA1ITuRBj8XrtutBLR0LDpcqeLWYqgk5IwMYOi2qAsM
	bJnX11gwtYWKqq5H3ZCnH0ANWG1CDc7+DbhCBge8xOYrUfSrVOGtsWCG1xgAxX6u8+5/IszmhXJ
	RC+Npl0LYZ+5GCo4U+OOyriNylQqv74iox4bRrm2HLQ==
X-Gm-Gg: AZFdTZdbd+5b+wF+wwf4HEXl7Y74jfQfOnWulKz/73+a35okS8MI7d3QKqZP8ZIqmeR
	p9s8hrn7+OyFCq1GAEqBK3n3rYIQMS9TKqqPPOGom0cU5QWNsfHtuEFGQI43uln/Sgdb0SjW9Ch
	OzZe/xEQdLKl8RAbXr0pAbhugkkLWuNxrzr27wnAvKmzT3l2UurZ4fg3nMU1O4rMLYGm6UGydPf
	9w2KZr643AVYahA9svF3iZ2kegAWbXCcmakhbcp+erWUzF7nqOVESHQflyxNVvr4NDdlz9Lmlw0
	1OENJCZS0uGOPfuDKrKce9TZSYPmHPjbaCHJvRtnXy7gc28hPAYbs6mpHK0LvKFrE9/ZgCzHoZ3
	k+o+cYz/NZQUtbz6O+FXDJNxYRglD3dSi1DzOtxdjHovIH4CY7RERy2Wlq2SXOm5jvyQwQRnYcE
	Sop46OpVNYau05yP6tWafzgG2trUNAFcq/RMaFmwmHCpzMTHpz0NTAwAbKuwVc3ZViLDtqIUi+/
	jRsq6s=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
