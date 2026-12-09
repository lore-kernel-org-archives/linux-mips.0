Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817877;
	b=E/n04/KJ/gsN9rls7xy3Vy+Qnv4y9V9EMq9kRF+unMoKLWxzbxVmtpN1UQmJ9ph+JAyq
	 MuoiI6elWTUlo2ljmYwQYjyFoJ2FYdOPn4/7zhg5XhXRizG4BWe0legWZnmVKEOH6ikuf
	 +KGJrLBs7xt8f+RCFmr2cXEEx4bLZBVdc7jWXEtoNY2ftJMdII0yfro2Ydr3SMYua6EhI
	 cdVlqshpUX/aXmUJ5sc4SvoeT6S9xKvsu9P8iVpGrmMaZBr19tFMBO0X+0NpEW4QhUCIZ
	 oBpCs/9h9ROnf8EViZSL2f2NrpsxmG8K8lc29HjfxS1XNfxA6F7XvmcZruYG8XiK7fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=09O1jtClB8XkCZGj55FbLoD3eDoRKpElaPJdPMGlTWgMMH5kfk+lugbhazqRyRW5A1Nb
	 gLeX9GYE0C2HPbxnIl8j/MFMG5RoHXJbFzDMiSoqAjETfKwfP7EJx08gS/yKWIlynW/Li
	 EWFFOEJtENnlLkSyQY4SzR08oTofGd/yTEzgKttkankx6K+R4OHs/3EKn36gAW9ookpZH
	 dozyFghi0nz07pgeqaVyvBhTOMwgPf0BynTahiR7Tfhzh6ZEX0rs67FwOcGBsigYj6nWb
	 N8jgKHb759PwsLYIFytC5yO0VJeG4okBILsBqRm0+MyCIyxqIAFgiHMN/DgeK6FcEeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776D606A681
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6776D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4546555e9.0
        for <linux-mips@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=Jl3r+OaSOvZvCGeX01gY9E73ryS9IxXeDb99wliScK9COehpYdqx/rjn3yw3jBIvQI
         BsvnZxZk0H52bxuO4fRZndq7LrkeTggsnqRKzk5VRFQQ4L7kvrtLYRBu/OBeMNU9DibW
         Khyu4jSDQw1E4JFzKMbuR7psCdAACjSAnT6igIRil3kZP1P1N1+GUIMCpgXlxuhjEqIR
         WCOlNW7ngo5hSXcRQtUvaJ/K35QYHNmNmYMMglsT59xABKgc3VpYSihX3VkbnSVd9Nmn
         5H28HysiiFdrS7YUKlH6IYjSoGAHDXajsv9GWn+Gkxyf8E1Y7gDzp7W0ONcMu7fNGXNH
         gjWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=LE2h0U9YYHj4MWFC7MG4V1UIGlBXh2MTmRJe/0ChpwY=;
        b=QUa5diRcHvMGtXwzezPYwAGHttnv8m3HgkdB4xBw+pi3MA+4fBLIDgsBLyCWBKASWP
         P+atrSzQJhN4+D4yr0q/Uh/kVq2vZZp4Sa2c803LhWKq0Jv8jftLQPOkxK1CEdsP5oMn
         ZGjiR1aXPi3YO9/KauFquErmNXKPqGH03Lgf0RKn0WxWmsLzANwzVgWFEwgUV5yrZbY1
         6DzNDS9wRyDMgQ13BKrtBhd7GDwXUBjc5vWZkpc2ZLLK02oNIMH0nTUiH/bjZnU5wus6
         9EXPlOet/iB6R2sawTLd4lrhVvThb4uvzllTjYpEkecwTGBpC2fzx9MF2CaQ+PGUU0v1
         6nTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=UCcpjeCqeiyX9H7fyEWYeDQQIVSyWNJDuyH00Onw3/Vcr+wk4lCH4UVkvgXH+d8ipP
         yS3m6EXa4rmaf8164f3vMgqGXOqMT7qDoXHWSmtsuv6f8G/c2ltup4Ay/+zatp220PVL
         CQO7jRasCKU52shZ0SDMEt19T+r3Fy0aF1u6KrRSPEOtxW56VNW4mIFZ9bn/RDVd1MI1
         NuCAMkQzuWGYZTN7P5rw39Wmw+fCWIRk5x452S09pQN0/ZtZnheSSUxdSWbIpDSZTY8h
         qONthwqxNz7npDl906hnfYGsh2lt/jC/D9kfuR0IslXDsIgMGlDQ+fW6wTp6zwoN5ctd
         elVg==
X-Forwarded-Encrypted: i=1; AL+hErH9qGgep96gUDMm7FNfnq/V7ojZShiO4iYhiMmetulujGfJZbiSTNSZolSpYuYGh86AwlbHt1XNfw5b@vger.kernel.org
X-Gm-Message-State: APuU4Z/PUHuHqTWoY7aKK+RF0THkxFlsYqChRhbv1ryfql8/S6Wk6ZX/
	yXaXCykHeP+jI+FuKd0848DecOc8q5yU4mdlPiTmb62hnb9eo8lw1wjluNRWWFAt0pbH28U6u1Q
	HHK0BddSxF6XrtlIMTMbq7pCowgi+Bipk/NxM1v7rVA==
X-Gm-Gg: AZFdTZduiYZSfL7qEnbv9jiQA92h3eykr6iyw5wrOwO/UVsDxLmKIb1xWSBkru7ZteA
	A5a3RtMAzWWU3KR8Lwd24vv+LQHjXqudJbieGjrUeIzLg7z1mWJOV+W43sL4nhUttnnrB/whJzF
	E80Y9m2tVt1Qu9y4rwTibY1yUUj95BRM/Hnatu2QGUKNEyjSeTDHxgHIkZmj9fB3jGxpTYK5mId
	QPKNtaHX3Dcd4kawIPYwQltyB5XNngiSSP5eeY/pm5j7rytKgG4ZtZbO+FuFp7MdZOFEqKgwE6F
	osqwSbIDmV0W3K3GJeWFgzhsvOTR4rNtPnwp6m9eLSsmP+zXO2l1khkgtJBAEZCMe2sl/iYQQDO
	UITeBD58A+PfTIQIvfpU2FYSHx+Ri9Q4fNV+h/er4Sjikb5y2vNfccRJfyeBcdixkhvoVafBAGB
	8P6xeOufNT7YVYdfgagt186NR44/WVYywpaavpNRycexBOwQ4xMjxh1L4xZFa/xjGRFLsxmPO8O
	ZQefQ==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
