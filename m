Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933841;
	b=Ytww8JHZAYrXW0Y8KYD2cczzSb/zLNDDNU+MQNO9gWPY/dppWLNOE4kEG88MOterqMZB
	 AezM/LRirFA20fOnB1H/d0391Cu8PwN+4GsFdEkOvsKWIc501KCpd17szwi7coiMilRfb
	 et2XdEvzzwjetuNu65/RbjYL3y1wTsNMlxlBWgOPkzkL84Ax3mCztcNmImo9JflWuHOOU
	 gWimkztOjvW8eP5mb0DQq4Jed6mBP91r4GjMUs4zHmWjAULUfEzqun85X8GIzw1oUwyLt
	 nysKRx8r/bwhxvP7cQLGy1GRq2OnS10l0NeO+rLw5Agn5sXZIedfAdl73WmYsKQFGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
	b=Bn3Ab18P9jfzn9scT8laWMKy6R8clUeBAgVb/T2e8JJXZG9PGE/u0pZS4qVpHU/iw2qv
	 fHE3+zYuDfWVunxS4rb0rMxiG+bukoR2b8+A70iLwN0yy2Apamdev2B9c3DfpgBii5mCd
	 iGNfyDw3WFE3gHT1/YU1NutxE3AZP5spXSXKg12zLVW+F0pjX0BPEZ5co8gMKNP9KqWSo
	 5d3Jh0KeKEh7gAUkyAbacpD+vNPluGoHpJQKn/9b4eaIme/UDpEURaHwXRUkVvzr8mFpg
	 QDaKvwC483293IVHWGiMcKuK/tnD4m+BANOazBiW6h8qmDYEGNMR5CA3sS9OK+fwA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168FE606A681
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168FE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so475945c88.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 12:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933839; x=1797538639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=hC0ygIPTQTolsQXpsceGuGbG8AVEVRcB18aUk2zu2I8UGuiNsEZVLhLXC/UHmACfVT
         n0PHRQORdlruQWpiVyFyqOLljiTmrW1pGSxgBL9Ac+bJhqFdPrgJot9TvDXAvvIT7i2V
         d34eTpnXutwP57x+L6UwRzkNm9L9HY6YPZzfzAlQuYcrPya7LLsKA6BlpO8ZMZWp91Ft
         N4KvoyE6J78o8CXC3odwfTJ5Jd107v1KG/vt38pwEoaDyszVHmh5+LoMbVXH8RMujEJx
         Rb+C4abnIjiYn1CSbRydoOeYBHNnx9XRTbQ0ZkG91hPP6javuTTBQOKN1cl88galmelZ
         B1uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933839; x=1797538639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=dzASaNlHeXY5Ah6HwIFu9hdQEZredZdwfNgrViSCfPeAIxDLv4Ea4c6MeVCHMEOci/
         jnCo7p6ZxkWdUnBAkMmsMC+tWUU/Jmu68TJYN9SFqIYlAO4lIHCPWvN1JimXPRsj2ENC
         s9BZSCl4RvdXr9vOB7EshPHaqGFP9m9ZqbPN/6J/hPIYO53O0klBeIcswLRAXnfUzYv7
         cbEDptCLWgz3Rq1NClE08fH6jisoiFnz45chGAJeU+9jCJlyNjdmGwfqD0WhB9NjcBJM
         SZuLI6bOdegzu+p2C5ryjoh46H2JVie3+mbmLX4oQ7iWyKEH8ZjFgVLeETFy8vOXW+5J
         K6Lg==
X-Forwarded-Encrypted: i=1; AL+hErHDyxZrY77bbmVsjoLji1TX8ftuC76eXrzxcXwWQ+83pLgi+cO0Jf+JtIoDJvMloPw6iLE040R0Yt8H@vger.kernel.org
X-Gm-Message-State: APuU4Z8n7ds2gV9ZdN5IdGIDwuDVwVlxpD32PB5Sx7OL2sFkTnQfOCGt
	pCnpUz5M4XNuPqaxekbkrnDERayy0YzxezMrwFoeQ5ctHQ+m1KUduA7s
X-Gm-Gg: AZFdTZeO7f1WqMp2Cx+17gIatylSUWs/zb0qCKu3V7KSW8biAp5V5wQqr4BYuM3GHBB
	doKpFvypiozuT0n5s6xNjtYQxRLdY4J7Ky8PROu86L5aXSUOSVdY9Gu347GyaHpBTQWql/Rv0Ji
	+MiO8qVpitMBt8EhL8hdpVDrh/s88H+2XykT8Ik0mk95ZUO1uZCSjAfYOLcrj2zcUgkiMDucr12
	J+FORnWUJiaTBgVhnB1apuA4nRRou5+aPVnTX1Ldf2DVOgbBMyPFUczx3ypwDi4CL98zzhNy/D8
	QSuM8cGTT+exfck+ElzEL33dZm+mflrJyALS50byqvQv5+39D8vlfpRowrnIt0jxihf3vTrCy1a
	FqOkB7U4rYV2RxxOhqWnrCkpcxH/ec9Te/3oPqIbl7k2O1XYgZIKd1WLBjA6HACsrqk7O2MFabx
	arZfY5Vv+hkvZl+C+tDc2+zYrqTE8Lu5+zkqYat77wPfMHkTPTrdM1XZW/vOY0lU8SZHMAFi4d6
	jbv9NGfpCSamgQmdvyMb8k15MnnToU5yL//dLCiGp/6x8Toq5Tky6Rz/5n1TI49oWBNEEC2ymZQ
	zJEaGKCHeR9dsz71g+3u8gb3yuySQ2g06n8itzQeeRAAOh8127kIR2QqO7lm7EOnlEyzJjF4ffB
	s1EmxP/7HKrKAdUJvLrz3ZJuK+Dex3qCW49eaeciXkDy06zd1tQYU+QX1ug4d0/KrCt9S6B9dAH
	PYC3o=
X-Received: by 2002:a05:7023:cca:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1b614e28aa2mr530525c88.17.1796933839100;
        Thu, 10 Dec 2026 12:17:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:45 -0800
Message-ID: <20261210201648.76083-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

