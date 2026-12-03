Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270490;
	b=eyf5d67NMWEJyM2GYEa6rLbdVKO1WDjGziPtxqySfcexn0wVWQBpYiTFu2XsFu65qNWe
	 tt6LR3APLUkpCadWRQp/IQODhsJ93rofV+FHjLCn5Kfp2w58uxWcU3a7JcoVOZo1Y86AM
	 CDCsabxEcq1eRnWBK54/EBfShlOfXlZvT0v0KC7mKIEmh5n21KJnMTm+9DtNHWJZx0/MG
	 xqDmnNmOG+uAgP4vUtHQynNhpCLpL70M93kvvQi0I0da73wOw1dLD+nT60or5STHhPLXY
	 +fDXiDVybYXO+KiZ+kWweiogM/EtnW14rbppqi+Z2jVER7dbPGaiQlYS1QcJl0XyvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270490;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1c23k9aY7mQ+yKmNhFLuJ0aa5UiICV8JGGVrCnE0KHw=;
	b=OMiTevASVc7unbJSDFUv2HHko/9o0vvMY8wCHQTX7HJfXPfqfZPR48dqJbCdEwpAP3PD
	 bcF7KHQAagH0CpUpNum9K6Gji0nfTptJvVKl9NwLYVsHcAQTCDt+jiS7Vm463b3lIHHEi
	 GZTS6lYuZTEbupE2KlpQ5MJUGKxKdfGNeAztuMePeuk3vUgWtwHNbCkfgH1JPbc1pU0sL
	 LmQ75n6EchRNhUC/WHHognEyB/kCZBwZc9A55SP3EL5e1E10oaxS+SeZmXvO15t9d6iwK
	 fDqXQbW4NhryU6heNoXkBPpYDcHtTmdpwBVYbvLYyqGqEiDpmXCLWSGPODI46gaOqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE18606A322;
	Thu,  3 Dec 2026 04:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9peN6RBrWe9FAg--.15359S2;
	Thu, 03 Dec 2026 12:01:18 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Discussions about the Letux Kernel <letux-kernel@openphoenux.org>
Subject: Re: [RFC] pinctrl: ingenic: impossible MACH_* guards can drop OF match data
Date: Thu,  3 Dec 2026 12:01:16 +0800
Message-ID: <20261203040116.70981-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <DFFC2DF8-358D-4FA4-BCF1-9AF608940090@goldelico.com>
References: <20260625060959.17290-1-pengpeng@iscas.ac.cn> <DFFC2DF8-358D-4FA4-BCF1-9AF608940090@goldelico.com>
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
X-CM-TRANSID:rQCowADn9peN6RBrWe9FAg--.15359S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Nikolaus,

Comparing the OF match data in pinctrl-ingenic.c with the MACH entries
in arch/mips/ingenic/Kconfig, the names I can't find in that Kconfig
are JZ4730, JZ4750, JZ4755, JZ4760, JZ4775, X1500, X1600, X2000 and
X2100 (all with the MACH_ prefix).

That is a list of missing upstream configuration entries, not a list
of unsupported chips. In particular your Letux configuration is a
counterexample to calling JZ4730, X1600 or X2000 impossible. Removing
the guards would also take away the size choice you described. I'm
not proposing that change.

Thanks,
Pengpeng

