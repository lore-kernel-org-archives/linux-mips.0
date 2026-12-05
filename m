Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466213;
	b=i1iRisDiSn/9EAp9itIFMJTIwjXzHWlYgAHCrW/sjGaD3wLSLmeFjBZbJo10noldAtUS
	 z58UIQYZ0w2iN6zxrGlISwAdXgex63R6awZ9k6+HVZIflnaDStZ/JUst3skgvIy0Ccks7
	 F3dhthCmVmFjAOYEChkHtOS14a9UN/CSE37Uy9gOUlsLPIctUZXgX2SYMPcA7QgWIYLQL
	 G6irpyhcvuWkQ3QI4uROiLTjrgPcSfQ0T47DuRNimH+T4yMjjappO/uJfY39+tjvuzgmK
	 63OHabPO4mBABVVeL13JfUdS4JsKVMzNmYZSnLIqFvt3kp7F411orKnNeeSFNlzLtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466213;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0r31p4B+hh42Opg2R+wzUFrbZtv5BS2JlqAs1tkdgSs=;
	b=xWreUGbQ3Jq6DrGh2gG7Ui5p5tgallmQ5M2gJ7eXnQTcBcCLSBY7kitW4mGRnCOlvnqq
	 z3mfFrcdRkLldIByFmmWiGLf/ysIxCTR5VHwLjiZbgnYf2rrjMDhwz3pyXSCiIcuKaAX/
	 +iNF0DbQN7xO0CLxEay4j7rBppoo64FhPZ50pNQERPL9UqydMEFwHaKb2sN7d3P7M1Nj/
	 tbqKzXZ0ib/NoAvWGUUnizjVNiuhuu19msRDvrSKB0pF1oMnc8DEOPZyy+7l7mY3+Etde
	 04tm66N49sI3XESlF8bj5agUKaJrOddPirE9nBDFWrjJiD7YD9IMGKnhKKZTXs8Lueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E4D606A69C
	for <linux-mips@vger.kernel.org>; Sat,  5 Dec 2026 10:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E4D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 6E6AB10045C; Sat,  5 Dec 2026 11:23:21 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 2A513C0B3A; Sat,  5 Dec 2026 10:38:37 +0100 (CET)
Date: Sat, 5 Dec 2026 10:38:37 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>
Cc: Jiaxun Yang <jiaxun.yang@flygoat.com>, linux-mips@vger.kernel.org,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	stable+noautosel@kernel.org
Subject: Re: [PATCH] mips: drop redundant 'bool' in 'config EYEQ'
Message-ID: <axPbndwGS4Cfq1ny@alpha.franken.de>
References: <20261201-mips-kconfig-fix-v1-1-e0318c1f5aaa@bootlin.com>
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
In-Reply-To: <20261201-mips-kconfig-fix-v1-1-e0318c1f5aaa@bootlin.com>

On Tue, Dec 01, 2026 at 12:05:35PM +0100, Théo Lebrun wrote:
> Drop a stray '<tab>bool' line. It is parsed successfully because its
> type is the same as 'config EYEQ'.
> 
> Fixes: 101bd58fde10 ("MIPS: Add support for Mobileye EyeQ5")
> Cc: stable+noautosel@kernel.org # no need to backport; it fixes nothing
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/Kconfig | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index dac3ec5120a3..fbbce4398a08 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -661,8 +661,6 @@ config EYEQ
>  	help
>  	  Select this to build a kernel supporting EyeQ SoC from Mobileye.
>  
> -	bool
> -
>  config MACH_NINTENDO64
>  	bool "Nintendo 64 console"
>  	select CEVT_R4K
> 
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261201-mips-kconfig-fix-6a2f9fa25edb

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
