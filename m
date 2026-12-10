Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921690;
	b=4SkV3aza7+9/Y2Xax+akzETpfANOfbvYLCHY8iG/6o5ULpzqxpLooBHNJXFC0R1HENn4
	 Y4lFk0tRUT7zup152OIAucnWn0oqSqTPe1cVVptSrdiZqFM5iBty7/eIoh4UWfmZuyDWn
	 mS4d+aQVYtFiKDnaxoGiWYxUwpfy0Mfp0BTBQs9g5yWYLbA6LMApGePJQtWadhc7ZTnwc
	 bLKlwKjcY8sZannIGUgSWDltQdvHYqFmAc/l5hh9GYd+fY0M/zqYQ1gnkpDJioXq2eQlh
	 EKzun5rw5eSleGIpLFn0VpaXTpdOvN0O/rlAqKBOs8U6Is91vMQIWWzGe9q4BjXtKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=aANdzlvN+apDymj/l+HIaO7UxYgdm/+6wxwaK+dEvrk=;
	b=QKvRIJSRgxTCL1BBt2pz735EmNvf4THI2M300R3Dd5o9wS9E0GUWw7nSk1NOVSVVPZeb
	 BInJoSeCDaBAGr4Aj/LprRdkm/Zfi0ulknTqA2nluU5MovbMWd+E3mudngeffw/u7o9NW
	 I3uge6x4493ytM4KNCwM8NnPsGZWPgn7jw6MmN6Avq4DCES1XIBQRGBT/wEwKA8sySwPq
	 XpqYjzXmCOGp1QlTmZijso1GDCeo+Vv1tqbEhfuRpmxzuyx03yxBvRyZLveSov7hO2uT5
	 yp5q7AWLw3pU66kUwvPfB8DgcB8JZRrlJXpZJpEmZI0VizbUdtryXCkExmWgQn2llyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjXO4qEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8CC606A325;
	Thu, 10 Dec 2026 16:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjXO4qEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914D11F00A04;
	Thu, 10 Dec 2026 16:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921690;
	bh=aANdzlvN+apDymj/l+HIaO7UxYgdm/+6wxwaK+dEvrk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=MjXO4qEHvCt0k3z1lbInGfkRzGd6gEQJc2SKR/q0Vp3SCllal4UNikUYge/IKVEER
	 LoNGPE51Gt65UBhZTf9PnviL7Ek0a3Iw0JQKJ2HDHumth3rAIqAn82qyv7QPlIcnx1
	 HGrMiZimy8H+1sGUQs89TOa1ln1Vp8M33roZeZb7XLQww8v1qTG9CDPzNhjohjEbni
	 vH0q6b0XFxO/zbWFJDlG7Q6K7ENHI+I8rCvmtKocYMzVQHoYGSdLvazFuGsLCkZgyE
	 /H1svJqErdcU/D3M8Lcc54QBRzz9FoemxGdTub5rmurki9VCbYSmLVpBciTsRqd3RY
	 rwXsrrU45fsCw==
From: Thomas Gleixner <tglx@kernel.org>
To: Gregory CLEMENT <gregory.clement@bootlin.com>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, =?utf-8?Q?Beno=C3=AEt?= Monin
 <benoit.monin@bootlin.com>, =?utf-8?Q?Th=C3=A9o?= Lebrun
 <theo.lebrun@bootlin.com>, Radu
 Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v7 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
In-Reply-To: <87ik112k55.fsf@BLaptop.bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
 <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com> <87y09ziv9d.ffs@fw13>
 <87ik112k55.fsf@BLaptop.bootlin.com>
Date: Thu, 10 Dec 2026 17:54:46 +0100
Message-ID: <87zeudgjop.ffs@fw13>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 17:08, Gregory CLEMENT wrote:
>> On Mon, Dec 07 2026 at 16:45, Gregory CLEMENT wrote:
> I will take care all of them excepting:
>
> [...]
>
>> +
>>> +static bool eyeq_msi_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
>>> +				       struct irq_domain *real_parent,
>>> +				       struct msi_domain_info *info)
>>> +{
>>> +	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
>>> +		return false;
>>> +
>>> +#ifdef CONFIG_SMP
>>
>> This can be
>>
>>      if (IS_ENABLED(...)) {
>>
>> No?
>
> No we can't because irq_chip_pre_redirect_parent() is already defined
> inside an #ifdef CONFIG_SMP .. #endif block

Bah. That #ifdef is pointless.

> Besides your few remarks, I also got a few other ones from Sashiko in
> the same time that I will address. Among them one was selecting
> CONFIG_HARDIRQS_SW_RESEND as you mentioned before. I will also use
> irq_chip_disable_parent to prevent an IRQ storm cause by a a free_irq()
> and request_irq() cycle.
>
> I also found a few corner cases that could be improved and I hope the
> next version will be the good one.

Also please carefully read:

    https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/

