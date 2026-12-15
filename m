Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331041;
	b=mCLqNn7f31fzolMXAiItrFJtg3LNc974loRZGlFR2Jlz43QFEuKZBdSO37a7haFPnr1X
	 d37P2Vps7qm6QPYzcGi7/q8LD7saSzPLmXR+ZthxcwYKzUx9kd/m2aQ7YbmI0fMQ6RUVH
	 f7Oj3FreRd2n9ANSsrRZiUAhJ6SaSCFSAEXODkpnQE5uaM9HeVzfq7Hb42bb5KVp6+mZw
	 K56fTHdwjnZ5bzso+VovVrGU7kypj/+Yl/ZWzJFz5uFUytcgoMhKJAKDgTUWVwNC9WigH
	 s++f7qURviE98QpmLEL0Nin0Mlqt14sfih/noTb3KUU0IiQCjbXEKpbU0sLSClSQm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
	b=NP18tpbwbxxHBnZAqjmHKCjmPfAe46KOGfTwukZwAEOXZtHPNUbwm1x0imrRrlRsvNkU
	 t0tOzW4bDmcfW38k8yd6locSSOe85phUsIurx5Aexj70CVQlQ4cJMvtka2gi7SdoS6dlh
	 JmlrSGhtuErm9WdQ7Pp5kXkZca/lC0g4ynEJxINQd23Aj0ki7N3q3nn2h1dJxzlFxOOhC
	 3hmm4YkJ+fo31SjbqeTy5FxKf02645IPZ2cuIVIF/FAMNCghZZmPA5qibc/o01/4vjRpz
	 5Wtk4Md2dBeafJDNu26s12mLha02VTkZ3dOg4qX6XJ9t52bIEztFoBLOalw6Hplq4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nspb1BSL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207B9606A31D
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nspb1BSL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAIUJL144941
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=; b=cZ0nvKS2wqGs54r3
	TT7ieomuwNOjf7gulXZ77R+g/qTCedwZO0W2AUwKB9ZPN2FjVpEWxHdfaThyTG9u
	I6Xf7/Rr678pbVtSiOCl5tRIYUUIgfOCa+XnMvCACyTNlMIvT/V5ZWvm5U1F37P3
	/eh6RHzPQEhgag5/FDU9Q4p6USu4nbJk78+X+jgt2mGkEfYmjk5pF7h4QYsbF+36
	jFlHzEupORufAobP4T2PINtUO+jtocaO6DOuBsaa9FluDxIc7B9vtNDWEG+Hd/pW
	5jHEDW0EfcEKhgWWreFWGRFy8pazdSX1O/TfnWENaL5LGrJpRs5KjCL2ptXpsumo
	twJv/g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhd1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 10:37:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e66b88b31so8725491cf.0
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331040; x=1797935840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=Nspb1BSLfhqCpJjMDHBZTHQlIUcAaTeDsX95/YXcqyDne64XS5CZeGERXK5NMBT6qG
         cKIyxjCZl1Bif2EyMDTf11bBtbW33iAIbuovT/vp3yR0peQD9lklpN3RbDw6fHS94D17
         qJS9RtwmZpf3+b85JEbTZ8fgUlukdYob5m6yqRSnyRy5WJSHlraRmU/e4744YDQ04oEX
         GQYiLwmuMp0AxpQf3/aPjoHQRjwYfEjlpiwBQT3QIyUik+4oBmH6/HR/QY2EufhbXklU
         QTe1MZufdlKkRhvMuY0+DHp97Shb2FBdKVd7sfRzcutD8WtaZDrfKY9xCEN9Q/pHTDgC
         dSWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331040; x=1797935840;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=ffy4IHy4cmRs0Msy0knEkQph+pS8EEEv3g5W4zP/vTrP7TrN/qC3P1ctoP6u63QUjh
         RXKYfX7t8Ddh3sh3hUD6yGjgw0e8BDdK9n5/jEtHR7f9RU0D9mDYE71fjdOAZuALpp2D
         HCSq7SHn3fZSKfgvudbA1LTd3Up/zQSZLDaZZRUd3xdpyzmKzNwTlOZeNDiW89R66Ax1
         DVzvs8JvkNnWMXvtPYAEgf0UMl79VqDsVHs4YLXqLSh86Ns//0kOcCFWiwadXApCjcn0
         GH6curn8FHY6xl5I5fOFyCxNssWDqK//M7//v8vYsAKdAHbA29GdZmVdhYL7qp1lcdex
         59Cw==
X-Forwarded-Encrypted: i=1; AL+hErF3iUg9Uq/3rmkMpPi9Vr8gXlYmGo/2uu46UvxMmO562evsN0Me9j32MkXSw4lYNjLfI/yN+GEtzSru@vger.kernel.org
X-Gm-Message-State: APuU4Z9sNLUvg1hm6qkaBtE3n1rGJUWxwCBKUBDVBCsgb6fCtmY89VsC
	bTAENi6yFdbsTP0kXG/K2kU2dkPtJHnw0OlCH2sxCfWwOaUt147RVixyVmdP+wsNgR1VJBg+xeA
	V1KRZB5c1atqp2CemamCUg553a1GMfzYxB1ew9EDJALrj6B2rxHkNsg8gwB2S+ml021XC2lmJg/
	8=
X-Gm-Gg: AZFdTZct5Ib9fQR+n7qmE72Qa5DqtBL/dCdlOHdHWW3YSH3FnmTe54yE4oc6cMu5Y8q
	rwY13rnfvk0GZORa/3MBVhp6rgeS8u9LBVcLwK9T5mwtcgICMOuPTUn8FybCAuBYuF8vRUWBmr9
	bbYJATxMW6hSdB3oVfQR3+Nr4aAZzwkxzLkYVh8ymJKZdHOXCH/eRmnrVj6JRoHuFf06uyaNGku
	s/GFdHlfwAZVDwsfduRo8vuGtd9JYf2BNUT6uWFlETnPq0Z7BfbOe9wo8ueSDKWVp87MP/sPQig
	lmnKcPM4/8WC9eUXuHCiRT3jW1OREH9ARtjO5js77UpzA2QJ4qo26hyHSl/U3ZS0Hx30ICzdBGa
	nWD8Vgo6d1WAQo5ZeWykbnXFr1Y99S8WaPs5a9P8Co9MFhRvKOV0EJ4xjIKLPHQ2PFlp6Lp+1bP
	uTJ2tUe3nqhfHq75y/lMkbraeK
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29449311cf.54.1797331039472;
        Tue, 15 Dec 2026 02:37:19 -0800 (PST)
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29448841cf.54.1797331038914;
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm254198055e9.1.2026.12.15.02.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/2] MIPS: malta: Rename ASCII display node to 'display'
Date: Tue, 15 Dec 2026 11:35:43 +0100
Message-ID: <20261215103543.26650-3-philmd@oss.qualcomm.com>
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
X-Proofpoint-GUID: z_QnkdiJeZTlBHzyJJL9AYcGjYlrIm3l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+CnolPEvCUoc
 AHxXnWrCejrla95ZpqgeuKBSvalshm+5fvJ70x0L5LDuHzaqyUz+1m2UMsqZZjzRCNCeueLkTud
 QVx408Z0lsOkqtxHgYyfN2/6aXGBGGCq+St77LbiS7T7NQQiUeY0zCfy5GZVAZJyX+Qs/sFdb+j
 L8qK2WsazztsVRpCh7ABolx2NC8QTzdcIlWR9+X9G1uAA2bFXdXJLfjn1VKDLAx1DXLxnKI0uAK
 kJBqPrDumIP8Wjp6Ducj53PyaCntgUDrm3y8MSmWWdLw+tI5albSQ3jOw95+DZIbG7DfZBI2NoT
 2w2Y+QN2ZpNxJ3Mae9jWl+vL3UJLeAnQodxWTG4fvH0pyiszqzuoVVUCTcmtgUU8MZ1ta97CHNA
 yQFGVt9A6F41ll2OCDbEi44JoXZ/nr+KpfsHt9MERL45zqeMEmBm371PnQwDytfBIueQ51lY8sV
 5JupB9wGFVFPtmZku1w==
X-Proofpoint-ORIG-GUID: z_QnkdiJeZTlBHzyJJL9AYcGjYlrIm3l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX5txKIZEGDyMH
 bx76x+8dwpx9utayx5dbWMA2q9FT9XPQ6XO8JxbeVkavD6ZS/7QHl+ub191PsPZPa4EKP0kKbxl
 l/rScdLBRke+jZz15CFuvoKs/y+o6so=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b211860 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pnWWjdNhJ7vXZtAucjUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

The node has no 'reg' property, so it should not have a
unit address: dtc warns about it (unit_address_vs_reg).
Use the generic node name 'display'; the manual calls
this part an ASCII display, not an LCD.

The platform device name changes accordingly.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index 23aa531da465..9c1235d0af06 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -87,7 +87,7 @@ fpga_regs: system-controller@1f000000 {
 		reg = <0x1f000000 0x1000>;
 		native-endian;
 
-		lcd@410 {
+		display {
 			compatible = "mti,malta-lcd";
 			offset = <0x418>;
 		};
-- 
2.55.0

