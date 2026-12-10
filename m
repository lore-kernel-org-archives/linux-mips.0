Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919776;
	b=KWL9kIbl4DGuosVSFFFf3d4seUDNAZnpDlCnm6d2YcEBN4VzqOjCtiTbUU6VKxjmKK1w
	 dqzrbl7Y61HvER8ps5GIjfOKVbYfJ9aa4VVcui1DpVjTs6JBwOO9F6Jyv7iUu74mdBkZM
	 xW67YTZukpdRJ+QAy0VD71FTStLkKsrBZypw7e333fvQpUhAYLQ3hRUwFFV3k5lkYlA9B
	 JWQLmRveMl5FgLUHo4Ie9OtiuEHN1DqJimLkhsBPLPbNq9cYcM3feixUUsAuVM5oh40Lr
	 Fyr1YEoEIjLZrqPbXY1NjMkvu+fE6glYDtwNivUBu/GwWgTus3tBzmICP5ZVTvQrfVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
	b=xM5s5/hmzE50tg1N3qvnaCU/JPUGyFWAEnhasrWgr/bMwDb3F3NEjFDTxWrH5HGqqpag
	 EstKE8+6QhzQX8bOhMnqYZNEFf1jlXJ24KvJrUb4HjKBsjTL7liMn43VwgwVfpW+JaeIm
	 QU9Fg94RURqeJaoh04vkQZCwCw43y7YLo8mjVJQ1St3BNbk9ZEfwyhyAWj/8xFfBsH+C/
	 EC9q71CPX71tGum6qCymVAdxBPA7T6kY46iW4iCcJnHhrpjcme9OqXWhm0/Bxs8kbv9MM
	 lF8AUqP3wEYt31pOM3exO9FY/FJ3E8Lvg18SqLPui7gY3dMmvAInzanc+iYpBbtKG2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NxEt+WvL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ9NcwVS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A47606A31D
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 16:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NxEt+WvL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ9NcwVS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUc7I2509745
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 16:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=; b=NxEt+WvLD2Rdk3KJ
	CXKEGSbQC+deiVXkidZYWNCVV2Qvf5Fxl0k0bLVLPWrgI2XcocScLGFBb4uC/n/r
	aaxQf920JioviuPccilqKtjG8gs6/+aUlM0J1cE45JoPGK+QnnW1Lc0wEPoBPu32
	OCdH7DbAJQOgWQcofZHhtYt6tNDZAdP+kkfkje7nKbk0jy5c3EQqGPxe3HgIYAVl
	2IereHfWQkTXmBwdfFQOjxbd7WmOe5Ryd3h1ScSSnhjs/v5oeJtJRoTZ4qndE/rf
	6NaPtYX/Jd29Cu5enqKDVF+7+FgZO7VXI/uk6sbAtw/gQEa8m/BGHQbGFhRlTjiH
	XM7LIg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egv42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 16:22:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so2145238a91.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 08:22:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919774; cv=none;
        d=google.com; s=arc-20260327;
        b=NhcobwMI8pJHaBf2cuOVaoO0S9AUCSKFSfAqBDIDfcjNOjjIeC3jVAPQAbrMYwUqgL
         9pmm2Ht4qgx5xzhHMQyt7pZJIOM7pfq5LYMU8aJ6QIRm0mRZEkTMF5AOKCgnl5DyKmRn
         Yw0hrQIamz+0OJI9QseaFurlRxAYJ1FLoFVLFUECk+GmFyXVPUl2g2lzXNYQOjDs6Xcj
         SKh+QuubX3evOEYeECjk86WzyktdjLORx8evICCV8CLT3f6teo7OdUeO1W6EXAgBGam6
         zdeECqtaiLLZ7ByPSrBUgb0DlUAHrv3fsIQ6/jHG/AD2ChG/lCZxGkOgfXwoAoR/b+ZM
         FrTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        fh=EiVrU1qAvisM/2y+yFBsnnzTxt5fb3aYddwyDDYs32c=;
        b=EyhpPfvVYC3m4p4jA5b1S38xjjYTF3JUkoijPRIl73aXeIv1hFSpWNPb3uLESYzWbU
         8tm04UwDu9GZs5vr/Mo/KaWZeaDxXYS7sxS7hEc0OqqVnvQrdWu95L9WDawTtfFwme43
         iRAtiij6kcrnf5KdQtuZZ/2SPINE+6NRk8Aff3X/WWMqZhn8cOzZOinJkkhJWOtMQLaC
         n6h4TD1YrbloJX2hFy1YeBIbXUx54dedp1d7w9xSVSjR/ARzcOibemAjA+1Oev3YpzFl
         d1EOXDzf/iG9a5gfxRV5PHTW8mAY70EUX15Mu9r2g7fOTxARsRHj4d/F3DaIJ+FjfLpd
         SITA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796919774; x=1797524574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=fJ9NcwVSgc3i4UsqfJYjTxzzhyKLtuHFyOA+Zz2GLNmYaYfvO7e1bX3mhuNmOGAORv
         IA+hQIOQbMsyY0fFxo8e4LW+Pqgi9PDHX7dUApNkvTHPvy9Hmuy6JolwF9BupX8IKUqh
         bOdQRRaGXilVjbb1FfSXUGtx/o7ItpatGpOncyXTAdWHTj7PXLo0IJE++OSY1PNunQ4Z
         1qsxI5Ob/ZzKP38HrVFkhcxLZE2pODi3HwXFpe3FYIMj6Y+pwz7SVTz5ARgDUjcn+caP
         izefYwcYSnlcrhKvrH32wxrO7KjvEeqluycSht0/UEfwfN8nvvyNrkm1QlSUGn6P/MZg
         u5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919774; x=1797524574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=c4g60uzfU9ll5cT7lR0pqhG4BIWCvBWk77waYPqGEI4pki5m7sgY/sao4S45QAcubp
         SgRzj3QqSPiCTrAGxli4Y8KC1MKLMLOSxlhYzUBjafu5Flxr7hk6ALhwfXCuRbsqbNuW
         1uXmOfi9S3dYwDoyiVJZrR2k6eRf6lFLJZEkoMCY8KU4pah37vCgEBJfpU6xsopXO8IZ
         i8TWhQB4cu1t7oxIJDdM5tifyKMJdUy6l4VdoEN6mi4NcrHEhfk9g7rsGRtDKqTCi9si
         tGHcLJoxrR1q5njOhRuoOWDyagfUdMV0X1Igd2EOZcThsbTnkcepNTgT6OTKwNCkt9pq
         ZWnA==
X-Forwarded-Encrypted: i=1; AL+hErGSm7BQmmdJ1DjHIGczpaV6ttKc9dkpoY1+NZ1KoRxyp7u6xPEUFemHz6eXg96j/gRE5CBKdhi99PZz@vger.kernel.org
X-Gm-Message-State: AB4q+uEuyQavvEGiGsPgd8Gsd+MKuOEjNANRR2imFlq/ohPOBZj395l5
	Xyewm33/uUD9vd80A/JzjiYvZh7SgbwzyzLnw3+6hTpCdu408XqHgItqqsm3lqX175ha1ieUPQX
	VKF1ipaNGtsNujCgwF1xVgPsWZv7ckinS0XVasR6xyy0LsH6Sai9QlaYTcfXOBtMwYWPqsL+7zk
	Knn3M4Y7Ue44idIMrIP1Z32qXQP6gGRq3BIf9Bsq4=
X-Gm-Gg: AZFdTZcLNZK7TBvrs+DW+tKQm6f5lKhFqdpgnBPLoXL8ZEVJEmEDHZOna8L9IoIAKob
	tl7bvy5HkjRk0OHmpf1G2dZ03wzqoe6CdHdlJvTL2QnJy0vu8Rq90Nd1uLEP2hAUGsrJW3AsY11
	ATkAK9S83fKCqn/YLGRWUmsSHNkUgZddEsO9iFrsSmABghsX0yrovy7PidxQ==
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b86f3cba7emr6121517a91.31.1796919773743;
        Thu, 10 Dec 2026 08:22:53 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b86f3cba7emr6121501a91.31.1796919773210; Thu, 10 Dec 2026
 08:22:53 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:22:40 +0100
X-Gm-Features: Aa3M54qonLNigGjIFCvpbTSLKJ9seGv5eeYEdEOVSiWUdcqVaOBMnQaxbqi_5LI
Message-ID: <CAPx+jO9mJ7SrOPZ_cvQDfvqP4bLVJFW9DHVCM34=-GGeD-2G+Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: bcm: Unregister power domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafal@milecki.pl, florian.fainelli@broadcom.com, ulfh@kernel.org,
        noltari@gmail.com, alex.aring@gmail.com, eric@anholt.net,
        khilman@linaro.org, bcm-kernel-feedback-list@broadcom.com,
        linux-pm@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ad1de cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=Xvs16jVrlpJC5HsTT6UA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX73A+9jB+Axna
 f232ADQW/kURocNKybQ/v2aCsF8t4FSnHGNY20sWIdORO8vQDPY5JUiUgITz3nYXyghhDKiO26n
 icwoYBYXPFYtDOpHweD7p/tN82/IPVg=
X-Proofpoint-ORIG-GUID: lUdklKb7VHVzvKam0qRPGafEGzFRoP-p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX53YCR2fxiNHO
 XInxcf1KmdzbdBEdEo+Ya5hmvY8qeZtWkeXOomFEEq8IhGPLvgVPqQDxfFAmYrvclFZfxRclpnv
 gPgBTLdAMZ5xeY8D0IgpWjCJk3Gwk05ysvTIuDse0PrnymjN70qL/W8PaGvHE4A3FJlrIB6xPEJ
 GpeBpPNDDw1BcRCjDWVmuPyDxLUlFGtT9jtoy7CNJ9+RRSBOqFc1Fr/2VHj6l2gi5H8352/MWWz
 tlUDImqyeBGSFvaXKgETzbVe6vRwGUi81nE1Br94MdPslFxVeUwhFEtdZcvzhnJIJxCeNk8H5JG
 tVo+fghCGww0Jeuog0pI0NaYLO1buRxDHDv3qRZTpyxeYWRIo1Zf9n4XQf7/ZAT6s7Hm6zyW1SA
 7lilpMqRyDeb3O+3qLxArO1QzFpNo4zLE/FAtFxXN3y50eFWyQMG9DxQdhLNwfxBDyYRFw8KutJ
 B4eTGj9+4MjRjh3dxjQ==
X-Proofpoint-GUID: lUdklKb7VHVzvKam0qRPGafEGzFRoP-p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Tear down the registered power domains in the PMB, BCM63xx and Raspberry
> Pi drivers.
>
> Tian Xuechen (3):
>   pmdomain: bcm: Unregister PMB power domains on unbind
>   pmdomain: bcm: Unregister BCM63xx power domains on unbind
>   pmdomain: bcm: Unregister Raspberry Pi power domains on unbind
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Looks like these drivers are not tristate but bool in the Kconfig.

It's probably better to convert them all into
builtin_platform_driver() and to set suppress_bind_attrs =3D true for
each driver.

Kind regards
Uffe
