Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732590;
	b=d08ycp2sG4VOIVUmlv6QrEeqQkhAdBWqLkVKbB0SduuGP4uDcVXqzON/S3e6is6+OvIA
	 gQnC4IJdhQfMCuu7yHyZehp//xLz315YIN84+PAUoxyui79/hpxkILVhLnKWUSUfodug5
	 r9V0FtzLVC/KfDc/JtE445Lxtm4PFx35QbiCyNhyb9YucXhAutcQOcCl5HbKgLMOQom0B
	 SvmCGrWMcgAtueLlkdDWwxQF/If5BLRrnLRr1NnqetdLlVblUl4pOn2x650Vkqepz9F9N
	 IO1IbhA7i+YJRiWcdlSco63POt59AiDYEzs9MoDHKOOv92lvYtKjQXvOZihcDjRL3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732590;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0vJ+rpQqZzaNMOiz9Af+9cD2levp1G+qQZwN2ZieFQ=;
	b=GQROZANboMel2rkpAnqI2zVNqbKWtVv9/E+iELVL3zL5iUX8NyiLW6D+qBwnyrk7iljh
	 7IiIFEzJ7v1+MYEQzKtQQpqBHu2rpAhHenq+W+vWOmLcwWfTUJufXj6kQ+PYKwx/UvZPn
	 FMbtKp96zU+pr8jYWPTeOt5ribtTkVlwkvvoKLjrOvrDwif75/6fvnbifuPxSooXF/oRg
	 VXxLRViCXaRFv5x8/pFraoblQA0TkNi8SVbxznTO0o1tMNmZR4kZKq7BWx+GgwB0pCJ/K
	 S2HA09N+NqdvnY/I0CpDY6kHQDuC2QgpAET9uNjQcQlfyHozzGWdOVdi+Q5VDgMv20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=VAfDzHPf;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594A5606A685;
	Thu, 31 Dec 2026 15:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594A5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=VAfDzHPf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798732580; bh=FTCQ9NK8JBw3XtX6OPLCGhjmK1jCTXYaBjIVddmByKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VAfDzHPfzg5fqfvQbBcczg285YAT3W1pVntlBPohW3h1tV9KJixurRW0YhvMzpXJU
	 kbLo5T8ejka3ENprbJ2HlV52IMufrjX3vqJit3AwNoITOiRXVmF/oPxVz5vE+e83a0
	 maY17k7liBajkj8nyydr9biWD3FYYXvj8ZObr9mxTwl52TbaNYYiquiAxgQGVKYiaL
	 g1/UvimiwK3PwdarBFlB89Hji5b7VMwF/scfNa275K0aEyh3b2xNbNK1GR1o95s7bU
	 8UuISaaOgMRmW7nHflVW3tP760BBGrLAQX4d4D6bqUHmvLSw0ZF6bgivErtkgHG7Tw
	 xuMpLI4dmnGGQ==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id BCCC31201A7; Thu, 31 Dec 2026 16:56:20 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 15CFE500063; Thu, 31 Dec 2026 16:56:18 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: gpio: cavium,octeon-3860: add cavium,octeon-7890-gpio
Date: Thu, 31 Dec 2026 16:56:15 +0100
Message-ID: <20261231155618.2201289-2-f@zz.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231155618.2201289-1-f@zz.de>
References: <20261231155618.2201289-1-f@zz.de>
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

CN73xx, CN78xx and CNF75xx boot firmware describes the GPIO controller
as cavium,octeon-7890-gpio. The configuration registers are laid out
differently than on cavium,octeon-3860-gpio, so it needs its own
compatible string. The properties are the same.

Signed-off-by: Florian Lohoff <f@zz.de>
---
 .../devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml     | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml b/Documentation/devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml
index 35155b900655..318e17a405a3 100644
--- a/Documentation/devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: cavium,octeon-3860-gpio
+    enum:
+      - cavium,octeon-3860-gpio
+      - cavium,octeon-7890-gpio
 
   reg:
     maxItems: 1
-- 
2.47.3

