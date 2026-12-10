Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930929;
	b=WFBwYuUryRzn6LwR/NZGJRq/5RzxjqXtEmvTrFYWWI8QnlFr/wXS+vnpVz8TCzNC7vU9
	 xWN2BKG5qzr24CZC9nyAskfQmdTN9XS4M1iBM7RjNyLZsdOsQY+7k2hDgABy52DQgDqHE
	 +nA6FuJ2p30ZrjE8PpZbJjzaNtqdMsxVtzkSoPjLW8wfGvRjtMc8YEaaJlIpVyfv570Bg
	 Ls+4WJGrZDTUN22Nc4k0W8Cc2o+wIVLALAEmtc4x/34WDwrSgQFUAy7/Eb1MmswsBtyuD
	 d0z1eLgP6FMsNcURmpj0+KtoAXI0H5mdv8ocKzYQJzX3CRYsYnHFMwJUTaAQ5Izhz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=tRaU5GIvPd6NGc+uMFtIAOgxG39xF4/W+4tzEbGiPiXTibx+f5Do2JdbSoDoOvG0lQkf
	 b9CleZudOVz6NI181f2PfrAgAyhDapQR+Xe4gqmXMRXdvB9VsDjpJYMo2isdFmRCebCZS
	 gwvpjkruM3kmb4jvBG1sxhm5RUGFLrUErbb1j4rRdDB5wt92mBU1/oUcRtsyo78odGSnK
	 hlPkQZFBH7LhOqjl8T6u0b5jWBZJWy0KbdBOUWiHAOnAy6hHyhlPyUFygyHi2huPMpmui
	 epTt4apUv05Ap2IFz7u/4AZN35l1L6Xt+DDrGNlTVE+Rwj6Z5puC7KG+sPRgV2cGH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D260A262C
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2D260A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e94879f02so11204fac.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=c1tVrW+5pAGLOR0TEjSegan9tCCqaTA9emwy8i4AW7kohomR9LvspldvN8MUdDPZ0j
         EOGE7nJ9hhcZgsTPeCmRULk0Z2mLPvpSOQGvq919NUmgxFhAJMcRPQ23tzRbN4pFN0FJ
         nvcGoAVJKGwzWENWCsURV38Edu38/fP7CXp4lfr+lzkbJgfM0D5AU6g2Em1zIo4zFXF0
         c124ZWeED8joluQsz0lBFpn/J/rWVHSHXZpgutXcH09VA46O7++6F012ASvykIPBfT/5
         4f+YslSIWuQN4ZmdRAZAH4hooR1BeoBYe4b40ObIkPidyw7hLREDkl8htw81m6u+bHCw
         Domg==
X-Forwarded-Encrypted: i=1; AL+hErF/kiuFNDvjB1EPIiVK+kni/2yabF/tyQ8bnRRG3xR0P3F2Hkf4bsBYDO7rAhHZyNfLbzAkldyUZjTB@vger.kernel.org
X-Gm-Message-State: APuU4Z/exH0hGBHebe+5gbIaTV7+ve0FFXwEq0vr5Qji+LMHvVeTJrBA
	dkrxA7iBdx0swDO6Vvd07kyT20hJe4HcfoqST5nAwWd02NGvsoihGMvN
X-Gm-Gg: AZFdTZf8+v7Q2yUdlEHBda3Diy7/ZAeearU2BnDKt66RLm9+I0aaOOEXM8C8U6jsEig
	wMHoT57IAVwf24Uqzsx72T1MLw8DEERzUrqd/gWkQvvoh5OdQ2MIBnoYxvq58Yyprrnh+ZHLGd8
	MmNDAiqPfpsLv4AnzXEIwBOyUUuSKr2PxSMR6i4ZmasIcVgxysnkGZevrxOdB8953NAfRWNWbH0
	ekNeyTJP63rb2wyrFCqBpA0GuhpFS50ykvTSWl3qK9b9wB71ljEYlla3VfwjaZFfZYN9Xgy88MQ
	HM6aiCgA3udv3sTcKBr0f+7ajt9ZYzh/GdpH52HBakQPTGfjqcxkXWatmle4YdO5k8ezotCAxSh
	rrglJDjfKvjSNtF0XsYVYRFxT2vxxDPifwXYLBn+LTOfCWxSAjbT0V3zS3Cr5wn03g1zOryhFQm
	oNIOYNdoQFzkqXKHhWa6FJY+vs9uv0GV0jNCRnhOBEaKzPwOVHJlp/xXbLLe+S17VrgJDT/gbjp
	ioXx1v1fR8egThBiQ4G/m/tPFoTnXlsVk6CS1jBBoW3Rdyv275uQTNEJxUpchBtb+ghVIup5J1c
	y8b9Uf/r616rq2kRCOJpVSuZwHngwhRZ55b8IuThaIR5mQ7Nhenmf5qUe8yD/pzcR9b+PELKuYC
	Vj2TqcFwJHUgcq3qCZV3p19fHIolymSkLPQNNkQv82zy1B7+8DeC6i1SKogM90CCu33b/R0NfwI
	b/8TFAAz7UaDmQ0WwM59VZ/RzLLtsqvit+u40VwNgXrsGeHvXDbA0GRzLa5desJcpYQ0ta3kziU
	emhCw==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

