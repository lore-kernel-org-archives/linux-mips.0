Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961215;
	b=Y0lwuHtaNL2UOgmI8HSwprlYiuxLWau5mn4SrfDI0C+l68p/2mQeCri04Lfj15xmWj4S
	 pSmIyINKABDVLoiJv/zc86/Xh1XQt+8+botsvel+N2OmaNBP9HyB7LfSr1a8CgkIFDC1k
	 Q9jfr20g+jyoLnIBTtCKqA0blKx1+OwjMHrsxwqmyosRVl+QPts1nyaQJ9aYtGb513EIf
	 nM5ttO2vxAcsGlgpiSDOj4pHi2vw6SgkaiFMdHfFhcYrDJ2GDoKCb2RgD9kmAsZoQSwpO
	 c7QQSXUJbiFmgrKzsUXjicFDx3dnoxVbM5w5A4gXwYvDBx0adpfDbBsZxOfYdfAaUtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961215;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eHu/fx4VSaQ9ucEgf8GnEJO+EAp6rK6SNjoENoiXwaE=;
	b=TCSCJyPBYn6O0pzXS5Mj9nqN5hU3Ve4fR4fA2gLZmQUdi2zEHmGc8UVY2284yNuae5Jd
	 LOV74aPEM4SOzObA99+zCzHp7ps8utUg8lICqKW/Q8/AmDrs+Wxcb0lFTs2C0TvHlpdsg
	 FyHHCSgXAHEgjJa/o/OMw4zIvoic0NPoTHT9PMQnesqxgrtq9YikX058gnDotrlf8h+uR
	 QS7SIjD8tu6FK/OMdY70kGJIlTbdOMtPm/KPxlhXdcvTrPp4eB6WohprfDBiMENcw7EE1
	 TImE0BBiQXsYNbJtGt3kPII+fgUq4TV9m7dO8wBpwfL1DrYCan4z28LpfijHn3OQ2cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHiy7GrP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB701606A31A;
	Fri, 11 Dec 2026 03:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHiy7GrP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961215;
	b=GUg844hcMXcwBpUQslvUgSfFkL+TzRlHI0j+GZNG4nOjyxwZKubdhu07o0kwtVfvThp1
	 qo0sJtxZq5zjlEgnzOGVeP7TUICAMcNqO4LxYt7mhEZbjGbxIQMkpRU5dZz4Xr3s1FWAH
	 Wn50wBA5X4UuRbTMFWvLRKrBZFrhLHC/bdoPzXOXu4+OBNPNtYCIAvOg03UICjJCyGiqg
	 qrV4YZTNipRcKpe1DJQfVq7Tb/aNkJt9GsIGu/Sek2dj0W/TTvn5RXPgGT+JtV0feWsZp
	 vNKUtRECZkXuV0azuQiMUTDx1ewCiMo80YA1lozYnXfsG3Xcf3xArdKpAI93xusYLpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961215;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eHu/fx4VSaQ9ucEgf8GnEJO+EAp6rK6SNjoENoiXwaE=;
	b=RKsX9my83XmlAnvaof8rcSLV43MSzkdLRolrD7es5JLQzc3ijpy/0xy9KxTlKfpYU6DY
	 remfRYx8AtPmHXAP8ECyBnw4rN3N5CuBwX/GPr8wtmfRO+EoUprE9n0Hu6y26CYIUae1c
	 Nwho58HKrukE5YeaCjlykGaYipzqzIb7FF5sEaFCSKdsSf7PRjk9NrAc91FsJ88SKXvGd
	 eAl/zJ3NPgsD7X+9KemaLwlb+mk9lwkq3A0FER+Pts2xk2CUifIDsnNLDxwCvlcZhenBa
	 57orn0jJNnUHhaJpMZo2gOIkVX9XPvmaWsVX4ZU44vGu0LbnzejoelIH7hLeYHYmWeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A49F1F00A06;
	Fri, 11 Dec 2026 03:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961215;
	bh=eHu/fx4VSaQ9ucEgf8GnEJO+EAp6rK6SNjoENoiXwaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iHiy7GrPL90xnGpVsKAuuNCVGXpBrHpXK43nxgpgwnL9kGPMF408Yjs7CUM5hlzee
	 q5iKnOmqyF9RX16AOfqEsjVGYvJjM2aKITk+QT6ju0EwonDMqdgG/142CiFttehkbg
	 kWIJOLacfehuICN/YQnq66OSKyPC1/n5I/aPZ03A6i9Mix1CErxOO1qFXdhk3n9q7F
	 2gdRlo6pXk6yRSGN/H8uBWOZS34xg+En+iVKZDYbIvAkipPb8wMxpWdQoRak4yv6B7
	 xohfkgZJaWRC3IkMICEdVNVfph6KTCuQknzrscE/h/fsdaeDg2DDR3eLzmx48RjwEw
	 3Ht3PANZ1rqpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2724F524A6;
	Fri, 11 Dec 2026 03:53:34 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Thu, 10 Dec 2026 22:53:30 -0500
Subject: [PATCH v7 1/6] clk: Allow handing out a clk_hw before registration
 is complete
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sf19a2890-sysm-v7-1-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
In-Reply-To: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Chuanhong Guo <gch981213@gmail.com>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961213; l=4022;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=p60D3AUsJqegaiz+kRV/fdeRLpfyQMvhjy3+OpiN3xA=;
 b=ii2fukeSzShFyBXsKUGuECyYthCFvw4KT/g+WUfFSQBMFkewDiXagPObus909TDWCmpheXSS+
 kLVJFrwBSvFBGHEnamRmtuDe/uEfPvFA2YrxhFfqhwZxwuwl0/Cn4dK
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
Reply-To: joseph@telaak.dev

From: Brian Masney <masneyb@kernel.org>

A clk provider can register one or more clocks early using
CLK_OF_DECLARE_DRIVER() for clocks needed before the driver model is up,
add its OF provider there, and register the remaining clocks later from a
regular platform driver. Assigning those clk_hws into the already
registered provider's table (e.g. clk_hw_onecell_data) before or after
registering the clocks causes separate issues:

  - If the clk_hw is assigned before the clock is registered, a consumer
    can look it up before __clk_core_init() has set hw->core.
    clk_hw_create_clk() reads hw->core without a lock and dereferences
    core->owner, so the consumer oopses on a NULL pointer. If
    __clk_core_init() then fails, the core can be freed while a consumer
    is using it.

  - If the clk_hw is assigned after the clock is registered, the orphans
    waiting on it are not reparented until the next time that a new clk
    is registered.

Address the first issue by having clk_hw_create_clk() read hw->core
under the clk prepare lock, where it is either NULL or fully
initialized. If it's NULL, return -EPROBE_DEFER. Also move the
kref_get() inside the prepare lock so that the clk_core is not freed
prematurely.

Since such a provider writes to its table without holding of_clk_mutex,
add a READ_ONCE() to of_clk_hw_onecell_get() that providers can pair
with a WRITE_ONCE().

Providers that fill their table before adding their provider are not
affected.

Signed-off-by: Brian Masney <masneyb@kernel.org>
[joseph: no longer set clk->dev, removed by commit fddc7c78e93f ("clk: Remove
 unused clk.dev")]
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/clk/clk.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..76fdfb82175e 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4245,6 +4245,8 @@ static void free_clk(struct clk *clk)
 	kfree(clk);
 }
 
+static void __clk_release(struct kref *ref);
+
 /**
  * clk_hw_create_clk: Allocate and link a clk consumer to a clk_core given
  * a clk_hw
@@ -4256,6 +4258,10 @@ static void free_clk(struct clk *clk)
  * This is the main function used to create a clk pointer for use by clk
  * consumers. It connects a consumer to the clk_core and clk_hw structures
  * used by the framework and clk provider respectively.
+ *
+ * A provider may hand out a clk_hw before it has finished registering it, so
+ * that clocks registering at the same time can find it as their parent. Such
+ * a clk_hw has no clk_core yet, and the consumer gets -EPROBE_DEFER.
  */
 struct clk *clk_hw_create_clk(struct clk_hw *hw, const char *dev_id,
 			      const char *con_id, struct module *owner)
@@ -4267,10 +4273,18 @@ struct clk *clk_hw_create_clk(struct clk_hw *hw, const char *dev_id,
 	if (IS_ERR_OR_NULL(hw))
 		return ERR_CAST(hw);
 
+	clk_prepare_lock();
 	core = hw->core;
+	if (!core) {
+		clk_prepare_unlock();
+		return ERR_PTR(-EPROBE_DEFER);
+	}
+	kref_get(&core->ref);
+	clk_prepare_unlock();
+
 	clk = alloc_clk(core, dev_id, con_id);
 	if (IS_ERR(clk))
-		return clk;
+		goto err_put_core;
 
 	/*
 	 * Pin the provider module only when the consumer lives in a different
@@ -4280,12 +4294,17 @@ struct clk *clk_hw_create_clk(struct clk_hw *hw, const char *dev_id,
 	clk->pinning = owner != core->owner;
 	if (clk->pinning && !try_module_get(core->owner)) {
 		free_clk(clk);
-		return ERR_PTR(-ENOENT);
+		clk = ERR_PTR(-ENOENT);
+		goto err_put_core;
 	}
 
-	kref_get(&core->ref);
 	clk_core_link_consumer(core, clk);
 
+	return clk;
+
+err_put_core:
+	kref_put(&core->ref, __clk_release);
+
 	return clk;
 }
 
@@ -5080,7 +5099,7 @@ of_clk_hw_onecell_get(struct of_phandle_args *clkspec, void *data)
 		return ERR_PTR(-EINVAL);
 	}
 
-	return hw_data->hws[idx];
+	return READ_ONCE(hw_data->hws[idx]);
 }
 EXPORT_SYMBOL_GPL(of_clk_hw_onecell_get);
 

-- 
Git-155)


