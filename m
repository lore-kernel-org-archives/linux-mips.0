Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217320;
	b=b5xBi/l6XzhFvd9Fg0r68D9OLhzuCdQHSFwuS8ul4NQfClYCBugdPJV0m1iXAnESMPwY
	 dGkiMoawG/abhtCkyrHCf+sRmRLSZt8f77ykWnUoVuxLGPHyr4GON9UDbtnyGa1MrQmql
	 /fulCkmNrorAhsSLoyvxFcqVt1ZtrWuMYpjS0xnd/qF6wuZO1ZrZe2b0/Uzaxc1ASiNSl
	 +Gy6De5f98hyc9mC/DBN3ruPwB/gpFJDDBrqSJ6WeJGNq02LXcojKnkX9YK3FarDkCPxY
	 no05VTORTZtB41xTinX5uETNuvDoVx4P9LnbMp6cHOcJqU5IpWdRUEWiZGKD8toeFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YP+x/QwD7+r1ToH4LqFHxBfjHNt4K8PXBDoY8cz86hc=;
	b=Tcen9vvn6OTQGjKPWBcDl3PB/FvgzzfaEz3Hnl7/AlPN2Th9UOJ8FF42Do8E3vX/Ui/8
	 F+eyL9oMvPj6vttpKwfS0sHpTCotpxigJj6dpLkrC+ct2/TH9XpFrmdIhJm85mqZyykRw
	 4/ESILHcigKHY53EddDUR8r9079z2fUqQbf3qcEIUiio0i7SPyEABpSrK2h4y+yQuxL1S
	 1ZYy+F06hDMqFv+1dm3r8yxvS0s5hBeRV9GbNx20njf91mLIuf3TLADsFbqrTMiEViVs/
	 A+Yhp6J5tQJ23Kzublxku2iteNonIYB7LCQwlmXpFgd/AHwqI0bO60caZJWCXlw7LKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5rqWMn2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE59606A32A
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 13:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE59606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5rqWMn2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11657074f8f.2
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 05:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217319; x=1796822119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YP+x/QwD7+r1ToH4LqFHxBfjHNt4K8PXBDoY8cz86hc=;
        b=m5rqWMn23RkrTDVswVR2tAJc3gXP3i5q2NooFK2+ygYCRgdSdUzeGDwRBOGU1ggobh
         8C7k8gVvQm/uwMVUIs03uBk2ypQjehHAZvKpjqshMgB5wesIjG3iIgf0PBdSZsizWeNM
         kDuelpzkgpEdpJdrBYz8823BQbMG14nHPeDYfebQ2DF2uJBvnwC/YqrvJCr025DC2MCF
         X8b+PtQmbA5t20JyswRlGE8psazhY41qr9VW3IfwQ1uKI0vdvmS7T86e/niyorEYrLIL
         MjB/wkBPp0S+rtqlHmk01w7VihXW59uPrC7Xh3Tz+Hm2CS/tYu3QLASydmgKqCxxhHUi
         icIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217319; x=1796822119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YP+x/QwD7+r1ToH4LqFHxBfjHNt4K8PXBDoY8cz86hc=;
        b=umIFE40MUIoYwqbzuwsBy+gLjqBSof0GOl3/nTaQif9OR+jEBPMxEtiUawUY+Wd4qv
         H+2WcmcxSAmWOKb0CZbcxxLvL1ilzMbArRuOKlmIcPuD0agT4TFk3fj0fqxA0aJU1Csh
         9xrDYS+XO8ntP41D1Gg7q62OjoLEe+mWOZTzKBW35Y8BI2glynngmMcxJVmGzy+rcfPd
         +XktaSPXz7c+88yDhIBspAhr87Sz4S3W+ui1tDRiKVSW0uUIIRti3iwpuqwwiSvOvdh1
         oElLPxLUkSaif0nt7reTJZLmNkXRS+he+1qbgld56d8EcS5WD4SE6672O9cL7Dqnkaux
         igwA==
X-Gm-Message-State: APuU4Z+Zh7sVyeG5y6+ZueTfwqUgtdpaqEakx12y3+diuDTtE+Fvh8aj
	GG8S/My3wkxOUBtuwEKK9QsPAhESwYJ/nANW7gvpBVMQU1WA8hlaWUvJ
X-Gm-Gg: AZFdTZdB8v/e/TkmEPk20TzpzYUbcf8aUwjvyW2k51rkmkXeawXvTF2luDyVGTVp2y0
	/IGn3q2V6atmLd4n/dMAXQn7xQ5xh+1HLoNZfHH6Zqziwr0HFLAm2GVPg44vZOL0dTGxM/lHhct
	3ohvhg5tUfQESM4C0wYbId0TY0OmrLHP5ZVGB7KObZe/a8+Ba6HmPYo84GTMrmWoiuMjSGQ9ZWq
	Iyhd4WDblq0d02MpybaiayLVlsAum4uyLxJrA0JDVNCb+xysvjgR4mMSe9KcpMRKgMJ0mJw6Vuf
	RgjDiJG+2ZyIOdQ1R5VtKofHX/wPIXZgVnb2ZHnJ0fZ1ztIa6D/ZpBzNXDnz4FMJ8d6ODSURBdL
	z3gJBqcecZx1Sez02MonOBPXUdMiVHlcLwHoZQq+Vbiwhe1r1j3t+I6RQK3v/2bprKDcFJpAMPs
	auO+/b6NeH6JQr63Qlksv3ZTGfptpA2EpNSUP1MTNR/Qr8EpPC8UiHnvTidAx5/Ph2dkfAqO0+F
	zRCdlCxSFvWRR9oZ1BGvoUdDN/Q+B0hgUEp/Pgfkq8s0Q5OyFjPkVVbDUPKfwyIGhnG8zW1Da3U
	Em6JSvjCxuF6SqoHdB09ef6sXM8+fNgYtsIq5FCah5iDvWQKXlXaFQ==
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr878804205e9.7.1796217318620;
        Wed, 02 Dec 2026 05:15:18 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm676358975e9.3.2026.12.02.05.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:18 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2 1/2] MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
Date: Wed,  2 Dec 2026 13:15:14 +0000
Message-ID: <20261202131515.3630964-2-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202131515.3630964-1-orgads@gmail.com>
References: <20261202131515.3630964-1-orgads@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cvmx_pko_initialize_global() sets PKO_REG_QUEUE_MODE from the number of
queues in use, taken from the last port of the last interface. It runs
before the interfaces are probed, so every port count is still 0 and
the queues of the last interface are not counted.

The queue numbers come from a fixed map, so take the count from the
last PKO port instead.

CN38XX now counts its PCI ports too, and gets the 64-queue mode instead
of the 32-queue one. CN58XX, CN56XX and CN52XX keep their mode.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2:
- New patch, split out of v1 1/2. v1 kept the old count, from the last
  port of the last interface, which is read before the interfaces are
  probed.

CN38XX is by inspection only.

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-pko.c b/arch/mips/cavium-octeon/executive/cvmx-pko.c
index b0199d5cb551..b1b0a8a985d9 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-pko.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-pko.c
@@ -209,9 +209,13 @@ void cvmx_pko_initialize_global(void)
 	if (OCTEON_IS_MODEL(OCTEON_CN38XX) || OCTEON_IS_MODEL(OCTEON_CN58XX)
 	    || OCTEON_IS_MODEL(OCTEON_CN56XX)
 	    || OCTEON_IS_MODEL(OCTEON_CN52XX)) {
-		int num_interfaces = cvmx_helper_get_number_of_interfaces();
-		int last_port =
-		    cvmx_helper_get_last_ipd_port(num_interfaces - 1);
+		/*
+		 * This runs before the interfaces are probed, so their
+		 * port counts are still zero here. The queue numbers come
+		 * from a fixed map, so size the mode from the last PKO
+		 * port: no queue in use lies beyond that port's queues.
+		 */
+		int last_port = CVMX_PKO_NUM_OUTPUT_PORTS - 1;
 		int max_queues =
 		    cvmx_pko_get_base_queue(last_port) +
 		    cvmx_pko_get_num_queues(last_port);
-- 
2.53.0

