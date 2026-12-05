Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494781;
	b=gYe+oG8D4Jmes0g0FLvOSH3hWvb+2Ze58jTnr5JoHaCZFVvBhYPUAZ1in0CZvbaY7cz+
	 jeUhstFVO0u4cIw41+IYAu2L/ZYm4U4/ncNRDEZ5Q2fRU5j0ey/jVgO7vvwAQnxHkgn3j
	 XQA4PIbum2mThuhjzS97MFasPf/Fp+hSzl3nC9n9r+k+mbH+GlxW4uLF/tfd09VE7sYuz
	 JcBaOygeYW9IsCiZHKEbdKlhVr5bbcR+v9jlPlnW2UYkyCdgAm06Q8y6TlMlZry7XI2Qa
	 Wvu1mbgdTFgckJRmTqRELOBU3clJwuRNCp5/h8yLU33sRp19s0Hi6IewJAB+CLHq01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494781;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Em0V4hkcEk85O5shSlvwiaCD8y84kmGiVm98PJCHyck=;
	b=MH3mxCULG1sgsP1i1NU4N1RllW++hAgMNhQhALEuySItLBKshOFJU9lhbslsasVWr9iY
	 OmxfQVdqsQSX3F73FkFquUm8PwFQesULv1n3l1sn0Iu0xNPUWqglJkjgCWw0EZu4S+SmA
	 GuFZ5XxzbAQwD6uniI3BvvadV0dPg9WiQ3jXOXSgTLujXVPby3CW9GILI2MJAafDsAPvf
	 XkTzVRrtzkGHXDhKRJMmYutoXSo0LQgtAd7m+SPnfcH4fOWZiUq0eeMl+zMVUTGKowrEn
	 k0glAjNRygp4orGvkiVD/bGpXd6rmHfKzhPyo+TJPR85EtE+XbTRKsc7B+f6AnzUPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="CBjcTs/K";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD649606A322;
	Sat,  5 Dec 2026 18:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD649606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CBjcTs/K
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id EC85840E0222;
	Sat,  5 Dec 2026 18:19:36 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id BNf5r6yvH0In; Sat,  5 Dec 2026 18:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796494774; bh=Em0V4hkcEk85O5shSlvwiaCD8y84kmGiVm98PJCHyck=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CBjcTs/KcepjgzglGB9hyAGbl0OIbg71oMjqCPlDP7UDc6YeYk24NYa9ExDsp6FpT
	 oYIycg/n5sH04Pip/VjcBdR15hoaiR6Qm4kmPlsJLb4Q7F4Ko0YIJxDKOUFxbSdeH8
	 /stu8dXnojZdYLRuJCHlJYMpsGOKlwUV+n4WU5IDrr9O08jxya3Gm9hZfycOmn7LeT
	 8CO13ewttO9q2/9lN0ou7YUT2WB7hfaJ4mTl++0x68fD+V7H2Po8TNs2A5IufXTaYJ
	 B/shP0wHV8MB8UV0lCFapxc/gjGNBecnQiFMffiRGr3BomTU1vhHQNv/SG50mb2x95
	 G6BldZeZjLq/qfwKMN8vdVCXtiLGGI33R6hEF3PIuPPhT03a5L3yR7zTi17i/Lksk2
	 ziNc60rwtlfLOxALkAK8K9PieL8/qKlBVitVAaoCjbe7OHaKW9fHP1TP2o7lZgZIVJ
	 nUK2UHmLTfx9qUwNHXBsNcPRNRYULEpcvvo+REeONAW1TIVgpnzceCvLa5/OVe3aYf
	 lI5E6GxrebV7jGKNW4G27jcPUvD3jXI2ycQtTwyHeqLifnljgfDZ9sjQ4E1ATXfZC2
	 SOLCBx6g51ntr90umiyyoviGf98aGbuEtyRHWy1hG+Jnm9XJ1ws77yKWOO4XJaDkx0
	 e1RIbM86J8x0PNxKGvOc1ib0=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6B42E40E021A;
	Sat,  5 Dec 2026 18:19:27 +0000 (UTC)
Date: Sat, 5 Dec 2026 10:19:24 -0800
From: Borislav Petkov <bp@alien8.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>
References: <20261114121516.1306-1-chenaibing@cmss.chinamobile.com>
 <axP2Vz4eg87Tybol@alpha.franken.de>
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
In-Reply-To: <axP2Vz4eg87Tybol@alpha.franken.de>

On Sat, Dec 05, 2026 at 12:32:39PM +0100, Thomas Bogendoerfer wrote:
> applied to mips-next

Please unapply it:

https://lore.kernel.org/all/20261202211435.GAaxCKO984UgP1llg5@fat_crate.local

And for the future, it is enough if you ack the EDAC patch but not take it
through your tree so that we avoid cross-tree interactions. I.e., imagine
we're doing some tree-wide changes in EDAC-land and so on.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
