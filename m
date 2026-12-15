Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331633;
	b=d4EpdxqcmUVj8gz232R3A9rrN2tJsd87dtZRx+hJ3lbnj4vrRDA2vsp9E77uWgaY/DRf
	 fKeM9vMQV5jfO5FS8EHYobRSS03KeJP3wFU1kYF4Ja5HnoywOK6zT8abMhEBsaI2moaNl
	 75x0iGRtfv8MSWqe1+FszeWi/KeiSgfiRHgA4I4aV0XBMoqcgk0QcmkmzaJsgzb+dAD/A
	 nnoezPtHo6htR1iGMro7KN0uC3wqGunl1FkYTdqbHS4jZ/1Az2Is8M/vmCZ3rluk1Hh/P
	 Kk5fo+GNDLnPWqP8zo2p65pbIEdFdDIv5qu5jR2Jm8a/0m12M1zn2phMiHroJcZKA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
	b=eS/3AwnddqJxa3MWsedJN0+lzINam+SOVwFQngXpsb0CNB1yQemkEcLLIUN8fAY7JPO/
	 unRx5AlMHgpK7f9NgK62AMLpu4ZbFSHSc2LIKIeXrGRcYet59nLEYxw44cq/o80kl2oCo
	 EVB7RMBkO9r2tw5IDk5yXry3XBxWcd702n459DFPXTburo5Z5t5fVC7Cb4vshkuZUZ09e
	 TsYjGASWelMdfMo3dnyimc3Iw43jR3iidvjk150VwPtOfTI6ycSM5I9KCR8O0i3iu/3bY
	 VDXW3ldctvhDUCFC7RWpCaMtSsO3NjP6X79N/Op+4gPJ6vCdAixAHvEL9Tru0EzV7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIGsQplT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSlFtI1Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774E606A322
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C774E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIGsQplT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSlFtI1Y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98ElE2170529
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:47:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=; b=cIGsQplTfJiQ9gzB
	FSLIrbV3eb8RnevED2qyHIyxtisZ4lOvfjLCzx6kRGOpsefvmiA0PgaZbRHxOGuG
	Kqm92W7bRtqDawcX0EPf8t+82xQxTkMtkVmTrAYw5GR07p7s+68pz7p0kWPGR24c
	56LH8MNMDmEg0g9v1uB4BK440aHAVUQ6H8fcz1vjD0qbK/MtYVwSz6Zo/Wj4JpXw
	oarGCNZ35HBpdxTMRt0KBktmOogEVdubRnjyRI1bLrCfYJQ0seuWZh1H03OE22kQ
	MR9uFdLS2VV//Hw8gynNGzv9IumZqE4Xbv7/zzH67vQpe5PfD7jpGNSepkARgLJ2
	mpReqQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9wyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:47:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so9276921cf.3
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331631; x=1797936431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
        b=CSlFtI1YgoQ8X3DXyeCALdHLQfUJMSfT65fNyBsHMOpv9fT/XJHKT0yPolLPO1TgO0
         +2u/4NP1P94+vxJYyVTr+5wiiNKjeOupWtRGjBP+6fFKTX1QOXlEvSybI0SqcPCa69Yn
         QNy1vypPh5J/iD7vwD8d6YeflD7dFFdzq71cxSOGqThJ1WOqkdSt2f21ihjmJZG9ZMZC
         Tcqa41z2WCWxeYeqVDPU6oX+ymrE1vImthOUcIL7Btfm+twsuZzatino6GdvisM5WuDP
         bLC6QnlBQQcVOUcEES9tWlDfj6/FPdgodrLBwIg4uDlvsQzoS5OaVz6CU+ErimMYcw33
         SqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331631; x=1797936431;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
        b=qKJ2kOxcfcDlQkXDyoIjLZPy1ol80gXi6QD0JZwkE7kpXt73rpxgKa7SpuYVk504yG
         Kih/HwyEy2lruTFwLHzcyGtsVAkZ2uw+4DkHpD0keNqvJat3qhZ3U/8+28q5xpyg8ag6
         EL6OuBh1Ylg33v/z1O/bpf5sVpO3Sb7xY0LW7Thx/+fgnnKUqLBEm9pW324C16PBF8OU
         Ut0hw+4ZksYg8SyVDnsXhrfZLwB447yUdJj26s6WC6VR7fbuP4CdJ9xY1CkIqwDO8CdT
         Tg3rQiqaS9pNz0o1OVKsxeX7t1HJ2i6OXlrfuiqLgvM9jEOB4/OTCk1S75zMwV0inFxy
         lBXw==
X-Forwarded-Encrypted: i=1; AL+hErFtS3FX7BF7XeEFskAA/IkGC8eEAG6O8J+IZrB4bT6zY1yTOzVYBdwwAOgOpFsIiBRjIgG2+e+kmEDr@vger.kernel.org
X-Gm-Message-State: AB4q+uH6VDAHDH50ka3g+IXHWi+4XSl+C4ocGMxrM4q2Lvgm59QMxcdz
	KVUBC1oVBnTUYObTdmyfAgmisCd7nhJZ6gGyOt00pwNbWvTBd93py98lUyVeEPL9GkS3LjydGyB
	K5eixE7aK9CNF4IWu1DVCAihXkqGeGEaD9AGStZvIm7bpDSL10VRLjfhaH2+Gqpsb
X-Gm-Gg: AZFdTZdJjPoVxIsrH2XmUyRjbMayl/09FRLn9kijoyTt0c5lTFG9vbGH17tZFIQ7KnT
	G5qtn4u1agvqJAv7FHORSc7y+JZEzFx9l/gMUp/12FOOmIRBJ5M8gORxtrKTeX0oyNIemGDM9rP
	OkWaceS8kog5jvxzUwIqQz9t5TS7Lyey/sucewz38u02753gCt5QU1Nsc6NC1ihkT9P60iNz5tj
	qeJjfWBXFyidCx9cW1HvI+kq99zQQ1kBvdUK7NGmnnhYlsquViDudNlV6YRbsh9OmT2bOU6xvmU
	xIAcni+KTxrj4mvebGq4dtlnmW2tXWLzrocvE6WDGRyiItX9LUu+ZsZ8bV1qJhKlFZYFGtPLBvV
	22DHLTIvuFN/GuANNSV1IIpdqB+kI8bYIW6SfDwfKGXVLkczFd7KQCylNt/D1HMjtPxIfNAbGrv
	ChPNDzFqB9heBvAUi2MA==
X-Received: by 2002:a05:622b:206:20b0:560:36bf:21a1 with SMTP id d75a77b69052e-56036bf3b1dmr3251401cf.60.1797331630871;
        Tue, 15 Dec 2026 02:47:10 -0800 (PST)
X-Received: by 2002:a05:622b:206:20b0:560:36bf:21a1 with SMTP id d75a77b69052e-56036bf3b1dmr3251231cf.60.1797331630282;
        Tue, 15 Dec 2026 02:47:10 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2694098f8f.24.2026.12.15.02.47.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:47:09 -0800 (PST)
Message-ID: <ffc1bfb6-be53-4e16-b27a-2e58a6879773@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:47:08 +0100
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] lib/crypto: mips: Fix Octeon SHA on little-endian
 kernels
Content-Language: en-US
To: Imre Kaloz <kaloz@kernel.org>, Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        linux-crypto@vger.kernel.org, linux-mips@vger.kernel.org
References: <20261214132952.11288-1-kaloz@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXxWpjbeHBBIZP
 5SSk1tJ/zbMFOOkZDxaApga9SZETFlZGMXinK1BC3OWbjkA7cyRx+Isu+BgYXzqIUjgQ0jTNB6b
 qmDNwpnjPIUYDYipoKf1TfTR3v/CbUg=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211ab0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: llApWJ2qKbD1unKKWHKumhNGvmP4M6QU
X-Proofpoint-GUID: llApWJ2qKbD1unKKWHKumhNGvmP4M6QU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+LQlrqG+xLaf
 fk3KnQWViJcoXEYgA5AtvlO7brOuEvY5r9iBPsuC+43mS+f6s6tnTFT84Ws7fZQai0jbwC+w3E7
 zMVXOpQpWl2xGXv9MwbZB0vJXVVSPg4+vqtD0vLFX5nLgarYn0Qm+OkI4Y5KtP6GIcI9RRgqsrN
 tAcUubFhZlOjiv3oJ7+JvVQOS4YZsRhDoiFjWCSUbDf/n2I0AXZvIM/yiHbX4Ehc6myK0oegBTK
 L6N86YZd/x7iIgVzc55mzigIDPGgbKizYjHUuBDopRQ6U6EJmz7rtkDyWK3sGlw6MnpefqPO8Rs
 3ldbaAqS2rSWCHof3rcijnn2QBRwW14YLDGdQStMUc2fTQ8x2nRD8uK2qxlzL9BYB/ylMpijghU
 QwIHvpbGmWl/fPqAxhJQTbO1MrTegSPB3Sp3S8irMHeLG2yiMbVcVDka2EdgCNe5Q4GmnE9yVmR
 oDokDlRbWVkSbZB/7zw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

On 14/12/26 14:29, Imre Kaloz wrote:
> Commit dd2a4edb26e1 ("lib/crypto: mips: Disable Octeon SHA code on
> little-endian kernels") disabled the Octeon SHA-1, SHA-256 and SHA-512
> code on little-endian kernels, as it could not be tested there. This
> series fixes the three byte-order bugs that commit describes and
> enables the code again.


> Imre Kaloz (4):
>    lib/crypto: mips: Remove duplicate Octeon SHA macro definitions
>    lib/crypto: mips: Fix Octeon SHA-1 and SHA-256 on little-endian
>      kernels
>    lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
>    lib/crypto: mips: Re-enable Octeon SHA code on little-endian kernels

Series:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
