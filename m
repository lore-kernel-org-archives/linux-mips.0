Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817821;
	b=nIC198zkuj4TnGGxbn+pbXPPYmafPM03A1E34tsX6w4X1I1274elNdP6B5TD0dmfhK4P
	 3uGJYbi7Dawvq/iNAqavYEXh4Gx7UMeHMOXMidb7+mUttJI1VpJH/d+E6M7n8AK7VL8w4
	 zpBzRdtSGu06sGqfBMqIg+i6vjnTmLI7q7NpbY5TDsG9m9MlrRREOKu0d/mvqFlplOpJd
	 0iy9DV3jL9lzrzIg/HgAeZQZKs0hP9/NXyRdAOUlE3sv0tg7bN2JSwAkgHlXtgUi4LrOo
	 jKGJuS7kh0PtdrhUFreuyEou2UaCXYxH/IakYvwMVmUtV3+1MMz0MyvBK34m7zmAwAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=AVKkPPOQdM+QFNUCzVZan3tY/o/ediRh1Nq5NKcMpO2maQTQErnc4gL0q7YkmpHkXAcg
	 4rUb3InabZc4CtltNqRb36KztDd3HqmM3m5PLzOjONJB6njOGpPHpqp95UCivtP+4zOJB
	 HxS14K8g+2t0H3UUhWYMUz5+ajLqXqBeZP26ozOAPlu/pbxWOv+I/I10kKeGhXKMEjgPs
	 nFKPy1pWSwZ81NlGj/wNCo7FFErpdwgVUl7MrI6IrvD815fwuhW1tl/592uGgPaxzWQr+
	 4V1qAnyRdu8Ynnp50f6j+pOoC5eteqQ52zUvooyPSW17JJjlXIfnr4YGrYEAHluU2PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FB8606A695
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FB8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so622531f8f.1
        for <linux-mips@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=dHGPqvm2PXZHlulELagHP9P3XTwODh+6xliQxYNzEngSIsaP0ZrlZ0oBCYDq8pTvmT
         XE7Bsqp/93P4cS4Fprpvki3UtJpwm4k4tx7Zzgl1hrHS3z1txvkwD7a9/XzGzqqsGm7d
         sxpIWMiaJ62qJ4mbdtrtIQIRDfQfLOKF6rBPSUhnVU6qbpDlr2vveI/5Py5Vks8x4rY0
         hpyHxzG7+sguF7Ix5Orp1/WerG8+LJ3tNletgpWIG4gBXV8jj9jx1yR6zd/pOj8UuOCF
         Uj6OufXFbC4neWWuicpmQ8CHgQOhhSMahampGeAb0TKtcFXaad5yeeTsAaAQ9nPFkBb4
         iXFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=gj3i+k8TM72m9aj1Gq45Ayjw5glSVu2YtG98eeDy0Rw=;
        b=Wl0rwGnS2xaz8RYTDb2tWvJN5MefQ6xaa4yVz09+rzNqGY9HC69zkkJxYvkzpjnpqI
         MFApV5mh+HOhoRYer8nuOJmepHAjrXM4Pzol7rC7N1XGho4DclwGvYT2ZP780WGGypLz
         Fjp77X5Ct5K6kmdDZdCfhH5mAcIBY78Ya8zgW15fHKqzPH77wU5sjY+TO8NeT0gjqcrl
         L764AmZadCjQ5c80qaCN6CVKSAgT5MD6dKOR4MMOJPpH8RwNIMOeBUIe8OQ5Vs5SyPFQ
         PX83mnN7Locw5pzgUTEiJdZrZPwnSmC7imTyBZzgJvcoFgbUA36tVeX9PxDm36CtqUs9
         O3Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=ndYbtZTPLLjN42USIqzacwY8ETncPoNpx3fgmMSXuZ9QmZ8WN9a7z9ZHYCCC752PR/
         MCR20keOAFGOiCbBJ6okpPm3NaIb8y2otYrn2Tpw8ewGvvmAMSMGDx8Br4Q13VF2xdP+
         eo9XVn0n4KN8MhkJtvWH/yQO/4HJm9pR2AHsbjN8E8kFH59WI0w9OwkhoRIylx1hhf0s
         A7E2sQ3Qrs7e2i61sDqLxBUkicTFFLR7ELhgIB/J4bGNgSTIYQ/hzuya0gWx8N/NiXUo
         ZB7h7ny+cdTQ19jdBgw0UvhulQ5vMbLk43UPhC8tC12GPAgUZ2cqwEAF0jHA+dDBc12A
         DgBA==
X-Forwarded-Encrypted: i=1; AL+hErF/CBElula3POEQLKg281K2faivz2P9M43D34bSdr5QyTziAKKT4YgdL7Dy/2FQZkKUkcsxBaTpyit4@vger.kernel.org
X-Gm-Message-State: AB4q+uGVyjDDAG/VgnCzIm2WORM2louZZdqiWlKHHqzrdZyhDZCiK+d4
	avqL+RR2YKmBRAuvTyQugFJVm6DTULsycKkJ4XVPO5jd7dDSL3E1+ixIQAbJ8wt/IpzxlgxQ3XO
	256ptM1tEDfYlPYY+FbtAYdr+PRlWOLnYDtQfw++dKQ==
X-Gm-Gg: AZFdTZcB6/KElbnohzfHJDYjHGP7dcpEktLcZIEJARvogW4b/Bpy67xuSUu5ylrz3Z7
	92wPMbLKHR+3aO6YI1Vk9m0iREuBX81bq8Iv/iWovzhWDBNGXSCc219HHpgcq++zeekpLmqFGAG
	KsZ3Eq6W3RHrmri+N3/ZrMUmuKjkoLh/Zrz6aZkZ2TMo1e/gx6SK9gyC7Dogt+QNzKF6Fg+5Dc9
	61+BikOparKgf8u2b6+QUqaXjVS6EGH/4sg9Om3tecdGluIUZOFzgAmcenK2TTR/+/P7Nrsx6Jt
	jrmkY2SPmFEAM1HHw8y1TMSDi7nvT2MQMHTZgxh9nNBxOXxWQzubjQc2W/KrthpiC9M4LNHKYKa
	Ohgrv972V8OoeFHsl1FZK4MeWFIhXig/fYY3kAt6hWrHmyq9YcYCnnvWqlhwIOMeYmo5nFrPdt/
	C+URZZmfbtP/BX17mzgaaFLByIUHllVJeu99sa120432AlCbjhegPlslz9
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
 callbacks to match their hotplug states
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
