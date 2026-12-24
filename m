Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146765;
	b=OWXeliHyusGx+it1TSSz4tfHycNB/z4fx7hdZEwKItJKdk+koKftXGv5TA3maBIEeUa0
	 S1XbXcu0Js0hq9rM35eBS2fuFn/2V6JNhrIlrbToCCDVdaQkQMjNes/TrxC0y1lHABVxU
	 a68zTjMZwgQhrSFywpQ6vLUlhmqX9SHYZi53Ua4lG4fmsc3XAlK04A8Km9KRrrXfcnXvi
	 NER192UQMfNhoj8b7djygxQxWxZFHqaYYVK0PpzV0rVdL0/CyP5r2aErPfe1RAN8X2CN8
	 CtWrbF4TTsnr+TIFvB44RFKeTTM6UOyXwdCGRwBYsRr07nmtWy5rAjWLEcuJ2LW5Rww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
	b=Y94gjpWhqOj8Uz9RoIigHZiP1xDmEOjrQviNPEu7YdwrSz0ZV3lwMLCzg2eVmHlbTZFQ
	 UQi44OSzp6VPzdH7K0zy1cjEsix2klvHhLYXcdkRLbj/I4PlHNUIDx2OxKsXkxJ9My9Di
	 VUUmK81YKFGDKFebptNA+SFq4IM5jniISpPnAuh6MKMcL9zEW8/0spJk7FEBcdf0ESF8h
	 /UdQkRkuC7vMjDfgljAIGsYWbUXre4VjzXkXMmjsP8MLwhLIUKWdO2BJOGl6VtPIYYeAJ
	 VD+iFYKPJ1GKdLLcECbQseZLHDhI5IKoSX53lwK4AQnCkE4Y/GS1z6FeBvU7s4hlOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DNIdYo/2";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F41606A31A
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 21:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNIdYo/2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so3411883eec.1
        for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 13:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146763; x=1798751563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=DNIdYo/2akzZu0mMYu8BKY/3O/V/HOzG2o9kkkNg875rxiutoC5hzRuz9V4HMnOTU3
         KHN0xsZzccygkKibWHFStX5esHQstPPPiER6UZrGYzW1dfmq6MKpLaSxfy6qhqP4YqmG
         240toOJRLd8HlR05djQy6amEoELBw6Q/OSJWPZG2tB+C150j2997SQ9GsumDEgiNJMUh
         Fjl5jnJC1SxfxjwZOYkPUswVnUEEw5Ko3dESruo6UrlZiRWhhIHrc+cid5pYKwXnRNwD
         WC0KEC/OQj+Oi8gVv/KtVtvzr6xM5hG6WV8DwYCZXuVYadbPtItOZeC18N9kB+tN6wK2
         iIEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146763; x=1798751563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=f2DFH4Z0aJmOsJX1MqG5HZCfEXVbWgzqfWdliwZbcpx7+VPpfoPn/fQ1Ur2yWeHgfF
         Rer+ok3HU7ENFNXDv+4+kvY+opOdVSgYbD1OwMHjfw7a20q3/Unq5l3gemR4qtk+HGHT
         Xocb3e0gUo7JgIYMYx4cZu7ZSaZpDvKx5w11bynDR4IH3JGNZRe/FX9cg8MqxlQSH3EE
         HUFJJDhkIuHJgwzgWzEPJAWKHscgjVY4si6T4DJ23cazU9dj/O1ccoHQtYhKAF5jql1J
         CqgkC6KB/BRQiJNxDGpVItMsdmLOPQtG6Vk38BrvjT1Xc5LZIk2NTue1lyuStqaf2v6r
         qwlA==
X-Gm-Message-State: AB4q+uHFFk0UfqzJ31Z/CW0V144os/v3sZ0d4xO9fRw6Jvg5iKNIuyOa
	gPS0lxIZ/rWE7fpCfByk9Sk1v5J+6cb3LV3NKDmYu1NgamMBfoNY+yR9
X-Gm-Gg: AZFdTZeT4MBe+VPldar0PFz5/alKUj+C8OpdABViPVF3b2MNn6qp2ASbU3fKpiO2ZvY
	cenfVjZtOR4edsDP5sPULA1hAekJfjjXNtBrwuYJupvFMv5baeS/DwyWNwMP1sAkKa2bE7BMAJ1
	PESk+mg6t4nzZki//RPW7iatPL7g63kba7LHC3lPbfGdYzS+A9n6L2mQAyC2qRk6RwWnyJ5Uyrm
	KNCN/52OhV+LkTZFg6b1e4hdldFP5YuK0YJqxu1VRQ51esB3VYe8YdeBbh8Cqqsf+hGrsGHasvQ
	4LOSdpMgtC3j4qGB79c4mMK7Qc5X9EIddMkqUK81Si6EVVoU87T7warE/Zq7tPaZFdDgA8wPSI/
	eIh98GgIPKDVz7L9zv1ecdSCtiSa0GraRXr+7tmRyb3x4DehdQ7dc7qUvb85Qwh/kKQkp+xydZh
	LE4WKy4oZvBmexgu0Yv8nVadR90FusbLOCffuyggSHp6pvsGRob0Ht2Pzp2OEj+sf2P93bHKT22
	YeuF20urQk2+r4YDQO2xgn/RbvLRFZQ7kSbjModZFy5EdF4kgRZz/nHNYghNXpNTiQXqQchlybg
	UyD1LthCAg/vP9lelL8t9aN5CvddHYovqzKo736iav1BKFs/zcqaGCzZO1itu4IfhmJHFIZnm7J
	O88hnVvSSA2Dpo7m3EzlXjmx64nMhSAwMMacLojY5tishEQ==
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr15180583eec.9.1798146763298;
        Thu, 24 Dec 2026 13:12:43 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm8774941eec.2.2026.12.24.13.12.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:12:42 -0800 (PST)
Message-ID: <fe1a8e46-19f0-4bca-90f3-e9075d9dc42a@gmail.com>
Date: Thu, 24 Dec 2026 13:12:42 -0800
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
Subject: Re: [PATCH] MIPS: rb532: fix RAM base/size detection
To: Gabor Juhos <j4g8y7@gmail.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Phil Sutter <n0-1@freewrt.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/2026 7:37 AM, Gabor Juhos wrote:
> The RB532 specific prom_init() function tries to determine the base
> address and the size of the available RAM based on the actual value
> of DDR controller registers configured by the bootloader. However
> instead of using IO accessors for reading the DDR 'base' and the
> 'mask' registers, it simply casts the remapped IO address of those
> registers to a 'phys_addr_t ' type and uses that for calculating the
> RAM base and size.
> 
> As the result, it always registers a memory block starting at address
> 0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
> wrong.
> 
> Change the function to use the readl() IO accessor for reading the
> actual register values, so it detects the configured base address and
> memory size correctly.
> 
> Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Reviewed-by: Florian Fainelli <f.fainelli@gmail.com>
-- 
Florian

