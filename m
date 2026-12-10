Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919109;
	b=fKPGobxU4CC9Dwv+/tHtqTJMw6DrMtl6qjvZETAxE4KrG+bHtspTAOxL2b+HbVwLoJfL
	 aXHqe9edQELNI4HzRpOPtR62xIJQDw6FJr7iD7mpBj4ybC9OAUEjSwRA024KfsHRMJeyq
	 4mbpdBnLG4gDJnX/zHOpx8iOkNDM+6fNt7nRERvTX79Cu25sti8hQ727RtlmFkovnvytb
	 je8Wlji5VNOoY4bOUUu9v3s56/4ngU1IZry/cw0qIU6gVbI9Cm304CPXsod8g92O8/Ni0
	 3wiTrjjWksvCDMTGY6OqQtw1hrPMn29hWj9Rc6unFwCs/PUbyKQFnSxLBzeLj5NzdUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919109;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mJaVevsqjZfjhPNrpBhVHTygeg1zAMaTA2Bq5ajZmF8=;
	b=otA7IiV/VAU8s8bPJleFIc+dzhLkW+KmxDnIzixPu2N28qxL8S+VyU2O2KMnEAqrLmwI
	 kZ1aFXicPaslnseS2yCkKkCq6REOfaQAuYA4ihzG9aeK/r/fXGVmOd3x9M413eF5y/6Jj
	 jAhWS3JwcKwzGVoNRxLArjAR0AvF7w7F8Nb18KmWyM6/YZzkmY1gkdovz2SQp2BZf/SK6
	 qeZ61SeH8j75wd+N1NcLh+YiJ5WxhSDZyy1EybTJL+/YFY6hgVIb+hfx192QwokXvXa6z
	 0Ufj622yTVr9bA7JMrC1gNbHLf0v0EGIaKTs8I3r1wV/vwjwYfZpoDdsB1uM2pI5GZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETMdNlPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC92606A31A
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 16:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETMdNlPE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796919108;
	b=P49vNmM44fiI9Z74F/exxsFBb5zxncwvq4/1C2jVrxd1XBlS1ppYSrh64MJ4mR15xSob
	 5wsJHqYDEj/v2+xXeNL6MhiFFhNGu5e79+Xu6U3bMUezvR+Iq6seqg5/FikljFuKJMQ0v
	 ix4HS9XYlACoOl26kCwFtHvQdBvPP06BuB7bcQJJtQjAl2etywd3KCY9/9Fm1nyEYkmBn
	 6M8tow+//GH69LJSEWzvotL9pO/Griip3R9fcabpVSXBqs+v9VjgOrfTagzGXwJk2KQYD
	 7z6VTLX+Lpn6jJLfOuUpZ/cB7dnklNKIJUGmZ45Bo5DudIswjavfFvn37syqmRw+l4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mJaVevsqjZfjhPNrpBhVHTygeg1zAMaTA2Bq5ajZmF8=;
	b=BJHGuP7t71QWLXvzkvGrryTEBsgoxxh0t78bD7vbP1Iw+LmeajQ46LLdkDih6Zsd9VTX
	 XdnBjyC9CdgDNQvnrxHw95MfnmoxMYevk83/MqtAmm6XPEHQeknelLR6BBDwOmjA1SEdW
	 U9X5LG61nMYg29pCYv7gSXBB8UovMhKdAGIGRMj0CrxFX/cjQzGOyQ5XOYRu5VF/3Etuy
	 oJVnijosHrHoquHW1t4XvTYeh3+ClVEUPu4JPJ/mk0f/AXDlt5dZ+aiu3vgfcBbA3KF3D
	 FmW0JyQ6B3MheasSiwnEBZkbIdbVueYCz+dl8S2loPiI62UiYXO61kYT+lQn5dV+o0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BBD01F0092B;
	Thu, 10 Dec 2026 16:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919108;
	bh=mJaVevsqjZfjhPNrpBhVHTygeg1zAMaTA2Bq5ajZmF8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ETMdNlPEQnS69psUwt7JMQoc1u1Z/RHCrseoBtrdoRwCqyX/ucYI+r3qw1++SFr+K
	 ab/cNXqjbCOhuc6vQjsXQy+7KoIitbAzPWGV34exmDUgstyOJ8vfNErW6GbPLIQcup
	 6cHP9kWyjLQYscdO4Au9na+ebf2onC+6tvrHjvZlzYkZm3RqNqbqZYmkq8nNoOG18p
	 gDpIyzEy9uoXn7cPpdLFkDDhu44929pUJv5yKZn5gfQN+qLGEaRRVjdneXZbdHXFnY
	 l+d21uWkartxedYk8gKtyMXaCCX15LtlDyfMwpkJYLDW70b4mhfsIj6DdCBbE7QRid
	 SgzBBFwkQZCKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 786A952159;
	Thu, 10 Dec 2026 16:11:47 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:11:47 +0000
Subject: [PATCH] MIPS: ralink: reset MT7620 network blocks on restart
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-mt7620-restart-draft-20261208-v1-1-bab2a3112913@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z3M0Q6CMAyF4VchvbZxNArqqxAvtlFkJk7TVUNCe
 Hc3iF7+Pc03Q2IJnOBSzSD8CSk8Y456V4Efbbwxhj43kKGmJnPCh7YNGRROakWxFzso/ldPx7Z
 2zp4PRJCNl/AQptXvrlunt7uz14KWD2cToxMb/VhOG7+PrBh5UlznHw/L8gV1ydsIsQAAAA==
X-Change-ID: 20261208-mt7620-restart-draft-20261208-c2571bba9422
To: John Crispin <john@phrozen.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796919107; l=2702;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=krSXkFzopwS8Q9MX9c9OYTNALuGGxTi+4qTbsOG/df8=;
 b=VdwwMF49xsRmY4/6PQvo5zln1KeveQ5fw435+/QAxru4CUFx/UFT1j0zNbvjvQ8jidTDo6Ul6
 lrf6n0qB1UEAPjY8F5oGbF27BuoAnkzZ8aj2mqlPxLvylbp2PaJ9nrK
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620 system reset does not reliably return the frame engine to a
usable state when it is asserted on its own.  After a warm restart PDMA can
accept the first TX producer index update but never consume the descriptor,
leaving TX_CTX_IDX0 at 1 and TX_DTX_IDX0 at 0.

Assert the FE, ESW and PPE resets together with the system reset.  This
matches the state produced by a cold reset and prevents the stale network
blocks from surviving into the next kernel.

This was reproduced on an MT7620N rev 2 eco 6.  Repeated boots with the
existing system-only reset hit a NETDEV watchdog on the first packet, while
the combined reset restored both PDMA RX and TX.

MT7628 and MT7688 expose the same FE and ESW reset bits, but the failure
has not been reproduced or tested on those SoCs and their reset set does
not include the MT7620 PPE block.  Keep this recovery scoped to MT7620
until the same failure and required reset mask are verified there.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
A WE826-T2 (MT7620A rev 2 ECO 6) restarted into OpenWrt from each of
two kernel builds with this change. Both runs completed without a
power cycle. In each run the first WAN ping test after SSH returned
passed 10/10 to the router and 5/5 in the reverse direction.

The same reset sequence is used in the OpenWrt change below.
OpenAI Codex assisted with patch preparation and verification.

Link: https://github.com/openwrt/openwrt/pull/24724
---
 arch/mips/ralink/reset.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/mips/ralink/reset.c b/arch/mips/ralink/reset.c
index 4875637ef469..c98a0de68b9d 100644
--- a/arch/mips/ralink/reset.c
+++ b/arch/mips/ralink/reset.c
@@ -18,18 +18,27 @@
 /* Reset Control */
 #define SYSC_REG_RESET_CTRL	0x034
 
+#define RSTCTL_RESET_PPE	BIT(31)
 #define RSTCTL_RESET_PCI	BIT(26)
+#define RSTCTL_RESET_ESW	BIT(23)
+#define RSTCTL_RESET_FE		BIT(21)
 #define RSTCTL_RESET_SYSTEM	BIT(0)
 
 static void ralink_restart(char *command)
 {
+	u32 reset = RSTCTL_RESET_SYSTEM;
+
 	if (IS_ENABLED(CONFIG_PCI)) {
 		rt_sysc_m32(0, RSTCTL_RESET_PCI, SYSC_REG_RESET_CTRL);
 		mdelay(50);
 	}
 
 	local_irq_disable();
-	rt_sysc_w32(RSTCTL_RESET_SYSTEM, SYSC_REG_RESET_CTRL);
+	if (ralink_soc == MT762X_SOC_MT7620A ||
+	    ralink_soc == MT762X_SOC_MT7620N)
+		reset |= RSTCTL_RESET_PPE | RSTCTL_RESET_ESW | RSTCTL_RESET_FE;
+
+	rt_sysc_w32(reset, SYSC_REG_RESET_CTRL);
 	unreachable();
 }
 

---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261208-mt7620-restart-draft-20261208-c2571bba9422

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


