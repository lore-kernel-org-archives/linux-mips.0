Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822190;
	b=CqSiydm7mK9jktE65isBcQvgxwF6O7I61r8Paeh4b57og+OFNSccsDbDkOZenvrIEHTy
	 xauDnZOcESXoQIk43WIQAxAX6VGbUkS6BTICaNqAZeruQSVvtItEp28nd4ltcVDJNOczo
	 +2JPw6VbZgMHK1Aoqz1p7osceF0M4bAKdncMu2gWJBjGsaFBlMX+1dM8v+sX3g5cHipH7
	 o2ZRdDitrehm1vTlBDnJVTeSwfqTkZFb7yholZ/xGQ/UmUOgfJuadQkAIRPNI9OiZA1bS
	 9nbCt/hkerypMyr1BLBxDxB4eoNFUTvllZ2b/KdpVwGb1+oDVuTcdwxDNBxmI9rJjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822190;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v/5ZyMjCwWYVbJ/xxGhBuBiZwurBKvVky10ygyEXhyE=;
	b=0UCcRsHsUeobg/Xpa/SGJsKvnap7QXpvBzV3jF8leUAWpn846L57FnXNNbiJhhZ6CNEk
	 v8KJ8/edCmaEf7OK76xLT9WCkX2D+FLv3Uei0B64YHI4b8VkU/D5F5coiZYSTEFmGK11n
	 ag7K06qDGBIz5Mm6Teo/NiwTi8wlmnqUYs27p1lJ/5+1g3jIAbgtZ8ztggb+xmch+2Ao/
	 vgi43vt2buaUVolJnAYLTr2OoK+XaxCW2Iab6ZVSpC+8aioGDsDBSqvgijxIcJq9EJrq6
	 rXDjYi1++7N0iUvZEmjS+Q4NhJu1juqCtv9F7B7spvX1cioZrPtJX/bzJ2hmpf0jrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=v5HSwKXK;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F489606A683;
	Fri,  1 Jan 2027 16:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F489606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=v5HSwKXK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798822181; bh=Iw2gvru+9JuAc8qjMsqFJVVuxPnol9GIs7t723RNGdc=;
	h=From:To:Cc:Subject:Date:From;
	b=v5HSwKXKta/btZ8mMkxNePsUOlaH6FiSVpII3qJLixpRbK6W19x6J3uxJbDPuiHO8
	 +p6ABZ9Za68TRiOlSny8GhmTOsx8qQxfsXqLxePfJqY/GniBciu+s94jStaGMAu43V
	 2BeQMRcUfacetoIJK4qI3CxwPhXvVRDvT4znRrgrtRgHtMBoG711aZzRr17sJfHPXP
	 AOfyfdOfheeJmFb3Nj2FTyL/iIv1QlR/MyJfXJHn3DkqlBFlD5M2jLAyP0gAksOuM8
	 2ReLU4fpTSRu0PjOzPDnHE55UTPKpXu5b3YdX2vHlm0eaiu8mFENqC11y1ERivTy1c
	 gjE8q8x1Y9Z8A==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 6F9D21201A9; Fri, 01 Jan 2027 17:49:41 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id D9CC2500217; Fri, 01 Jan 2027 17:49:38 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/1] MIPS: Octeon: fix IPIs to cores 16 and up on CN68XX
Date: Fri,  1 Jan 2027 17:49:37 +0100
Message-ID: <20270101164938.2354283-1-f@zz.de>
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

One fix, found while booting Debian from NFS on a CN6870 PCIe card.

Tested on a CN6870 pass 2.2 running 7.4-rc7 with a few local patches,
including IRQ work based on self-IPI: without the fix soft lockups, with it
the system boots and runs. The watchdog registers are not tested. This
patch on mips-fixes is compile tested only.

The bug was found, and the patch written, with the help of an AI coding
assistant (Claude).

Florian Lohoff (1):
  MIPS: Octeon: fix core number mask of CN68XX CIU registers

 arch/mips/include/asm/octeon/cvmx-ciu-defs.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

