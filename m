Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750550;
	b=uP1ZmLIj1Pge2afZhpf/hGw1rc6ynmFLzLlUPYCaKEf8KywwxGW+uS9S5ft1qnkQwR9u
	 GNov8w3S3SB0VXVTAKG52LtDMfbdXm0W/LGQgJ9N4CPti3/a71Mfkw6OLVUgcteHnaBFI
	 ck1Hxby9qSjKLTv73k1QBoJuSVVg9K2VUNc7Vx3POyXpDs9WMmvUZXuJcOIPoo9VUVQLC
	 90FMTapLL2kMGbjzKIXdkWR0LF+nTVDrff7XkcG8XhbM6JC0iLiNajHfMquMNEkhrDJaj
	 3ISzYZsvipT5OUK+yPZIpULxRqlZznPuA6moB8bIWHT76Tz//zR2VDuY+F/RfYhJQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
	b=0QBhsC7C1E3P1CpX+zHcUvbI/8gXu0y+9ie57cnrJW1/PQjG6l0Gk0gW3iD/ZlvGt+Bs
	 uVyJSjykbBN/ReSZyaWWDYz5zP71RtdScE87lHtbUQWMWC/Vcvjh9NB44lXgz6fbNeEbc
	 MX17Jwh8QJSRI7RHl3PNAtYQ5GoXXENJPBCxdbxwV/8aawWGRCzyhovoYkpSdrOKHR8hr
	 3SXaZjXLKw5tzBJGYpWG1B8CiVXwrDg0TNp/XEjylVqb9/uIXRRVd3FLiepF+wAFtkVQ+
	 fWWhSkJbAppwX1k1XXQjFuZ5jhAokoTUEkAXAJlSNquvbIQvb/tixKAOz93xBINhAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1031560A3838
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1031560A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15377689eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750549; x=1799355349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=Bg0PQbOAk0eIMPLvW2infNGfXzJ/EZ9yeQVNhB6sPyQz2IMkY7jDvbY85tnp+g4yn/
         AmmYnbIv/YWpDYvIyf0pP2RhXFfhbMlG3DpTKAknvoCYfh3q5f8ohTWukBvChSAlBQUZ
         W4wkyf0FXrD9nKA6GTsMqDscOvXQouertLueVgxvPET2pGzbA/axZ+2XgaI7tdXoffPh
         nMtsLF53uuh8EEwTryz/vfoM0a3J4kL5Ac2clyGnUZQXtS/6j8lCuvUVnmnmnfaHsqh2
         e2ajumRioX3y0gCb2ETsElYw1BgV1JOyvEzYfVCW/pelnJ6m801wfAg94ISJJTt7vjP5
         AjUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750549; x=1799355349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=Uf9hImRj7ytqBPXjbGDpO1j4PIKTpMHlW8UyglFV4uoh/MrK7OxBCZGHAdwZFx/Xaq
         c1zvS9Kqh6iJtUX9ZfWp7V9RD2/sOpiDpNPEeu8e4/V0ihWIyfUy+ZBLaiBLS4bBb7y4
         fMvNOgU05V3UDwM2clf2Y8WGgyP4rS/R4+/L7n4/7IZCbsa27LytVZDzX5pZa79PEqE9
         Ze7HcMNZJIjzex8Sq+dxuElKdNyAJgsXXszR35fCjUDOSjiFpZtpAqU3cjX7wdcK+p5F
         N5uweOjF399Wad6HdsDpeNgyz8qR9MJ7r2abWZszqiAhr3A0PIZXtB4/TkHVhGaY8FoG
         BtNw==
X-Forwarded-Encrypted: i=1; AL+hErFEh8X542/mU8CF0Tm5G7CRAcerQEOv4QvsN9zGqSy+bXLX+kiGn7vua/fB+j7u4cHqFVS3PDOqrY7G@vger.kernel.org
X-Gm-Message-State: AB4q+uEODjPd/Dp8tiFCmfFbB0UfSO3vPkYvWd5+VeyTLr1QQ2UDPW06
	3DowwBTX1y44MfaoKhcbSX9qIjbFM/K6EFd8kGhV356HAAyDYxJj3rgB
X-Gm-Gg: AZFdTZftnBZPM/62RowXBq7WRKpcnWZNPCjh9sFvZiFQ6xLpC2Byi4w3TSSVPNPH0DS
	DqwiYWC0ksY6iZif0iMXWaUijso17wN3qIJTHuamyJL+2mu3FEE0zhvGzmufsJh869QmXYFsVj0
	J5lk1HvgJyzOaRyv8R9GWNBzBQB25H4Q7BhoHp2hRwMcabPYRGrPbN39ffZWNhxjfYPSJKhlo2+
	nYZaiQg8L+Fl084LSK4J+KS2icPv6cDmEiMbaoMnvFK77yIHjrzTrxb9eWnwLuReNSzRa5ncKzp
	IAXtOoioQR1PYsnGs10wJtS+iTHNilPN+ff5uhjPppIaP4p/QDCokraen3OnBThgvnjPOaUFEwU
	md8tk5hUZ2Mv+SnG+tLQ6aAJu7vgqZQwiRlorup29G6PnkXbN8FfTO3vRImPpafqtBTh6/KvuL5
	YJwKIRRuLtEFgXld/SQcmY0MGu6OwuRXtuvx7NpFp/okELQUkOcpY6akszYFkx1OJPAEbxLfgKc
	DJXdch1ykf+go9KwfCaqSj0pAX9NgaF/T3h5YTQsC3CiKswvhQVll2jZR5CUA1UaSSWGLJLxLpp
	gsb7incktc1MVgCOxWSJzV+wfyVjwA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr46328976eec.4.1798750549129;
        Thu, 31 Dec 2026 12:55:49 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 09/15] MIPS: configs: mtx1: build in the Au1000 MAC and SMSC PHY drivers
Date: Thu, 31 Dec 2026 12:55:13 -0800
Message-ID: <20261231205519.1376908-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

MTX-1 has an Au1500 MAC connected to a LAN83C183. The defconfig
omits the MAC and builds the SMSC PHY driver as a module. If the
built-in MAC probes before modules are available, phylib can attach
the generic PHY driver. Loading smsc.ko later does not replace it.

Build both drivers into the kernel so the LAN83C183 driver added by
the following patch can handle power-down recovery on reopen. Enabling
the MAC also selects built-in PHYLIB. Without that, Kconfig limits
SMSC_PHY to a module in this configuration.

Sashiko AI review pointed out the defconfig mismatch. Generating
mtx1_defconfig confirmed that setting SMSC_PHY=y alone still produced
SMSC_PHY=m. OpenAI Codex assisted with the change and testing.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/configs/mtx1_defconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..e3db9a0dea77 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -223,6 +223,7 @@ CONFIG_TYPHOON=m
 CONFIG_ADAPTEC_STARFIRE=m
 CONFIG_AMD8111_ETH=m
 CONFIG_PCNET32=m
+CONFIG_MIPS_AU1X00_ENET=y
 CONFIG_B44=m
 CONFIG_BNX2=m
 CONFIG_TIGON3=m
@@ -270,7 +271,7 @@ CONFIG_DAVICOM_PHY=m
 CONFIG_LXT_PHY=m
 CONFIG_MARVELL_PHY=m
 CONFIG_QSEMI_PHY=m
-CONFIG_SMSC_PHY=m
+CONFIG_SMSC_PHY=y
 CONFIG_VITESSE_PHY=m
 CONFIG_PPP=m
 CONFIG_PPP_BSDCOMP=m
-- 
2.53.0

