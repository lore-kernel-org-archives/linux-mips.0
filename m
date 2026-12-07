Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646350;
	b=vMoQ5ZmDj18/5Z9ht22Xi9gDbk3PCfuR3bPNcfv+wjz4Aq40uuK6t1W9aWL2KPiPW5vf
	 jg39MGtbGSYD9VCmWjphncwyWZND7+Wk4hfo9+mnZZ/w6Z/p1GDgHClGGXWo2qDUKATAm
	 qk8PJr2N6dNc/wFcMDHIpRLD9uRpHylvOa94JaxZjRCPlrvXCUrshHIrmJvWvwghVR17g
	 NbKlTlriLpWs2B5JhcPN/X7xmOsB+twYOR6kkD6ii81WGqu6JL3AJhy2gtcWvEiHYdiu0
	 LRyGElqUfbe/EtFdldu5KlN19WcgPqHjpovNASzAyGojE6lssAz6CbJ5RoAcHR4Lq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646350;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=s1O3LjUtRnk9VJTX4JIDQ6CzP8jZz6761XKoBi2cr1E=;
	b=vVhwL4IOt9ubMXXCwDSmDOjppNbu7RjdnGHPxgWtvHg+1I9izgOB9ETjj8rXkx83FyoM
	 XX7lGx42D14eu6UEyLZQvAHdkOuF2tWjIQHL0mU68P1/WM8qC+HTdTKw+qn4u6XJk2/qX
	 ld1Alp33+NsrUgHHVw1Ct49wqq77plQCfGo0hQ+rAirVBstGci28XExRSyO7tkt0RfWgg
	 wTymXXIFYg+NRi3QCJtp7brfhOPcGZNoyPhka01Xt+lUbV0hwcRuxG97CEJiGlIBW/tsz
	 31CPr5MsZIcD0lEGlETniOR1eS61NKrYhsFQ3Z4BgoSQHQQZUAf0EBk2uhaXygF1Xww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hapTItkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB63606A31F
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 12:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hapTItkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8681F00936;
	Mon,  7 Dec 2026 12:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646349;
	bh=s1O3LjUtRnk9VJTX4JIDQ6CzP8jZz6761XKoBi2cr1E=;
	h=Date:From:To:Cc:Subject;
	b=hapTItkVn4LlVw2pn3CApPcRm06q6UJnxlsYyD3+cwvdedOsqswDYi8hjvsaTVmcL
	 B0qmTYU3bRJNltJautpC4ViH4+AOwg4lhm91rplG983KWdt0XABu6Dt9uWq8U2cliW
	 zE5UYJxcpdTcSYxwWAPSG6zVBao/Mp3xeTpsrY/S9IEVdbJcXjfgnrjSqlcHfimrPe
	 MI0103PTr8TOloq1U+tx3UqaMDQFhj6RJArYyFyGsm/KRIM/aIsOnS+3hlfo0vvdfZ
	 fBcl21FWLc3rUOv82q0TQtc+bhk10ZHa84hTh8eoNj/7bOk4hhsJ9VPgN21N5sMWpH
	 47GSwHDQ0OZuA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id A1A97198003A;
	Mon,  7 Dec 2026 07:25:47 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 07:25:47 -0500
X-ME-Sender: <xms:yqUWa6xGpaU9Ztz_95QM8pHb5ccd5lwoz9-oU0wQbg4Xj3k6Jfe_4Q>
    <xme:yqUWaxFz_C6GjPijFbDGQBVd4jLwRoAxN8YP3I1bCd_nuBkR7ctACshroV7dJXoLD
    xnCOAc1QjKQ22mp-fZXfRwCOF5RJOCmgkLP91ECGT682zftUMqNv5rK>
X-ME-Proxy-Cause: dmFkZTGCxxLmO+DzHRVPCwL1bZQHyciQ628Hl/l04CUWDWCPAdFXFgb7K2tCrZj/+2NG/K
    03PNf2lIW8gtjbQWa8NonrSFHxCwlUjKLLnSuCBTLfeIwaRSOgKtCMLTb+KRrXChxxdtEl
    GApbtUJJRbKDXSgPrG37F+feMWyFIWY1uY2P/EJp1AJAMHh3RGVI/zUoOnVMhVgJmYqgP5
    bfg0xzir58gqbuUxXgsbywrN5LPfYW4ken4y8TOkZcdsZDAGkXONrfhdSMI8KBYThfV0R8
    WdK9d77ForlSk9TpRhYummMuAjQsu3NJMW1MxPRYuRGpXoOiHntybK7iGa/1BSs7pAlaFg
    RtTYQErPqeC+jEr0xSr4O/MVGC1dKeE8hsRIBmgKlbGv5VYarXbNHeZhWLFyDuhbb3Va9W
    yiDlOyxNfD7xiSanmMHlBBv5UEWvPe5ZO3syMuxcPmgUVAKumWgA/jNtRHDp4Y1lZP4Fbv
    ap2SLhUlGV5DNyCkuypvdFIDItSr3WB/4L7L6kzU6DoidMQUaERywMwN6UmAM5D6A3dzfs
    0vj6orUHdhzX7dOrfHILMbgNdeZj+wZKEmlymvCRk+sGuDxCSCMHnTv8M4yxtLsaHeU2xm
    A+WyKWhdlcOxkQc51OWMu8RzOZqpxUbcSBBSHqIoUjQjftERtt+XkeUkLReA
X-ME-Proxy: <xmx:y6UWa2niXhJNJJlftPYKiahewb88oJjnFHDm88T13rH_pbmQZekidw>
    <xmx:y6UWaxj-DdAJW3VKrScsYJbdSduPeE8gFAzGnkNo4aTOeK5mtXBA8w>
    <xmx:y6UWa-caIn88YmvBOI9xES_ZYclVT1SuDaPhQs7-7aUK8zpRrMVSFg>
    <xmx:y6UWaxhuksjr2syiOK3IWsI0jWw0p-MRMdASR5hmDlhT5bX_hdaEyA>
    <xmx:y6UWa2w_2KnhsNuJJ60WNXNEVeeZGMRjpLapigorNzS18TabbSruIjjb>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EA9962F8005C; Mon,  7 Dec 2026 07:25:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 13:25:21 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Takashi Iwai" <tiwai@suse.com>, "Jaroslav Kysela" <perex@perex.cz>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-sound@vger.kernel.org, linux-mips@vger.kernel.org
Message-Id: <31cb951a-bc28-41f7-ae8f-87413a26eeaf@app.fastmail.com>
Subject: ice1724: identifying the SGI Tezro's on-board VT1724 (no EEPROM)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Takashi, Jaroslav and Thomas,

The SGI Tezro tower has an on-board VT1724 with one AC'97 codec and no
EEPROM, so it reports the chip's own subsystem ID, 1412:1724, and
ice1724 sets it up as a Chaintech AV-710. With a "tezro" model and a
matching EEPROM image it works, so the question is how to select it.

I could match it ahead of the AV-710 under #ifdef CONFIG_SGI_IP27, but
that puts a platform #ifdef in a PCI driver and turns any AV-710 in an
IP27 or IP35 slot into a Tezro. I could also take "no EEPROM" to mean
Tezro, but I don't know whether every AV-710 has one.

I'd rather do it on the platform side: the IP35 code knows a Tezro
tower before PCI is scanned, and the chip is always at the same place,
so a header fixup could give just that device an SGI subsystem ID
(vendor 0x10a9). ice1724 would then need to use
pci->subsystem_vendor/subsystem_device instead of re-reading config
space, and the Tezro becomes an ordinary table entry.

Would that work for you? Thomas, would such a fixup be fine in the
IP27 code once the IP35 support is in?


Thanks,
Imre
