Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025155;
	b=LLxhGrB1b3EQUQ5l7N2UsU94BJn3B4XxT5XZNet3otvb5sy/qOqYV2fwY688aCMNb5NP
	 1UWv0nwfKvna9gyQcb926M4pHwxn5QIE35PROChrnnMsJ84rCJcAXLweRMqF7Lf+oLUrx
	 KjTAhGmdTqsiUm4q8Yp0O+R2/7/YUJNoBkWcescsIV2Cn+E4cZLlyO6dN4GqCXxUawpGk
	 8d9G3syPBoZXG+I13IV2gZNl2GTSg1c7PVXLNLv1rgYsPL67PTgofqkqme6ePXNaDMg74
	 VlKLGLIyQAKWlAdPr5TVtPHkrWRx2oOM4z4BwVufiAw54i6odXdSkgxRfUxgMbcA9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
	b=odnfVJsEZ6CoZWtfSStr9g4hHuOe5/J25XOQL8tiw6o4J05itE6GgwDziN1BceiCVdgJ
	 /5O6a0uD0KkJCpl4OdAH5oINvE1/mRWfhr8icX7dnANvtpjRrbKxnwXZW38WmOk8VLXkQ
	 eREcGQwUkohCiVKV59BpI6qWc9Q+OQlwGAnxpuesd9CYYh4aGxft1jE3hnnCZ7Q+Geshd
	 yWwYD/0PDYT9y79F2VHkFqcwtM7W9GOLJluRBbesBZpdUuRq2I14yXJP3numh3NTjSy2d
	 T8oasM8WcFUC/hbMd5bK5tqYvakmBHcR6Y0xXTGls78dSqiaThZy+GuzJtVkDrsS0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZizdFF1;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E16606A33B
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 21:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E16606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZizdFF1
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86156cf8a7eso849791a34.1
        for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 13:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025154; x=1797629954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
        b=uZizdFF1ZZYEVgDnywN13tLvBl/n4xdd0D9Mdp7pRn/Tx9l4c5RLbQbTdTQOa4Khuk
         Ngu9RRuiIQuauzOpvrqAVUIdkWouv2lUxgzFVQbAqNiFVcMgTr38HAVyXQt0VyoRU8gO
         mWNT/yoLHKZmHmY844adpqjZ0lQidMRdAa7Gbuw6140uVa6vbhm7ZEJIU1B898zlxerr
         xqGdnISf+wh3V8AL5cQTZN+L6uD5jdG5KCxSJX6EtMxS5MB+1n2SZGSqIn+YYxBGELzt
         VDCkavL1r1a4b08Ej1rY7y8tnaUzsC5COcybQF+O74iBDfY8m+6qw+5AmrDWj/GlhfhU
         6qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025154; x=1797629954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
        b=WRjezKWzn5y3YQ++tWqk6WxWqH/MrFJLkdgMZsKqPwXDKZyc7Kms5+5s8fazrNxYa7
         i6m5F77V/NXJXv4gB2HfSNq1J3DJ87uX24+W9iHt+hoH0zvJAKzI3yvT/QGK/QSa0XUd
         yqUpSlHv1l3x33Y3nXVVIeVksawpdU1VRImPVyzNbp0GRO9f90mJzVgHPsB0GtUBpEav
         +cMaegdl5NkRiICHx+y6d9dnqtQCLosvZ6ojOTUW299ETe/nXcEB4Bda5RY/ECK3flj5
         oI+q1SsW26NFhtF7EbL+hZOjCGHtEyB8jZRTIGgAuRT2SdyHKhHZZS8lqaPom0PiAS3q
         J7xw==
X-Forwarded-Encrypted: i=1; AL+hErE0/aPDdx+282/4Cx+5s5WWJ3ugHJCjG79wIhPxWlrmfh0PokWuOJiv1/l+OmH9uTynleU8s09mCptM@vger.kernel.org
X-Gm-Message-State: APuU4Z8kl32sESjomdg+NKhdu1TR3Bkuu04s/sgTWOfqhaKWOyo0LRAF
	W9viOltJaIRp1vhr+pxV2dkP08UeKCJge3dOPenL0Ld66+g+k1BC2TdwC9gOcw==
X-Gm-Gg: AZFdTZdZpMMME1D6MrX8vDxIdCvNjpzfWjfYCIynU8Yq0JjrisaoVxq/UOE7RQqLmZm
	uLPgi77FMH9/kxmPkm9tZDihWsuC+Gi8aeTkahBeGBdZl8W372xyWTmTdYOCHcVuyNxopq0R47i
	qynzdeQmfxnD3FPcxPNzC4IagfLmYgrW0EFP1eRUVbvy4TeO2OWTEhnTlgwrxYNVeAVFvD9b5y7
	Aw8I5zoy/pLlQDprNNEOHdd+a+fnvkjUpEez64HpU0V2YIqTO/Dh67Lhrr4X1DGefOR+RwDVnhh
	SDgt40+ci/seGw1Yr8FZ5E19LykQdbyiwv8M0OHjSyLLhygSz1hPC1pzEF5pIeiurozZkZC+bdQ
	Oh8HqVDQjI1LrBu0GxXDCU3eqynsiBghJK1XnYZRTaCLx7q9vtvASCW2KpV4Loji7FQ9vwcQ7dv
	a+VSpKYXZrqg3XlAlnRBfG34iSGeEDGMoGlBJJb5+Zc4iulYQ5jHCehiC3I7Vg/VTDShxQBn5On
	UBiMUnMd/VO/xBRahL9NyaGQQ496AqwNeXg83qSaKg1cB8OAIvGQQv6cgwG5yY4xOwDi+cpXauj
	zDvF6W9YnRm/HPz8V6c+J2YB1Lbq1gu32X56rw8ppypjVWU5Y+hgIilL/IfavsWwhLtgWxTpHBY
	dgF9vvTcnLNIEomyQads=
X-Received: by 2002:a05:6830:82f5:b0:864:3f42:72a1 with SMTP id 46e09a7af769-8646be5a574mr726579a34.5.1797025154422;
        Fri, 11 Dec 2026 13:39:14 -0800 (PST)
Received: from [10.192.50.184] (mobile-130-126-255-142.near.illinois.edu. [130.126.255.142])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bfc292csm324578a34.20.2026.12.11.13.39.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:39:13 -0800 (PST)
Message-ID: <528e1347-fc17-4172-bd2b-0a10ac97ed2e@gmail.com>
Date: Fri, 11 Dec 2026 15:39:12 -0600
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
Subject: Re: [PATCH] MIPS: alchemy: Fix double free on devboard device
 registration failure
To: Manuel Lauss <manuel.lauss@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
 <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Content-Language: en-US
From: Zijie Zhao <zzjas98@gmail.com>
In-Reply-To: <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Manuel,

Thanks for taking a look!

On 12/11/26 12:57 AM, Manuel Lauss wrote:
>> When platform_device_add() fails, db1x_register_pcmcia_socket() and
>> db1x_register_norflash() call platform_device_put(), whose release
>> callback frees the resource array and platform data attached to the
>> device, and then fall through to kfree() the same buffers again.
> Really?  platform_device_put() does a kfree() on the
> platform_device.resource pointer?

Yes, for devices allocated via platform_device_alloc(), the release

callback (platform_device_release() in drivers/base/platform.c)

calls kfree() on the resource pointer.

> What if this is an object on the stack, as it most of the times is?

When stack-allocated resources are passed through

platform_device_add_resources(), the helper makes a heap-allocated

copy, so only the copy is freed.

In this case, the resource arrays are already heap-allocated via

kzalloc_objs() and kzalloc_obj(), respectively.

>
> It has been a lot of years since I initially wrote this code, so
> things might have
> changed in the kernel API,.   I've also never seen this path fail on any of my
> testboards.

I don't have the hardware to test this, so I'm not sure how likely this 
path is

to fail. I found the issue through static analysis and verified it by 
reading

the code.


Best,

Zijie


