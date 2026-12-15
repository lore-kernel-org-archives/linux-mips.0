Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329350;
	b=AyEDW8E3us8VUy59fkcuG/wNBLfHYtAsi9l4V78STMH3YWNc8lo4Glez9et9QnUspj71
	 EuaA/TcWMT3LNTfR4Glm0VxnMeDFiSqrycoLClrbljlQew2zhhGykPWx/YlObZSIKj/js
	 Y1b0UxmmVE7MHureVeLwBbeBok0Hcj1DUzk3z4X+hvyCzobrx5CpK9QsAkkGhQPqvBQJJ
	 HJEzomoaHhldnILk7Bd8jctov9POlL5x7lUwhcEmh+U0wQf7xOoSu/8TDudNvgIgZQ9Tj
	 wmGmba7xTQeFgZVesyJxsQCBHj6UrEkF13jhhAQ6vhYZqJjp4Lf22uEr6tKaMws/HDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
	b=XwWenpCs9ht/Um9kQ199D1Xt6au5NzzKkqJdQ/90rC8NfwUSu8puuiqq1G5xMeR1Wvdm
	 uiMqQXfm/KjW1qzFNiUuBJ7kus6oxo45HhinI7nHc5PC/2CE9DBG1R/dmbd1sHcwuonhP
	 7q+6PPFcAaiErUrUlS8TAGMJrZo6qa1/BO6/TBbhUoIsNw7m+FbssJUJz1CiLWnge4csG
	 hv1Hcyix3mUS5ETrpjn9ifIAfnd4tMFGBwsbSEXFKazTZ8+TAtAc6UdjvJ1xkI6ZP1h+U
	 WOMGqyG++HBiNgwCDk+ewcR4a5YcpvCeU646BfAw0W+uXRXfma2TLBhRvARAVNHR7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pw+SqlSa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ebo+zHqa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95E0606A31D
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pw+SqlSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ebo+zHqa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA8i8K1465466
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:09:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=; b=Pw+SqlSabaPIyqZ+
	YfrDFSVsAyYxBY7KF9OAeNcV2Po6p0syDVLNjJz6P15zwBJNIlmSkRixT38mJTFi
	SL84kinzrz1B/fbOEoarwvuOCn+l6wSimePwp55xi4gYLmyteQtsQeKc3Emjd2kY
	v+H57sHn9Jo2Qn6G08W6BRYV3cdzZeD5PGdxiukRSZJhaRK0OX5vPCEp1qzO37Do
	+2DNbcQgCkQw5D6LgFB44uSrWhNkgZ20Wug7NAOv64D1ObzaFaokyhIDQwUvqp8m
	OPdw9sKemxNOwmVT4wkfcSIQzrN+/TyE3aYVVSOwl5V4ySmYpWYN56q7lfy65u1b
	ynLCzQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4197c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:09:08 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c1fae708so15996176d6.1
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329348; x=1797934148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
        b=Ebo+zHqa+CLZ5+t3Tc/6PN952VdoWRnFBhj9FsACcYhKUCDyvw6tpGt35Y3nZlwbZ8
         UYxQaKgtQKce3M6xH6scOHVbzrcFe/tz2S4DOUMsZ0q462TGnfGXj+lpF3FVDeUvSb2z
         XsmBYNSxcsNspiaCm2llvW5FhRWMaAEk+vHFmGunxvl2bm0XxTiCO2Mo4SvKeTmtl0Qq
         zLHrlAOlrlxVRAkDGJcJpSW/+QChRJ84uswct5O+BPU5Lq+vzD/Aho6jhc8rdaWdfIvH
         X6azu7NCk7cAvy9O6cyKrgztlQxEHK73JC2eMs0kuwDhHflg8vPX5glHmSeQPXhRZoXV
         Ocgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329348; x=1797934148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
        b=D0fu0092KpK5rEQHFvMys6R4gGoukllAEaZHLbgYtYwR9qPWSFcO9WVvBt5VAgUzJf
         SGzBva1WRy40I1D6K4dioZvoBOVOMg2dEPYufnHOZSSKmMnqnMLmPMHeCPKjiQG580U3
         eZRVf0/TCPjnXs07O9z8ILC1f68U9eEHfgseduC/YQboV2dUhkUNsuqUi5ea8PBo/SKt
         nDeDD8ojuvBg77VYIuLH6LUlEt9J9+rRTVkFoLAGCYABx1L+CnOAmlTyYjQTWfhMQ4tD
         zaanyw0kXQDGkofxMZLt138BGsU+5AIzluZaYjJfZQSnJ7ZmBS2yQhGPOHxUdQoa4Wss
         fAcQ==
X-Forwarded-Encrypted: i=1; AL+hErHwSKEKHDQsf0+EqKzPj75VygVD9ijnXp0WvmUNCrkoU3+n/lJ2XMmIEg+5SdP4/u20lzG2jWJ/f0PK@vger.kernel.org
X-Gm-Message-State: APuU4Z+xb+v+D9QOO6DJsbu87INBx4axc0dT+zz9TaP8ul5Hh62FsqDf
	BQvtduVY7wRzd/HxLwMy1PPcb77IP98Hq/8HZO/MqmBJyYRDcLFQxAUAnrlhwk+5HJxQ53cukXr
	rTUDpsKKeA9Unaxx04CU8GbXHc6Sez68bxCiGdnG4zP8U4satztNONJcMDRjD//Gy
X-Gm-Gg: AZFdTZeDhpShVcGcAmIrufwMWtMdYF1XQ5Th494Dzrk9HmSKMKS7O/hxXwNFYeR5Whx
	7v7Dc2i89li8U0anGujAoIQiGsJuvm+p6yeTiCnqRaK8CjfFNNEzGv9iEjhhsZF4+3LBveLRBBA
	OWYbadzR3gVGyDqeUw/a17a59Jj6dyWKNKi1UBwkeAVhi9FLTBpfO9eEJarN50C+6rIVNqGpU3C
	m3zHY4elBQHCdpB4gul+bfPGy6/NczcaD/UVMio9lvQiowbhlf47vZATdmPINoe4fFGMeXKMXcc
	F0T9/SAdObsvS6ToEybdP2kC87gScMKjc+h1bZRhqCpOyihxiQmeC/bPaRu0liDUbmNRH1U6dLQ
	ml2Nf0V12wCEAHeUi/N4Wg91YGN/hCSkOQYwEaLR+TegS2aoN8TTNRp5oHxtPy9UAtGqC2zs4Kq
	8qY347BlpPMb8XsiCz8cUbT0TxDHGiTjkVxlProxmNacVmu+E3XkcDCD/elyEIMRg3EDu+MW7l
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr30773511cf.37.1797329347988;
        Tue, 15 Dec 2026 02:09:07 -0800 (PST)
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr30773081cf.37.1797329347377;
        Tue, 15 Dec 2026 02:09:07 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm2580802f8f.16.2026.12.15.02.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        linux-gpio@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        linux-mips@vger.kernel.org
Subject: Re: [PATCH] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
Date: Tue, 15 Dec 2026 11:09:04 +0100
Message-ID: <179732934168.28878.15853109950573906196.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214114051.3127-1-kaloz@kernel.org>
References: <20261214114051.3127-1-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2111c4 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EU1xhRmdPObgvpfblvsA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: czpyluLufR3WvLFhzDdCKHB9azogGAkv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7x4qOtRmaRiw
 mBTYjp/n0WeB2OY+m16bdoKy3ZAmZzDEWuW5geHEGihmui5XJ8Bo6HcxKGVNbzFBc20cjs38gjV
 pYLNWxvE7HN4lhHj53T/FABNiQTQ6hYAg2gNx4N9XzMhgP1GL2Z+wzcjDOZ0iTbYkNaJueC6EdI
 EOfbY3yT4aiSavVRDTq+Mxr4NjQctsexU0/PCMMcRrbPzmaFegn1UOjDKtLHPMHF1Q5HWdjUvcv
 M7+J/Cm7scvr4+daA6G+j9Ndu4FFdlsGysOo+DTgi9downhIXImxJlWvdKARUu5PNtLSN4KPBY/
 6Q4wb3GbWMiZkHYnFDa+LuXgTUrG5RxavqSknrQ47EPvy9lSG1G6lUxvw66yWHbsOa1Cw84JS+5
 sX6PBSFTs8uh5/09GXTidmLphkkTieAbwZ/3vYCFofrKJC+OZckZLZb4+QlZQWH+Nd43wZsc4hA
 xhw+2f3FvGEj66+VJDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXxrtIHiR6gz6f
 6TTo3755aBMB+YWxQbrglg9faOBwWzC6gu9TBGXW/s0uhC6Q8T5Q6+Scd1de7kOYPuEfDXjlYrO
 kYOudWsZpjR+T+tVZlvJ8AgrfDpibrc=
X-Proofpoint-GUID: czpyluLufR3WvLFhzDdCKHB9azogGAkv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040


On Mon, 14 Dec 2026 12:40:51 +0100, Imre Kaloz wrote:
> These chips have 24 GPIO lines: TX_SET, TX_CLR and RX_DAT are 24 bits
> wide and lines 16-23 are configured through GPIO_XBIT_CFG, which
> bit_cfg_reg() already addresses. Register all 24 on them.
> 
> 

Applied, thanks!

[1/1] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
      https://git.kernel.org/brgl/c/81ffd922ba6e763ef3cfea8919abe7e845ea2675

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
