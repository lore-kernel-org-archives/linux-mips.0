Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700866;
	b=RGj26bsSGYCqVJfsL/6au30xnJGqebOaF1szY47WJAaI8cb40zEevba/EBKVaCQcH823
	 99jUAXnc/tH9VfEbYRgG/ENGWsk0wpM0CeyjPkATbmHdF7NVfN7LHr9zS6mlBN+HlJEZ2
	 rUVig2AoEvDrI/LVXkR7ab4icv1Ad5NQU1W0cmtnPgqaapEKHksYRwddk/hEGaB0cTdZy
	 YuizpUcT65LhdyZpRP+ZpE+2ygG5aG6QSvIzM/eiiaZ0z51SxqapIAdlL0HBrsGHmeCiN
	 ukM0nnW2m32JjhH/fMV3BR/BPDC+FZVNie+vAd74RaIXML51JsfHqaalRUU+5B9/ZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
	b=R4Wi+M07OPmYBpBKDqjr/zJS3StsQqYxL26GyioPdl9MRytSEJECNssxmvI8Ny+Z/L2h
	 UR4AKf/zwdLHfU+AdjyylWTPv5xZtsHtMqKTqLkKPJYGownfHO1WpKrQ9fzk1C9UHlLzv
	 ZNxpnZwXM7nBbIAJ3cOJ5cMEkpx9Mx7sfcBWbfRQD4GDJBSVIH9+cT3iyadgS73OQC70Y
	 6CfGsLbM12ZJxLYP97DhB9AXIdLnBHxV3WEtLHtWbUpfYFlHYnVuNqW9RWID2I+RlaiwY
	 dhIzcq+7Dt67RN5RIlG+b6PHDPbz1V5dJohwCsMLhn5juje1GoP4SjAEkreumgzn1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p14WaenE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF27606A684
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 07:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF27606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p14WaenE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso67381225e9.3
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 23:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700865; x=1799305665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
        b=p14WaenEMoZc7AdLwa6MGFQFI8FF5uSH3mwk2DfyY1LBLlZjBnh9phuvI9A8Ew6LHA
         L7sogEDbb5Swt+C4H0HR9sy12UVrGHq4+9gBY8OYfgNCU+aHNsZnxNu33egbsIKs/aYm
         FIhC3MsY0w2C3XOK7R9ndLdEqoSWv3RmHgiGXNH/bmXt2c4e5vc9HQCMC2Vo2giIQiiG
         07W5eWYuTe8uWApaSk/PIocMbFkKHIanxjuO19RaOHXKvvHpRS5c0Vw4gA+6b2nMBQsU
         WbU+iYeyP4P97Of8iE693CmVSj8VnJO26TNqe5K5WsxA6AUH5MQLjpK75f5eRA2V2GLb
         Cfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700865; x=1799305665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
        b=FLMyPvKVHDgYoqP4Y/uoRZ2H1vOLmz2wgMrUXjlI4ZyI6+jebXbV0E4khcGRZACI0z
         7GZcO6LpGWKinakITFGgSqQscaVYrUNEpCoGAer7Y3nnuDe9v0fnm/PGqEkNV8jCcOMt
         YoUnwdsf0F38IN840ZehoY/mdIJNlzLDPUl6HdiHgfTYi0I8IMjG+qvWvPrm9EpEoiwr
         15uNffbO7B0RMHQBEMS+CDbu0deIKzQ9GcOw/mHi8NZ/mBEAMpNDjh7B2N55iMvDD2XE
         0iDyUMFhwXQG93tG4Xm8tnRvWIB+P4j7hWCCKvopOFk1UMexUSSBbTYOj5rIQ71Xpt2e
         sjTQ==
X-Gm-Message-State: AB4q+uGmcmSxgsAOevwI6mlngKS7lbpWutdsiLgiGlRAYkrsjN7Cej1h
	AUD6uBc/z1KHI+LmDuffIFIIlOipWz+755u2oejzin4T4qVUwVQWS0hIhN6Fkw==
X-Gm-Gg: AZFdTZcw/WjvrRXEsUvWgbzsIop6F9t6K638G680J8NEzFP75ygRh+ywfvELeBcZ9fe
	L0Lgj7yhxFrzzSYacwd1L3PwKFj5Tla0ZlgLvg+G7XGd5al71tMq8LU9W4gOIpQYw/Z7iofSWnf
	g1dO6fhHEghRQWw8MCluvG307scyMQWSD517mYEGBBYw8DSakIlEAGJlKbQOz6NMLqNGe3MnOCn
	Bg1XpuIzy932cYw6EG6wMa+qJLM+gxqGIUCLrHOU5FtsMb1xONTPZjKuO1Wu6IJ3yTCZx4F4EFW
	MaNXq3aofzntFcTZzKqJ0fu92CNhel8RwIIuv8MGyt1a7LRwb1LK2RXP08udeOzPu+UL6Rrer0E
	CuM7DihhhBJGfwrmWUW1vSWPaWgYaCSW0pC+2Uy25GcCLUq6DHiHB2236To5mPR/xrQqjsX/PDX
	qtc5qvuQZIjxBFInJnUWye8+kRRkEhN2gmjd6KoCmogdhSk0edEkvBAIzLpET5DR3QY/WJ0NXDF
	UMLVuylwjPiKh8MTB4ujMKc3cEBLHJugEXQVEIPLbZydaZ7A6rHr7EQnhHUM8sACM2deWM2PDaB
	GApCAFZ8acUq/NaufHekpcHgxB7QCOQifCiFmb/K2GL7AqX1Y3JSZ9fao3yksfbjamz//pmf2W4
	C/GJyrAQ+3gmzumY=
X-Received: by 2002:a05:600c:8b04:b0:4bf:4828:1f3d with SMTP id 5b1f17b1804b1-4bf48282146mr19272715e9.0.1798700864496;
        Wed, 30 Dec 2026 23:07:44 -0800 (PST)
Received: from [192.168.20.170] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm588289555e9.1.2026.12.30.23.07.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 23:07:43 -0800 (PST)
Message-ID: <5439a0d5-47b6-4e7d-bad2-c611f80abebf@gmail.com>
Date: Thu, 31 Dec 2026 08:07:40 +0100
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
Subject: Re: [PATCH] MIPS: rb532: add early printk support
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
Content-Language: hu
From: Gabor Juhos <j4g8y7@gmail.com>
In-Reply-To: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2026. 12. 28. 16:49 keltezéssel, Gabor Juhos írta:
> Enable early printk support on the RB532 platform by utilizing the
> generic 8250 code. Although the platform is quite old, yet having
> early messages can help to debug early boot problems.

I noticed that earlycon can be used for the same purpose, so please ingore the
patch.

Regads,
Gabor
