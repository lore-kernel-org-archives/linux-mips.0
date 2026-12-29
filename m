Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=A9Vw5ft2MV2jMOiMUMfiX1LvYLRtdxj9WLXS4LHhjNPABj23yMV682PlMU2oyjsIw+XL
	 gLzpe+Wpo8lJZhV6grgaVrPD51I/5xUU7vbY/sNJRi6ahYAdIYTHt8F9f3R+/F6v5KP5K
	 B3hW+2q58EKKL/Y9I47IgLPUyuh466zHgvz69L/iB0PL5+OHH27RDOeP00eE8A1GIVvtT
	 uL7+KKM9ebmp45Q5e1rQCpDb0wSzdn9NyTTZ3Ha5t7CMaWRYqCaXcHfX4/Ip6KUy/lScw
	 D/yQ0C6SQPckgVkSYr8XDYjgFsswtbOpSHkwGct6Ua5EjQjJDCmY6XuMz2EoMqi/rLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=Ucq7EnwZMj+XrzfRKzhPAX/M56vJwQ2Kq+XTGzBG2N1zEmEIm5wJjAYZb3sp5MXBg61b
	 04930dv35snftOwBy8yaG8ezeJt7d32i7qex98NdxYALyfOzh0ma+a4fzOzP+KYAYfdfB
	 eow/bYLjenkA8ZJxtDnktDTSpU1Qfycw2FoIFY+S+d1V6HzdBgRVBd0dwgigqMWjA2UKY
	 BTcbOsuPyKt4fZQK6fDIsPhgrE6ZPfzCsPw9Cw6umIPD3QZeBUBrA5y5y/S8tp3JWJcl3
	 by0N9d1b5QpmL1jMzcSF8YxffSr06Ezo+h4Xjz6NqodQ2j36+cTkd7BKmgh0ot1Ijaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F45606A335
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F45606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so53776435e9.0
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=mZ8A6UuV5w64lJW/fBqS5OSZNAB4GssOzweu2NxkE5n8PqcuqHCLB3DDKHDyZrGlJ5
         OlwV7IrfqhBZQKX5u91vROeyD7H/eSa7oI8uiC3YMLh+/JODtJXgB14LMbXJ2xmnOH/G
         PiORt+nKWWSPSZwT3CQTxpEh7umleBQV6HyMgQlZuWV3AXum7a//Ipx+kf6QVJLRwA83
         /Cmda4mmTG2Dmgsx6eTujhjxeq5txWGDCooIzDbNZ1CHYUljl84JojkezyjGL+ZbeGSg
         Fv2jhrB3c1ZHYaRBTzM5Y10e6g0MUKbe7DVZP0gqsZCQaOId0i4yZJ2cfvTpZ4RHcIIk
         so7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=I6UCFGokmW/SqqFIr/oozIstkAgpy0bZNpSpe9Ooudu6QArKrThhtzaF5+mSRQg3j9
         8P07ygXoyVjoEONUVxHYBP7uT+l6x/A6Nhl947JctuR2g63IatAUuG+olRVH7W9r7Dhg
         vap2covlmsJHIOyKAyapxFEY7FayjWBUUZy2M02V/ZnpTvVQbyDQbJQOm95emv0e01Z4
         KKRfXi/mri0iarrrhI6kYDo9DYpOzk2rmH90dkDEMitW0ifLP3G7j3jz4gS28CxZUeiN
         SJQQPSypIjC9j+JaHSL/KxZ30bdX0LwTKEAUxNlTX2FbK/3rmzoCeH+BTHZDBTzqqd/v
         C/Ag==
X-Gm-Message-State: AB4q+uHCKGUTBSk9X/bLGxkBiTZk+TgnV279Nf9KV/BGHyuB8Rxvuxhq
	Hlnt836zBDEpmX3uyBUVsi7CIslDOWO1XkAAO6Jr6BCevgwWBlZOjlNq
X-Gm-Gg: AZFdTZe41NUKlooYTu0GyoTdcQs1KRdyqaxGVoV27kpseRcDk7vOaMacQPFh8liK2aE
	Rx4i/gSJVug3lGojLfulmocyHag7J59IynGB+ODL9b3R7aLAtdnX2uE9bHk/c6N+OqwSbiNFtTU
	niuQ6giDJ1tASiRjj3V4dnhtN8YiGpHtSbZanX2HcmoSutJyruxHmqMQ6HKuN7AOhZAr59m4Yk7
	qJQoi5KhcBNrakS0bl5UW1QQuQM6GDPQKdrg7nABdvATL+pWk+0j92OJkKuwKHtJTG9BFNtkNal
	f7tv3W6KJz2JdVwn27YWUfGUaaCfvorC6TdqjruCWDUoFDUu97fdetIIR5Zbb3jkVIAQHhxY+hr
	z8E8eR+Q8kCDt4GhccSlIukH6e3pAwi8wRdwT4Rkq8qmlAqvR5SBPEl4b8ZcSQL5q7nVPCpzfRr
	W8TzlAOFgxPHjM4AeXZeN+5vSH9BgDkiJ+9QqA1Li+0wxUws9QcIKmOfZ4fKQEanmBzG1hsL5LN
	5xYN9Rq5IRoNgd88uTeFUFGzUXhQeDBxOaW0MdVwwueIljT9zOw1vKSBcXQJKvBRvZ9/qHtrcnW
	hF9SVtqA4q7AOKdfS1cghqaksYUjpgF0Vnp5z7uCpH2xBdaZe+MrAYG7TukD+ZV1UexLvvqlOfn
	WAQ==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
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
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
