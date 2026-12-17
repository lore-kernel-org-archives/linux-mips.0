Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480519;
	b=iXKsVYWq54j3qKMopszd721X2cKJYBbI46XYPKfGJXmf94J+gHMopHSgJiffShCAPvVz
	 k35BMUQjBz3qVQmB15mUkKaNTzIGNXW1jCmgEO3RaUA/oBmwT/fenZFLD8Gm1fySF1+uD
	 Z06g/y7vES16HQ6wJCmvDoR07ljVS1o7tMaOYYGr1s69rbrRZV2bomKQ79PuQ8nbU+3j7
	 lguF1RfrqSaKtserbD/0Ke7rf0uLKHh6ATbOsPbZTm45qtd50Csa9kXpX8T3+CM1n8BIf
	 eLink2R6dja81pYw4p+4t8n3h+k6/MwY8EhTDx9yaAIj6x2nzLXjCnmtZxzh1wTZ/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
	b=UU/KAj5hHg/0UfEoVtDKBIjI+HeIgiMygFWd+v6yDaqzRXLCtAdQ/oPmh5Q/R/uvb+8Q
	 8Ofn7785LaQyCBbte+YmaB1ZoAIa++4ZF5ubzrF7s4OtalOLFg/olrEh01ZVf8af9b/jB
	 Zy/dX77blO2SoB1vQ3kve8vUj3VyIuGZtAMhgbnVtO9gGrrB/APYHGVSZB0q+eV2awcbE
	 tw+l45m3hkrevm61FCc2pylJRU6kcbsS399OismVSx5O+UkwxZv6d+NSPhWOdBEM+39tG
	 tfP4J+9fsTq2TLUDzLk1dvZg+X5ex8ePU+VrBbmgYbsYUhRGvkeHBpIzaa2OkIgCqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B07606A321
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 04:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so297844c88.0
        for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 20:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480518; x=1798085318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=BeiKpsp5HSauGM6h7gGuLaMZsiI+Tf0VseqVgBCywc6+XZTUCEgEvTzDfIExAxKO6K
         eyWWd5alAJ3JaQ49MtIVDsPnnZsEXYfodiBxBwEh71JR9tjBPfe873sQIeCEQMTdID5P
         4R6sckbbamJWu93akH+TdLQXSB0OcwxUrI9vtkbFdNTBe3SyJ5jtODup+3ajjbnnxpDs
         Cuc6eilDO7cZShFT/rABbdxkXya5dn0Fa0k1BK7toCYBbCpWL9UBe/5cUjyPEXLdIl2X
         BoQDoqBdHQ0d8uCyk1aVVqRHd6//unO3xpwVQeiV7lu/b7DJbDKgdt7cOhYJOkIXDwsq
         YebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480518; x=1798085318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=UVyi9wnUlqMtj1x3ZCgK9ZmwWznRl2pCWcU+x+Gf2A3WsAlB/zGEMbfUZEqSLuhcyg
         AvEFglDTIPaz6hR3wX9RQQDbxL5Gq9+bfWoMASo5/i6OQywFzJ1F4v6JKTMRIKJ57m8O
         T7aGcmC8rgfb5eAwEVqoHvYX1WBZod7XMzLRtyxXpl3GL3oGW/XqvvqmOuXBpDFiAFTO
         D2Ws2xINU9PDBS/epn4mf7yKDNStrdDiadx7NVCCuZhPMADtOlzDPG4wNlL0zo554JsM
         tFjkBgUUWQ5T7p5aRQjlQkwPJB9BsSBmd6fCSYOd/k0BipFDarsyDpoix6E3rmwCMsJZ
         N62A==
X-Gm-Message-State: AB4q+uEgiHjev0Hol1VQ8XGd9LWMyNwj3zgy5AYUK8KpV2287EmZUMQt
	3kmHqH8gGw3A+i5tBaBRHaXLVWcsJWpgRXCq0yQVeNq/wg1uLdpnmY577FTfgg==
X-Gm-Gg: AZFdTZcY6RRyYbjXSAUYDxgdzjSQhh5ytG+zsvRGb+ByZdxy3YDXy9iJpqm5vM6zkv7
	jqA/aM3mj9Pz0gBfEjJ28+NUFd0FuM6jFjKz4fsRjo1XJVi2L2UqdIEplydjxvfDsV6uLXZU/2Z
	sgt23dfHA1Qr+swMrHsaXefx2o9LgQsA0RhsnOL3EQdCmuj3Pruy5Jqn00K98uNUjj7VBRTK+25
	Bml/Z4DPzYtcR8Nj0pm57Ak9rBuNwkQZqV1WE5cfAXUy94IPCRWqOwzcYUxKvdMcsp6bxypRCtS
	rkKXtZfuzGBrdUbV24p9WqX4pNtvKczRrD0MPoR0smFyhf9pYVQP8pk0SG/G8H48NfWjfyVQgre
	UMBdiadHDZh00gOZmHoJqjyK27I0LdF+ig8rzhQti5hKMidDfFl4DDbGYQwwpL6pk5k28Yqtuz/
	cKk88EWPb3CY8NM921MHjkRhJar391fjJWgIQ/FoPggBwVkTmXshe31RYwm7gcDS5DFr8NhX29L
	43F1qNyyMv4Ggzicf31gaGyPwMne+jJFk8bRrZhVdw78+iT7QieUFoEhKld3uEnoooar8gpG+zx
	+cOqE35lseCjEotLtazgdLtP0WoaAJEvwux4Xbyfv2fWsPzPYKbWmj5wfRw8Cf0nBwCQVkc6gwq
	lpcqBNmt1ioOQjFw2/6FmY5w0pVc6NLSS5X6IOrqbJNxD+Q==
X-Received: by 2002:a05:7022:b188:20b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1bc086fd46cmr514789c88.15.1797480517974;
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14807371c88.3.2026.12.16.20.08.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Message-ID: <98e7beaf-9bd2-4127-b015-3d96731fc71a@gmail.com>
Date: Wed, 16 Dec 2026 20:08:36 -0800
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] MIPS: SiByte: Add HW PMU support
To: linux-mips@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:PERFORMANCE EVENTS SUBSYSTEM" <linux-perf-users@vger.kernel.org>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>
References: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/16/2026 9:38 AM, Florian Fainelli wrote:
> This patch series resurrects the SiByte HW PMU support which used to be
> supported with oprofile but was later removed.
> 
> Changes in v3:
> 
> - Use boot_cpu_type() when identifying the SB1/SB1A PMU instead of
>    current_cpu_type(), avoiding a preemptible-context processor ID lookup.
> 
> Changes in v2:
> 
> • Preserve usercopy fault state during callchain unwinding. Save and
>    restore current->thread.cp0_baduaddr so faulting unwinder reads cannot
>    corrupt an interrupted usercopy’s recovery
> 
> • Balance PMU event initialization cleanup. Release resources exactly
>    once on initialization failure and install the destroy callback only on
>    success. Also check event type before rejecting unsupported attributes,
>    allowing unrelated events to fall back to another PMU
> 
> • Keep disabled PMU interrupts masked after EOI. Add an SB1 IRQ flow
>    wrapper that reapplies the mask when interrupt work disables the last
>    event; the generic CPU IRQ EOI would otherwise unmask IP7 again
> 
> • Fix a documentation heading underline in sb1-pmu.rst (Randy, sashiko)

Ping? Does this look good enough to be applied through the MIPS tree? 
Thanks!

> 
> Florian Fainelli (3):
>    MIPS: SiByte: Wire up the CPU interrupt controller
>    MIPS: perf: Add SB1 userspace callchain unwinding
>    MIPS: perf: Add SB1 and SB1A performance counter support
> 
>   Documentation/arch/mips/index.rst       |   1 +
>   Documentation/arch/mips/sb1-pmu.rst     | 162 ++++++++++
>   arch/mips/include/asm/mach-sibyte/irq.h |  10 +
>   arch/mips/kernel/perf_event.c           | 110 ++++++-
>   arch/mips/kernel/perf_event_mipsxx.c    | 397 ++++++++++++++++++++++--
>   arch/mips/sibyte/bcm1480/irq.c          |   7 +-
>   arch/mips/sibyte/sb1250/irq.c           |   3 +
>   include/linux/cpuhotplug.h              |   1 +
>   8 files changed, 666 insertions(+), 25 deletions(-)
>   create mode 100644 Documentation/arch/mips/sb1-pmu.rst
>   create mode 100644 arch/mips/include/asm/mach-sibyte/irq.h
> 

-- 
Florian

