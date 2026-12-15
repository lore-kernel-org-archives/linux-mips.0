Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330948;
	b=iZ591dMURIPylqlwBRda8KwsBKe9af3hMwoaWBRzlyQmzgQuMS4g7DkFq3MvQSUhY7dp
	 tl+I4zKHmFnQ4tqzHsN6Gi1rBGetUXVT4rQa0+dB1rbKbRKkRQnWqgjvdZ4S9HTMvaAWe
	 i6SDPezaokfCnz+/QKEjGNBdq/bPKgRTsOjFr56p4NP47y+m63OXhYwTIFw5LffoU9o4A
	 4EVZuziL5WG2KHPaKXAT1U1TEtoZCan+eXWKjj9fqgFcMqjqu1RTtpM0rQ5YQMgdp1G79
	 yrjI17MQoS666K9qDT0KF3vNL0zKBPf/p066DDo34VMqYFSgD1AH1ChykgOVfTpT5Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
	b=g9x89WmRScuXBMUPd4dZFlBBTCsC0kIam4ZUt3Qam7WTB46CWopVoknjxrcmKj2ikt5p
	 QK6MNW8L0mc+LZt3RJxZZ61o4E6hSmrA3NFVCDU+FEtH9eBjNfanT4Tw1e01RE8G6DbWY
	 keyOAs1uG+earhaWje3fRnxbkkSPosg0lEKUmBN3ObdFoi7Uql8GYKUhiVtPWFGyCkjwI
	 MecKp9G3qG64O2wv6dQnbG18bH4fGYWUkUNQJg9aPDq1YHPKjhSP2Ip2WDomH+DwGAYFg
	 F8sgbk7b/4jZMpEm2uY4oSGAnah1/Eaazmc0IYQgW+7gxFlm88SMfSmQGUfbEHNlTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHn8Lwks;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8EB606A321
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHn8Lwks
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAOBRO1465479
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:35:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cveZ06zMKutY1l624u+JeN
	6MwcH9gmkzih1DBskWkWM=; b=Xl7Sc8KJjAHQnEEUhGILRtTmMqspL9Tj9MD+B7
	cBG61CZSzofyzfCe3thlhD7DNxwqaA4zUxcs6JQh4Jax6m+GcgR1VCH0weifIq+Z
	qZ+VsFXxGIlCkssDOO+4YUQi8XtvRvMXdH1QlU4i7idOpjADJsdtOCCevU1kV15Z
	0N3TTrN2pSThul8OT5Qua/mRuQTkeThT7rs8tg67uNQFrBNeB1z8MCIg4/3sloNl
	h7pH6vPCyhK2QXDl0yHCnVZ/P72HOkzCBlCJ2evrQ3bh8h77VYShKyQRhPIwY/NL
	cJVULApstKJbgU+ew/UKzYzpsDr169hKbirKTttBqUSGYIXA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41crn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:35:47 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece60633fso9285331cf.1
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330947; x=1797935747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=QHn8LwksZR/bJsd7im3C54s7sZ05HC7DumUXc3ESy7GacQ2fFOyHiX3rhYawYWzZe2
         Er0Vw75awQZnSEkyOtBEE5vH0YUA4jR+5S47ibxQYibJZXkHFT9nJCHdBJG4VNqrFke3
         wronu46j3hY2rlYI1ClQyfJU7IYv5aiW3k/jqIqUxtoOJ7Hs+EyfJUkOOOrhzUhWOeg9
         U0qKWREkdYz4mZXkcUITyM/bchQShuGbwpwXoomhgWJtTCjW02V7m7Re8YH0qNorLEmS
         UyKijCvbpz2rb8dGPzbeK5BB+gGddUP+5etvLpAjl/sR7Xm4TW8/LLyUYeiJfIE+WpMe
         GnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330947; x=1797935747;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=gZ1f25AJSVY0ihYlarABUQRA712DL1jM2kUIxFzdZIi+C1wEnbrKLWIyxQzTLsGP+e
         797lL4sktCa40MCIbwyoAqMTiFJDjc8utTROsVC/QA73tRmWMPTu2qMNAAgOnZngwQVS
         KllVrs5gdMk+9OYKp46US3nQa7Bc8Wu/qlORqTByY2EkgSX+Ss1ZgpFf1tlz4GPBIhxn
         fAit0Ye5eDo31SYF4f4g0rBdg1tyqrXBhhI8Vo/+taWFal8NWKvero6rOkEfedvFSpv4
         SmNRD8jpOKVEH9NwOIem4Vw3Y92WqA2+2FX1+MyQOrq6am8odlqsvRkMPXdpPx4jJEsE
         X9+A==
X-Forwarded-Encrypted: i=1; AL+hErETY442X0rAwF72bILPtYQ1GHE3OREFrdhqJBOL59Tj+jcqTPzOnwnDp1utkSbVRqU6mWORllegnq2C@vger.kernel.org
X-Gm-Message-State: APuU4Z8OmPhRAqb2yy921yFdcCGC0XeF6UAgxmI/i5l1kAc6wz/Z1uR9
	fe3Ee9wqs7CkbRccBlUFMgVnfuDroplqhSO6fuYTLwFlE2ifUZ8OfkUQSXtccqarsXc3aVyBrCY
	g4WgTuBOZ7jEvKa8xFijfk40dQt+wTZtvB50YmnMvt7w5/J5PJL4ZV7C8c1Sshexs
X-Gm-Gg: AZFdTZdAPxEoqjZ0ZGhlYrEtL7YJa9ZWpGwyXfCrERAnX0wfWJBERHkwO23ec7FpdvJ
	snhYXxIIJ/6mONd8exKfWUf+EmCCSFwXpyvhaPgqhD5hrgVOnzzXU/x/ParJaaPXpYA2NHEjiW4
	mUS1FyhlQ0kmyheue8IybeZBEp3iuT/F2kyglDPJaj5T2c2BZvW4HE7DJcWFU3fcDJ4L95Meq3e
	1/oa9Q+0WVGsSckYNVzl21QXsJLB2r0ymGNq4YchUdyQrHVus3fT1R+QQed6T4GAZFWElxVWkDA
	aL/J8IydshIb/pxJa8IX1SXGQJSTGX2tCwkOF/yjSZSup8GxDtUapDdzCFXm/lAuP2y0K8ANJEd
	2wuS6LkrPqz9Z66MIvxHFpn4OqSYIgw1s4+rJMH21DJ+0Sf3IqZHN+8ju0ewSJ9A5hYQDxslH09
	7iHDB9E+6QF7oyJvuQVrvWSl1X
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823891cf.69.1797330946628;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823671cf.69.1797330946180;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm36378215e9.6.2026.12.15.02.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:35:45 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/2] MIPS: malta: Fix ASCII display DT node
Date: Tue, 15 Dec 2026 11:35:41 +0100
Message-ID: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211803 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=4YCkohsBulLpWIZ8G3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: C-4ALnA4gObgd-fc4f7Nsh14uX2YkadD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX2AwRj4n1itR5
 rAf4esVJwdmUQZnkG63iB2n2HGcb6dkru8JiW46eVfa2tVqgd5IBFos8t0GpaQ/2jSWHnvwNK32
 uzqOyUKvE4017zmZetduYIo+ic1HD8qmDNQRVaf9UjeK5AoGd7pCYwa8174VPmjtMOi+RfgzXjm
 k3oJohwP4fSF9V46umHa+Kw9cp41As+L8Z1b5tFII8K+s3cy2+h1MSsHuGeNmqBnZ32tn9A3ivH
 B+0PnHkuHbJjKH/OM0qv4b6c/OTVddI+yeLrnep+p3QvBlRg+/ZaG2hIUqOuhtJOSRg0dKfF4aW
 v0p8x3bdnslIMX8Ue8e//6pHhkHZnly1FSE8AMw9Fc3hRKSUsyTeJPX9T/9c4GOqjoI9h1MJCfr
 2Df6hz1QC9+QPIxgzSYiCVzjFyyy1YEpmx2S+GzZrsiQ5UXiVxoIovIoXEjbnYc2FkOJCX9Co4X
 vQx6t70m1sK3YJXv4vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+Rw1HjsYOKa0
 0Ev/8w9yjx2MRhNgxy4fUC2c9uwVClEjh35XYL07LonLUoYzUgsux2wHVcQwTJDP5rOrk3Mc3Q8
 6+s/cOfT3oyOMQ4iQngzyJ5p+XHdYhY=
X-Proofpoint-GUID: C-4ALnA4gObgd-fc4f7Nsh14uX2YkadD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

Hi,

The Malta DTS probes the img-ascii-lcd driver with offset
0x410, which is the ASCIIWORD register. The driver writes
character i at offset + i * 8, so the first character went
to ASCIIWORD (shown in hex) and characters 1-7 to ASCIIPOS0-6,
shifted one position left.  ASCIIPOS7 was never written.

Patch 1 sets the offset to 0x418 (ASCIIPOS0), as the display
code removed by commit 0b0037490f37 did (Malta User's Manual
MD00048, section 4.1.5). Bug present since v5.0.

Patch 2 drops the unit address of the node, which has no 'reg'
property, to silence the dtc unit_address_vs_reg warning.

Regards,

Phil.

Philippe Mathieu-Daudé (2):
  MIPS: malta: Fix LCD register offset
  MIPS: malta: Rename ASCII display node to 'display'

 arch/mips/boot/dts/mti/malta.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.55.0

