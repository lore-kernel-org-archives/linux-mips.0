Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516247;
	b=HPAOgOtkiBSeXwJe5As+7SRvj/C4I5PsTPLw3ZZdLUs5r2HHoPOykVMhjaysyPRI151i
	 Uh68pj6HLS96JFNBrvQ+8KZNKxvGLLrCPmUc4VxqyYS8cb4doZh42fDVm9h9gsP0ORQKX
	 9MJamL0kHNVB+snzvAp2lHss19F8hucPVDv2PjMYO3hnXJixkhVDz/mdN9KBkbLu/dyBo
	 22R321kBxUlSyxw9JKDiTTFVC5q4VVIy/7O1URVAHl3enYXrm8jYDTzVh+AuXWEbcfuqY
	 SGbbVfhyfIEH8fM34k1vcrTXylzBdKh6Zybta0s1F15upNwN0ZKeBbCpe13xAS+eOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516247;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=2CPqD0z3raWXmnHNEg11aF0aN3CGJWgp2GbKbeBgtKQ=;
	b=U/AJ7DzcX5fCAxRhJVQmBkoYmOIocpsI6CGvJlJRzmITyR4yIUcV8SR4Lkw1uO4L2fLM
	 3JQ4quofSquxfHBNl9jNUQDefJQzlOX8Tv2opKDdxHtQxn4k2+dClFi7QYmFhXxIaEC/8
	 krr4u0LS0Ke3KQlYRjuzgOkA023mS9hmuWW6fAstp6LplIGuNHFjTfs2ORESLNpnHpzt5
	 zNEhr/Wew3i10UqCtImXCaVa+BzlbdjNlH/bandoLZzXK6NsH99gm+PVyisv7colZGcK0
	 ndHijmVsWVKewTe88e+djzuUTp6Qjg8A5gLlvQ4yjodgnY/gWwM3g079FwpnLE0lkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W32RgOZT;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A17606A31F
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 03:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W32RgOZT
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2843070a91.0
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 19:50:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516246; x=1799121046;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2CPqD0z3raWXmnHNEg11aF0aN3CGJWgp2GbKbeBgtKQ=;
        b=cucXxBbf+tW5TXcFfA/AnjV9HqmDtUIGvGAsnDKssTNL82I6klu8/zbllR7pmezQzo
         wnKta4Qm3qv67rUFavD1tmwluP4GBvU/7BU60JWOsaptohl1E4xJMMh6RPI27qeKXTwp
         lPoOAnwvGPpTDNeXBen6OB6m7LHTq3Zm7eSTUOZS2lJSz5J4DXpaQHcsWgO4A4wUxc1x
         HVzT5cx/QR+IOSZ+0LkHxSpB4BAM9f5xE9O7rJDzQc56E715B5sIU97NR6x66CvuqoZJ
         6ejB9q5TcMRcu7lf80K4a3LmpAk4OCpCRSphbqwlmyEKaq91bhZpvYAKgLl7CLpsWiL9
         TTkQ==
X-Forwarded-Encrypted: i=1; AL+hErFIZB+6lOjRxf4LLf+bS5+ZQ/rQBE4nmX6CbfFLcGmU3pbhor4o0nuFUd+ber6pkNhd5DlBY4R5rnIa@vger.kernel.org
X-Gm-Message-State: AB4q+uE+9HjSZGGziZ1Agn7qyaoHUl/j8EsPSv/sczouJXp4OJFQCEwF
	ErNrghWzmqP9SHNAV2GdesN/7/ArqySv4sFe6Hu5//n8VgK7uWnNQrEn9JAiAYyblTXtQUm36ej
	8wG55dTOAf7AMjLqbv2kI7s/neJFBsdrfi/0XHIlJj7ryRlETsta6UYzcVunOOrJDSldaMI3KJK
	/pR5LlWD0EAPGCKM3uofkmbDRvMoFeTIQjx9CMCgGEWCpDFREBiC7SLIWZfonjqItMhGk9HQH2J
	Y5qW9/hzSip1lcUESyUeA==
X-Gm-Gg: AZFdTZcO548wL6LrhYYEeXzHc0HS2XlF4gVnb3Qdy5RjVh5n07uIqTM1lfiqMAnu/UN
	56vrHFhQ6Rk8llc0kkcu3VBtj/ltVPY6/vB0fvJ4A/kC/cC1UlTYeVQX8AJ9yIPh1m/OzpZ6wuo
	KMamgc5B8ohJS0Nkrpj8scGuJy2ygyZeycbq4LtAcEe65PAIdcJJ9x/pyhmDWtHmFNg5cprQjrW
	a+DlDlZvVFeaot6EJu+1QQ6SgJya9QFaLLyYwgZZ/UeG9l3RXGNSNYvs/OR4PXc2My27xeNKlzl
	uHwW0WyCwDZsPp24scTRZzkAE8sY6a9PEQDZxhJD/IIBYxpDbxgV/yEA5ONezR0uWmtbYcSKr6A
	l6OEf7gUPBxo/W9of8U+DJyjikSKdUZc8Q3C677ENFvTXlZfWIynoOZEX6g3kpwtDdgwQZqfVgr
	rKgpkYxyyZ7TIQLK0cYrJ5gfZ7Ja9aGox3WKVZm1qne/WyxbvR
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr16207025a91.39.1798516246130;
        Mon, 28 Dec 2026 19:50:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb65770ff3sm9859212a91.3.2026.12.28.19.50.45
        for <linux-mips@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:50:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so6079109c88.0
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 19:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798516244; x=1799121044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2CPqD0z3raWXmnHNEg11aF0aN3CGJWgp2GbKbeBgtKQ=;
        b=W32RgOZT8Zf5yyGr0ZuEMohE0N+2Nahz3BXf+Q2CXXMDDqPm3xRZ0V2OCzyht/eMv8
         uIurQr52AZHxeaQgw0IVL941ZsyPqHc4PvrZo7lvJ0KYsBjcysQIt4X92eQpP4xIDAW+
         yVOCDa01iI3WA6xGVGjI08TvOmsJLS7zwf1IY=
X-Forwarded-Encrypted: i=1; AL+hErHje72lYIyaGb77MUZLUIcxt2fku9XOBrhE5fojDQ7rSjRWu7vT2+wXFSVwD7si1Tki4PMZwE7RuZop@vger.kernel.org
X-Received: by 2002:a05:701a:814d:10b0:1b7:7637:250a with SMTP id a92af1059eb24-1c9b6883f0fmr22258269c88.8.1798516244422;
        Mon, 28 Dec 2026 19:50:44 -0800 (PST)
X-Received: by 2002:a05:701a:814d:10b0:1b7:7637:250a with SMTP id a92af1059eb24-1c9b6883f0fmr22258249c88.8.1798516243821;
        Mon, 28 Dec 2026 19:50:43 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm85229367c88.9.2026.12.28.19.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:50:43 -0800 (PST)
Message-ID: <b242de95-fa46-4878-8379-f8fd0dde3473@broadcom.com>
Date: Mon, 28 Dec 2026 19:50:40 -0800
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
Subject: Re: [PATCH v5 0/5] bcma: support the BCM6362 integrated WLAN
 backplane
To: Alessio Ferri <alessio.ferri@mythread.it>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
 Conor Dooley <conor.dooley@microchip.com>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
 <20261227191443.6a81f0c8@fedora>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261227191443.6a81f0c8@fedora>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/27/2026 10:14 AM, Alessio Ferri wrote:
> Il giorno Sun, 27 Dec 2026 19:10:04 +0100
> Alessio Ferri <alessio.ferri@mythread.it> ha scritto:
> 
>> Changes in v5:
>> - Rebased on v7.5-rc1, no changes in practice
>> - Collected an Acked-by sent in v3 from Conor
>> - Link to v4:
>> https://lore.kernel.org/r/20261104-bcm6362-wlan-v4-0-f001f6d75dc3@mythread.it
>>
> 
> Obviously I meant "Rebased on v7.5 pre-rc1", I still cannot travel in
> time.

Thomas, if you are OK with me taking patch #5 as well I can route this 
through the Broadcom SoC tree(s). Thanks!
-- 
Florian

