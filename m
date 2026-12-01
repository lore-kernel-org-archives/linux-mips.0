Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098996;
	b=b3akFk+1qQje3nEwZeayvHeKmcNmRnIUAWV0pQkJF0GLXsS0dAhb+OkuWr+fkvl9oR8t
	 AD0sYZJ3mvGTBFZn96CgvuuOyiJ6dpC+3jdR0NTLiWtItpttEezxLJG9S9b6clKgX4Aeb
	 wsMTRs5AdO14orX8w6fR0Cx0KtATx8GCmDaUP0QWofCnXHkGUKKAQqC4QDTKRebbEaWAp
	 MFEy7NJ4sOSbYvXo+qtHdKQf7S2SypKeMC9JpuEdhMY2Tp6j2vzijiMOKE5IeA34GHzDo
	 evnbOk5GslTPq+yOFvnkeRArhtz8BgR03D/Q/m8WAa0V33HFJ2zRGa+hgmvcdyRGI5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
	b=CdMM/sz9XKaIogmeISu4XSaIttggDNZAZBeJNRzkwmdnR2xSYjfEILHzvhvY1OiwTkY6
	 n8hAJ3ZbWkQlUJtjCUCq94fTFyhkF1ADQibjvCrpP0lYIhXcvAj7kfL3moewxunc7U8s7
	 E2VRa1LddwgvhafbLLNeqM789ZXZW6xPhz7HPo3PJRao9ZYkHIxwGdvb3D+HW0I0Cg5Sp
	 j127CZxNbWw9zEfFo8gX+uOkDfAyYFE5Gmcexe75sp48vBoAWOsLlXgGSaO5S/OekZ6bm
	 RDDK0qraFoBpZE0aG2Wn99X8g/5zJkmVqKS8v5Z4pAYR9qmOVHvQfLCJNO1ho4M4Ymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKqEcC7s;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48966606A338
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 04:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48966606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKqEcC7s
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so87446805e9.2
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 20:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098995; x=1796703795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
        b=oKqEcC7ssxhOqPbDUz6ZKKM4MnbCrm31MqBvG2fQPsTiMD7a3VmTyBfMO+RWN8iQP3
         wGUlgM+TAt66ZQBmn4WJN6TBZYFa8vxSRtKEvS2Cgpq58lBcIjbRLNJSgDB+aKQzCLIS
         LF3rxB4WFYDF0cZTcl3Nw5XVTheNM+O8o6VDgVmPzTRqof8pL2Mde1WF065m2h1vkZoX
         j6Ed00LUIllhQZyp7yeQ4ihilsrJrY+LONCqIgxPjqmn0RZAVU586LSjqtHXegCgP83N
         48ajws9Md2CDd4Iz2zbEalWucZBhm9YB5w4zet631SvKNRsHT4dN/DDPREuu6dQ8Ra55
         mdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098995; x=1796703795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
        b=S+eQJqgI/lVRDChJW8N58Mjy9SqiYsNngT7p3fvHdW6CuqULEyySN/TYVFM/n3gaK9
         /PPEFdIyTIPKggYVPj0Z5bi6K6ktToeiTZ44MQlqL+q6E8dKRjgbm6uzZ8o+TN2rUgYD
         XJW5NeJcrms0U2T8XNZeJFOcKtt/Vlka9MKQhbz7cKpp+BA8hA9bOKsv2pLq1LIKPaT4
         GCrd/Wip1kXrY/ZmA4v5H1owKaZ/BojPE2yKM0nfH2Gl853MyI8mNb/5mT6CpAHvFJt+
         Y5nczq+knV2u0k75Uz3C3Ek2ZNHmiMugxFOwFagwFg+pUet4ipl+2cnRWa2UteL73i3r
         9Bcw==
X-Gm-Message-State: APuU4Z/ncI68parkH7t2XVLg2QaWOMLHavPd4SLnVhFyoFrgiYewI8iH
	C03Qz8jA9bbj3W2Fg+BihazSx7JHRkywjDckRArfD0UFVFtMI1y0hflF
X-Gm-Gg: AZFdTZdL8ej63IFdL7qN4XTGwv/ZW8YZEyFeZnSGpFxka/VL/uEtOYEl2bzldIZoJ0F
	ORRAB0Zu4IpS9u/kq3BqtTaAPondL7O5JDpJ9FFayq9PW9CQTA1tj4nH5ip+BrqHpSW/k5Y1Y56
	HlZ7xOnyt2zIoOi0NHwGhqEZZ9Bs7ElDioLq75QHCopJBA4y2sCxZ8auk7Rc87B4SuXdFfytr6j
	YXEnsbuyC2+B4fcoVsVhUP44Hm5utfAbOC4BXyrpkT2qMuTzZEsKrohHVjBp0fdlkirTtr0ir3K
	h6Qqqq3/xSPYB8adN80tT2HMKAxIQrIyGn7z06A6NGUJY5gofW15hW4BiV7bDFxBmdzZmH3URYu
	DgaVEdIS6oNvvy800J9KX8HPTOk8bIaG0ruueaAhTiRqbRFizZmzpSwUuPhWaEC1dPO19hRNV3Q
	gZ9gOED8my2EqJWTzj3fpGTXKqCV9uq/Oevy9eKh4AoPSNxbsDFp84IQgYV2+QxJOoQlaltS+AU
	Mun/4sEEM75DzwS21PM4w+A5GqZnko/sYiDZ7DZWVPbe8OVBW6cm8eeUrXT+UaEpFmlXJIFDv0N
	9HRKyU1bsKx2BUxp8FurB6DWNV4YIOPwv41L+QSYssz6NmmMcId8+Q==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr651192315e9.9.1796098994489;
        Mon, 30 Nov 2026 20:23:14 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm266360845e9.13.2026.11.30.20.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:23:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH 0/2] MIPS: OCTEON: two CN66XX model checks
Date: Tue,  1 Dec 2026 04:23:10 +0000
Message-ID: <20261201042313.3010724-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Two places in arch/mips/cavium-octeon check for CN63XX but not for
CN66XX, which has the same units. The Cavium SDK that this code comes
from includes CN66XX in both.

1/2 sets PKO_REG_QUEUE_MODE on CN63XX and CN66XX. Without it, the PKO
on a CN66XX stopped sending under heavy load.

2/2 keeps the second MIX, TWSI and SMI in the built-in device tree on
CN66XX. Without it, /dev/i2c-1 is missing.

Both were found on a CN6635 board.

Orgad Shaneh (2):
  MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
  MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 4 +++-
 arch/mips/cavium-octeon/octeon-platform.c    | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

--
2.47.0

