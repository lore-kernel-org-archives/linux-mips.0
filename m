Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033321;
	b=h4VBbyYKp6X2FOi+OBdkdAxgpqcmElC/0tco+h8K+yODbvBGYgiiFmJ7Pc/xueNthkwY
	 3nYVmFPyhwmejOtTfVdh+Rji4+EMRCsdBRYB0OspSL7Tig+1qnbWGbv4rdG05x7UgswCl
	 pOyVz55GRya0txhXZhIpanRG0wDCJ27moQtiQly/MR0Vo8MgJQtN8dL1JTYMeK1Q0h2ap
	 7THk8yTyK/zGYZva80eH9fWilZFJxX+/TS8Z1esygDGhihYJZcsaSeTEUSOy+UXFxFHpV
	 Q7WlsKKx5efiHAy8AqTghiuLhkXEJxW5ca5m1AIwjps0hRyi0rr8rEwr1P6oui/SjaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QhLCUDsSDMV4qu5sQLuvJ2RTGj9M5+sGWeTgsVxjB4o=;
	b=NylSea5ek6gBFwkBEGjUYzn71WnrTxU/mQ+n/XTKSaf7wYJBFUBveyVF/1uA37pbJoUz
	 4S0DD1aQ4FvH2bxCS9swJ2WHzAssXKEz44SN14VBuxxVueD5h+ObRFDx4p5L5WcML/FaR
	 jVGlJV9amB/D2LtxAMJwtBiLFnv6rvh66LrfgdrMuAWodD7uhf9T6HGRa+YFu/7m6Dbjs
	 EB+NsBKH0lny7TJvX7zhoxhY3Nu9I9OfZG1kskCssNIdKNtnL9WHJruMavnLiMXNAZc31
	 vR8vEeUUPxw2uFD3VuQ7QjI7kY5uu79jyQIr2DZdS/68O7FiIg3F6Es745L3wXFFxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2mKNYiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2197F606A31A;
	Wed, 23 Dec 2026 13:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2mKNYiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EEB71F000DA;
	Wed, 23 Dec 2026 13:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033320;
	bh=QhLCUDsSDMV4qu5sQLuvJ2RTGj9M5+sGWeTgsVxjB4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J2mKNYiAGzmNFiE31duTs8iR7vBULy0QdKHYHUdwfiP+x0P9m+isU6gmmTeuIeD4E
	 v9qvzQLf8gG0EaNQH/ixHU9nCC5+moXDpNo57ruIwqfKt6Z5V446lRHAixlzvjy9Kb
	 /+vJ14ia1oJFeLSVYHmfWx3byUz5oA9GHIdAAn/UyE6DmtJSi7wc+bw88JjWUkIN1o
	 3l5W7cSdvlzvXMU1p1EFrPkeiLMWqrOCM4eMswWgK06EhWIcQHkwI4GltVd6j7a/qa
	 DMHsWnGTL5NMejHfa+Xv5tB95DMOKYdkKSlC1t939oib/aZDeHFt4JZZq0XDQht9kn
	 +s/IxejQzSAgw==
From: Imre Kaloz <kaloz@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev
Cc: linux-mips@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [PATCH 1/2] staging: octeon: skip ports disabled in the device tree
Date: Wed, 23 Dec 2026 14:41:54 +0100
Message-ID: <20261223134155.26752-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223134155.26752-1-kaloz@kernel.org>
References: <20261223134155.26752-1-kaloz@kernel.org>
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

The driver registers a net_device for every port the interface helper
reports, whether or not the board wires it. The helper reports two
ports for the CN30XX GMII interface, so a board that wires only one
gets a second, dead ethN. Do not create a net_device for a port whose
device-tree node is disabled.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/staging/octeon/ethernet.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index 8b519b7b4585..daf032709286 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -847,6 +847,13 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			priv->netdev = dev;
 			priv->of_node = cvm_oct_node_for_port(pip, interface,
 							      port_index);
+			/* The board may not wire every port of the interface */
+			if (priv->of_node &&
+			    !of_device_is_available(priv->of_node)) {
+				of_node_put(priv->of_node);
+				free_netdev(dev);
+				continue;
+			}
 
 			INIT_DELAYED_WORK(&priv->port_periodic_work,
 					  cvm_oct_periodic_worker);
-- 
2.47.3

