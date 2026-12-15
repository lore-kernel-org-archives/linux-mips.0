Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331727;
	b=2s7+94Pnop9IA4ntKj6ELJg4Ta3D1joQwgrXbgYW6XWqnhilzsEv0HEJU86l0/syDgfT
	 aYcZ/o38C+5lNuaR3VOPUKCT/SB5yduH+pE8I8MomtLDooocyp/FgyS0G1KH+cMjYMWk5
	 UcjyaCvdUvqlG9w1I4tGFffir6jaYZ7fHivdpfPG+68tlfFPIDvD8RVQAoSPI7obHv25/
	 AmWfOorjZrrZ22ofKNdMvE5wnuMPs5oLyRUslEAKRHV796lWbx8g+g9FojnuNyvsIat2z
	 xlyvEfWJNaxR1CbRWBy7FuKIJJt1iq5UN5y0VdyWbbn+0skhNeFhzxwUzWfwq8IuIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qNCZBqM5xhKZjYGwPCekOxIHsccaFAlgSgNV8RiCvig=;
	b=vu6MH1XtLhdgnM0XHwIj02kIiuoRrIzQEifiDr11I1HqcpRffY7wRo6NQzC3DayCz3uu
	 FPbUIBXPv7zb1qJQ4fDYidQKYiCKn6HHR86VgaEpCw/5OE92vjhjJCGfKht7rH9ePRE66
	 bp1tPK3B+Xl/S5gS+PqFWYY2cS8dM9hp/HcockehcG+tpRjfOBRACDGXLnSqVCliPZWht
	 5l8iaQ+xieWneVlOX44EO6lwanKnjsqPR7lZd8I27/mKKOCf4h7KbngRHwQrJrAWjbgzz
	 TX1zlMm7+2UNwSBJDCxZHPhPaAouy/b7b6fYDBNyEInRxLhU8m3gA92v+oryi68s6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="g/Sdmj+a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOlEnRMj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9314606A31D
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9314606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g/Sdmj+a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOlEnRMj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcgSB4029508
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qNCZBqM5xhKZjYGwPCekOxIHsccaFAlgSgNV8RiCvig=; b=g/Sdmj+alIrZiIZt
	2aIVl8dT43oSaLweXrIVd8j4vsphqiIe9oP3rNJnA9vhyCHTpypL7JlKr9UUDrkm
	eeUv/XfJV1jVQiaQwITAqcXeyE9o36kD8Q5AAAK8QJj0rtmxKOFSKobSlZ7OkRA6
	Inw5zRbpVzAKn0Dmekafo6SovHEH8FDmMU8gO3xyWrIEyPpTkj7waHnPggydyD8J
	gRPaINJe0t/Vxb2vobii58Cg0g9KkPsoECF2RglbCEcRZcYOjwyGfob8EEaqW095
	75AOq3y5/Z2N8B0/LMSIys6Zq+c1tK5+6kL/utjKAq7neHXmc6X6EL0SFveBLE6B
	IrFAcQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09c0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:48:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so8910401cf.0
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331725; x=1797936525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNCZBqM5xhKZjYGwPCekOxIHsccaFAlgSgNV8RiCvig=;
        b=QOlEnRMjEpo8R2IDk9YcBijeL58vtjJ/dFnfzlbfJCXl1w+wqquXtCFJQekwbQpiVJ
         Zx09/T9DvAsi5GZnXOjc0PJ/Fc+o9+35d0tBSXvdB5Pl9iYiaCGp9BonPS2rEc7dj5Y4
         N8bnr9eegzrdXy4NKWQAb+gTzkTXPERKXafMrYpbu7pyKR1IkrmRXJoroxg7L6A4Oa6C
         66xKuXFbXaFwFIuh3oRSop2Tu+2FZcPsL+HYfb4iwYWLXwo7Ub9AgwzmEh7aUsBWRAYF
         K/PxksHbtd1KilhjaPOWoB4HOjVeesSf1dymJTDdQvsqw4uxD2SeJo+WJrEYhIcKX2Rf
         DH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331725; x=1797936525;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNCZBqM5xhKZjYGwPCekOxIHsccaFAlgSgNV8RiCvig=;
        b=WOdYdf6IyYkMKWqeORKEVXSmGtf/JAryCUvGAkQwY3zurf9zmWg+XMETT2UVgR9y0K
         xObOXc+hIJgHXqZ/e9lgN6PXzMmzazkv3CqyLT535DFJAdFGCzY+A0CZoDpBy9xeYgpH
         K63pDjQY3f0vmvJeqdWkj5wCsgpxGvtC4DTC9GEpNiQ4s9aJOLg+lf7+nIRdk3K9zW0f
         RCwLbUuj9XQeHzjFGzU7JtYJoTQa62DT9mBDyk6g5TxcSYY6M1MIvsXJogpD3lILSfjP
         R7qFn6g7yhgpWfuA6uEOnuKBw3VHMdTw9Zo98Xl6ynubWb6ludg8rTd4tU7zLFnxAv18
         7qYg==
X-Forwarded-Encrypted: i=1; AL+hErF1ilQ/i8lRU6S+554Pj5WYsaiC7qND22CHBKjohVJ3YEqy3TOfsyu2tfwFsk/Tf9eXSE8WRR7vr3/V@vger.kernel.org
X-Gm-Message-State: APuU4Z/MONb53QPluFLSK6263pTkA69By9Qi+o7q+2rdiYwqwPHMNk0Z
	gQ1q/N6Yxe7vG0daUJ1b5vFqBaphksYuFVPu88PCEVLtmXWD8w6YZWKSvIGXn2LDhGBCLRP4h6s
	7VxNGzCt0RtFDQ8hWkXH/P6Pqq1xtEqK/om961D6DmIjNQ+hX4IU5JIXvww9SME63
X-Gm-Gg: AZFdTZeOL3CLGf5B0qBUja0M95UAzRG5Fr9JxiFVA34Ycq2Bsniy+MHrBlODd5G8Efb
	1rzWPnImZyNpV9e2BG8MtjOWDlFD8m60SvIdTHwa/X2eWQOKmZRiPRAq1uoq0DvFhCkVNqylNWn
	lhC1Fhx+1adR78uMbGin5efwbkYQsc7L/nNQKFk8Y5T/DfkoPLz3qrUxbicU+vUfyjp3Em8Du4L
	SrGIElpBu7kDb8v+kDQP1eNISJvuAKxhs1L/qV/re/Ei19YnbsAyqAOi/EcS89lPRRVOYcWIymG
	QMQTsrLGZgrAOMhunowga6sMpaf9CkNZlcHwndgo4xIGwOFkwzxvFq3/bSJ8mlbm7MOs1c80VsB
	8wTL4/cMKwxKZG947CqRmy2OYO7c6+gDjCnvmjseF/IDXEDCYU+qbC2fUOEdIaoorsBfU7zQSC/
	VL8I9aEt40BS4LBjfIsA==
X-Received: by 2002:a05:622a:5c06:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603025c1femr32366281cf.48.1797331725281;
        Tue, 15 Dec 2026 02:48:45 -0800 (PST)
X-Received: by 2002:a05:622a:5c06:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603025c1femr32366081cf.48.1797331724745;
        Tue, 15 Dec 2026 02:48:44 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm2782993f8f.29.2026.12.15.02.48.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:48:44 -0800 (PST)
Message-ID: <d8521316-073e-4b87-b400-54ddf560040a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:48:43 +0100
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
Subject: Re: [PATCH] MIPS: r4k-bugs64: Restore -mdaddi test
Content-Language: en-US
To: Thorsten Blum <blum@kernel.org>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Paul Burton <paulburton@kernel.org>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>, linux-mips@vger.kernel.org
References: <20261212003709.210284-3-blum@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261212003709.210284-3-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX272wSQDrRxUL
 8gCUcjV27rcV9JT2LQ1s1ZmMWhtzrC6G977kzWb4ze8pnZ/Qspik5okzuoz0oYv+uC/VFX2jlh1
 WZ+ZXl1ZXFyUEK+BzWS29mSs3qVSmHmPmUO/+JiaB+bbl7BXsZhr2djuge5GaSefK6LW95w40Kn
 /2Cpqg5PdvMsfM4pE4/UeKRtsY6xPFLgwPf4G4dNP9kHf0BkjqnqpfliWhlIMR8CTzvW9OfQ9Kn
 Rl0cfDtCtnzw5KL9VBZ3rHnFZca2h0WjmuKFBjAC4ZPVjSix9b8rVdvGxddDkS9AAJ4N6SCET0m
 lr5AABcJYbBiFXlqk5pgNo1HfNzcspa2BtVsYAYvwsO/6MFNi70CkhHLYhPi6mq7gZnU/fuFxXf
 hj2A8hTyDRcNHywpQ6+oN5s0/kXFpu+bCk24TEslh/W6dq1sQiV+mi+x1Z47l0a3YMC6An8EBKD
 /hL1IC8m6kSRPxNzRYQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211b0e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX08RYfThihwV3
 q2CELhWD2nP75RRHW/tb8fF1jUk3rRmVGIHp3Ukv326m2JHXI8yN2sKhAKxJasVWNDTwjo16xC/
 Q7ZCKE41kU4Pl/NkSREazEqQTXSzue4=
X-Proofpoint-ORIG-GUID: rSulRMB3P09knL5Py6Zb6_FE6RTZS5JD
X-Proofpoint-GUID: rSulRMB3P09knL5Py6Zb6_FE6RTZS5JD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

On 12/12/26 01:37, Thorsten Blum wrote:
> The rename of cpu-bugs64.c to r4k-bugs64.c did not update the
> CFLAGS_cpu-bugs64.o variable in the Makefile, so HAVE_AS_SET_DADDI is
> never defined. Rename the variable so Kbuild runs the -mdaddi test for
> the correct object.
> 
> Fixes: 071d2f0b5419 ("MIPS: r4k-bugs64: Limit R4k bug checks to affected systems")
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Compile-tested with a toolchain without -mdaddi support.
> Is a patched toolchain still available/used somewhere?
> 
>   arch/mips/kernel/Makefile | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
