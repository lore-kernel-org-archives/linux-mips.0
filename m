Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331034;
	b=EYNETKWrUhEuRNHUzc9iYDR4vUOl6KjlSVy5rjaAcu8zvdRyiqHEvo/nTFjab2Af4BuM
	 oyolivDBs7SBrabntlL/msm+R5a/omvN6U+j5vBle+o371k1ltokRj7f+i7Qlu6Gla7NT
	 MD+eBvXGd/hMJrveiAjsed8Z2/oSJItB+dQ3X9xmqS2zBoV17UF/nhbKiJfjG/PdO3vWd
	 6mYkFijqkJx2uB+joua/m30zSZr+kVbLGv1gbArIhfTb7Y04u5vQ1o0Ue2/FrKR6DofFi
	 6337IQ3v8veMl+HLYKfDkj7eS6oK92mKlSsphvC5RNNVbxV5qC9AGAZZbCVEhd+O5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
	b=hJq8Hymr6U1HWZ/51NRYGpeKaXR6yG8dASZssRZr4gtAr4M0tdIDjJp9h098zd1QikKp
	 AxvU8ej+l4MRd7OEawbW82QwG8gfP+S/Jzt787hwW7AgHOfGBulz/k2p3u0mg5NZfiagg
	 m1fhDD2fuXS8o2FWcVJ0t4e4xHR2t2Xxk0r3sQunSru0FXMYITg8sjICH4FUgugjz0h9g
	 ATfXoLrxNxLXd5Rjh6NqbDwuUJTaBQcVxpw5wsC1MQAa8I9eK1uB5UsmXgx0xGXJ/xWa/
	 h9AVJvD16X3EpwacbD8Fz5xTD6qWEtXDGpVECOU426YFtNBnngjfYt3D/FmEM8OaTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DAF606A321
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DAF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HXXa726340
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=; b=WJeE5VJF2HhpegzD
	66dllz5zth8asQz0Sab/oiZ9TuiwZrXs4NtiIvlaDOmY9X4wY3blSbazpcka7o4d
	BdqhtM0/OK8l382Dc8bKgxLpcDHo99B69q6lLZKvOEaIUpaHef6zBEEiTUsDNvwu
	9wbYu0cZDxeI9GBlnyXif2VaJ+S2HCqCegqo71d+W7IIJG1hd1zWcRInnmiMp/qV
	htE9wcu4coRC74CYMPiG94ncJ9Rd8EejPVB6i4MPZirnTYCFlJ5mIobgOh6pMlpB
	WAi20903DUiqCErsuhPt4uU4mxEr+RhOX3Ad2RExLIfNUMciBFU0/Rf1/Sok4Hx/
	UaF9MQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht83j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so5794381cf.1
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331032; x=1797935832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=WKmufYOndyWz4zhLe+IC4+22Z3Si+/itYU5IS6nKqQkA6/LtjT1Fx/M/KsQxYRePQV
         69VKRmBQ3WDGgmgjOM/Ys5CtcGvZNGTMZ2bvsHJRLyptLd6ZeYt1Sw1uYPkM8WqkaMCX
         RBAGxy34IlnnmdTXN30amIeeOWDL4NYaMqOQuyucsYhodaE8I61RSA5cMyEjPMluhVLN
         /ULp/pcQhbIr4hpoUR0CX+NUdwMVbQPcQTJ+xdrlouwAANOoShd0v1P3qhSs1pXitf9B
         9xIVvVOGWBpSiVovynSoE3skGBxwXfDSWMOc082GC74Z20eYbREytReByrrKLq7bLnSs
         LBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331032; x=1797935832;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=jdC2YTlKJ0mg/fcchp7QGp2yHwEyTN8owJ3yy/ixWAMEjJBoji7/xlG7PUNE9Yk27s
         O202Tlg4NJIXxlMPzCbR3NtaW90yaRTx3+c9NQpT41MqJ49tePStRhOt+Kt7A7oFdjhN
         p5yX14YveYanFR9bY68E6nGpn5hx6WkbwdEp8RBxv6z5cPwAybCZy7M+Yi5bt9x9HWm0
         rCPYwFnWWH+A9o4Fzq4fPjnpY0dJMYh9WUb9ctyZBC2fxrY5gJ6ZUUl8+p23awwLQM+/
         5MMQkzyt3IxXgTBEqsa2zZ5skHcZgo/oFvbjkNYZ/B/ZFW8wervl2guuNcy03bHBUaMO
         ajyA==
X-Forwarded-Encrypted: i=1; AL+hErHvUUJRQtDj8JXWWsFi+x46rIbesp+jeeQCyj3TA2d5xIrxhIi61iD2ZdC5VDfATLcBY2+4EkkUpMcK@vger.kernel.org
X-Gm-Message-State: APuU4Z/GNuFuyd/4T53ZOAUb8Q6yAGMG2BP98nEmCnvW2zfAviMw3bzE
	BdADT9IjETtG4rnkoXWVf/2KWTXAnNJkt3pAE5F5mrOn/GFmHSC918LltqZ1iR5JLWvZ9WfTdEs
	sfECOnq78pqJoRcj9uT1hXbT80VU/EFrQu/9nri97gv0eG23ZmhfZ9KJkPBxyKLHt
X-Gm-Gg: AZFdTZdRZrpSZEPE5SCNTgPJax+k12714NFANAwKqBJYzwkkVwuPUIDGJktNZIUxaKS
	+wo89eLbz8XKn7wAI+DJ0ETdkNpWkUKLQJJA/4hScxNUz06F8HP0IUQNynlhb+ZM5qyIzbjlKUM
	EYPdix8XupchmI5NVeEXi5xBnWQxCXATRFf4COfzEEDroNai9DE+dXYjT9PQg1nTNSGf2s5vGq1
	fyFAL1h0EvqhbsnZDwzAdt/wNnkJ6CSWGNuqKK9t8subUZ6BsFJTB4+D5taa3HtbD0LC/luffTE
	Mga80V6TrkgdN324usZruGqZqtUulv3+6OCa/ze/topAyGfxWDm7JxP3ReV4X/S3CkWpe/CoKnU
	rYJzozZZh6cyrELn80IcRF18JPcUX3qPRpVA/vUwSbSz8azbxr2zZefmD0YG6CN/20oE4wZgmP+
	lHVz0jBrmvmCdvjgWW3Vqzg6CJ
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117165141cf.66.1797331032130;
        Tue, 15 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117164881cf.66.1797331031669;
        Tue, 15 Dec 2026 02:37:11 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80c025c0sm68346275e9.3.2026.12.15.02.37.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:10 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/2] MIPS: malta: Fix LCD register offset
Date: Tue, 15 Dec 2026 11:35:42 +0100
Message-ID: <20261215103543.26650-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX4KAvt4sNGr0b
 LgkGGMeLgczEeKhD5Tkxa5JZPsl1fB323+Mu9wGhfIKApknWMjfZrioUsxS38U3KDylJfLkaDcC
 n7a2f0XqSde+DnRAiPZLAWq1sZeH3DrpBH9xOEtnJw2JJ5VD43wO4Vdv3Bs6u8ZtyDMP2y+upiF
 w+jIKoRH9zeBQGl2DJ2xl+go76oRMgkv4rWBJlsjJz8dEWNHAHOaxadlhR1iTiiEhWDPyADS0Pa
 2bvOpwiVVWyMirvbYlSVdwTAy1Q/TRPyE3gyksszzOdyl/6Ah73zAGme6YeZ+ZQI6gkbTCzhXGd
 fsu5VMoVbNgWSJCp+4KoIkqLavVeNKf3qHocrcaP3m3dqVIPqJhxb7Bdp+7eqp4Nc8qF+GQN3OX
 CAVEFgBT072uNHewv+ONbMUxUrVoREoAsLJYvb+neS1VWKp7QuIjd1Z5AylY9GQ7FI5HPZFyG4C
 GjMHV54wPiNnNSv6yBg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211859 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XsslUqYzxfv69ktq5JYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: kjL9oiR_WNzySWOcDGy6_rX6oE6QXgzu
X-Proofpoint-GUID: kjL9oiR_WNzySWOcDGy6_rX6oE6QXgzu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXxOZ5Fo8CySmv
 fR6XDuFj1niZCqsNmczD6W7/hxQGwtK+bF/SIMQ+qyRbpjYEnaCs0YvUmIXXVdeKN0N8DnJlKZI
 jpGZYfESxqMraTP0E9ooUinBDwTAvbc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

img-ascii-lcd writes character i at offset + i * 8.
The DTS offset 0x410 is the ASCIIWORD register, which
displays the written word in hex. The first character
went there and characters 1-7 to ASCIIPOS0-6, shifted
one position left. ASCIIPOS7 was never written.

Use 0x418 (ASCIIPOS0), as the display code removed by
commit 0b0037490f37 did. See section 4.1.5 "Displays"
of the Malta User's Manual (MD00048, revision 01.05).

Fixes: 0b0037490f37 ("MIPS: malta: Use img-ascii-lcd driver for LCD display")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index f03279b1cde7..23aa531da465 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -89,7 +89,7 @@ fpga_regs: system-controller@1f000000 {
 
 		lcd@410 {
 			compatible = "mti,malta-lcd";
-			offset = <0x410>;
+			offset = <0x418>;
 		};
 
 		reboot {
-- 
2.55.0

