Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269940;
	b=lNuKn3XgaIf6ItH2+g/kmr3fTE+PzBygMkoxv/9y7zvS1fYHIHQO00F+rTRnVB2Cckij
	 bjMxrGJiDhxPHNusi+ZYEMrwWQnp+1DFU8EFpZInn7rSgvq/Qrnm0xZcYC9X+BuJL5AUJ
	 4LGan5OLxk+c3JNrhDmjhOWRvM/WZzY0P4960fobq9GdwSVJfRr5EYHctYrh4UNjpiAN+
	 4mSJnPHTj8Dft9LzTAzmEzv+drO7aV05yTqj9Y9nHxtOMNM3q4ac8Pzs/rHfD5VnIsYwN
	 X+Iz/TN9hGmC3B2xLL+1rSZ8mmXGHey5tL7JuLMxuY3gz9OaTyLi1+nZpjdz6+d+rmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269940;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=RLXH2hVrupvXJJORPE2xxBLdl5T9VsqDyI5a3rhFS/U=;
	b=JRk+oSUnLQb5cTnNaWfhoJyWNwoAsCSeB5xv4O08kRgTa8yI9Kzzv8IZEBMT3wcGfnY6
	 Qy647rOEqWN+fBS0QgSE17J8vp8VlMV/giyYaFbViaQusm9P/IJTvR7mzYyk3iClDJSNj
	 yfT7t5sxY3gj5L1NZs5CC1OkPiMsunGJlCfqOIfq5/ACAhfjYClcog4ObcHDTbe7s3aLw
	 +QWpeuL72ChZ8NglUarcB7zs6Gwacy3XToLi/FGEz4iLtp+mUY0h27l6fhCKl1Rz8oYFL
	 EWJlyUHSl1V6l3TeLhzTM+GzxPq9gOqp9yj/0hW5GXHQnFvLAGk8Ty0BBTQxS8gL2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DA7606A68A;
	Thu,  3 Dec 2026 03:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DA7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAn+ppv5xBrX9BFAg--.30263S2;
	Thu, 03 Dec 2026 11:52:15 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] memory: jz4780-nemc: publish drvdata before creating children
Date: Thu,  3 Dec 2026 11:52:13 +0800
Message-ID: <20261203035213.66415-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <fca00776-1a15-42ab-9c0d-dab0911788ef@kernel.org>
References: <20260616005713.10474-1-pengpeng@iscas.ac.cn> <fca00776-1a15-42ab-9c0d-dab0911788ef@kernel.org>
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
X-CM-TRANSID:rQCowAAn+ppv5xBrX9BFAg--.30263S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUjTKZJUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Krzysztof,

You're right that I combined two different changes. The children are
created individually with of_platform_device_create(); that doesn't
set OF_POPULATED_BUS on the parent. My of_platform_depopulate() call
isn't the inverse of that registration.

The drvdata ordering is separate: a child can probe during device
registration, before the parent reaches platform_set_drvdata(). My
evidence for that ordering is source inspection, not a failing board
test. I'll drop the teardown change rather than claim it fixes removal.

Thanks,
Pengpeng

