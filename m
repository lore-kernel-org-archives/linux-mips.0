Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116391;
	b=kPru9aw/fwMMb++tH6BOyJRWrhmFPMD6oY0DHYwS7ynOwScapp+M9r7hOXVM2fJG506A
	 eoLcOaU85RYHcI69gqP0EqFLCIcX0IO9Hd7F9LDJdIGmP8WwrvuDzu5aMOf608InhfHN3
	 jLw3MbZ5lPrQodYAImqSg0x6RFg7fj0BJitmBI+dUlT5/XXCoJVDgeA2jceSkicsfGFlj
	 e1CJB+5ReY75GJjJ8CYJi7GqY1TMWeOHfwSrYMZoDMluSXjRc/1Y42dwV/75mh/cfGkw+
	 mM8tetWPFPtFchA/RZWKPleK/PX71X+kYSSzsU9oyOLQ2jsIP8qk4Ioq1HueNN/AAqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
	b=RcaN2o8rRVO/Ue3Yt9NI13ugGKKmCkKuEk4N8Sc6JMFKP9aGZcvRr3Yxy/OKO+NPtI2q
	 4otxjR2GBo9p1zKYekyZSfhArzo8fvKlKnKfudZq3ftrY4XtRJ/uaJIWU4dh+GB8faFJ4
	 A0KjWH0vAz9se+4REDH302XaS2Xh/WSDy+j5eXN0OLrbN4xj5QkT7z28YOn8jLLHg4nbL
	 eMG77F7u6mViwXG0Qb29YDsf0vh7P/R/bdpaOX/6YDReNgcf6kivnskSQGT5RVYbuaQcu
	 z5tz0jMfBjcZOop1UsTnRI2R4zroXtumDTbYfR4qkcmO8Xadkz3Tw90lyzaotFfv8FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70553606A32A
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70553606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03920c477so96515285ad.2
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 01:13:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116391; cv=none;
        d=google.com; s=arc-20260327;
        b=V09qVAW1ZoTdHp5A5ZX+xtHul8mKtWorlrkeq2RQiB9WC5GB1x15ma6QIr+0vHEEov
         PQZinkQT0C8IN4oQ/ALwEDpAFKeMgeGqeoxqJQM3gOGaRdW7FoX2OaMZqUWqLQ7xqHNv
         Rr8oqTSan60ThD/QqwqTc2Fk7DWOtV4YOfrm9coibcRXWfWHi9WeZ/lo/bKKyEEtTbx7
         +kG1n1NAQle09qghzwm8pZMwfeUk938JEsviqY9BxQNR38//P5xExl2TUrRbIXKrpV6j
         p3pAhAXJEbHuygvPAvxIQM3IucQUagX+JDZNbDB3Y+Er5E9WT4IGF9h95ViA6/vujH4d
         cq/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        fh=/hfkq9EH5xAN7Ea0Ry/c35pxRFMBnFmNvk/oXfOavQ4=;
        b=MdDrc0q9ZvsK6ClfPZnK8RpKFPuOI9xo3TxVGm+eTjPSQo5lA3BIjMEkZ3FGNeQcGF
         sKkxXV3XRMh/0uokMnQOJtOdwFZVPQKQEi7jQb4J1ztB+A7ZuiSbq5ElGncRI9eKgYy5
         FRZEAsMwr52lPo6gvhPBM1e6WyKypRYkpcnfM927QRK2iOYh2FXyjaaMNe/foiWvBOQB
         8Li4ONkT8IRw55JlAPLUNeSbMsYfRKfT0gh7QDLpGyuJjcS2cg4x9qoM9FbAOuzFtELs
         8OPVpf5TVSofqZE3cIShoi2hW6n/bqDnSgBFfEMMKoP4EFe6uS935TvD6FVOYrZvHwY+
         eqKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116391; x=1796721191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=LRogAXM7y4a5oQdVqpfHHI0babbOVBQTabVFP/w25at6nur78vXrvFetKFj1INA10r
         3k0L6oXvjBClD31O8RdgQR9Gp2ZE0MKoNzfnhFy2XUoqdYdTx4VOHsl4O7KzAnnjxBwo
         0WdPQcOmJsTXERy3D4/92ReczasCtRTGswgbAiYX/yeu1u0JxWZ4xyhiOfvcZeySKw0c
         fGdwHCoECEvOe1baVqKRYLJG/JSdgzQjh4F4nzwx/tQWc7Yd6H/bcYAfpc790Q6yY6se
         iCjBkZAUid7Njjgf0V7VhsbUuScZJ5TpUS0A6FLslyfrTZwpVfTXCBBXLgj6lmGBJ68t
         7xEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116391; x=1796721191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=IuP6L3zt00hs+20kVYsCIJ3SOO3DwTAECJqs2XULUw25ZXgEr85TSbzyrhGZT2GgCV
         qFyoaeFK5Qf/B8bBJh9MzEnAjmhfEHVIfs2vrlyUXiFA8UacrowL8i1RWqrZ17wFyuCY
         9/Gf8o1oaAugxcS2etoKWBBrGDXTtaZv5iNIY7spo9+xZVXaUguQWm05pB5HZMgq/KpD
         OP2C8kY54GPkK6b3ik+NY3QrKxPukmR6f8L/co/ZLc+L9buEo8rVVN6+Zg5ZUMP9gIUl
         WISzL+gK5Ii6MCO/dMiBzT++jkdsZ+tRpkQhyxmJ3RNHwT5bE71RfRrof1CP8ZXIXU0y
         CSJg==
X-Forwarded-Encrypted: i=1; AL+hErFa3JKivyXux9i49kg0ha6PhWuQPxTx92fOGm5oH1Ue9svGRh4EmIWbpquSWeGBpImtOYlVPU/5HOx5@vger.kernel.org
X-Gm-Message-State: APuU4Z+PCX+q03faOIaOkF+rx5KMFJTAU4Ysu5qxYS4SbaUwqfYYLZZB
	cGYAJ7c/+nfwdzA92aqWO0hmEuAWNGMey/oHTRKGh9HIQPTEceRg0T7P8kaWhXeWlrSImOv/R6+
	ba+U0V1INtfEPHhTPvqU4OxQYJ5QVKdBJ5Wrm6Z2sbA==
X-Gm-Gg: AZFdTZcL4UjuGbGqs38ZtXO2u3CZic58nC3rzM8f3trVVRA8mNJ95VA//7TzgBZpI7P
	2pn7PD0kPjzpySFa1NaGf2e3rSttl1T7zDSe4PU9fXAnJFtrjcnHa80T3CfhpKJD2Go512JwHkZ
	Bp9gtjtSbMiGz5pr3yjV+ybGmL7MbctnDLlOuKfCzG+mOrSmwkAfNx29whEsQC9gZD1lsn1ttsI
	Fd0/jxQBlGBTy50UnIjhYY6A/9qQAvW6tJCxOWNaLtTjYOaRmuCUvBPbkWv58+GLSjBAmagoswa
	BGRe/9GPrsMgZk2g2wyospXatx41Hd36GaYNW9OtErUcK3r3XXxr8NBoP8Ha3wiXvYNrz8Qk8q0
	kggwAxf3RXOZZE4WpR1o8NT7PDiRTV6k=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr37601561a91.28.1796116390618; Tue, 01 Dec 2026
 01:13:10 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com> <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
 <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
In-Reply-To: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Tue, 1 Dec 2026 10:12:33 +0100
X-Gm-Features: Aa3M54qumt-EW1WNVZXqsS8nU0p-Apxq9Wq_P7lSaQh43XEktWOM_bcYVpvgeok
Message-ID: <CAE+Q+ymwXKYNUF+=Ca5wLmzuP3morC1y0scrpGY2CRgZmnuQFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright up to you. We can ignore the entire list of changes then

Manuel

-----------------------------
Naranjo, Manuel Francisco



On Tue, Dec 1, 2026 at 10:09=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:
>
> > Because I was part of the company back then and it wasn't a sales succe=
ss,
> > it was used pretty much by us and a few other people who were not reall=
y
> > Linux people.
> >
> > I'm fine with it staying in the kernel as long as it doesn't create any
> > maintenance work for you.
>
> Ok, thanks for the details. I think we can keep it for now, but it's
> good to know this in case anything changes.
>
> Johan
