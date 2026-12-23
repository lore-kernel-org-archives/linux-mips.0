Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033947;
	b=bXr6QdNfuNB0qCzKsWF+q+Y8b+3P5E1LnJnWP6TdPmp3cfMPEk3EC/4bw+eF7v5XYzu2
	 qiTYJj9ZOJqIZPt2rGk1JaOkN3KdHbpR0UKo8aklzF5RgbysGvDO5p8KmvfVIyToe2zLm
	 wo81xMt9i5IKLjdIL+4k627Y1++yx1UZL3MvT48QmLpvV8xVRFheeZpp6Lb6c3729hswt
	 tSa0vQQjCV1X5HuSOiuuydYrXMvm+KKT1rSr7VSrK2K0gpB7+vCwOWVXIZ8hCJH0kzr0p
	 0yMBLbOd5ijnVAYPR1MCkXxLhcqiLoi2aEZWqkVUhb8yFRhn+kNoWYNkCcOYj8nSBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u1FDPMjT5fo61OnRKpxp1QktkoncikOiDLuz1mj13EA=;
	b=qwTFYr7ZAyupT5iEhTitKgthJVAWrCyvZACWW3a+EUBoyThVvaEMuAgLYTi8k9MeTaMb
	 fGZnew968KI+R/aKa0381inhPpiHVFniSSAUWb4bGp1ZS/fyDn2VgiQlVdDGFK/9OJp1R
	 uqAxpZycXyGaA/lBxesmb2hAlX0HKfkooVzqdAjRTjgIzTjDBy2EQKRPPhKicGNPh5mXd
	 rbhlhBb87AF+PEh3Y6HtSJZvbuMrAO8Z5q3FOaEs1ao4LzhQBArWmUMRujRQ+RK7H2kl7
	 hA91RpkhGqEBsO5tQGP5dSYHebBEwrRsBgkdKKZMuATFX8trax/vh5lwyvo3y//umOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxpuIZcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CE8606A31A;
	Wed, 23 Dec 2026 13:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxpuIZcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722D51F000DB;
	Wed, 23 Dec 2026 13:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033947;
	bh=u1FDPMjT5fo61OnRKpxp1QktkoncikOiDLuz1mj13EA=;
	h=From:To:Cc:Subject:Date;
	b=MxpuIZcMOq9o8s8fVcnmRKIakqeed31U2FqKVGnqCxwn4kxeHotMNsYGa2wtwWGQ7
	 lk6LZwcPRed9eLmSic+dcz7E/+3QRj7a7Zye9ZzjA1tX2DPztDQjGAGaKCI/7I0iRR
	 YMfyX7tdO9xEXxPMP/of/gqxeYXWG0kY7+9GqW5xlquEkJY3Rb6FOZ4ZdBHPSy6gpt
	 b/U6GHcqbCn0QxnyB9hbVI5rBP/qVZ8F3TXKfQhBvXwM/P2qVy8CovYrbb5X9SZT7h
	 3vrIXHb23QiwNkPryhJrd7IZFuOEWzGV+JRZmWwaOAhT0pVtoi2uGZRxG1EIUULn23
	 x9Cf+NcZNS1zA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH] MIPS: Octeon: dts: Size the GPIO reg to cover GPIO_XBIT_CFG
Date: Wed, 23 Dec 2026 14:52:23 +0100
Message-ID: <20261223135223.2390-1-kaloz@kernel.org>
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

The GPIO driver reaches GPIO_XBIT_CFGX for lines 16 and up, at offsets
0x100 and above from the node base, past the 0x100-byte reg window.
Extend it to 0x140, which covers lines 16 to 23.

Fixes: aca58a662067 ("gpio MIPS/OCTEON: Add a driver for OCTEON's on-chip GPIO pins.")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi | 2 +-
 arch/mips/boot/dts/cavium-octeon/octeon_68xx.dts  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi b/arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi
index 3c296623d870..46557cbe41b0 100644
--- a/arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi
+++ b/arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi
@@ -29,7 +29,7 @@ ciu: interrupt-controller@1070000000000 {
 		gpio: gpio-controller@1070000000800 {
 			#gpio-cells = <2>;
 			compatible = "cavium,octeon-3860-gpio";
-			reg = <0x10700 0x00000800 0x0 0x100>;
+			reg = <0x10700 0x00000800 0x0 0x140>;
 			gpio-controller;
 			/* Interrupts are specified by two parts:
 			 * 1) GPIO pin number (0..15)
diff --git a/arch/mips/boot/dts/cavium-octeon/octeon_68xx.dts b/arch/mips/boot/dts/cavium-octeon/octeon_68xx.dts
index 3d0acbb2e15f..c4071f1eca0c 100644
--- a/arch/mips/boot/dts/cavium-octeon/octeon_68xx.dts
+++ b/arch/mips/boot/dts/cavium-octeon/octeon_68xx.dts
@@ -34,7 +34,7 @@ ciu2: interrupt-controller@1070100000000 {
 		gpio: gpio-controller@1070000000800 {
 			#gpio-cells = <2>;
 			compatible = "cavium,octeon-3860-gpio";
-			reg = <0x10700 0x00000800 0x0 0x100>;
+			reg = <0x10700 0x00000800 0x0 0x140>;
 			gpio-controller;
 			/* Interrupts are specified by two parts:
 			 * 1) GPIO pin number (0..15)

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

