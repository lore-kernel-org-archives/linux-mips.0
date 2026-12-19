Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689953;
	b=3uKD54Dxpg1Q/3C/zvtlIaCHRaJU2juY1dlqiQvFeHA3CIJPc6QPelI26I7NbeXdsrZn
	 u8BnbjaSMgZ+OaRq6hYiXDdzZtU/DR5lksFgt1uqioMH+ZNnn8jJPdO8l/OXX82wv/IFr
	 gBzSGExm6BgjfoissjmEEkoMONitc1Bn7Zm0JOXgoYrsQSsIkdebzv/XgmCJ/EznXhNrd
	 NWGQpRmHVuXUBjrLIukMQfgT/PKdS7XQb3VVJ350dDXw9Ro0oaTbGU1+Cju1/lGF4gWT8
	 Jq3lzqaMaUuMzQPaK0/gPHJn4W10YI7hyqBRqg3JKgK5xluVtLYhDABEeJh5e+JzSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689953;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EK/vSZvsq4Qe39UYmK/SuY1ylbIF7ZIcyO17HzV/RRI=;
	b=raTBy7ZyxXjZ4XvJlq+u75FXiXCTdrJpUU7Gqxv0vIooEGqELH8/g4xW9OTBX55bplE9
	 p7kwVi2ZYbMGRI9k1pYserx2AXfGft4aEHGR3f0A0n1QiZsj9FCPWCUAARywgUTlMYbDp
	 RwPj3ROfv6VkRhIHPBobMYxit+uM0Y2hZl4eRZCbz0sh0FAyZnI1SFxoraUnZyjxbrrLr
	 NHh1+mGTxlhwCTIxvysFgJbBJ4UHyI2rFYmcpkoRqClgyMnVA4Kb1i9aijnf2mtk6xBjF
	 WtGpF270kzN7D15xO7pzIi+HI5HPzuOhNZ9NWB7Mo+2vHkolKEykelCa/DSfOktR/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29390606A33A;
	Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29390606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 782E3100494; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 31D10C116A; Sat, 19 Dec 2026 15:15:29 +0100 (CET)
Date: Sat, 19 Dec 2026 15:15:29 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>
Cc: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 0/2] MIPS: eyeq5_defconfig: cleanup and enable HugeTLB
Message-ID: <ayaRgWeBTg2Zn7kP@alpha.franken.de>
References: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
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
In-Reply-To: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>

On Fri, Dec 18, 2026 at 07:13:54PM +0100, Théo Lebrun wrote:
> First patch is cleanup of two lines that are now useless.
> 
> Second patch is to enable CONFIG_HUGETLBFS=y which has been tested
> successfully on hardware. Note that Transparent Huge Pages (THP) is
> another story and can crash in arch/mips/ generic code.
> 
> Have a nice day,
> Théo
> 
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
> ---
> Théo Lebrun (2):
>       MIPS: eyeq5_defconfig: drop implicit lines
>       MIPS: eyeq5_defconfig: enable HugeTLB support
> 
>  arch/mips/configs/eyeq5_defconfig | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> ---
> base-commit: 94216eff21f294eaabb5bd8fcbc89731e87993aa
> change-id: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6

series applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
