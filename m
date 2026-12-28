Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450881;
	b=ygrkWvRBkekKatila3DG38CdDFJ5PwoItSpR9GuCuPRbMTp0yLU1G3JF1jVaSMG7pB0b
	 ytsv0rVW9TclquPBkfjwNg+SJopp25vd17UERaZT5mzhueXN+nDEUJZDINfdrW6cZGlb7
	 NFpQ+/u52tgPbkEEtACpO7MtOun5fv85K+AsnQC7N1kDWxBhpBvfeujCE7aLRbw/0UT2C
	 mV8wlA0bqKQeHH0Jj5jChDWnf6MYA6Rgdpdvz9PYX0u8MWszgjL4MftOfwNW1Ij8gnzuI
	 h924vsd+bOGT86cu2mmk+2hOVFI+Oppej3pBViwy+K3X90VdM6k9iZGyNQycsU5NEtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
	b=pKvcXm6pueSpqV5CyJdckJZ47e4LwNy3qKa33+YEdxhimwO3NQMi7CNQGpCfzlY1lJGr
	 Wh5HY8Q0zEh2Zn4uCn8zYdlltNAA2SJ2f4MTJViDvRAPyOrh7OFWorhyiHjP2GAi0xlPg
	 LeMLqOegzPSncgrjNAyDLYoK33ycrBZ83zERHuiziaPsUp4jq1c6ejWxzfNZPr3/R6pU9
	 AY1ktj9BccMAZp3nJJf2C9zFQJlGwaQwpIDECb6e5l9zz/7xE3z4AxCcB+WL9vdykWFrB
	 XjD0VhmQvD00oHJf3g1M78RJqDBeab/sQTpcEeXBUUTfDOo+mv3I+RIv8P3Hp1tTlmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D64606A699
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D64606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681fb6eadedso3197706d50.2
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 01:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450880; cv=none;
        d=google.com; s=arc-20260327;
        b=n/RvEuDiP73Ubqcrcu1haxCQNTgOe20kf+1PIedJgbfjlkAfo3lAFNfpcNnJaliR5J
         faNxBiixOu06aiK2/26frk+VtzgMLIAZOITxZtekP7oVAztCqEd933PhL7Pf2hRiTLag
         rhv4eQFuwXnhEqNz+iOk8Fhc4QcI6gcNVGm4JcPamzjNLkiJATFj7LOS9Km31qBDYH09
         hQpKKPz24GW9K3lmJdwkXhmR3Vr4/WY1l7TPUGpgVwqHnoWji8nlSG2KhYquO70eKg3e
         gWn5khYCakymKyEL7tEr05Q9VrrhUpGLvrrgyziiE/qqT/zFpnA2rHaD9KakUmpkNXAs
         GC4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        fh=79CAdzS/bFazubNI/Tu0iRqB3sVXFYASLc1xPiQlgUI=;
        b=kpMih+jDTwx2X8qsrtg73H8ep+v9HLDzQ+s4ifDkxh8gaesOFDwljGoMawlFy3RvIj
         s6YaZyW2vpH0eYFQ3j0cfodYs0KzClaE6fl5nq8kEuJp9lq2SjUM4iD/GAjlqBmY0OmL
         YJXYaH0Dp4jYCrwZ7Pi84VSbcFdQY04RTqSmMUkAIkVmDJ4anYUI7AQW58glXXa5CdML
         OR0vpMdjy6JMfcpV1OYzzt6lV63R10hMMeT/vqYJe7ewRDZrlc+4LshkzAMEREWI2E4b
         tCTZUVx75Onv5jSDEoOyoOygN3Hfyt9WWobAxqflwkgtaS1QRW1roc6p3pGKbiDzw5xU
         Hd4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450880; x=1799055680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=LHxqNFCp9JcgCcpXwb31bsPjiOQt+B4KiREq09Lz3ggloz1OVTqWeevZ8tlBUYBZVm
         gcg9OFgmzfKs74sJXHKW3Rf238VlFLHljZ8VkskaeFWM9s+GyWiz08cK6I3uBsXJaLmm
         aQ7TLbTS5/nm7MaMfM2L5N8v7MDyX3cnBj2iO455ViLaZ9OOA/6v0OhsgERFHWBJgXv7
         1jtFrY289BY3LQUox4s1YKBYvU2JxjB86oYQnbBKvOx+Mcj7iK5zpR3IvaxVucrE1XNC
         SXvZko9hmXdwY2JqjIw6Lx08bL74hTVeSDSZ6QQUzfaxXz7eogRUPYhxFgbi09wdy/VJ
         iBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450880; x=1799055680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=i3VoeEuRtfkO1+5a9joTg8Pw5v7taCuvZGb48B9U1qqSbayEvnIy90Tv3sLwibBnpS
         LkadT60mQ3QjyPrYG/PVQhqRq0XdDB5jobcAXdRbc1PyQJDGfoTyhWUmRX1I5AVbT99D
         Xp6vzvxe73sVL4uwc/bkP85g0bLemvc6bgt3o88/3qlcDVwmEvh6S5g5+pXbsMFdtwDG
         Dbyk8mBd81qSgJaG7u22f2M9T07uHgLCCJkc9Rkyn8qbX0mJEqXQX66pO5QS0f/Ds1Vl
         IV082ms7xULYAI4y9ZgOFsOoeq6U0jJ0fPCbiT6jcJrJq9HPp98LK48siyLNcyqYVcz5
         tpWw==
X-Forwarded-Encrypted: i=1; AL+hErHMdArBKiy+j9YgZAFvtheYlyAbU0muvHJSrqm/jI+Syyckpy06fyLyPGjYZo6dXQdk11qowrpZi413@vger.kernel.org
X-Gm-Message-State: AB4q+uF9C9hunRoJOjgIEbwaBW5WPKTxtoGXHhIXTa13i0Xs7vUwEyLN
	I4TmJM4+/G1G0scGBofP+heaar8qbbySr9psVRfxXRm0xqyHk1sZIZDwcXHLwfR0SfsK0aKBkCX
	2siJemErp83Ji4GwbkgXbzNKLkF+Gw2g=
X-Gm-Gg: AZFdTZeBV6CZW2Te2Tza/vDq7XcyUBadVMwLI49KylyQQAB7N69ib+q9dlzpmpvDKUh
	pvpag0nvBEou1EK0hXV+NogZZZAQhN/bGbJC9btPaCeWGcOzKqWHBACm2D/Z4gSxL/vNh4dLN0i
	lGC5RPcKLQRsaaa2Kt9TNnvwvDP8NHI2fuzJyJdyrCd1Vckjik0+MXpS12CpTeLXmoXu/dbh8YV
	ln/oLWWbVDQJ01q6tZeoxwaR3Iw+jeVlp+3+MrkHTqzumuX9xxOPggxo/Oxf2W6m9djeEVe1igq
	qBDhyj3fM8UPCmHH7ghJtcGThFdiVQEB3jf6K4SU8gWk6n9tVP9OuoMOz1g0kgqFdEkgddZnptp
	n5pk5nhW3SGLpxd0allfCvI2HMbC+iX75CTHzpDhRu2mfulD6esqFiGr/JQysWrqSTWUnqLzlwT
	AzqbLLDzcEazIAKPbpfktqn2BdpdXY7cZoQMVuTlt3A2asouL83hX0Ib6py8rw2K/B2jvnwaS5h
	HucGlH+dATLhkLDOS9QmBH4yljAbCDZPxpjNU2DIJZ4IcPD/+TBYYjFcHkBsw==
X-Received: by 2002:a05:690e:1201:b0:682:5676:52be with SMTP id
 956f58d0204a3-68256766245mr1598495d50.0.1798450879684; Mon, 28 Dec 2026
 01:41:19 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:41:08 +0100
X-Gm-Features: Aa3M54oP9eXWkfPrjM6pDlfEqyWbMYdC6mL6Y56Lc8VXCAy8v5idQqP1l4_ipb0
Message-ID: <CAOiHx=nqp=z7capdjDJD38A5ZpA+XfOP6+0E+NpY2eFW2A4Kgg@mail.gmail.com>
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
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
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Paul Burton <paulburton@kernel.org>, 
	Kevin Cernekee <cernekee@gmail.com>, stable+noautosel@kernel.org, 
	Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Justin Chen <justin.chen@broadcom.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	James Hogan <jhogan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, nice work!

On Thu, Dec 24, 2026 at 7:45=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> Hello all,
>
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
>
> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
>
>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
>
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).
>
>    # Raw spinlocks
>    mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
>    MIPS: module: make dbe_lock a raw spinlock                           *
>    MIPS: sysrq: make show_lock a raw spinlock                           *
>    MIPS: perf: convert pmuint_rwlock to a raw spinlock
>    MIPS: BMIPS: make ipi_lock a raw spinlock
>    MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>    MIPS: lantiq: irq: fix irq_set_handler API misuse
>    MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>    MIPS: lantiq: irq: fix trigger type handling of external interrupts
>    MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
>    MIPS: Alchemy: make the BCSR locks raw spinlocks
>    irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
>    pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
>
>    # Atomic context fixes
>    MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
>    MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
>    MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
>    MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
>    MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
>    MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
>    MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
>
>    # IRQ threading fixes
>    MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREA=
D
>    MIPS: SNI: fix the ISA cascade interrupts with forced threading
>    MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>    MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>    MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREA=
D
>    MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
>    irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
>
>    # KVM
>    MIPS: KVM: free GPA page tables with free_page()
>    MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>    MIPS: KVM: handle pending work before entering the guest
>    MIPS: KVM: allocate the wired guest TLB array at vCPU creation
>
>    # Config
>    MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
>    MIPS: Allow to enable PREEMPT_RT                                     *
>
> Note about the first patch: it comes from Vladimir Kondratiev's
> series [0]. It is here to make sure the series is standalone and we can
> discuss patches needed for PREEMPT_RT easily, as this one is key.
>
> My testing was done with more patches than that:
>  - some fixes on gpio-nomadik [1], the platform's GPIO controller.
>  - MIPS hotplug fixes, to be sent soon.
>  - MACB patches to improve IRQ management, to be sent soon.
>
> [0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688=
f@mobileye.com/
> [1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369=
c3@bootlin.com/
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

I have one fix for PREEMPT=3Dy I did while testing BMIPS, which I didn't
submit because I never got it fully working:
https://github.com/KanjiMonster/linux/commit/98098aabd43a3a05e192de4908ceb8=
ebd6505389
("MIPS: r4kcache: use raw_current_cpu_data instead of
current_cpu_data").

Disclamer: I didn't check if this is the correct fix, just that it
makes the errors go away from the kernel output.

I'll give the series a test later to check if BMIPS now works stable
with PREEMPT (it used to start to log "scheduling while atomic"
warnings, then eventually bug out and reset after a few minutes).

Best regards,
Jonas
