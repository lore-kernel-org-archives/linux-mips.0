Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546722;
	b=NR+f0GlzakFCjUoq6QpSyR2mkS/PppxlX+z5fDITV5N1+vUG1qQieqz/sUFFmwVQvzjR
	 /Ya0tZ5Z28AbeGBWMGySKnpHwOa0gg0WyI4woMZxq28Fo2NlnRBqqMouDraJRvmiZkCjY
	 1VKRNNIScXnhCoARDJQIEe26M2mbSxlpWgSmoWeiw6sU9F2US9EWZzsWd9EdvwRlIN5WP
	 OFQQg31pcb6+xLeX9JtfEPKVh7T23G5w0nPEfUA8oSdxuh9Pr93yDOOK79miqv7Ru7IwY
	 jvRvsUTshAdjveaxePaXyFsfOeQi7orsOljNxXpCUKjZc7YUiroonv2AeRNpgkDxjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546722;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i+uzAY0SjTBmgHTdv1DEs8STIplwsCUzELHtUzSlLEM=;
	b=DAsPc+AtLqNbdMcCOKyNpk08a+gSK4i3+yLbkvJTi150/ccyiindMInuy9OnjDHtvcWb
	 XRu73GFR9xRQdcegRfJjEFpD6E7bQIiIVInp84LnmPJo0V+NY6qZ8IiIK7g0XO8MHT2vw
	 QgoyNKcc3CZWpOPRntvW7yuF16BvFg3gPhfYj2SazXyRRkHCNM0nch9SAaG2J7wBQ099N
	 PCyseMAuTjPxaYq+qHJlsCkJdg9v2y1tY8DVPaehyfW/fH5A3c7MCJmmZXoiKa6B7TnLB
	 HuVLpbLqDlXzL+kyLLZuin1HWFajGGzeNA+Vqw6mWcraQPaI6s74UbOPa1zuU/pLx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=SmRKJb61;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF738606A330;
	Tue, 29 Dec 2026 12:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF738606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=SmRKJb61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798546713; bh=ch2Uv6iYf6GAzc3c5P7afthBYeNmQ45ePFZSJfRv07w=;
	h=From:To:Cc:Subject:Date:From;
	b=SmRKJb619UR3DBC1RoxxpkLNmp1nd578Z3qhr96aQpeXpAdC8CxrZHss9VjVueyXF
	 kH42a2zIFphgqpUwMpQaG7nWZCFvOYD8deu+wSzPr3abN74BXKwC+12lFrpvC+KLHz
	 AO6ta3BPGE8qD/IlGbKHYvF75Uf/r7Lq1IDUTW704swA1hY4lTpxQspYhTv2WP19yO
	 ul+VMPiwLl8jsi83aSkiM02rtrTPZHMuBJLwshrKQvXuaBI141NNvUlbuw2BqeEEn0
	 xJT2jI3+rfOcHaYqJ4yGCBoIycjRcpr0d3ossHD3+yhEqGLrdXCQzRXpycTbxHq48O
	 9w8nmhPwx/Avw==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 23F7D1201A5; Tue, 29 Dec 2026 13:18:33 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 24F0F500217; Tue, 29 Dec 2026 13:18:30 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Lohoff <f@zz.de>
Subject: [PATCH 0/3] MIPS: octeon: three fixes for Octeon III
Date: Tue, 29 Dec 2026 13:18:27 +0100
Message-ID: <20261229121830.542208-1-f@zz.de>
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

Three independent fixes found while bringing up a CN23xx (CN73xx die)
LiquidIO II card:

 - PCIe setup panics on CN73xx, CN78xx and CNF75xx
 - no IRQ work interrupt stalls every process exit and execve()
 - power off can end in a watchdog restart

Tested on CN73xx only. The patches were developed with the help of an AI
coding assistant (Claude).

Florian Lohoff (3):
  MIPS: octeon: skip PCIe setup on CN73xx, CN78xx and CNF75xx
  MIPS: octeon: add IRQ work based on self-IPI
  MIPS: octeon: set pm_power_off

 arch/mips/cavium-octeon/setup.c  |  3 +++
 arch/mips/cavium-octeon/smp.c    | 24 ++++++++++++++++++++++++
 arch/mips/include/asm/irq_work.h |  4 +++-
 arch/mips/include/asm/smp.h      |  2 +-
 arch/mips/pci/pcie-octeon.c      |  7 +++++++
 5 files changed, 38 insertions(+), 2 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.47.3

