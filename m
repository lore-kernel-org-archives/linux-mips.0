Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643599;
	b=YriimTGLHltyUzlw7ge+WnF3dNloTOKNvwJZoQn74DyxjmEFQ/pnXnMlTp9LXr3Mxed0
	 4aCNID1Iya03ez8mfquX987woZTUeOHxuuue6CXXmXbH28XeZWaXb5JqQxkAgD34H13rp
	 pNNeERf33fUExwn+QCTZ7fvkM2VwFisr15kcM2rxF4CLyG/MvmooC6w18759ZuEWc5mgZ
	 VkxIgpQ70fcWbbeK/DSQWPkezhEoB5dQmBEeQw0rWScJ5peY72793ZRKDSMlfLsNMKcDO
	 zOatTKRnRFZYvy2mLL7KM2ndbrurOUAKKb7Tmzy0MJgy/h+QgjmsGGgOeBIxD5s5i2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i2Ef95XGzwTsJNds1ZoaPSFuW160dc/F/APHLMdrvHc=;
	b=gcttjvuYkywcAOoUQ4GBLX21qG74BHwjQAJ7JE+wywISQN4uQEf7ALGtzpfbpyx/mwxw
	 FKfets2F7IQJ7xSLXSjoWn1dIRlHINuRtgwpG0m8updWwU3g67Kt63l/Z6wM7gEU+MpLT
	 9r2hdI0BLZmYIbG+XVLZ5G5lZU/7YWhU5yxC2tcFNTkEIIctYdgfWceeMrwDm+QYgGcMz
	 9Hb0hqP/OMEaYQEOB5VCu3n0Gdg00RDIcKqiwuIACu8Igb3jWmlio9WUdHzc5JsrHrLXc
	 AT3o9zmzrOz8awDZVq8KJ0IqNpPTQFvi+flvQAbAs+s1s52pebM+AcdprQbclS+P3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuFQAnCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F11606A682;
	Mon,  7 Dec 2026 11:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuFQAnCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13EF1F00A14;
	Mon,  7 Dec 2026 11:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643597;
	bh=i2Ef95XGzwTsJNds1ZoaPSFuW160dc/F/APHLMdrvHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZuFQAnCmFowdAzFvcF1PlBx2KLdL+S0GyLjrwHWmXg+4fXw2CfXEXHXPObvRmuhTb
	 +GKfbtm5zuk7XUeJaQiPh2Rsq97REe0FGL8QoxIGYpLcejfetlKgzZ+B7h8hIjDO/a
	 w29rGQRhHY7c4/O1Un8H0Qosp8qd9RNGnsXd7HXO0f/CP96mjTtcLUXFbmVyHmrEC4
	 Y5V8QJwPcxDWFWw/itMLtn6AITNRiEKACjJ3YoSq7m1vxJi68nJFm8eXGDtxHpY9ID
	 9I1IagHqTJLcegnm6U9gIlu+4TJpm1VgFsm/7yVNzBqZDqhMupqImMNQKX3wAJNEQN
	 xEsTs37dPSwIg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/30] MIPS: PCI: xtalk-bridge: comment on multifunction slots
Date: Mon,  7 Dec 2026 12:39:16 +0100
Message-ID: <9cdafa32c6fd53a316639c20eafb07c39591808b.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

bridge_setup_slot() leaves a slot alone once any of its functions has a
resource, so on a multifunction device the PROM configured only in
part, the other functions stay unconfigured. Say so at the check.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/pci/pci-xtalk-bridge.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index 827007344493..2107c0f2e19b 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -809,6 +809,10 @@ static void bridge_setup_slot(struct bridge_controller *bc,
 	unsigned long flags = 0;
 	int i;
 
+	/*
+	 * A slot is left as the PROM set it up if any of its functions has a
+	 * resource, so a function the PROM did not configure stays without one.
+	 */
 	list_for_each_entry(pdev, &bus->devices, bus_list) {
 		if (PCI_SLOT(pdev->devfn) != slot)
 			continue;
-- 
2.47.3

