Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581289;
	b=wt+LtQ3HGoYraveEMk3pZy/tZr1eTDozH8gMuqD0kodO2/VihzW4PDj4gq7JHq9vpe8P
	 NnRDIczuXBbnNQ74wODyCWpCJ9c4ivYb9mOukpeYXj5ejKiqjmE9wZ1NQ8cWtFN3roKaA
	 ojyIRShAag2+krbsCjz+PT8M+mbAsky2JwWPjMJ0rZdRIfRpNEdmYWHpYYEoh9ywRGhQl
	 U3vf0/I0Dv+y7jwNo0Qy3Hv8sd0iSO/imi4zcNQWMoNaqHA17mbv+oZ8/yrS6/pWBH/Ht
	 iELELjNC2bsR6m3ZetLD2D7jsMhg1w9zCfgfYtIEeobXn+uqPXwxIrZV+E608E8p2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581289;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TVEKUafliNmo8heLK+yM2Ft4db9a5Tu4ViMBWVBX5+g=;
	b=Yr/chsv9NZWWT6Obw1LqjvTv+EorzYEC4kbfTMgWywnoKJea0fdt5hNieozSESszaT9r
	 cwmVmAvLh9Jh9jFucb4HXs7sVwKJt6J7+ootBRflaNM3oTr7p40ABTHllwRoDT9d/Qzkz
	 L/W8xEQ9RPKGjSfhRZNyvh7sqzKKkw04upVyYqnmXeOExskkf2ptjr0QdzpnX8Tm13F3/
	 9PKAvYe4QwhivXCl1c7BYbNOc6NLJRhuFiZJp2CGK0iIralRUr8bPsPB4en8HjAA6wDPo
	 sMDLf3AIwt4UYGVlnN3zVQyqpk3rUR2D+rT0XtuvzzZU/4jRoKhyQQsPYAo7GRJftXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=U17KP3nf;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA72606A31F;
	Sun,  6 Dec 2026 18:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=U17KP3nf
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8C86040E023A;
	Sun,  6 Dec 2026 18:21:26 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id wtPmKOEkMutQ; Sun,  6 Dec 2026 18:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796581283; bh=TVEKUafliNmo8heLK+yM2Ft4db9a5Tu4ViMBWVBX5+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=U17KP3nfFhWbfE2nYmkrhSEoMAM+1Y5OBY9go3Osf6iZTu4+OtbKLYhn1dypven+d
	 1wzqiiE7j2mzeL2TpU0tqizC1VHTIkxkI4vuqJJ18SLEyBMnyaCfOM5Fe8hHOrOVq8
	 16naU6oR/J7XtYjFq5ryrOfLzmxDacp5gEZP4GEcl7kI7U1n5RBgJ77xRf8CGIdpjD
	 46xJwYEGQnDcGswTV1pJVZoCUX6hllInGByKpZz0pzxDEEipBOeNgrrj7lmx0tiJDz
	 8vVYXOssspuEj/K1pg/Pn4UJYNMEaHUFaXD9aMKqgdXnRoPl2nJuaz8sv7qRox05dI
	 smjdfWSY/KuOZz8zb77sgh09XTrN31SedjYkMQMIt4CRpXzzKP2DwuKryZpSd/Ub4u
	 UmKKBUic2xX8aJa6JpRNfDV8fDBPE2QCFBag6BZh2K4dO/LuMqBReRyJCzkSAetQsE
	 hd3Tnbo9r/ajknM+o0i62vc5Pa8Q677+prPDf6ShwwBgOuiu7N9cIvRVP9TXpkyvKB
	 att9pNpfEsKGolxf3Fcg54PhGOYZS7nmRnnbQqVqCW5yc68ovQn+XWtvbeMjvr9RWD
	 3R3mvZjD6n0aQR7eNhsoirqjP2qbzTC3xk5NDNdzg80kSwS7tB4NJRspusa55MjfN1
	 0Nxk5tbTtiA7tmbFh8rvHxkY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C41BB40E0222;
	Sun,  6 Dec 2026 18:21:16 +0000 (UTC)
Date: Sun, 6 Dec 2026 10:21:14 -0800
From: Borislav Petkov <bp@alien8.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <20261206182114.GBaxWnmi8K5943Qrm3@fat_crate.local>
References: <20261114121516.1306-1-chenaibing@cmss.chinamobile.com>
 <axP2Vz4eg87Tybol@alpha.franken.de>
 <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>
 <axRsZT8JY1vsCps4@alpha.franken.de>
 <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
 <axVCb8cPgDKIr-3u@alpha.franken.de>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axVCb8cPgDKIr-3u@alpha.franken.de>

On Sun, Dec 06, 2026 at 12:09:35PM +0100, Thomas Bogendoerfer wrote:
> [    4.656628] EDAC MC: Ver: 3.0.0
> [    5.024039] EDAC DEVICE0: Giving out device to module octeon-cpu controller cache: DEV octeon_pc_edac (INTERRUPT)
> [    5.034536] EDAC DEVICE1: Giving out device to module octeon-l2c controller octeon_l2c_err: DEV octeon_l2c_edac (POLLED)
> [    5.045544] octeon_lmc_edac octeon_lmc_edac.0: Disabled (ECC not enabled)

Tony had a valid question recently:  that driver should not even load when ECC
is disabled.
 
> while it's disabled in this box, I do have (offline) machines with ECC.

The point being "offline". Are you going to actually power them up and do some
work on them? I know, I konw, I'm asking the wrong guy...

:-) :-) :-)

In any case, we have been marking obsolete EDAC drivers as orphaned because
there really is no point in supporting them: no one has hardware anymore and
even if they do, it is not really a practical thing to actually use them. 

But your call - I can pick up the occasional *tested* patches for this one
until you wake up and send all that obsolete metal and sand for recycling.

:-)

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
