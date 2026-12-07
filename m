Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676142;
	b=iOWL0ApvaPk0TTJFOu2k+88xYxxlfn98kHvXDZP0FbGu+Wpd5ly9ePVI0gcBHFn5iiI3
	 ewNDRhqr5xn7NKALglqr2lie6C2AveTUvaPwZeu0iWrMM6ZFp6uswsXWmV5n0vHnE52kP
	 Vcd7Vfh1PBDWOjxVN6TLgYOXBaQXDZ4eTq7QNEp+lo3Pw8NvSg05bayXGx4q03aQtis2X
	 pW9Z4d/ai+uU00qN5t0Fv1Op09koI0+Wk6PlpMREnaXtRk3MRJ67jX5A64oe1WoN2fE2r
	 iKeL4xzN+Ur+V9vsHuFQyhUicSU6v0tifGF7m996IXPh+kxZ3fqTcoKkVPUHeVpe8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=qtGb+lzmtBY+OSUhkgp1qNLi570RS5CxjIiNdo7MxFZD9Eqzi+o6zuV2CkWXrYO2VFtw
	 BLOHB8neeKbFezUXgd49mrm24l+WXBJ/lBwLJEHh7GbDfLGDFhP6EMGTxmElbCnMnLM3G
	 iQaUQ2498JQsvfZk5h3BgT88Q0uvpTD3T7zgFZeVbCcvmBgzAPnNhMeQwGngOtxV0XQ3F
	 w5UZHfuKBn82ATaxmFLDpZGPTaVAGr3D32xukHqUBtAF/VA3sI6FigLoDEsVvZwCEwl6m
	 RhqqeKaeocD4aq/9b+DZ75UTt6MU2fmWnl+qK1tRA2QWvA8N2zWfvvP5krfEWMlF8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE30760A2613
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE30760A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0213202fdso468165ad.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676139; x=1797280939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=K6sMNors8eW74wU4mJY0RCzaJnDtes0PoxbR41gBlmDvFpK/yGzjUbNYqoKugjFfkV
         1kjmZaRsVF25r7gxCR6utLDhm7ba2U52zrb0rvX8OzdBzbXbXQhePJ2kqd8bKYxumITI
         9AZYW+JOwpjhudYz4DKi7T4V0tUETiCbI+Anf/dss3R60pzoA0sjqHs+dyw8Ou4EOdSw
         NJfUUn+/jDCxi105Gfw9UhrS5z+GliuQ6bnJDn6mr+k8AbgNnU9wwL0VsIA9k5PoDQwz
         jRi5OlaWxcCwdkmp5k4T2ZGOIPlzTsThawGy7OZLdRS/OMRdqADZbDDKLhbN1KqJYQpT
         Luqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676139; x=1797280939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=dWlq+/s2JezSDPL+aY4KXWMlP1EuUkU/ztFJ6PaE6nJiIIjKjfZXk1wfY5vpncjRzm
         HHg5Ppg1DJ5tY1pp+vu8aBKmkKWaM8oo3lXqr24jwx62ruFSNG8qXw0G6Ae/vordbTLm
         Xiye0GmmeNJGret5Doc8X5c9wEJHeIwObSvZ0eYsJ/QAEdhB1RDqXNcUzw2ASESfpzFj
         5FOiQ6YceUTvLD/phWKSVryjyb+XSeCxNNcfSBc1BWidB5T/EsN5eVSiEPZxn54MjU7R
         gBc+IOpO5/Hx99yc3/shRd5u8+I603mZQ+gxkk+Tpmv8Jlx6N+2gtTq26yMVog8D0kH+
         DvXw==
X-Forwarded-Encrypted: i=1; AL+hErG2/KUS3x12qyiLbRwsxRyaxNhZoZDZWz4ZzA1lt48bHySEhHujGlycuKhwVz7ht/SnKVwQBwRFvH0c@vger.kernel.org
X-Gm-Message-State: AB4q+uG5UiaDl9Mc8+mVcHc9T6FK38oMOHFSDFYagE3WBVP4rbiCEINA
	VrW+ksJKjXhXDXNHQ4yBCzsVOSULHGOjzOfj9nyIkWAITr872N9CSF17
X-Gm-Gg: AZFdTZft4MYwEIYdO1eNtBolS55PQxGXbN6UcmZsKQCWz51U0KrhlnERPavt7Rk4CtC
	pdgXRWesdQZPQ+38opy/mKzeOwnzzjc5uy2fQiQk31A8OdvP3R8cIjpJ0jtpr32d2VqbS0XztEY
	UbgoloH9oIFSsZhgdZ16KOYpyMjCIB/PyeYQtv4uzO7xqvYc5WJC/gGF2RQkzcGqp9ri5MHdd3Q
	qAD27tOLd+v0JmH/oZ/s7unYIRcMpByWh10ULPdkaVLt2okR0sW2j+FfoIsreEa0hUyzYzuR9xk
	rVt2dbazw2EuLwPqZkj5TxbtvZ/rqd195aaCKpEPBCD25Stn5CdZt00DSdaJx5GjZFN1FZGp6Y8
	yNhYYmKoGFD3Xlt95gQIGRCLKf65lHviy25TIrRJbGaKDTIhbJGYC/SLjuNiFJvW21XzAop+/6N
	TCAfQZZQN+DYrhOwSv815YAzErkxW20WiSrcbuXaWChjm1BWVhBhERcqLp3Qq1TpAe+Gn2cKiEC
	03f1QFNPhGEQOsGBZrLrUsKJfufp7efxipjc2n7MvWgShLVNfLOHoc1iHh1fENlpBFdvh0HhWqW
	oKlmA8oyamUijFx9yPwHsUTxMFZKgQBsfXsFfVU+x/UdQDnIrOOnXCKuY6AsbF95l5xuo5hwc1b
	N487r8GM4QVtZW6tnJEoYP5wLKG9eyetJXCVDNUY99EGqGUg5IlQqx/qQiZK6ZP7VhJzvg3bE2V
	jM6w==
X-Received: by 2002:a17:903:2cd:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f1ba20a1cfmr106324055ad.47.1796676139246;
        Mon, 07 Dec 2026 12:42:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:18 -0800 (PST)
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
	devicetree@vger.kernel.org
Subject: [PATCH v5 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Mon,  7 Dec 2026 12:42:05 -0800
Message-ID: <20261207204207.55818-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

