Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933841;
	b=TVXyMmab+4IDMmoIeIR1ss/k1g19o9gASj4/PuPOYZAuh37jHAxrTu5JDOqJFvWuuzqD
	 oVpDNnD65+WLeUfJEJGOigheoR3H9EyacY27BR0mAXWGugjje3+DlBnF9cQIN0jEK+td0
	 xIouV/gK9yDGzf2vUcEdoXI7jU6oTMsIIm8rhFxYguMPTnt9R3nCDBg62p8mx2h2lYllp
	 b+Y9ARcYursnj65Iq+U+jb3Wg8gGkJxmyRjCGdj8oc7/JrYsszutTFFRNp/mM35XSHMPs
	 F4aOfPo0hhwadXAhHBVI949CaI8HXo74BwhPaPAlbeGYojydjaSqK3lH0nhfJvn0lhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
	b=Y6jsZvKvLcOck+NJK/yT2jk1fMCk45uGQZDZwEYa691jipqwPyGBD4OQzu5qE9Tzj8C6
	 4SL5yLCANE63MEnLZbscapBa4Ne4Eb8n+Fdz6Pcha6X4X7sk3vVlJPLGNpaT0zC07szXL
	 G3Vr5pGBcN+ADNkOYZR/mynwmddoHJp1zfjH8/dOGQh0GqDshRKvZaGv32T0/AiAxwpHX
	 7xXDYkqLdArrrWwyQNO4Io31OScRG8gYjo43igzT4FPb6Fs6ppBJ/VEZsvfkh5pyQg+zL
	 uxcCLV+j0hW/PQHTqtVooQ4Zl6fKWS0g8QoW+Dsq4tFwynf2flTRyT8xIqtgEnEK7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866EA606A688
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866EA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so291959c88.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933841; x=1797538641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=s4PfCMerKgRL7JnW0REndorcQx5QMAADWivophIOiUSR2Y6sP8XSXJXYVlJARbSMH/
         5xtdtW1aCAFNzTU6H9FPCeLKKUBXjTQRm8WD4BcbyVZ6GxlykfjxnSLfnqu8Yq1NFmdK
         E5exlGBvoK9n8+nIQubVIfDAH2/xPjazqu2Awo0KBfvuxK15KPOh4hjlfSOINrjpnE1m
         AJf+dNRQBLT2SF8qxbFQ0w8k4AJBLUsxhxJSHEM5ALIh1Yom6enHHc9kMilyUoxRmcKq
         +xOFYU3v3DxcBKV/hfjErtJFiUXB7wSws6VHtAf21NlQNNHZbySNtPemZlqWxyyjxXym
         C8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933841; x=1797538641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=q/AtPUn7is9BUsheHUrgefoBAsz45pgerZtDOeqVIrWBDWrc3S1f3IpCV9VgX1nQTp
         QTeYwuM8OSLElIRSeLwXlj+ys6wCUh7Ve4b7dIMbeJjro5pJNJNJiL/bELy2cnoE/Tn/
         0o6rzTUxRdUIGePW84pt0DuwBUvm+TV0dKp8kxAde5tIAL65Bh3IPdu77Xdxhv+7/Gyp
         o2Cl/dLgKOrO/PvZivXbCdAYAU7Z9Ce7c3c5trQXiRos9hCLquO6ClBGFj5neW7daQP5
         3ZMJIJDDnvNXSfWJfqQ1nvqI9feYgdlwtm0igEFWzizkMdUP5LO+GsrgBEzYKk0Z6Wo6
         25jQ==
X-Forwarded-Encrypted: i=1; AL+hErHHQX3Jr6ih47tnTUijLdj4GCgiw3O/D/Q/nJgTAEMYCbAJMX4SvRGtetde24QnP6Gmo+v3ek2Il6mG@vger.kernel.org
X-Gm-Message-State: APuU4Z/AlgZSO++O+Gj++XkHHRMW7UNFo1Lsi4NrG8qyw+74W7eKd5TI
	6XknPywFZbAFK/IrNlbboqJ40UPvdvuvd/qkIKhJ+mdoqaD/0bNASbmW
X-Gm-Gg: AZFdTZckYGyqMXHAbqMAb8m+ni50HTeWMM3D8zItzOKVKk8J91oAzUwVhTF1YLoJQds
	b6KK1Tve4+nGWOt3Ywg8cY7IFohhL0xC8hkwQsivd51vDSF8LG3Pj8/Si0Z+tWrimGynjeddFdB
	tMIksDEZuUQQGN87RPB6uL5Awt+iZQwfzvovo0nqJ4RypfxEfNDTFPolCCzLC54krLLkq+172wM
	CIGwNaAngwsj8RcXvDslYjeTVty1ev+BiNvzYUBjqBb8dem1q+NrSt/IIBxV69oXAWEYBrlQStb
	RaZWuYsvkCzWiPvMVLFhnqkppsIbYCwcNwcgCbnyfKg/6t3AYU83Fr5JZteEaiqCAzEludHh+pv
	13Sv/yiCaVgNJuUmFT9r7g5QC0qMMiesnyTOGtcSNW/z2k9WiuKMaea1IeSV6E9w3dRa/BQAAuq
	Xk8KdGedhAl1Ytj2BEsdYpQUy/VY4WRrOG7hf6kRkdEXnFEi0BLWMPHUkyNaK/oz2mCUHHTXNx8
	etXMMkbRpjIYFmMa1wDCf7CEbG60muTTcawat1W/AhmlpViOZCuA+TvqQs9ZCzHJqDGxpI1RkCx
	tvn3ExjMnNvJkYozxOumSEd9p/ijLeUyoDQ5d4GEY/edQSzmHMzhvov3rBF0MDo0W3yqzmC7jUG
	9jI10Gfz5uXW0UG/Ie9cpS2/+UfM33k2T/qUpvYuX7zasnxst5k5LkrDXQL2bQJxcdRSWYOhcIZ
	hz2g==
X-Received: by 2002:a05:701b:4504:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b614dde91bmr514064c88.29.1796933840522;
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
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
Subject: [PATCH v7 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Thu, 10 Dec 2026 12:16:46 -0800
Message-ID: <20261210201648.76083-6-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

