Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946667;
	b=vGRWE74f3b/MXzLsuO0mPPwdZWR6NXv2nF5OrtHZ2fLFYhlZnWMXXzpXvkY56Owzzdaa
	 NFxzccRBffDwdESSj29lCtB1AkdZJeh4hBCVI1rRAJxH6hL5BdkvoBu9w7QyNHyFjIpuO
	 FhG48fZEqV+DvPVdwDPJZq5CwZqPNwOmMy+/NPhS8NEAXSXynAvD2rBkdEz/c6dPa7xPo
	 q993a07bBMZzDmKYC8K5vLynqtqatH2LZI07YQSqoDTVxlUCtxr0Fq7z7iqdSicIsIV1N
	 9GeXpph4Mp8d25N6ZdCXhcrr3JNmoBvtZY6kPjgkKdxBW6wviHFa2SNQGska8X7v7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
	b=vuYwnM7WHUCoE+ODbNNmyvCvA2DIA48xLrMAVu6wQMrTIHkA18p4mgUu8kcpNz+g9AeD
	 cKYSOvmQ7gRhoub+R7V0tkRIzfJ5Q1BH5hsyeJyrWNA+crsuQEoyUSdfMdaQHHt1qENwt
	 PlsHlP/Qt48mn28/x7lELFfN7o3rHr5ELExG4RCnOnuELZz/EID3ZlDf3S7G8ZWNc/l+w
	 RlV5quigHJ9ymimMOY2EVmZTc7z9N0CQid0DPtd4AUjWwuUXsMGMOPAFareQbm9Ep3zno
	 nIQWuJiL0kmEkvpj6YCAs+fvn7NwVhpezrXLcJr1UUq79FFhLRaBGyS1HrtQFG6/7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C39606A323
	for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C39606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4fea434bso8992942e87.1
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946665; x=1796551465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=EGyzbc1xEkYPEukzttpi8/rmDYTjwXO3ZnmpmHs6fuNeCe1vAdZ4OP/XIfLixEyZI6
         /87H1ocsjsMrByN132sta2GuvNYjuShFd4JbvBM8/YitmoJoH3xAN0rhc+ptJ6YCm+CU
         XunwDYHvYaSqXOs51wtd8Sfiqe5D2yvWXe784Mqr9xjZSNqLLzbOCSC6DtDXUkEJNQBw
         dmFxZfFv1OvVyit4ECS7OxzxtARHdnCJvCjAceyYd1RlEZmMetXbrmoA5bFfeKl6eE/N
         2uaVfp8s05uYwpYzZSXsMWbH59ZMHfSGtIErZey29tGJSpM01TmCHkuXvI3OSbo4d1C5
         xsMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946665; x=1796551465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=mJgsrj96qXP4zVPKV+uz+sSQdc1q/DNekbvvPwM5iVsGRYOIe0RXmgQv8CQhZ71I7b
         j0U0aXap9BY7rfuox5DTPwOL/x19wqfjKcLZkpTN0fdpd6BJAQj/piO7NpoZqA4ngx8l
         alzmXBz77q90aUeL+uhVnoGBSehihi+qviuydoyms2sB5uetNW4Xm0P4ava2Ubgnf5U8
         9TI5OxKm/JR/wKjb6OJFhObWdfYwFMFLxacf8GxFFza0u+vg8/d1MDEe+qSaDYBSa7lI
         Na6nOQUVF2iXEF0VCVcTO4CgFF8LhNV1c/vFN+G4bVEh/NBbC5nnMQt9+fDtMmNZ7jRa
         n7PQ==
X-Forwarded-Encrypted: i=1; AL+hErGkiRV/SXB6XPJvrpo+fS/36H8MQK1POojbz7q7rP6d3ZX4DyAi0C4A4DkHAhYHoFFisXW05BH7vLNO@vger.kernel.org
X-Gm-Message-State: APuU4Z+QTXLLinRdBTAvOXYap7JfmS+OgG4LosAKRmQKhpSC9715nkr7
	MRGYJ8/xHBj7ncqGVaeu4IuLaP3OCaNHxjJaoq40qkQAAXSa2IU0gHKlqyOsDa48kUg=
X-Gm-Gg: AZFdTZfqsyg9mfKezBkygPfVgK0SnkHSIcRol+DLfMEjut51DNUL95oc6qwhu1SVVE9
	TgEuAVgdL9nZbz/g3KNxIrvaBSuidO6RmU8MPPeZk0fqffRtpPBcskx5Rb5jJfTijHNzxigygCP
	bkZH5Shn/ry/LDCpmVTYRGl84+/CdiiteVJ/MLKGwhD/vAGgnFq6DEJP0PwfMS8U+EL+MY0zXvX
	G4LISSMG23YB8DQV0S4blm1xiW5nEzZjTht8r1Pi5alzZGTIgMi0Zyb8LdSgNchrOWFRA+k3IEY
	0So5U+omq534wmLei/WVsPlHd/ukI4XPf9jYkgCyBjsX1rg4qp/GGrDQXiUL44bLrf1vQif77GT
	sdUF18zHSQJ3jIgqUF55UvvCVRFqm2brYxjCC+BBN1kwOpt8hqwbUgyTHc7J5EWqZy1jVSUuqjM
	aEhRS2Tl8ng1HSM+2w/ROVXmheBIcgl86q6scTwmx6i4K2c1G7TqsJCPzOFF/S+2fWVlfZabiY8
	fWCorISQCBqVT1aeAlIjHrCS32jnYCGnd8fmjbAJvq75U6w7zwMRrF2XcJ+zEUMe0dXd0sfgaGg
	y5au8t9ta5/456eqJx0mlRb0voe/+RrvaxQexH3uFB1rNRHzLTokfyBuASiqlWkxfxgAIUuEdxv
	RB2S400z4YrCDnZ0BDCRL5IruA3KZml/FKRpsX9d691Cjtd0=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id 2adb3069b0e04-5c1bc838c7emr7434371e87.7.1795946665469;
        Sun, 29 Nov 2026 02:04:25 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:23 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 2/2] HID: quirks: remove AIRcable ignore entry
Date: Sun, 29 Nov 2026 11:03:53 +0100
Message-ID: <20261129100353.3055950-3-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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

With the aircable USB serial driver removed, the corresponding AIRcable
USB Bluetooth dongle entry in hid_ignore_list and its USB IDs in hid-ids.h
are no longer needed. Remove them.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 drivers/hid/hid-ids.h    | 3 ---
 drivers/hid/hid-quirks.c | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa65..3892dbd3b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -63,9 +63,6 @@
 #define USB_DEVICE_ID_AIPTEK_23		0x0023
 #define USB_DEVICE_ID_AIPTEK_24		0x0024
 
-#define USB_VENDOR_ID_AIRCABLE		0x16CA
-#define USB_DEVICE_ID_AIRCABLE1		0x1502
-
 #define USB_VENDOR_ID_AIREN		0x1a2c
 #define USB_DEVICE_ID_AIREN_SLIMPLUS	0x0002
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a..723bbdb37 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -832,7 +832,6 @@ static const struct hid_device_id hid_ignore_list[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_22) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_23) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_24) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_AIRCABLE, USB_DEVICE_ID_AIRCABLE1) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALCOR, USB_DEVICE_ID_ALCOR_USBRS232) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM2)},
-- 
2.53.0

