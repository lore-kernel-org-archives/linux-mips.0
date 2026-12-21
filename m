Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846474;
	b=3yD0F+E2jggxTNFt7ojAtSoH6u0q2Qfa9PstbKtYQjodP21C2HPO3CKME16Mi8nkkT7R
	 FXCdm7TpFd8R22MZTqwAxhpq4y4ppE4Geg5Oev0XzvRCDdg7pMa7qfh2pov0eUZS9JtcE
	 QYzZQ89RyWc3RA3DOBhCuhdlaoNMtG00jQVbOVkZnIFnXKn1/j3Q1NCXCu4FvX8Qqq1eH
	 zFjvWzLf/qtE2qFrwJnZmR1/r9Ve/yhcwdraLSKjGhxjEih3P0/jkmQCH7OBYSHgkzym2
	 RAEgVJd2ERZL1gCUEmJVh2MmpK/aCR6OfA1H1w2AicGphGRb1h8IVUWTT8EQeqtRlSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846474;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=bbmZPUyTu3G5TvTriIvVMUfD+/7G8ZJcIUKeQj+YmrQ=;
	b=X10m2DvMN/cFB8ZgcEdDd+V5iof/lOJEwWoRAKq3OBYWRhEmkKx18FZx/y/ahhK9rLmE
	 6rmIOqltt6HfbqmunTvF5n8OhgMbIxHT0NjrHJhVJpcOl58jHYZVq3t1es/cL/RFsrKI3
	 f2s20FYh4D0A0nI1vcJiAjxEH7MRkAEF7bcIbdlBNXHcmZcaZ9PBBaO+Ov+5GYHJ/PrbE
	 ALEmwuSVQQ7YUq46Txg//jd2llAIEa+fXUFNoEorJ6fxZdCMxt/L1qTpK6epyFKcQGhIY
	 b5rGLtnVjpER/dFgQQ5I8L1dcpO0b4oPU7gpIbPYZegri24MguyMHZD3kPkwAPljPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eNx66DGt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE7A606A31A
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 09:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eNx66DGt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CDF711A1B80
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 09:47:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A2CB860360;
	Mon, 21 Dec 2026 09:47:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 40E7B103C10D5;
	Mon, 21 Dec 2026 10:47:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797846470; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bbmZPUyTu3G5TvTriIvVMUfD+/7G8ZJcIUKeQj+YmrQ=;
	b=eNx66DGtY3LAV9FNU1hHGTMCjllz6SP/fcwwG7113IruD/XTbcaMkMS4Wp8VhoJFYRO/am
	imoZhhmLNeJuVat7c5VD4e2VV514eqi2TkE4bO1vIjgIyPI32bXOEKDnxdLUxNkQ91pVw5
	ey/lOEhAVKGcUBSzyv8nFM8hjhnWPuWrxGMnQ5mtp2Z0j23Wyoxo8IvSgKu7HQdq0Z+ppd
	F+Pm4TSbXbSD9iY+U6Fg6tLys+0R4yczYbRbBw7vWPqfnmAEyHnEwroDF+ZI78g9StH9Tp
	bUgxT9cFRsutRgV+aV1MNwDvKhW4elXDpvDP6I82g5gusjPMe5A6PzT6Pd0a/Q==
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 10:47:46 +0100
Message-Id: <DNQBDSYGQ0XG.3RLJQT6SH31QZ@bootlin.com>
Cc: "Vladimir Kondratiev" <vladimir.kondratiev@mobileye.com>,
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Tawfik Bayouk"
 <tawfik.bayouk@mobileye.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 0/2] MIPS: eyeq5_defconfig: cleanup and enable HugeTLB
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
 <ayaRgWeBTg2Zn7kP@alpha.franken.de>
In-Reply-To: <ayaRgWeBTg2Zn7kP@alpha.franken.de>
X-Last-TLS-Session-Version: TLSv1.3

On Sat Dec 19, 2026 at 3:15 PM CET, Thomas Bogendoerfer wrote:
> On Fri, Dec 18, 2026 at 07:13:54PM +0100, Th=C3=A9o Lebrun wrote:
>> First patch is cleanup of two lines that are now useless.
>>=20
>> Second patch is to enable CONFIG_HUGETLBFS=3Dy which has been tested
>> successfully on hardware. Note that Transparent Huge Pages (THP) is
>> another story and can crash in arch/mips/ generic code.
>>=20
>> Have a nice day,
>> Th=C3=A9o
>>=20
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>> ---
>> Th=C3=A9o Lebrun (2):
>>       MIPS: eyeq5_defconfig: drop implicit lines
>>       MIPS: eyeq5_defconfig: enable HugeTLB support
>>=20
>>  arch/mips/configs/eyeq5_defconfig | 3 +--
>>  1 file changed, 1 insertion(+), 2 deletions(-)
>> ---
>> base-commit: 94216eff21f294eaabb5bd8fcbc89731e87993aa
>> change-id: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6
>
> series applied to mips-next

Thanks Thomas!

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

