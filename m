Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992547;
	b=xZaSfOdVHm3az/jaAxKkqPNwUWiZFGswiXZ4ph5kkDCwVpIJQSrECYZ7S7t1lDYaKhac
	 yatmniUNiDJMO9IRdE5O42uM5oSQQQq4v3mFfcOnNGciAiQ4avAF8Ec6kSiIkHtH7wxYI
	 KNurwzVrTrn72v71GHxIxRDIge4rCER/mFyWjifuG/LaYtms8bMD7rf59DZPbpWGv//R/
	 kNMrz6eVRR4niXBtDgq4Bg5AgWh+XaalqAE4WhqeDKwxJOZzzerieP/cbQTHffxBv3CBE
	 Ef7kZs/0dRUua7rbjTtJ60yo+7LRqIB1y+tvEhpEn/hCEzFT78+p2vCyKCegbu2TiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992547;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D7teKCYnk8Gp992hiwmROAkrWwiHvxXNUOytaPlGanQ=;
	b=tlBywYYUGEuYKlvTzgxLu9jb4f+C/AxTqFbOmQoCCcUkd/JbK+uDcxbsbOGpLBbnxeY3
	 GZMo92sM1cCc+QDPiz3I0UwmWwx3emefAaL9mX8/VHSdMrhM3IfiUwXneHsb4kS1T3AJX
	 9UXYT4xhPBpNioP9xX187s0b2Yfa8vIn6/2WGvAwtPjPnN7Wyg3gOGpCcjRRG/zQ6ymK/
	 ZAq66DW+NJ4FPDhkakjd1Q2ZLHAz4IEgalubiQ+JYx0CqxTCRivMKeEyq9sa7Tiy6xsre
	 OHfGVTMISNsjB260DuGAAR/3kwuSoF+E/QK2vtmA5co/kYZ9xgC8wuMQ7qMgLvc/5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA73606A325;
	Fri, 11 Dec 2026 12:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA73606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 06F36100491; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id A4153C118D; Fri, 11 Dec 2026 12:57:04 +0100 (CET)
Date: Fri, 11 Dec 2026 12:57:04 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 17/30] MIPS: PCI: xtalk-bridge: match PIC's
 register-level differences
Message-ID: <axvlEHPrme2gAmQ_@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <3f890ff8483ccaec3d64b9846e0e1482f0ac784e.1796598827.git.kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3f890ff8483ccaec3d64b9846e0e1482f0ac784e.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:31PM +0100, Imre Kaloz wrote:
> PIC's config space puts the ASIC at device 0 and the slots at 1-4, its
> write-request RAM needs clearing, and b_int_addr[] takes a full XIO
> address, which can carry the target CPU's interrupt offset. Handle each,
> and clear PIC's NO_SNOOP and RELAX_ORDER bits.
> 
> A Bedrock hub takes the target node id at XIO address bit 39, a Hub at
> 38, so the platform data names the bit.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/pci/bridge.h         | 12 ++++
>  arch/mips/pci/pci-xtalk-bridge.c           | 78 +++++++++++++++++-----
>  arch/mips/sgi-ip27/ip27-xtalk.c            |  2 +
>  include/linux/platform_data/xtalk-bridge.h |  2 +
>  4 files changed, 77 insertions(+), 17 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
