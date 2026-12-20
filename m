Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786895;
	b=5gM95lGN6uRoqDYhI5ztS1F7QExm6ghrN3MkCEj82EGtGFXJb5pUWZ4x/Hdn9TJTJ1VV
	 w/nus3dB+cfONp7+gKiSmHZs74IbBr7ncE1j7QbSINs8dwhslH7DRyykGIXIDL7dUUPrB
	 FVIOa+QMfFX8Fi3b4qGTsnis01CeSJeYeSooVuhrj//C1U8DnWD7WnybUAQjbvuaZ0U2k
	 Oe3iZi45lxyQsNBq5NJft+u5NQ41PBpIu1pWjFCG2yaD7RL8xCqqXUbb+5M0ct2Jxf01d
	 txoKG3Wob6f7GMVikjnhEvq9K42TH4ldgvgo1WNb3dOKacXYVcfpsXmaCDZvq+0PYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=33s0stPIXHA98lfhPneWqrqBIqXvMflr2gBjw/ut3rU=;
	b=LoHUr0hb2UdhYPccs/uljLlRLNhH7dwJN9lOnnaNL+Z8ao1UIv0NVNMd/AGbH8+2Qysl
	 Pzg2yslB3yCPshKA2W9eG/u0ubE+temthuPAarSywD+l8Ku0WyAq9LaZF2V+HhNitx3sb
	 ObnczmYCtrEqewE/Ypy92/dA0+rtjT/8EhW+w97aO4VLoK0cnrPT/Fpg8euGSbANUQi/Z
	 nrj7eHIALBbcc0JlE1GZwEDFY5GS6cCR0c4rCI4xIeuJYKyc6Z6kynZq65hdMvZ6HcFp1
	 X5c9ofjC/tyXwjPytGGWkqhYIevTsP3IF5B4Kh3lOvIh0sqQJQu/hYewDVFGYgZbb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0Tvd9dY;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13448606A31A
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 17:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13448606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0Tvd9dY
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so524887eec.1
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 09:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786894; x=1798391694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33s0stPIXHA98lfhPneWqrqBIqXvMflr2gBjw/ut3rU=;
        b=i0Tvd9dYpm5msfHAsVuGjvDHvU1o9Zp47ThbJaUNy2qnEO9sRv8W9Ve1jr2DJBDmJF
         0lJVYE3zAHHsy6aWnrJQhrqcep8wXpGo7ZLaN+EikZvlHrlmma0qOBsgsPqIFEWjeEGr
         OoxjprYsfjRz9kKbWZw4gUNDEC6r+EZXwfg6BqevERfhAnIIX84xFzXZ//Oo+H6jV7Cq
         2vfHpapBzfiMMk+AOiMoagR4ot/brGmtQodIhcQUP/MNhr70GiETAvfs1lcqpnCpz7FS
         uIMjOfFC5aP9PI5PK2GD8wK6stIKH6SVrqeSKtN+e+GjEopkRGzWDwP8YpvCvC+sazMt
         Cuxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786894; x=1798391694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33s0stPIXHA98lfhPneWqrqBIqXvMflr2gBjw/ut3rU=;
        b=BA6ScjNLezlzNP7edrdSVUsbgi4aaGzGtK/RQ4WjWCmfufZymzigmHEcVUjaH73g2s
         FBrU/Ey5JfuX5CQ3WCig/wap8CFK+cnacVPgrsq2bIUPHYvYrVAKQjvlUcSgswUrOy4B
         ZObD646FbPhs2o2afuCTZIxIcZTREZPDQByCeHRocRP5TmyG1p9jOmS6WpCWlR8FtOzO
         i4Dg2DmUIO9PgqZcenjNAhctisKotmminPEmu2TGGe/7/t1QvFIbbovHPUcL/TX4XuDF
         bXcLOW5LGYgNKMXdNa7gPY1t0X5BvLQjCL1uNeKNnHqUrwt8vsLtWu4sFXWXSs2qu+cL
         W8Mg==
X-Gm-Message-State: AB4q+uFhOgIjTcFbcdttSH5dmcRslgsBPsPXrpdgJVpPcMI4WJF8TwLd
	v5ljqFNfeXxsv+8/Yip+klET7L8bWQcBLcETRf2jYXO8AyxIeeT5GctS5JdtIA==
X-Gm-Gg: AZFdTZcIYCOoOK2yYHm+wXcPmeKsLUAkb/ryW43D5YbKUgLBiNsPLPqZ6+2OzCtKovu
	jxeHKBp+ZTwwBopZY867F5jVhFX7J/e/9o/Lv+rtd57lK+sDf01ZPxzmiw4q7NbPwUi5VbiHPJb
	sxpMdISfdXny9o6kWds4LrUhDIgLG6QbcdiqiwKWp2wuGI73Frn7F7wFvDs0+WubHALmbNEsp24
	uP2QHOHkfC3uoe0/hBBvX9uC0TYTVsy1TJcjh6oRejwLf3atSFEFBMybqEWGyWtcSPxkU2dqgF0
	uqGzOjuWOPT8q61vwvvXqdeGikL8HTcNZ0vgvchnwuFDmyAC4IaQ2ekrVYVZtCH4Fm7QZTdMnfV
	NOQN6njFSKj5ETd6MTCL1KW5I61WERaawNAQJlJwtxAeIgW8aSwNk+J0hkPAhzPJB4cH735+QW2
	rweGeazOqEHxyrmVUqQuXshhR6MTGwzT7q795qAuQMxHSakYB9J+ukwcwqNHoK6esDyep/BQJL8
	GgYGFNPq1KsiEtOkposXwhMe0mU4NGNaVuOjl+bXrKSt9iF09c3hV3iEo1YN8nhGKRjVAhH8SnM
	uk3G4zjI8uADV0J5mt1h2A2xZFyP59+SbNWaLFYkV1BRNisCGB46WauzrWP+3Ps=
X-Received: by 2002:a05:693c:a8cc:10b0:387:217d:98d with SMTP id 5a478bee46e88-38a9cffc829mr4245541eec.32.1797786893881;
        Sun, 20 Dec 2026 09:14:53 -0800 (PST)
Received: from ?IPV6:2600:8802:b00:1f81::fbe? ([2600:8802:b00:1f81::fbe])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm16042957eec.2.2026.12.20.09.14.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 09:14:53 -0800 (PST)
Message-ID: <3b7b38bf-7524-4b1a-ae7b-a43291ffcfd4@gmail.com>
Date: Sun, 20 Dec 2026 09:14:53 -0800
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
Subject: Re: [PATCH 0/3] MIPS: More generic headers conversions
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org, kaloz@kernel.org, tsbogend@alpha.franken.de
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/20/2026 8:54 AM, Florian Fainelli wrote:
> This patch series does additional generic headers conversions for
> MIPS: module.h compat.h and compat-signal.h.

Too soon to send, missing Signed-off-by, will resubmit.

> 
> Florian Fainelli (3):
>    MIPS: Use the generic ELF definitions in asm/module.h
>    MIPS: Use the generic compat signal set definitions
>    MIPS: Use the generic compat signal set helpers directly
> 
>   arch/mips/include/asm/compat-signal.h | 29 ---------------------------
>   arch/mips/include/asm/compat.h        |  4 ----
>   arch/mips/include/asm/module.h        | 19 +-----------------
>   arch/mips/kernel/linux32.c            |  1 -
>   arch/mips/kernel/signal32.c           |  4 ++--
>   arch/mips/kernel/signal_n32.c         |  5 ++---
>   arch/mips/kernel/signal_o32.c         | 10 ++++-----
>   7 files changed, 10 insertions(+), 62 deletions(-)
>   delete mode 100644 arch/mips/include/asm/compat-signal.h
> 

-- 
Florian

