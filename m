Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456501;
	b=o2WpOXSIpanQkknK9bc0speEncxG6vlMOVNSBPALgURtEj9+ukzYEDONRBqvX3V8C9yM
	 3RYN/OUEP8mp0MoJxG301Gu44zJOE7WM+6xEyy2/r6VNNYlqMlwjh/WjQhLAvLDaXfaVv
	 /yxCMIG3VfC5jEu5sQ8X7PmVwYd2hyhvq/NNh5PVtQBCTtgsVY3ZgxD6YEg6w451t0EPP
	 wPEMen802Z8fqBy9+1ddfNxR1fqlKnu2065f9zJ0C6dE8WLZiLmL3yXsQDD15cP57XS2i
	 I34LKWdPY7B5izbwpfYVEpiOfkWe4w75G2QO0ubwmkWabiJ1BJsSbLFjzV+R0LLTxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456501;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To;
	bh=/nby6Mbl0C3AKVkbLB5id72yUHqrCbrLuSdAplhCZ9I=;
	b=iA2OfXeOJdFI0JNbyyrhXiIsvx+7s1o0374AcAXg3RuDpXnGm7YTcve7C2zwE1duittQ
	 kqD/DUg9KMyAd8AMNU7jSI62EFLFc10Lu+JAoxuUx3M2bSXNxkk+VgLtfRnLaOqBRNJub
	 rxl1P2OTulg/h//J/8A5pKxhxBvyiUJxiDA+1Gq3F/pugloin+kzJh7KjK5GAN3/Aw9wG
	 VgPxbLHX+6ShPBhOu1XK+G0iSP64VYQUh5bnqGUF4SbC3uOggCl2RMDPnlfOYwaOVYa4E
	 BO5xDFaeqEp/tGrfguDsoIagBfqVaV8x5ddNSqgnMkxMoOL+zpwtfBG2CCP4SbPVyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=r3OnTs16;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5AB606A329
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 21:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=r3OnTs16
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797456494; bh=/nby6Mbl0C3AKVkbLB5id72yUHqrCbrLuSdAplhCZ9I=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To:From;
	b=r3OnTs16XLq38nvQW6XdJpqt9HBc/KGN1kv5J0f0JX/5SlqxdvuL2pqalYzlhr/Eo
	 3tlc0Mlx9K4x6bNjZFOd76YTnAHQrK1GooJAL9bf4rloS9vXHt2SQYspWb1fWU0Zdf
	 tP72HLGyTOdl26j+RcyBNc6QeCfolHPr1fsQYggk=
Received: from fews03-sea.riseup.net (fews03-sea-pn.riseup.net [10.0.1.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jqRq20MmFz9s6k;
	Wed, 16 Dec 2026 21:28:14 +0000 (UTC)
X-Riseup-User-ID: B3DE2247BA40D1AE064BBAA085B3DAFAB2DBA130FDE8B7084703B2AFB85F9DCF
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews03-sea.riseup.net (Postfix) with ESMTPSA id 4jqRq02H3Hz1xrc;
	Wed, 16 Dec 2026 21:28:11 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v2 0/3] Fix MT7621 restart deadlock
From: rany_hany@riseup.net
In-Reply-To: <20261214162648.19704-1-rany_hany@riseup.net>
Date: Wed, 16 Dec 2026 23:27:59 +0200
Cc: John Crispin <john@phrozen.org>,
 Sergio Paracuellos <sergio.paracuellos@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <1D322772-4458-4B00-B361-DCC9D5975D51@riseup.net>
References: <20261214162648.19704-1-rany_hany@riseup.net>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org

On Dec 14, 2026, at 6:26=E2=80=AFPM, Rany Hany <rany_hany@riseup.net> =
wrote:
>=20
> These patches fix a reboot hang on some MT7621 devices. Tested on
> ASUS RT-AX53U.
>=20
> Changes in v2:
> - Move the core clock gating from stop_this_cpu() to the ralink
>  restart handler, as suggested by Thomas [1].
>=20
> v1: =
https://lore.kernel.org/linux-mips/20260405235956.79535-1-rany_hany@riseup=
.net/
> [1] =
https://lore.kernel.org/linux-mips/afmSpLBEb2OemYRY@alpha.franken.de/
>=20
> Rany Hany (3):
>  MIPS: Stop secondary CPUs before platform restart/halt/poweroff
>  MIPS: SMP: Wait for secondary CPUs to stop in smp_send_stop()
>  MIPS: ralink: Gate other cores before restart
>=20
> arch/mips/kernel/reset.c | 19 +++++++++++--------
> arch/mips/kernel/smp.c   | 10 ++++++++++
> arch/mips/ralink/reset.c | 23 +++++++++++++++++++++++
> 3 files changed, 44 insertions(+), 8 deletions(-)
>=20
> --=20
> 2.56.1
>=20

Please don't apply this series. With v2 the restart hang still
occurs, just much less often.

v1 has not hung on reboot in my testing, and it has been in
OpenWrt stable with no reports of the hang since. I'll look into
why v1 is reliable and v2 isn't, then send a v3 based on v1 that
only applies to ralink.

Rany=
