Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603519;
	b=L1N+o9mnjEar6s8t960FUjGmwv/aclf8IkpDm4fUDICafNLcB2Q8U1on6W/G9O1/bXyV
	 cZh8VyhHCRNARDMNY7sGXc1IdCWPkRcKySsxKe3nCNuYZjxBNsPIagB/CIph5XdmZEh5V
	 kO4tDESmrqJ12G1eluWFf5kJ7j/7QxiK2nL5u5GWmsAnZfkG5nxBcFvo953lgQh0TJiAs
	 3XT4LBBoWH5fGHJa5wsqGdoJnNOPItiiGy1LsZavLmdXuschIhkJ3sIYJHq5kEVSXRda3
	 G5DQL1zvfyYES9/v/LV82W0d8W6oF8dzlTQj9LwhYVw7FJ4K5zQmvb67WpGuOqFU3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mNpPIgP4sNz14KtG/HwyaDz5bnk8UATGEuBFWeBZClY=;
	b=z3WSfHz+i1/EAszItkUbr/ncKkNvseitsoheB4NU0UhaP6UaHUjYDcN0BqrbjGhdpErQ
	 ejUfDDb590Qute7OhzT4hYhlGc79GzKS9ggP04v6jgE4snSb0n7F+8JIBieVN6D+9CQdS
	 CVeG+XrevHFvG+PJrAZLweiy5FUl2I6jrEJwlM0eQhBVax5qhMaPQM4CfHH3bfcyYEvvK
	 1kmDQ9WcMB5XCEQX/mv/ltYTazUtmg50o5dB1kAH+QEdvcU3IaSi2c+VNHWbAe3cySy2+
	 Vy1/aYdzZ+5M2LL8OpmmU5hghh6l7VyerUJVT18I3SEHy/n91EkS17O9BeafkRX1fIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONWdwKpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyTv4MKF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EBA606A32F
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONWdwKpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyTv4MKF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBflqC3460754
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 14:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNpPIgP4sNz14KtG/HwyaDz5bnk8UATGEuBFWeBZClY=; b=ONWdwKpCjv32AvDQ
	SVOKFgVhST7nn44ddUZPQI6wXY6bJ/zI6LERULF3bdOOVnWK4nzipOUX8WqE8k0h
	oW/RGYh6MhQkGpJIiK7jUfF7CHZ40c43tiK2WAg7lglqLc+LM1PFAVo/4niL0ZNa
	J8L1ZfwSL5WLi6nYJ2Cgy7xMDrZxPe7yVOVAEe0aC1Qh7sfJN1jLZmXGZ8NI9wVZ
	ablcHY8laNloOxb0ET2iPH5mSlfz3j+2vfy4kCBftQ3n3JdPePAce5ZC6pifY1RV
	Wo15KHXc0mKi94FYi4jKY1kQbGtpqTuZHnKQas3Y/1qQB3qrAds3woD7xp/Gpak5
	jiNc5g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9w52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 14:18:37 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so271718241.0
        for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 06:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603517; x=1798208317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNpPIgP4sNz14KtG/HwyaDz5bnk8UATGEuBFWeBZClY=;
        b=VyTv4MKFPwXKLXxFUAPxYUTBj4FghclAEp7pFUyReSrVTTrKTsauBNznlbU+MOARTS
         E5nwg7XUm7H0sKB0iuigFzo9mMeylyahJaQx02gT8t1OQ9Loi1hLJ9wYQLRzTlG86Otg
         ivJOMhlwyXwP1bx6yt9hi+Ihszunm/WShdcqUqtuG92uPoKZkIZ5ywH6Sj7u4RGayqxT
         Ee2nqPJW3qBIOuXQt7mVpYjQ4qgUzLnUpG+eSdxVibBYM2SujnbvhByhZrf6k6SukC9/
         P/S93V0Li8cr3gIVWDC0CrbP941yU9DO9Ahh3+1VfrtSjEgf1VRQza8QWAe7M385Hsxc
         7b+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603517; x=1798208317;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNpPIgP4sNz14KtG/HwyaDz5bnk8UATGEuBFWeBZClY=;
        b=tf7Qbkgh8KDzbrU6OJJSGZEHkAh9yUnUyEwRGzWxS6Oq1qF5iaXCkJQQeiE8ZxgVIT
         tOJnwtzdE7IZn2/wOreXBBIW6+FzAHYG2bC2K8foct6Q5OCf5XIpoXDo83ZKqYI5+yP9
         6TWXoU9RpzqJyrTNEWaXFgopssET42PG9tVeLb4k2vq/9n/5BDh0uuBe1qny/UXoS5ZA
         oNQ6M2XDV0X6O+9JSiuwogZFi3/10tUcefninRHYZ/DJrY+y8StzssGa8nBMfWFI2a1Q
         JOv63kI1li+DQIY/4uwxW7U/0+V2xDbzedE+DeaZPdLYONP3U4wXx5kpe/+qXuX3xdOy
         ROKw==
X-Gm-Message-State: AB4q+uGnPgie/QYmlS0rLVKJg9uRg9rO5jj147/VPqm+glVs0RXB2n8G
	Rl/IB9cMKBQCqAGgsdPsLH/z11gyYlSBlYfAy8W+KTJyidCMgNeS6qQVcCa2w8SDiNuaxcfOCfS
	J2GEGkr3EMD3Tgbjk7F00KvsM9mcQN/U0mFkJ8dwgbweK3LFWdwBC1yCzeuTbualR
X-Gm-Gg: AZFdTZeH953KSxBS5m9unN5Olkn10HbRnlCMqynfphymY3+ka0sY/KyOhkX3iWi2igB
	LOvhsDVyhd+eWWMCgdIIqC1CVIRCYIvf1T4EI0sgvXp+YGH7jOw/OBAeyWn7oNFtPqnuBwtJqDC
	ina4NfAt32O1j4aHQJTKZedYjU4KnLRhKDqWtYl+RxE+36naTB47J1U+ARN35ax8yzd8BOt7OjN
	k/Q7a+285AXSDu7IPwEtzmjxgnlHN5AjFZ9Hsq6Hu4y9OHn5i3B8vgzDgwO0fMw3sw8vxz395Hz
	RXuNO+Vk4wI+bo+JfMeNBNlaLq645r756CAgHZOttOt1cCX5+SFVC2mtMu27rIryH0v+fg3FnR0
	SokWtkDD3HOU2UFfKeXsY4Hh3XoDI2KW2ltyiCCLO+BHBN+LPuUb/AtfDnolQEzXn6q+dQkC1gF
	6YPvsoCRDskSgRjFKSkw==
X-Received: by 2002:a05:6102:2909:b0:7cc:2712:cafb with SMTP id ada2fe7eead31-7dd6c1dd3e4mr1988553137.15.1797603516820;
        Fri, 18 Dec 2026 06:18:36 -0800 (PST)
X-Received: by 2002:a05:6102:2909:b0:7cc:2712:cafb with SMTP id ada2fe7eead31-7dd6c1dd3e4mr1988542137.15.1797603516302;
        Fri, 18 Dec 2026 06:18:36 -0800 (PST)
Received: from [192.168.69.209] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed8f8363d6sm3982749f8f.50.2026.12.18.06.18.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:18:35 -0800 (PST)
Message-ID: <7c3b0c58-88cc-41e7-beef-0dfd8006ddc3@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:18:34 +0100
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
Subject: Re: [PATCH] MIPS: smp: Stop sibling search early in
 calculate_cpu_foreign_map()
Content-Language: en-US
To: Thorsten Blum <blum@kernel.org>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Florian Fainelli <f.fainelli@gmail.com>,
        Jonas Jelonek <jelonek.jonas@gmail.com>, Imre Kaloz <kaloz@kernel.org>,
        Paul Cercueil <paul@crapouillou.net>
Cc: linux-mips@vger.kernel.org
References: <20261215132333.90813-2-blum@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261215132333.90813-2-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: tS7egToAj8m7G1_v0CU4mtcJcHtEOO0z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8TZDQCsVeQnJ
 atgjTzmZ5Vmroa5OL7Z+vBZqp46kzmcK72rICSI2duSQ2QxDG3gftGiB+31SigQsYnMu4x45+lt
 Hr6D3tUaHd8DUtt8r5SUr9MD5NihNGk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX16Qsbb4TWiUf
 n+6ce4SoFJaTklv0vKx78Uh26UXX54FH7h921GK85Sq+vF4ZGtou6cJCMlgiBrZFONMlpUrrugp
 nYAfivH9qvUy2cjxnam/j3QnlyKiZqZ0l8megIdxDcrbN7gYvxm6f948t0AIYtQjLrvsngjmnBl
 qowxvb2NMGhIfi/01f4YeCkEH7hMqyXFAVY0zI/v3aiXVM1RPR7bTi3iEkEYAWy+PoMeBnQ9fJj
 vb4vHNaQlX19xnaMahPHM0T2+L01clhCfh3tpmbDxMAOs0Hk8yFaWl6a6jk2MdmTG0ssJoXxXWK
 6WaH/U88daVJjEN8Kp6W1T7cgtvyYGkCZCjwjEaJ8do8RSFehSOhSVyuCmW1DI9v8zH/+15d9vP
 0S00ocBm4PmeSHw/1NykFtS6SeU376ylgX2e2XA+5ydcewt8SH5E8BMmXrbhh1TlrF8w2jfshFC
 YSdkwnF2i43Ct0ElnpQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2540bd cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: tS7egToAj8m7G1_v0CU4mtcJcHtEOO0z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 15/12/26 14:23, Thorsten Blum wrote:
> Stop searching for a sibling CPU after the first match and use bool for
> core_present.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>   arch/mips/kernel/smp.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
