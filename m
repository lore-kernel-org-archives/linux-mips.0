Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689952;
	b=ySNYLjDUTiAV8GBztf/lnDcdJ+cEAXVZB937+QLI6YHmQSuxyf13tZVvtBoBZkJuRS5G
	 EpXA9Nrd7V7/S7cP6wzNb2BAsZUzDkjhVlL+IS+nfJSS+YDAQqjjavhz8vZDLfahHCNk/
	 CacK9lDetrM8r3OwXTrEeg9fpH1dekA/DFHfu6m9wrkM5WgmQ/Z4A8rKsAhuBMetIXxqp
	 K1XrODAqAzBkJAcacr/vDEDvIAVB/RxOvuTrx/I8P+xJOcFnbJG6bcmUaWVkLOpD69R1C
	 WGuQbDhWFxcA7FCRXQtPDPdqloMo28kx1Ka6CBkIQdR2s5RtUb1uy878TvQrqOP/9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689952;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bjmdQiK+lzZgebpOYshga+Rdoj1jURPg90T1jFe5EmE=;
	b=vOWduANhHSDaXh5fcqyTTbTf417gUmjSRwPLHZ2TAYl1T3A6dNQG2nMi06SRvwkx0msH
	 tFDJU+YzvOanIZOf+60Un9buloh7kBJTqt0krEic/m9rvvFo2345RxsAdsf6Fp9cLGwq5
	 HVb5NV66qAqENeu/a4xdggVHqiXgNns1J8oEx1kEmqn0pw2lzT+jA7ZsSY+e9AApTKRSq
	 7SR3Ee/1iYIZp0zAXtax6uL8mOUMXsER/obkevfP/QLtFhtDVjAHd17CJvZgdFu2pMWXU
	 3I+eJwGs/bgGr/9XHHbkdx/1+13UV3PZOH2Q3kgeV0LDf/cNmDzltjt+T7o0dGRZ7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52021606A33E;
	Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52021606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 7C197100491; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 00F08C1128; Sat, 19 Dec 2026 15:14:25 +0100 (CET)
Date: Sat, 19 Dec 2026 15:14:25 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
	Paul Burton <paulburton@kernel.org>
Subject: Re: [PATCH 0/2] MIPS: malta: Fix ASCII display DT node
Message-ID: <ayaRQVohTBU4IeL_@alpha.franken.de>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 11:35:41AM +0100, Philippe Mathieu-Daudé wrote:
> Hi,
> 
> The Malta DTS probes the img-ascii-lcd driver with offset
> 0x410, which is the ASCIIWORD register. The driver writes
> character i at offset + i * 8, so the first character went
> to ASCIIWORD (shown in hex) and characters 1-7 to ASCIIPOS0-6,
> shifted one position left.  ASCIIPOS7 was never written.
> 
> Patch 1 sets the offset to 0x418 (ASCIIPOS0), as the display
> code removed by commit 0b0037490f37 did (Malta User's Manual
> MD00048, section 4.1.5). Bug present since v5.0.
> 
> Patch 2 drops the unit address of the node, which has no 'reg'
> property, to silence the dtc unit_address_vs_reg warning.
> 
> Regards,
> 
> Phil.
> 
> Philippe Mathieu-Daudé (2):
>   MIPS: malta: Fix LCD register offset
>   MIPS: malta: Rename ASCII display node to 'display'
> 
>  arch/mips/boot/dts/mti/malta.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

series applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
