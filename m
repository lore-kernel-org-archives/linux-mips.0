Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.182.54.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860711;
	b=aFJTklxjMZahDCtO2lJn73mMUclb5voG8m4/CYtXS6ZgJg0K3JzXpb6QRTZSmUqGEnp6
	 TWM/DgRqaZk0Hq4704VmN/9NoX55IS/CkX56kgZSygm5hU7ypj3AUH0QLEIDxVsTcQJPj
	 /IBuxVxq1cpqtLTRYWFXMW2JBC6sgak8c94oqsGUhXHBQXGX92PpaX7/kJsK8+q/ZWiN5
	 rYsRqaK1VMi++/65uoEr2wWXF7QUPscNgNGKQ5PPvi9JBugPZdI9+n8IxmpPG8bjgeqtW
	 oW3OB2GQHXMGHJpGmkaQc6JUFN1R52dDqX82xdZ2FpiUXi0AnmrpB/HOijN7oniXjhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860711;
	h=DMARC-Filter:DKIM-Signature:Received:X-EA-Auth:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zgz1rlarZMrIbumBszkOtJ+faNtSwIJCeDYrTi/17Aw=;
	b=ddhYQt2RMZ/CIyUPj0ENHd9Gt8JWgAYv7gnwi28lRGv2JSG4siHm+4KwHdzGKSxbHKXp
	 VkwFa1z+Nwr7AQ0aztpbmB+20dJVKmJ5aKdc7zdutePbrUazVW1NvzSyfvWUkNqONF6nX
	 w+hS4c+UKsilodc+zIALahTN2XlfgASiqN21BH71sL8s6HK8BCiHdcMJkWCK4D6H8OoXT
	 Ztscsp3PJaWNqqzNDxPyvsinZ1dD0N9x8FXYUl+40jOBXn5cZLuzYnI3GK8LcuZzpZj4O
	 Z43658HPkOTQTTUTe6jyWNovQBkHyP5OaPactHw9pol2oNp9xwQMr6Ub9nfFF4QZjXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailo.com;
	spf=pass smtp.mailfrom=mailo.com;
	dkim=pass header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Z5wxitRy;
	arc=none smtp.remote-ip=213.182.54.8
Received: from mailo.com (msg-3.mailo.com [213.182.54.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0944606A685;
	Mon, 21 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0944606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mailo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Z5wxitRy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
	t=1797860701; bh=Zgz1rlarZMrIbumBszkOtJ+faNtSwIJCeDYrTi/17Aw=;
	h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=Z5wxitRyazEEpyq9gmJnliZVuaOagvAmg8OPPWlkeImPX2Jb4BRUPWPlrWqbD3bF2
	 SjOloJ1GzVpB8mAHLVchS5nxuSNJzjnltBgY0b4jymuPUXUrhtJLmEExmKm0u4OaZH
	 hEg/M1g9ICfzQZq4Kt2joPjaBa3eXbPFp6K0uOJk=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
	via ip-206.mailobj.net [213.182.55.206]
	Mon, 21 Dec 2026 14:45:00 +0100 (CET)
X-EA-Auth: Ni+5o2116j0rZ8N7fJwoJbotnTEMRSUapy1GWaiRKg02DLiRXyC8inG1IqYBGMV50NztskaUS3Jo9/sek1wkEpr+tc+GkTze
Message-ID: <25301f86-00a4-4636-9e3c-76afd27ee628@mailo.com>
Date: Mon, 21 Dec 2026 14:44:59 +0100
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
Subject: Re: [PATCH 1/3] MIPS: Use the generic ELF definitions in asm/module.h
Content-Language: en-US
To: Florian Fainelli <f.fainelli@gmail.com>, linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org, kaloz@kernel.org, tsbogend@alpha.franken.de,
 open list <linux-kernel@vger.kernel.org>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
 <20261220165444.2601479-2-f.fainelli@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261220165444.2601479-2-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 20/12/26 17:54, Florian Fainelli wrote:
> The ELF type aliases and relocation accessors for 32-bit and 64-bit
> MIPS match those in asm-generic/module.h. Include that header and
> drop the duplicate definitions.
> 
> MIPS already selects HAVE_MOD_ARCH_SPECIFIC, so the generic header
> leaves struct mod_arch_specific to the architecture. Keep the MIPS
> relocation types and accessors for the special ELF64 layout.
> 
> OpenAI Codex assisted with the conversion, testing and commit message.

With S-o-b:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> ---
>   arch/mips/include/asm/module.h | 19 +------------------
>   1 file changed, 1 insertion(+), 18 deletions(-)


