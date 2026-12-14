Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265057;
	b=iP7G2pf8zQd1FTa8SEH5RBD+jAIWzq8waGLAnOTkpxV7Z5uCKVZXSRVd3WKPvF2M5rsO
	 gaCMV1PF2uwGMMwlv3xFm1eETBmo9W7b2CiXZ/FH/CRtEuksfOdWbeA+jME4IAWKPjSaG
	 ZRHk0Bdw4ElZUwGIy0pSLXU6B/PLO/zDFBWBSA69TCYKjrQ9C3wAby6iheOJqy0CK0Gs0
	 6m3bChLsegF7At6YRHi8x9Xw9nbZZa8C7c39dPXpahxjySdl3i6lRINZtkqVnLE1xhO14
	 2ntK/JrVtHMI3rEXf6piCz9fwXWfzDARwPSI7Tc3qmHjyAcrOU9N3oqrEtJpNWtEGNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
	b=MxQiWiyo7j/xDboDGbJq02OlibBs0nryZsDyH2inBVxjiHGdx9vdsBNqwd3qX+QV8AYl
	 UrtCst1p2FsXePBl4NyfTG+xb1l/o0Mcjs3+i+4FjjKVyoH6STvcNWOAPU+mQU/2BKpT+
	 2xfHWZhH4TazvbTy5pLh+nvcox+JcmV0/OKPDbtJgaT6wchGu7XlxNWnEfORCu+6u8km4
	 F+M+DBfapyxCe3Ifz2oUsFlVeKcfrEO/Hb1LydbFddPZHFvJ24kzd4k+mrnqKnWjzhAuK
	 UniikrPi0e6iWNQF7OceJ6j4XAVCr6fvDUPmdFLZj+tbv969PZhi572agmiypKY2JnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukwiq0KC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CatFgofk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91825606A68A
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91825606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukwiq0KC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CatFgofk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB5LT2633275
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=; b=Ukwiq0KCXAt4pL6y
	Uo8greEcS+iOtsAYCTUm3FM7xlOswTghapCeeDbuS5EMo0rvW8dzksyp54Mq/rqZ
	C8mc0sQgjmqmkyiCBtm6MGiX0w2p4bEtcJLNduXl0UjK2O40RMyYs/Q3rsAAqAEx
	WDm3Oep5YKfzpAiqS4qJTwodaICzoPA7m9mR0YgRZxcWg9O93FUPAH9Vi/AobA19
	+YACemFqFsZyRw9pryLHtWY/mnk34afTJK5QkhFu9Q7MmiZlKv68g57esB06eJ/c
	eHLuw3Vdhgwz4NbuHrE+xhTTCLwHW+u2sGj4t39f7F+L1suX2MyyUWY063MvZ5at
	U3oPjQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9pfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:17:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so1865035ad.1
        for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 08:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265054; cv=none;
        d=google.com; s=arc-20260327;
        b=L0RsfDb6g7LBPxvvXJeAGPJspXNwM1RZnxepwfKOAIs5gJHSpg7d1BBmWm7zp1nE2o
         aBCbA2dAEI0l1kmW4qpBmtbFDwHr8jhHzdUprLmptf0g4YejI4vhDnBqysN26rb8eu6y
         lTiHJLuNabF0ud4ziWsLPsICVrfs1Px5rsGo+fUZyGGsSmxKRnqp1H1AfslcEcUWAzeJ
         cBhUZ5oM8N5L6ZQWiYLIMnVhPPfr1HEsloxmfebCmj9s0m0m4DObuY3BiAcijBuLdPst
         4Y0w0h77aC54ovH//ZpKfPWMJcAKGufD1OIBGTthuLCkrySw0GESIwKe7gBOOWqdKnIC
         xw7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        fh=QOKxQcw3lUMnIjtH4bH6udcgH0Y0nW8aeCfUc9eWwFA=;
        b=olY9rMyjOLqVotn/+1LyI65jZ/K0kOFX+ODQOdhlTXrGxhOThpJ1DllF6NwoFDEc4G
         KPN9tk5WqI6/8eboXmZZfFJeOO3tvt04m5vQgv0BOX0/b/8Y6zPZSvdl+OSHB/WyCCcb
         aah3SIy1JylzpmtAiTlwCyfYTqGCngcdsa9PEMzPO3GfJxQWwI0tc5l+lnnHLF616jGr
         1fLWo/nP+fsHc/lYXzWUKQimGDf9v949NeY1fkn2iFZRotPBpQ/iO1Uod6huwUlT+ddr
         nvjxCHLjPnMs+AhHUAt9TkVJo7jIj21BmhqAvccHlPvOQc8+6AOC8VZpAW410CbSahkz
         rwSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265054; x=1797869854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=CatFgofkizVaAuBjZAs/dSHmsn11+xPMq2/5vDGhWXYPtHkexrlOSPUefGmyeETKBr
         iDCeEVvG2QryFSRtpWajX3vAoq4WKJ8r3FYH6eRpVpWq0Y4FzMKffxfZtrqGTZXP1GdO
         d5lfAUxNg1unBMA5twNS7h6PtvsuKU1i7z9sf73FhvvDy4ZhiNhRc8WzCqhuxoPxEcYR
         w5uChQoB6pCbNjoBYMkKzLxrVdG7BWbf+T+dQBZEiY7lIko3eWV2Zylteyz4zyKL7j3v
         4rdTRcWFJl8/7R4KJJ1HMItH9xAkhPrsnPjOGUc9V0PdGVJJakZ1qprFHKQCsVh2YTps
         GnQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265054; x=1797869854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=YCCdQ6HC66AhmXWV/ZfRR1GpVJ4Tzch6zMOv4aHrjxASqNrb6Majg7srcU0xCEn4Uj
         E5E5FnZHshEF/YY/xzDz1lbZFM/F2B5EqLjEVFQOr4hKyEFiH8u5YLpGiErpThZ6PgdM
         VPQrA3m9OuL50pZO3WJYBGJvOxBcgMGJIneTF0s5R7ZysbKWjJaj8e+4mx11mR2VDYQF
         PbVOsiZwm9hCVB+CuTEzhVh/v5S4H9XmGXJbeWzuP3mZtpSxzWUgJMVuQ2pEgn+Py6d1
         anMfl9jXYztoE1wxQwNektxQl1D5Kgf3cmtrDbO2X5j/GR4dmF5Sabn9XDVEjhUHazDx
         V6kg==
X-Forwarded-Encrypted: i=1; AL+hErE2w7q+ZTf0fPEtavKy7LLRniSlfnd6Nku3W6aL8C50oIsj73nWCcYESlyMdwdZbognM9gB4pT7PiOj@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZBkE1lJ/cJAoxil5SCS3iqsz8JQU/71QrMW8HYVuxwnZHWSt8
	bzDyEl8wH0NN+uNGyRoH9eSlXhYy4r6TclCvDLdmteXrOEj+57WkDBlwnuDylGJu8DZZeWUjZ1k
	NDvLHoV0BclxDAgd8MsTm1fnXGivY/ltsUnbOKdTO1VDqkz+Rl+lcRR4Ig9QwyAeiLKhXKWLOs9
	JiykD5sDqkQp4kHqeIbIIEx2NpXefRMl7zvKLlcAw=
X-Gm-Gg: AZFdTZc/d2dw1IFJdwLgKNGkVTAnRJFJfDbffwR9esYK5p0vUKOelWdC4s5tOPwyUKa
	jix80oJrWbsQ/o6HIMzUVElPbnBh7eHbOoLCjrOkTAABSOlwtT7V0dYHIBYqig/+3Hz9mY5NUXm
	HTLYLRqVU2cyug3TEELFrJ2EZvHgJMvT5qJlJtJTEPJTQw+K75GfH2UIhs02p6JTmWh/q9
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f4faf02b42mr4562215ad.12.1797265054378;
        Mon, 14 Dec 2026 08:17:34 -0800 (PST)
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id
 d9443c01a7336-2f4faf02b42mr4561455ad.12.1797265053691; Mon, 14 Dec 2026
 08:17:33 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123191703.179283-1-lee@kernel.org>
In-Reply-To: <20261123191703.179283-1-lee@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:22 +0100
X-Gm-Features: Aa3M54pgrvKZh94qZ-TGnUBvrX36Pqype1_VgVCXm-quitTEu3UIi3SgSycx_4A
Message-ID: <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
Subject: Re: [PATCH 00/13] mmc: Assorted bug fixes across MMC host drivers
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
        =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
        =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
        Aaro Koskinen <aaro.koskinen@iki.fi>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
        Al Cooper <alcooperx@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Allen Pais <allen.lkml@gmail.com>,
        Apelete Seketeli <apelete@seketeli.net>,
        Aubin Constans <aubin.constans@microchip.com>,
        Binbin Zhou <zhoubinbin@loongson.cn>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Cavium Inc <support@cavium.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Georgi Djakov <djakov@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Hiroshi DOYU <Hiroshi.DOYU@nokia.com>,
        Huacai Chen <chenhuacai@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Jan Glauber <jan.glauber@gmail.com>,
        Jarkko Lavinen <jarkko.lavinen@nokia.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Josua Mayer <josua@solid-run.com>, Juha Yrjola <juha.yrjola@nokia.com>,
        Kamal Dasu <kamal.dasu@broadcom.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Lars-Peter Clausen <lars@metafoo.de>,
        linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-mips@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-omap@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Paul Cercueil <paul@crapouillou.net>, Phil Blundell <pb@handhelds.org>,
        Pierre Ossman <drzeus@drzeus.cx>,
        Pramod Gurav <pramod.gurav@linaro.org>,
        Ritesh Harjani <riteshh@codeaurora.org>,
        Robert Richter <rric@kernel.org>, Samuel Ortiz <sameo@openedhand.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, Tony Lindgren <tony@atomide.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX+nShAH3tU6so
 u23u21PR+eQxIPZgqhv5WYSYvvgMLRW3cpqo4IQ+WgXX5Gc/1pJZNwXqsnA494wqBdmISLeP8F7
 t44J8cm1DOy2hhBXie3+k8R/jR3M1uPZb8FRTpuu/05Pwabfx0boY053vcI7iBt5Axn0OyoqcXQ
 gfm3xqD67F8rhmGn3Krmy1IkdnFsQtf2EuPtNFGZv03vEZcSbm2dp4Sbn79haAa0PWqji+uqcqG
 UKASj0FVVcNHa4dliubRGJ1ZKgH0Y+/lY9RShDk0UmEZwSp6/7GrGQiv0xmkes9o7Gwsn5/HYxt
 BihimJtoPUxsV9cTktvYmRJGdo315QhtsCcsLH4STJ1Iz0IM8XNTyUlrKQA8Gz9QIUoNhxeAn4T
 1wSTIpGp+KMuc3/IaNqafm1AsvRRNvvZ7u8T8hDAZXIl+fAjUu5F6VGA8P/vtumSFyZoxMFxstN
 RTsv09OCFKwJ+87ikNw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20169f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=QyXUC8HyAAAA:8
 a=pGLkceISAAAA:8 a=CjxXgO3LAAAA:8 a=48XaioKIAAAA:8 a=XYAwZIGsAAAA:8
 a=Q-fNiiVtAAAA:8 a=zAyngx5bAAAA:8 a=7CQSdrXTAAAA:8 a=9qxNCY_qAAAA:8
 a=hD80L64hAAAA:8 a=7_-gzSzUAAAA:8 a=EUspDBNiAAAA:8 a=yC-0_ovQAAAA:8
 a=JfrnYn6hAAAA:8 a=mK_AVkanAAAA:8 a=KKAkSRfTAAAA:8 a=ER_8r6IbAAAA:8
 a=EVRWDX4zAAAA:8 a=LpQP-O61AAAA:8 a=Js0LpgGrAAAA:8 a=s8YR1HE3AAAA:8
 a=2KMo9-giAAAA:8 a=LDBv8-xUAAAA:8 a=mWjMtPlkEEM1H6j_AV0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=IawgGOuG5U0WyFbmm1f5:22 a=ZApkQu4vJy3rImj-Ra2O:22
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=4LA4qAFo6bo561LpWNDU:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=nDOtjJOgdVjDZ0Gs-Dcn:22 a=1CNFftbPRP8L7MoqJWF3:22 a=3gWm3jAn84ENXaBijsEo:22
 a=cvBusfyB2V15izCimMoJ:22 a=9LHmKk7ezEChjTCyhBa9:22 a=IEsLV7pCC3do9GdgVQpQ:22
 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-ORIG-GUID: fXGLx3F2oUtyXjPbeB7q_k5d6Zff_8jH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX2qEuOJKN+f4d
 uymXqPOh6uvN6orlgav+a5Uk5wL1U3o5Q2d06dPpwgEAi+Pq1q9ZdrbdV6pIH5i+zGUb8PeNSIy
 WXEmLD2rwxd5HFqdkJPx+G9G9zOP8RU=
X-Proofpoint-GUID: fXGLx3F2oUtyXjPbeB7q_k5d6Zff_8jH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Mon, Nov 23, 2026 at 8:17=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> None of these changes have been tested on physical hardware.
>
> Cc: "Micha=C5=82 Miros=C5=82aw" <mirq-linux@rere.qmqm.pl>
> Cc: "Niklas S=C3=B6derlund" <niklas.soderlund+renesas@ragnatech.se>
> Cc: "Uwe Kleine-K=C3=B6nig (The Capable Hub)" <u.kleine-koenig@baylibre.c=
om>
> Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
> Cc: Adrian Hunter <adrian.hunter@intel.com>
> Cc: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
> Cc: Al Cooper <alcooperx@gmail.com>
> Cc: Alex Dubov <oakad@yahoo.com>
> Cc: Allen Pais <allen.lkml@gmail.com>
> Cc: Apelete Seketeli <apelete@seketeli.net>
> Cc: Aubin Constans <aubin.constans@microchip.com>
> Cc: Binbin Zhou <zhoubinbin@loongson.cn>
> Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadc=
om.com>
> Cc: Cavium Inc <support@cavium.com>
> Cc: Christian Loehle <christian.loehle@arm.com>
> Cc: Florian Fainelli <florian.fainelli@broadcom.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Georgi Djakov <djakov@kernel.org>
> Cc: Guangshuo Li <lgs201920130244@gmail.com>
> Cc: Heiner Kallweit <hkallweit1@gmail.com>
> Cc: Hiroshi DOYU <Hiroshi.DOYU@nokia.com>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: Jaehoon Chung <jh80.chung@samsung.com>
> Cc: Jan Glauber <jan.glauber@gmail.com>
> Cc: Jarkko Lavinen <jarkko.lavinen@nokia.com>
> Cc: Jerome Brunet <jbrunet@baylibre.com>
> Cc: Josua Mayer <josua@solid-run.com>
> Cc: Juha Yrjola <juha.yrjola@nokia.com>
> Cc: Kamal Dasu <kamal.dasu@broadcom.com>
> Cc: Kevin Hilman <khilman@baylibre.com>
> Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> Cc: Lars-Peter Clausen <lars@metafoo.de>
> Cc: linux-amlogic@lists.infradead.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-mips@vger.kernel.org
> Cc: linux-mmc@vger.kernel.org
> Cc: linux-omap@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Paul Cercueil <paul@crapouillou.net>
> Cc: Phil Blundell <pb@handhelds.org>
> Cc: Pierre Ossman <drzeus@drzeus.cx>
> Cc: Pramod Gurav <pramod.gurav@linaro.org>
> Cc: Ritesh Harjani <riteshh@codeaurora.org>
> Cc: Robert Richter <rric@kernel.org>
> Cc: Samuel Ortiz <sameo@openedhand.com>
> Cc: Shawn Lin <shawn.lin@rock-chips.com>
> Cc: Tony Lindgren <tony@atomide.com>
> Cc: Ulf Hansson <ulfh@kernel.org>
> Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
>
> Lee Jones (13):
>   mmc: cavium: Remove MMC slots before destroying slot platform devices
>   mmc: cavium: Prevent slot_pdev[] out-of-bounds write during probe
>   mmc: sdhci-msm: Resume runtime PM before accessing registers on remove
>   mmc: meson-gx: Fail request when descriptor chain DMA mapping fails
>   mmc: jz4740: Skip DMA cleanup in PIO mode during post_req
>   mmc: renesas_sdhi: Guard host->cmd access in internal DMAC issue work
>   mmc: tifm_sd: Synchronise timeout handler with request completion
>   mmc: omap: Shut down cover timer before disabling cover BH work
>   mmc: renesas_sdhi: Disable internal DMAC BH work items on release
>   mmc: jz4740: Apply DMA max_seg_size limit to unified tx-rx channel
>   mmc: dw_mmc: Disarm central watchdog when ending a request
>   mmc: renesas_sdhi: Fix SDIO manual tap correction in SDR104 mode
>   mmc: sdhci-brcmstb: Handle absent optional sdio_freq clock in probe
>
>  drivers/mmc/host/cavium-octeon.c              | 17 +++++++++++++----
>  drivers/mmc/host/cavium-thunderx.c            | 15 +++++++++++++--
>  drivers/mmc/host/dw_mmc.c                     | 14 +++++++++++---
>  drivers/mmc/host/jz4740_mmc.c                 |  6 +++++-
>  drivers/mmc/host/meson-gx-mmc.c               |  7 +++++++
>  drivers/mmc/host/omap.c                       |  8 ++++----
>  drivers/mmc/host/renesas_sdhi_core.c          |  9 ++++-----
>  drivers/mmc/host/renesas_sdhi_internal_dmac.c | 13 +++++++++++++
>  drivers/mmc/host/sdhci-brcmstb.c              |  6 ++++--
>  drivers/mmc/host/sdhci-msm.c                  |  8 ++++----
>  drivers/mmc/host/tifm_sd.c                    | 16 ++++++++++++++--
>  11 files changed, 92 insertions(+), 27 deletions(-)
>
> --
> 2.56.1.750.gf70dc682cf-goog
>

Patch 1-5, 7-11, 13 applied for next, thanks!

Kind regards
Uffe
