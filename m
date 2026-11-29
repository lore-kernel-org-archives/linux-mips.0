Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946659;
	b=d3+l8M0eMZdpTVQKVDCjVygrhrXid10K5zpmSNoaODfrA4QKWZKkIIF+ChcAAVcXvMxl
	 6fc0T+3H8mSZNeRtNKFgaTywxO8DycVw1dWfzuRwK7OQ7YNSUFcJaEof/vzxDGgINrGYc
	 CQxTXZ/JjJvL4cxUA9218tZz9EQyXIrFVNAo95m838pgCUXFJpno3OEW/RLzy04++MPvy
	 mHX2g03vaBEiVr7WbA3Sq37JcI4JCCjm+pyN1gd3Ka5Am9qU8XMSSMx2zWEd+A+zy/g+1
	 2ekS1hf8jjmINhIBlESeLUsQf6R3TL/iv6pksKryR83TdaQNd3DM4k76hdDlHQ6F1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
	b=e9k2JZT/Lhw9U0ZLCIzeIGa6d/JQVJpkjkb+VGyOdFs2iF+deYTygHvwqWhcnA9XkFeb
	 cSxgIZ64rWUx/yhAkNi8hSnLnPhTNOBRCl6e77t8zDD6wRysCBcMz51NGRcUHfX9INoCH
	 W/3HeeTsB1xbrr86zgkFiPzMC3ltjSoNuxTPqILPWSf8eWqU5amQigJdfS/ewNMyjUQVg
	 +0NsGFmmz/YclGfCbdSK3sP0YAGGXEoJ6wHkV55hkkRNPFPuAK/i8tu5yr3Szsq9CrM/B
	 eiS1fzpGvWDtUQsKZgOnKO+ngpgooy8ovvE/2eU9rHvqB7ffwlILKOCJ/aPdigCyffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E85C606A31C
	for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E85C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso88808951fa.0
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946656; x=1796551456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=taZzVND9pMVVDHjZIePQzws0UCSogOrXrOFLM+UZpSHOn+rLGy7NVImGm7zWuEqcCS
         is7JuJd2etsvNJGpwHQDZ7W913TqQfSHeCKIt71qoKQjtx91QC57EBW5azaRCpiHZJ3P
         7xY5CKCzIlHOmldiPNVDtAuB+QnOR6aYfkVRBHrYBSUmuKtNXBYm2FZ5CPq7jVn7Y7z0
         dKzYZIjAu4kZf6QaHvqwe7BjqCo+JDZ0c8PEUQd3JhaWN7ZFV/IEdJlZv783ta/NUK1a
         0lGn1YslgtvFicHWfHrRbg7pNzO0buYpQXdx9YExiU5/GGrf6meC60eZfPg9XmkZZT4F
         ZHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946656; x=1796551456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=HIXb2glCd2gH2iHUiU/6bo3n3X7PhEGiy+JQjGKXoN3zn7fSnEv3JLGo9u8FnKCp6V
         c6D8L7lOmdp52GctUS6Mao59G45/LQZ4RdLA1TNaNFSaHYmgjEyxyRQQ7PL12saXvpGB
         G++ZIUkEs2rxYb7WRUNM2iHAHOs8qyFrT5YQ+LjwGB9pS6elErfI5w29huYWdTxTJAPy
         ccRLA6V0ZwaxfX7e9myoLUXCllj9vLqaEB4yyZ1opWfp/ckK8iZvWQ/BCwvJyoUfRYlL
         pFAiYZfv0JsXi2pIhvz7zF31mPasoZnHUNn9IrqjpjUIWkKkrdAtNCvKhaUjxE4lhJSI
         kqUA==
X-Forwarded-Encrypted: i=1; AL+hErHLZ2YA1TlU9DhKyEGiusj01HwZoSUpAgtlTmjkVkeU7KNJsLgEX7rmZ4KBSpCiw78IIemI1JsDUCrX@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gy7dTz3EChhIm9JQjzO98G64hhjZJzWcBSTEoaDZjz8p80Opp
	u1MTZH3oa3b6lkBps06SrSyW4n/c1UJxttDCApiE0pwAFPaL6FJSd/ML
X-Gm-Gg: AZFdTZc0waIzimyAf30uOUT0k23P5dSmDI2d499epV5oN3YqrSGHtDljjlCnGNOGdWm
	sIYNjAO+X3Lfg1xl4PesLIHNbADcd2Bte045dsrIxGbYDqCCgWfyw7eql3wV+f3T+haVlXvqApe
	yelRg1qOZNUS/OPOmnjtlpY5x2po+rM13vimdxpRN76RdkGgrTbn9kHU1L/2K4zjxJUD+n5Y4i9
	HMykQBPvZF6fy5GhrmkgsTRwYpFnRrMpGyyJaNflfnbuPHSQehqgE8J5Cwi2v35cRUJO2FkUW/U
	MXX2W62un5rJ5xT5+DfJwmunmTj+5o3YmE/giJYDYrN0jNxP+HIiSdECQYYA/7gvZEr54/H/gL2
	hwOd0D6+oCUEC3TGHMQls2OVN/mCrC+4Cv5RPrHp+1tm0cwii2XIK/DKIJ5y/K43FhyEdCzwqJw
	ChYEwcHvqFaq8evApNoY5JHfRwlQkcf0+AFOPbTV1kiwD6VeYN7SQSTFFVNwY77WPuD21eWlYpD
	U8RwXAhzgSUTY+7+yTHHZvym9L4+L4XVTQx/yaXS6HTezuyRIRbkC+fuzaaGmkKRTwSKMTBYh7n
	cSG/YiMPr+ImWP/w0EfO862akUA3WAoFsUcEh6VDh02W4LF36ElIdEXXE+fdwTAZxc6/8nbRJOf
	OGquwGcIr1i1n6qHyVB+eFV8A1b4pmqGPrhWVK+14Z8RHKh8=
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id 2adb3069b0e04-5c1b7c45af4mr8292563e87.28.1795946655562;
        Sun, 29 Nov 2026 02:04:15 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:13 -0800 (PST)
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
Subject: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Date: Sun, 29 Nov 2026 11:03:51 +0100
Message-ID: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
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

As the original author of the aircable USB serial driver, I'd like to
remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
was last sold over 20 years ago and is no longer available or testable.

Patch 1 removes the driver itself along with its Kconfig, Makefile, and
defconfig entries. Patch 2 removes the corresponding HID ignore-list
entry and USB IDs.

Manuel Naranjo (2):
  USB: serial: remove aircable driver
  HID: quirks: remove AIRcable ignore entry

 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/hid/hid-ids.h                 |   3 -
 drivers/hid/hid-quirks.c              |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 7 files changed, 175 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

-- 
2.53.0

