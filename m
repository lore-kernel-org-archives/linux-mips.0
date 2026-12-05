Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443460;
	b=Qmo9So1QULWBlahTy3dJ+qPgGAha3VplWZ7yFKVIF8zruCflAVCitEpHWkIqmH/M68GI
	 rozkXTE/x3bU4SK0RXukyqr6ciNDtdmeTvvTPk0ifHCGqS7BBDWoZjjnlXQGjxQ9OfHPs
	 VzHOX/YZfGL/oh/YVyPLnMihNnM2n2YJkRVPlmdhRmm1cCdgqcWQ3kqNUcuh6ppMdyCpZ
	 KfPLqWNxAM91T8fvM4zsaMOtYcO3BWuOyrSVKPR3dkrQ3zenNsHo+sxrGPnOfoNVhu3d9
	 dqmOseoWNCJrxCIqz8oH41Ja4p0z7T6qUNBqtuh0dLJ2c/PhPIhmDk2JZYBWdVD3Gjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443460;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
	b=2yBQmbTEI2Nen6BS+XPNF5gt4/JYssAg9kpYxOCQfQ2DMO5z2TWHOESwnCbC8yMd8JY4
	 FcBNeCpFkukUEhmrFwJBnKUebewLa3vQjIEdT1hQr2xO98FWIokSqzlnaU8KDRXBs3GC0
	 k7Px752qhrg+CNRSQnaJwPUpABjLLfGm2SEpq1k13aeXfbNC1TrkxSlAnkE8LWCsG3oLg
	 AttxaAnTzDio1DnWvgpf3NESieI4RAyFTEQkcz2lA5fHLwKdr+xK0Hljj8UwHHRHlOPSd
	 amZjm2cZYLUDLWDIcG9A3T7Z7YyBw960xHgtuqbTpO5zh3PCRbuxCe+VmREeSQKPCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dTAFlVrn;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F1606A695
	for <linux-mips@vger.kernel.org>; Sat,  5 Dec 2026 04:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726F1606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dTAFlVrn
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso824900a12.3
        for <linux-mips@vger.kernel.org>; Fri, 04 Dec 2026 20:04:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443455; x=1797048255;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=NQIdzxxrlUSq/O44miKa3hMhQRxSQPnTZwhpBtOo/aw45JMGzDkkUbZi6/B0ouRnb9
         YHXoKxgBeYdo3j8W4hsRf+0XR5RSafj0MFFlduQ6PfDEZcmQk4k5ELkxw4SgjAhPU8Ro
         gkOR2d9jZvE2xkKImNll981zcV6obdCvHwN6anpHsI68172i3yDYQ6b/+7docq1bPqgJ
         B0dNagcSAL8wla/+DP69fJQQTmDWK5n6SCxKQtqbgBzJxxOM5IPZ8ZBJnBs9sR20zK3A
         VKJPwQy5riFi/5D/taLsLMy7PN4lCE05Q1e5hq6DgMHh8nrd6d5aV/LifUZIrtEOs8+K
         Brxg==
X-Forwarded-Encrypted: i=1; AL+hErGUD932eFGVIry1ZOIEi+/y7byJDNbxV/ob9HTHqjybPGaU+09iYBFUwSbFyR0mfxk9WV1bnfmjYggs@vger.kernel.org
X-Gm-Message-State: AB4q+uH4U6ELOSnfwUO/G2kbFS+pYZ7arPkIVrMkMVlJtd1C+u/BzR+9
	h45rRs4PouyT4+JSRFog2mC/qHhryq4qjG5fC29lYrl7t97yblRNtxBJnpy7f9tzTCJH/wIlSoj
	MU4w/8K0Pd9essjLLLe6bv31sJyDckJcOpw3ccAxpLQVF0Fnn4/IqWFn6FmYCiSOQLn+1LBUGim
	Y2DwujrUeowz5cOK1yr8BE5w9Tg/XuYwcJQEDY6BfOG96NucVqHb4qm9WdNweOiSka85R7rfo9o
	8GEsm9XQKrweC0OrImPdQ==
X-Gm-Gg: AZFdTZepyxY/E132LMKCaZQx/MVI6BED6ifKI7kOR/yuXucnk1vb6ds4foAFRwOKNib
	xbJq2MDAXPG0EB9v/Xpw62j6Ou+On/HGqS9UJuoEKZxCDU6UdNGLH0y5eCt8HJ+AxGDObovpLbR
	GgK5WJ6OPZk51peS42F5yzG/l5iyhaF4kCKRHQQaIEcelg6jhNel/3EczNLFLh1/p/3sgwaHyLx
	UfXxEwbtC9U1Xq0njePLC3y+qqjX5AMIfGBSjtehAfYXCIwnu/xieM/EQN9ncZGYfev6vYCd8b9
	Wrwpvw0DW02amCVBIJleQlrqxP6Tj1s6gXrs0MNFNyYlAnLwQikbr3e/vXc/17WOg30ARRahbvm
	uCfTOl3qUI13KbD3Pnzv20yakcLX92+D0/JRdvhvZKFphjpcb+p7mMzed7xbTYJUsQnh+Zty3fM
	TzpBUnm0WQbjsDpgke01pG48pjNmaXMeZcydfCiG3Bja8=
X-Received: by 2002:a17:90b:274d:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b5e06579c8mr3280128a91.19.1796443454608;
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc55a30sm2830069a91.7.2026.12.04.20.04.14
        for <linux-mips@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so3757292c88.0
        for <linux-mips@vger.kernel.org>; Fri, 04 Dec 2026 20:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796443452; x=1797048252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=dTAFlVrnUhKZ/KYpE6PdfnonXQMogyyOisfMfA8eTnQOySoBYlj7/iqhWgc5GzLSRq
         7hgok0MuVZ8bH+v4GMGkYW76luY/JKDTQRGDwF7tGLd1rsIvZPE+XjuF1w3OJETpVgGC
         ORouSwmMYv/hC8OKxZ1Oxx4pNxxeJcbNH5Ctc=
X-Forwarded-Encrypted: i=1; AL+hErHNgj59t6dDb8T2ln0aiISeOwHaCCopVdCpUmoEJ6YL2C9LPuby3JjHNSf7NEQi9RZohWi0uOMN5Kox@vger.kernel.org
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561824c88.34.1796443452552;
        Fri, 04 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561801c88.34.1796443451924;
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11835431c88.7.2026.12.04.20.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <7fbbcb99-45f7-4e0f-8205-dcb9d36f8014@broadcom.com>
Date: Fri, 4 Dec 2026 20:04:10 -0800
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
Subject: Re: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com, radu@rendec.net,
 cernekee@gmail.com, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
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
In-Reply-To: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 3:29 AM, Guangshuo Li wrote:
> IRQ-domain creation can fail after the per-CPU parent handlers have been
> installed. Freeing the controller without clearing those handlers leaves
> them referencing freed storage.
> 
> Track each installed parent IRQ and detach its handler before releasing
> the controller. Also unwind partially initialized CPU resources.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

