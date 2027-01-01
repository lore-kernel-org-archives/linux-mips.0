Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822522;
	b=XmFYpi6y0mEINW6X7mW/PVk7BYSCjlD/unssrtAYYZWIwRoqCe0Nc+iBDJ9tuSbeb5HT
	 tQI9VTL4jRiVLzQxcSY3bGwfWt//Di37yZWg8psrt/i2gp7QzBU5pWeUEs40Bi+L5KdF3
	 XMgCDFEqHv+fYjTYtlzXUFafvanK0t8ak8ZV1dTgsob59JO6EELPYoyS9p+RSMA82b/n0
	 JxivRYfTIi7vY2UibNVH2H9TZnzdjSdpd5OkaZebGkl0O4BkPwsEJ/DW40vFityhRjN79
	 GpyjLwR+52MCTIe9mpWNOBRGLaqRAoUtYmqGLG31cYoKBg1n9bjhu6VVMMsTAwfbH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822522;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions;
	bh=gBRT3fAKM6NzfaqTo8Q1o2aHmQMaZfAnTNEFdI18kro=;
	b=qdQ/uQapaKlKp0CaH9iLYEnq+o7xluFDlpLobhEJgrRsQX367ZfpuuokxnENdqdD93RO
	 lIXQzjw16IgxtKt0l6xnyg1jAx74dTEzkOpad4rCd5PS4n0GHfY5zSKC6F89l14z1bwLx
	 KQHeKYnBuAXG3kxyqDCaVfA/xAFR54y6IgSe14s+azQo/CP6E88rgzRF60DdEpNRWXA78
	 B66fqAjO1udKu4XOM2kmN0u9ADosJRn+cPwcRWuEzmonEC4NYhOVZHo2C6hd2zG37yFlg
	 2PWYRk43uhsTjjbcopS1cApxFCuXEj8cFOSchb3asx2mdr9OT8ZWtIWw6PSOwsyM67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=ckiZf12p;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D47606A31F;
	Fri,  1 Jan 2027 16:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=ckiZf12p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798822520; bh=gvtbe6lUKGf1fSxjkN0218MDrurmrxhY9mTovXc+zhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ckiZf12pBSwTyF7xzc/vgrsU3ORGrYMGRnnA4bGloSi+MbkyVrGcywxOa3oS2Xn2l
	 EVoxIbc3VjoO83HtDsYspbZNCn1VLCbf/rY0D31PSNvtoKzSExNllW3DjSPp74zdYa
	 aTZReoerGzY8+WsUr6MQuqXSEy7rB9/cAEt8xFF8wtgU44rZIu5hTkaJXovkA5s6sD
	 EphT9se8hPPSYlvNsG223/5JYDws9U78YiGh+xRvFipIKZqgaFx9m7lTsNpCFD8fGS
	 of2Ac2IzwrHeU7ob2WALfHO+Vn5R52EC5zBKZauuW5NW+jULvn6g2QO/H8NrqGRqWR
	 qFVeT++W2E/pQ==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 1181)
	id 238D7120184; Fri, 01 Jan 2027 17:55:20 +0100 (CET)
Date: Fri, 1 Jan 2027 17:55:20 +0100
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] MIPS: Octeon: fix core number mask of CN68XX CIU
 registers
Message-ID: <azfaeB97A4eI9mnq@pax.zz.de>
References: <20270101164938.2354283-1-f@zz.de>
 <20270101164938.2354283-2-f@zz.de>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="391uOXttrhaxP/ko"
Content-Disposition: inline
In-Reply-To: <20270101164938.2354283-2-f@zz.de>
Organization: rfc822 - pure communication
x-ms-reactions: disallow


--391uOXttrhaxP/ko
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 01, 2027 at 05:49:38PM +0100, Florian Lohoff wrote:
>CN68XX has up to 32 cores, but CVMX_CIU_MBOX_SETX(),
>CVMX_CIU_MBOX_CLRX(), CVMX_CIU_PP_POKEX() and CVMX_CIU_WDOGX() mask the
>core number with 0x0f. Cores 16 and up alias cores 0 to 15.
>
>IPIs for those cores go to the wrong core, and cross-CPU calls never
>complete:
>

Forget it - Imre already found the same issue

Flo
--=20
Florian Lohoff                                                     f@zz.de
   Any sufficiently advanced technology is indistinguishable from magic.

--391uOXttrhaxP/ko
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEdb9o7oebX2papQ/KkN1BIMsJ8i8FAms32nYACgkQkN1BIMsJ
8i8QLA/+NoiBRYSF5tZYCjBm8sG430MQYLR1oJuVkExUCVD2+sQagi7+T1+pdk72
SPImK7dbspT+Qjvhakp7TqhchWK9OdBSo4O8x+lwbEkk+CK71QRDlxLif9QruUGP
k6W1j/V3wlbN0+S893YYlVIL/MAcr0X2cytCSA/m2W28S8j/O4/ihMWVzcVMrpL9
ABNunJAvJ228/6CSWjf/0eywQI6bulllOiWb2iiPeGSM76elXh1p8Wt/ElfQfh4X
/8YaFG8GQm6G1U1TX+H8SIn1NkA4QBr8HKVUQAFJEPwzTThaMmUnkb84hgxDmnhJ
7DAv6fuAMFIIIqRAcI6oL78LS8RADDyPzHK1iR6UHxAyLVTiUKP9sE/Ox7tQv7ns
ELhsCCmsH/8jFyXirFL7dPUN0Jod+AsfR4g2tMzwV3M9MFAAYonC8bnb4h+WwK5V
WWHvXaOscAOsCXxcqPs/OskBAgvbULh8zjgUHWnoWVIAT3Um1fOfh2N8OC3FI9Xe
2WvxFYi4Ln0tz/dGm0Lnjlm8QQkQu4de/Lkozs5LcOAFuomaizz8y3ti6HjmZHMN
P9SoUxyqxyqogAwAUejo2ECjKs9uMkgzCpstNQfMoNG9jy870alhm7paHQ+9Zy8B
dTp+3KFwKVwFoWs+FwqO14QwfoYB605dGhSfb8Sjwvz0+Tk2mbA=
=TQZf
-----END PGP SIGNATURE-----

--391uOXttrhaxP/ko--
