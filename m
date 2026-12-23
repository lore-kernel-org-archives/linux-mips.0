Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.135.140.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036919;
	b=pdlWa1CHgO1lOWSdLhbxevljZtlsNVEj2lvL+cBSOQt1sbB7RaqT2r76q2jDYli6fPA6
	 nofoChE9krNnDWDA3MzOiXrzXUh6GVh8o2rkX/kqJL9/Tq/KeEewQz5Rvdj3oS3FCab57
	 5gBsVYdOPHfk/siLo41IyRKXPL+IBvit8Y63SIZZTSCovO09urdEFN+Oa1uSVnZ5jT5Kj
	 xTYBDwwlOU20TWVouE3zWrgiQri3FU4p/lsoplc7u3wXVNME64ZaO3IVw0a+4R42yk+Rn
	 Zj680ey8QGD5+JJygrvsINRiSwr16JAIqkab1EZHfqfueyfFZBWx7VBx0xWDA0Qs7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036919;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=jAotfAK3MuvWCQBmrBaeaXfxgFZPzI/I49RM+35Q37M=;
	b=5bMTxpLHWjOP8/M6Mv3rkJ0/5vEYHdgZfkvsm4m+ajNnLhnpMXagGVTj1juUGBzH4kaW
	 R8R1og6d7Jkr84iPYq6P+jqosyBEpptIvw1HyDaqYQ0uxw2u67kGsyLG8AMkBkuTXS1vF
	 aoVIv5lhqEArGxr5GPX0eVx+feTDDUbx1laqGIhqf9expqqbWO7zEU9JQfG9GVJDfpw78
	 aqwHUbz0x/s8i9r4wXUfi3Gc/67kFV7Ft5q+f4pEnrABhTwar47XCfopx4J4g6KbPIwqc
	 feigVmqXOj7wcXg610UfZEffok+XMRyMu2jCh8ICRUiGlfNKj7cUpCo5PKwQOMS5sDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cjdns.fr;
	spf=pass smtp.mailfrom=cjdns.fr;
	dkim=pass header.d=cjdns.fr header.i=@cjdns.fr header.a=rsa-sha256 header.s=dkim header.b=QThTAgS3;
	arc=none smtp.remote-ip=5.135.140.105
Received: from mail.cjdns.fr (mail.cjdns.fr [5.135.140.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC626606A31F;
	Wed, 23 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC626606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cjdns.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cjdns.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cjdns.fr header.i=@cjdns.fr header.a=rsa-sha256 header.s=dkim header.b=QThTAgS3
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F3110578724;
	Wed, 23 Dec 2026 15:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cjdns.fr; s=dkim;
	t=1798036909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=jAotfAK3MuvWCQBmrBaeaXfxgFZPzI/I49RM+35Q37M=;
	b=QThTAgS3HPESQnY0IyQ2nAn9hqp6os3D3HrW7BfoztUBhMhAkY6x1ndoHET1vZNfY28NGA
	W6DW4PYF9/n6QYRHwXEJ3PTLpbbYA09nmqEAwBrtBB6pCTwxddeF6/sE86q9Hh7WI25u7P
	lI0p0cdb5S+dxU/jUJBOn6K8B9qcEFyhTby0WBGASYf9VBDMiC9+7JUa3TFfy85Tj5iWJp
	ORBK3by+mS9Hqt9VUtMJHDOaYTNF/AUIza0BUflvlXG5wknTsi2eGtp+gxkVRGHeQQ3Rps
	I+64l8aAjPfGI9EgTkNTd1mAZMEwLa3WjmaysoqAlrN+LCvMGZ9JyyBtOxunxA==
Message-ID: <e81f8ea5-0455-4c65-a5a5-b715d72beca6@cjdns.fr>
Date: Wed, 23 Dec 2026 15:41:45 +0100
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
Subject: Re: [PATCH RESEND v12 0/5] clocksource/timer-econet-en751221: Support
 irq number per timer
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 linux-mips@vger.kernel.org
Cc: conor+dt@kernel.org, daniel.lezcano@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org,
 linux-kernel@vger.kernel.org, naseefkm@gmail.com, robh@kernel.org,
 tglx@kernel.org, grandmaster@al2klimov.de
References: <20261204222334.1085123-1-cjd@cjdns.fr>
 <933657ec-0789-43ae-8843-3f316d0b3224@oss.qualcomm.com>
Content-Language: en-US
From: Caleb James DeLisle <cjd@cjdns.fr>
In-Reply-To: <933657ec-0789-43ae-8843-3f316d0b3224@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3


On 12/17/26 11:35, Daniel Lezcano wrote:
> On 12/4/26 23:23, Caleb James DeLisle wrote:
>> Hello all,
>>
>> I haven't seen any activity on this patchset from NOV 17:
>> Link: 
>> https://lore.kernel.org/linux-mips/20261117095117.173316-1-cjd@cjdns.fr/
>> It seems that it still applies cleanly so I'm re-sending now. Any
>> attention would be most appreciated.
>
> There are still outstanding sashiko findings
>
> https://sashiko.dev/#/patchset/20261204222334.1085123-1-cjd%40cjdns.fr
>

Hello Daniel,

Thanks for the reply. I just now looked at the Sashiko notes (they seem 
to be new since RESEND of v12), they look reasonably easy to address. 
But I've been alone here making re-bases and improvements re Sashiko 
notes since April, if it's not too much to ask - can I expect your help 
with getting an actual review and some advancement on this when I 
address this round of notes?

I imagine Sashiko can probably come up with low priority notes (more or 
less) forever, and I'm not using an AI where I can say "claude fix and 
resend" so I'd appreciate to have an idea if there is a realistic path 
forward for this.

Thanks,

Caleb


>>
>> This timer appears on both the EcoNet EN751221 (34Kc) and on the
>> EN751627 / EN7528 (1004Kc) SoCs. On the 34Kc the interrupt controller
>> uses a percpu interrupt while on the others it uses an individual
>> IRQ number for each CPU timer. Add support for EN751627 and EN7528.
>> Add support for IRQ number for each CPU timer under the
>> econet,en751627-timer compatible.
>>
>> Changes since v11:
>> * Update to tip/timers/core Nov 1, see base-commit.
>>
>> Changes since v10:
>> * Unconditionally setup clock_event_device for all possible CPUs so
>> that error log will not access uninitialized data. Identified by:
>> Link: 
>> https://sashiko.dev/#/patchset/20261015145331.453837-1-cjd@cjdns.fr?part=4
>>
>> Changes since v9:
>> * Use dynamic size irq and iomem block arrays based on DT
>> * Update commit message explicating that CPU hotplug is intentionally
>> not supported
>>
>> Changes since v8:
>> * Actually git commit changes from v7. Guys, I sincerely apologize for
>> the spam.
>>
>> Changes since v7:
>> * Use %zd for logging with ARRAY_SIZE to avoid compiler errors if
>> test-compiling on 64 bit.
>>
>> Changes since v6:
>> * Rebase to tip/timers/core (base-commit below)
>>
>> Changes since v5:
>> * Integrate patch fix refcount leak from:
>> Link: 
>> https://lore.kernel.org/linux-mips/20260526184105.18962-3-grandmaster@al2klimov.de/
>> * NULL econet_timer.membase after unmapping
>> * NULL check dev->event_handler in case clockevents_config_and_register
>>    failed to fully register.
>> * v5: 
>> https://lore.kernel.org/linux-mips/20260516233943.49502-1-cjd@cjdns.fr/
>>
>> Changes from v4:
>> * Fixed incorrect compatible in DT schema
>> * Bracing in out_irq_free if statement
>> * I did not move cpuhp_setup_state past the point of no return
>> * v4: 
>> https://lore.kernel.org/linux-mips/20260516215720.4160831-1-cjd@cjdns.fr
>>
>> Changes from v3:
>> * off-by-one in out_irq_free
>> * Gracefully fail if too many address resources are provided in the DT
>> * Allow fewer actual timers than num_possible_cpus, as long as they
>> never start
>> * v3: 
>> https://lore.kernel.org/linux-mips/20260516182648.3987792-1-cjd@cjdns.fr
>>
>> v3 note:
>>
>> I decided to take this patchset in a slightly different direction from
>> v2. There is a certain amount of initialization that once it has run,
>> it cannot be reverted in case of error. The original driver init was a
>> mixture of revertible and non-revertible code which made it too easy
>> for code which is designed with best practices in mind to in fact
>> introduce a bug. Therefore I start by making the init process more
>> legible but without any business logic changes, then fix a race
>> condition by keeping IRQ disabled until after cevt is setup, then
>> finally add non-percpu IRQ support.
>>
>> * v2: 
>> https://lore.kernel.org/linux-mips/20260514000601.3430262-1-cjd@cjdns.fr
>>
>> Changes from v1:
>> * Split changes over 3 refactoring patches + main patch
>> * Remove driver discussion from dt commit message
>> * v1: 
>> https://lore.kernel.org/linux-mips/20260416175101.958073-1-cjd@cjdns.fr/
>>
>> Caleb James DeLisle (5):
>>    dt-bindings: timer: econet: Update EN751627 for multi-IRQ
>>    clocksource/timer-econet-en751221: Init teardown on error if possible
>>    clocksource/timer-econet-en751221: Disable IRQ until cevt registered
>>    clocksource/timer-econet-en751221: Support EN751627 without percpu 
>> IRQ
>>    clocksource/timer-econet-en751221: Do not use NR_CPUS for resource
>>      array size
>>
>>   .../bindings/timer/econet,en751221-timer.yaml |  31 ++-
>>   drivers/clocksource/timer-econet-en751221.c   | 206 ++++++++++++++----
>>   2 files changed, 181 insertions(+), 56 deletions(-)
>>
>>
>> base-commit: 0359ecff58853a491dd0f09792fea8e87235ae06
>
>
