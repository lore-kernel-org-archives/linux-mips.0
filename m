Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818763;
	b=jJMqpFDxSNmR6epVfCMHWIOLCkzQxsm3IitNO5APSGkPT7/OezNmM0ES3172To9TJSV+
	 i6jeWM1gRLJyKHfaFzmnQUslun5az10uDFx7zwOX0XLm8G3bosXr+095RQkozVVdaHcal
	 dEW7575VuYxu22a+RmnKwvO86zLdDAnjCkP5itGExHzfyn7iVcoq3V1f1VXrk3rWtR9VJ
	 xowzsquMpNHqkKo8dcES1VedQaYPr1oLRY5WMFNbHRBgnSNI/Bo6XFHjPEibd+V1vrb37
	 u+juxyWwDU+LU7RZQTUrtMQ6Z2HfKPgPH4UVOgrB7YT657tZ8LE0LsHr8gP7OdKqDYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=124afF4kNArijNpC/w8qVre//rHup9MrbX/ZX1J+qE4=;
	b=2AHixvTovKiloKKuKVS0qsi1YlS7aZsy/We8v5B6dE83im2+tH3CTiGlaR+jC3QIzKCv
	 oK2sLMp9ZrRzYWbNA9uSzyjEGx2qC4MCaNheArUEUKQFsIgcxcXwO/FPvfGdVGuv2E0OC
	 9oHTR40Sf8cWox35kdzVKfzf/YhHUN/Y3KNJn1EUylWueCzy9cNPngHkGsui+ohMQIkD9
	 7laOnuK0panOGDkPUDTLAxtlstt6+bpMr9wgdO/Prugp6dMtALcNYHa9POu0G/+BwM4mW
	 uJ1ppm7BeLtxGWQy8YET9k287IQncUXw8qCv76KahlrrLJFwNOMPt8FjDcsbeYSPJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbZsbIVR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA25606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 15:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbZsbIVR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B95D1F000C4;
	Fri,  1 Jan 2027 15:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818762;
	bh=124afF4kNArijNpC/w8qVre//rHup9MrbX/ZX1J+qE4=;
	h=From:To:Cc:Subject:Date;
	b=EbZsbIVRbTaUwKBju2rMhc+Auoa0DAlRX0TjxLTa5z6oRP4/fc4LRyRHJPAGe+1sJ
	 IbloMmvMWh6mvP5zlJtMT5IR1PjNxHXE+hN05xexsqZY3KaK0aE/QQ7ittJaOhljXT
	 QQiTEAQCY+DPtBq5ZqMZSe+wvKYNeIa4VYQBH0/21rPzu0ggtHARxmJhRR8KX0QNOc
	 fy0L19lVLV55nqiuuZuXHyfYvfQ54P9LH4mnFyPAgjinLtzgp7FEkx4f2qAOHxOE72
	 zSrViio5MPd87H6HZU2CytRF47u5FehtL/tcBeKhJSRNMjb4xrKxvbcMdU5ad3Nbn7
	 O4Um8cR6W/7pQ==
From: Thorsten Blum <blum@kernel.org>
To: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: Remove implicit fallthrough in tc_bus_get_info()
Date: Fri,  1 Jan 2027 16:52:27 +0100
Message-ID: <20270101155226.98817-2-blum@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=491; i=blum@kernel.org; h=from:subject; bh=ytHbhRQPLCxXBVMpEB6y0aJgAqgBiUSlPNs/qf8/xNo=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnmp3d9NKxfwrzgzdJVhzVbdu+ab3xW4Zva5fsl+2u64 tZfOP2yrKOUhUGMi0FWTJHlwawfM3xLayo3mUTshJnDygQyhIGLUwAmsvAwI8MBZzn+3WG+ccI9 ZTp+Ex3/SH78In5N5vIuXjm304EWeZEM/1QX/7RtKdnja9L9Q2xCSFSEYP1HTq4fiqwTlvdymF+ 15QYA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Use an explicit break and remove the empty default case.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/dec/tc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/dec/tc.c b/arch/mips/dec/tc.c
index dba58397668e..e4d2f7319fc3 100644
--- a/arch/mips/dec/tc.c
+++ b/arch/mips/dec/tc.c
@@ -58,7 +58,6 @@ int __init tc_bus_get_info(struct tc_bus *tbus)
 		break;
 	case MACH_DS5000_XX:
 		tbus->num_tcslots = 2;
-	default:
 		break;
 	}
 	return 0;
