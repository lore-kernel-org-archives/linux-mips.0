Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620349;
	b=SZ/DtMQvEBzM2RumomeStJaxYgxWR/yQC0PDM6e+Jaq9Q2ekAlCD7NKwiIPsRlnjDEyd
	 TKYzV7AT7IwzzcskO2yKoQUPmQ+l96r2KspMciUTkbSiTmbB9Fp+bxXn3doNhZUKx6R9y
	 QSKVCXzyhA55G/ss5mpZW3Ktee+KbPuKrBZtvBQPflXoSm5WfEPfkvUB+LKUh7md6OLtF
	 QKwoFyeMHLV/ksz4aSwjr1aJKaDlWEasGKdfVLkoU8SKVpKuIKz/cwMeRsGuBYB7Vm/XK
	 rh58hCnQto6w+NSz0ye5liN37eSxrd8mhMz4cX/c5Wrez5LCKW7uONh72ZhtUuFVBbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	b=G9WpNxSDJGA1nqI3GjwR+pTJSdpWiijFU3EuIms2p30L1LH1VFJHuMo+nwp2F6FUyBmS
	 XLyi9hFJiqOHioDXPgWuj2AGIrwRKBgewzdvcZecF5TbjoHBeYsqAcOSHCHvbNCiYPX4C
	 wPohVb6/Sa3j8T6ricbaoAtPVvIcR8c7hTTPO2baq5PJ7QWGzrO1M1K4hmfRcWIRbbFtx
	 uBwRimHEWCEZ4z2HLhZbnMGrxI8sQaxiFj+StViuRwASrbTLmjhEsH8VMl+ZV0tVMLlYb
	 UgKWbaR9u4pI7/SIqzttacT7Cl1dF70/kXGW3Ns86pKhTYy7bbGAC7zD7gfWmToaoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3003606A680
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3003606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1352167a91.1
        for <linux-mips@vger.kernel.org>; Sun, 06 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=YFW6cqAFXWqhiDEqCk/ZB+n7cYC4ZDX40+03ohZz+Gg2kEjOZ1YqCsaCOQTg9YzM4/
         ClRfsa7NaAGho+Qzr5a8kjHQhazuptK9gu/ogEoR57GSuDp+UPm3vQ4adFraQ2bDQ9fR
         +hNVltDHhB0ztaTTnuCbetj7njg6kwi0zNq3zbFITAivy0wtNhmaiwrjtrliC6sQwnvy
         HzawAsqmtv+RjeN7fN3ECrmmMOBeFji6QN02nCiKlH1Bu48Gp+p9JUWX2JFLjZTv86wt
         EPMbXSrYCwYJ3kPR3rB4V5kuNe1GVli6rdHsC7LphSPDcY7d2O2+s632mkvFYbhwaQSr
         bVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=BH0sRFfs5Px+fomr8w/XDnkAFg16UEIBSgKERdtnYAeEHwpR6qdme2dQ0JGEfHkI2/
         4pSN3D4tr+apjN55DA6YNqPa9kmG4sWJXp6F19gHadEW4LFY7YJEjdcv6W8t/wH7iN20
         pYRwSBVrPJDBcG075nAGGDchy9oAuKfeSAgPyG503p6ziyWZKkJZYAhtx9xZ1jcvvbnj
         sWSvcf9qPHyOdp63FinO37MiRh5IlEHeOfjXCNqJhPtDBy8Wdrj/Ctr9DirBJ9Mk+Pke
         RVGKxq0mF1wAI7G92AwqI3d1WCbLNWyk4BKm3JuGoStLKFW7s69iLg6pJB2gIt18sx/+
         6iIQ==
X-Forwarded-Encrypted: i=1; AL+hErEZCuB3+P9mk+2aRVc4YUG7A1myOauA0rMQXl/vB0TiH17qHbpwapeYiMgx4TPRCng7WKKASS93aQ90@vger.kernel.org
X-Gm-Message-State: AB4q+uHmyhnQ3BIXfpbeNIbK2eZi8y+HPiyAVScnyDLnF0waCVyEGGt7
	trfF6nn63Ub/BaRrf5qWZIlr6xT7dlFHzCihFiyiW6Sc1934ef22Wa+P
X-Gm-Gg: AZFdTZcb06sj3+j7ORmlDnM6DMAF7B567m3y/0sGz6ua3lrxBT2BwwKXKMB+U5VaXA5
	bu3K37fwAkpI7PmScQhGRN5VGNAmkDsMayThHyvmrPjUonNxaUDESkDMqXbz8wbSMTfOHYD7ItY
	0Du6POmv1kLEFDe48FPI/WzFT9afu6GpT3MQASAGX+BWplN+onxUQxmvOrqpaIKQo0HXlYis47g
	mdEFVRNlBUqDEMZ2MnFIWdHGmhqrkKnKRcjR1q4/cJZhsNZENRLvmXuoRfCj3njNi11n20/BTDI
	IMRG5TTfZUCm79fQYALCNicVBS6et/x6vl3C6uwdHiMX9BNrgRf+vs58TQRUekrpY43fjM0oZG4
	iocJxOJE/q42+9pNolq+EpQMkES3Zn5Ybk8YdtYw2iNQdpu4TdR3630UI8RLBBIDdpN0bb703g4
	7F94AGltN/2q275gEhOz6FYrKYLftj4AUTd3N2908kv+Opmr0U7OEjrBgfMSmSla+xjTRX+Xgix
	JW95dQo26P3pG6YZln3sQhRIzkvi5C1sGlJZtR07LjjI8wMK5TKPrQAadPFpJ5uKWwwtIfw96S8
	07icV57L5P/q3ebHbAz51Rx+DZ/SnGcrh1QZgudx9XNxg3WFVuVcTILzfP3nHZN7x4AG5wKnFzv
	AAi+Nc8f1fbXKr7IWI+PVl/AjSwuDwUIvUGLuG5Mg91AVS7xhQ49jb8Y+HNcIyaC6aCfw8nb2Xo
	9aDTWDugUaWg==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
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
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan
