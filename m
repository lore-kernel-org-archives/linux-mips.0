Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142266;
	b=EGBHKtM4odavWGRfUI0b2WZSCmwkkZddgSLqK6qSSaL/PHIeIVYTFoqRXM/XdzUTaM6R
	 zw+r+K8q+JDFaDk+c4V5e+F4QxoBOnruFLDqwTGHhkkYc+xaaMaCBZCPDUm8PLCQaP8e+
	 Wrk1dgcKxjpbVlZQ99dUqgkRd4UaxPJseyd032pgnOLbhXxJq+OMkjXCdIWevMg7FSJJM
	 mMG68E0jMn/TcTnpH41g83uDA4ZYk36nrSASAjfa4DW6hCV61OwisNZZbFzcG1VWAlBIy
	 FheAJk93Q9giAzGKFtIZUM0rJKZXAi4SfA0I+a7+DG6KHXOst43ZuYsmvnydtIwnVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
	b=FE7cgGXU37E8tROJMQLbSvgL1wJbG3/hFYVvqfO8oB6jXRnwZn2zptU5SfQ0OgMPEsS1
	 lcuMRVF1FuB29y1SgnOb3Mh6WSNe2EOldx8n2aNThD+RSKiu8pFyF9pBavvYBz88XM4l3
	 wgg7iDHqVR+no7nROyOeOBO1WCztHqSmku6gyu+85Tpvh/Rs93y/3SowucMLSVVGJEj9G
	 YRQ058pdNoitRmkNQ6ajDaa2wyPfvyIcrlwIG1DqNmq7lqnGioUbm5RnQWcD4khy4E0rn
	 0uGLx1CZ/QrSOlhUMh4eO5ELsvF92niPFBIvr/XyrjlOV1SbGJ6zKe/AL1LRH6oaGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5041606A32C
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 06:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5041606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so3084859c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 22:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142265; x=1797747065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=xBN3mMCpGh294+0X47Mdo0xONF+boqQbWBqg1xCOmiHdMUyLT5zGgGxC8jq8BsSLYo
         YryeOvN2/DxndcfoSdzZeOZuuZ2dNnfe0pgGqEDNA+gvKi+t6t+Pp81uFcPhCZzmzvc7
         sb29puQx7pCISFJwXUiVitTetNh7ZumGoj0fH7eQkPsVGpd1TbVNEPZkcgx4BK4UdVaQ
         pDO0rVTVvFhDT8sYcfOiN+0XT6eD/hRtpZ5eWDst3a1V0ilHDXRa7er3heZOA7Ld+uiR
         2/ueiZM6fA0OiM6Fbz8npUs/Hz8evOtZHCF4VztTHqhLfBEnH9xrf188ZtBdN04RvnzE
         JxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142265; x=1797747065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=tWzGXmsuGX+5QwV3al08QmfDLUfbOdN15qmK05COy5QYordEBFEAnSsTe+NkNAOA+3
         Mq0niPZkzExS9Ozp/P0w9azVm2QokkKYufKi7k0qyCJNS3Otbz4CYCuz+pdzh5Pl9FtU
         b2fGJu97IgAv0/N44nQL66yb3YedSpPVEdzI4r7haP/SdswbFIm8S5ca1puWMCg2afiR
         4GOiZ/HV0TUf7R3cD0X/eI0yeugXliMmB8wJOkaybowbWgcgkHajPoixcxFe/BRoXuRF
         Reo6RSrP9j8TdymGw6gn7T0JJR14hyqBKpCc2blTGObJJwvlhvXGoUuLcWmcA8YmsA4A
         Blgg==
X-Forwarded-Encrypted: i=1; AL+hErGCD1Tp+kzq4h4ZR055/oOxDUlOYHeh5t5KcAxP4o86nq1vL1tJQI14CcJZTRzQmNclluIrhSxLsIkX@vger.kernel.org
X-Gm-Message-State: AB4q+uGAM95l214FC8dwtul9t2PIWxPlGFGje12655rHFV/2uNTZGgdq
	fJAIYuc2YCZNPWUulk6x3mYQ7T+QAnXizGKXIlPuwESfyxeNg1mNcyEU
X-Gm-Gg: AZFdTZe/U4agp7ki8VeQwZr3cdg4JzBPJE1cIodMh7B3+23W254F9DJTYkl3xC2qU2K
	vmxj2FltkoLxA0Sfjb3OuYwz4auh0tGRK3qHRQ6rgis1914bq+uDm9qmjZ97qv4eKxvYgYTa6Le
	7Ln4gWa0clvRFMlmJlOqw+KKVMWtadaLJe0dtcecsR4OFSzGk34sdF775iMX/P1+kp958kJJWao
	Ah/2GkDTiBLMtS7Nr7b2htYmBXHeuRkVntGKkmiW89EnFFgwxaqhogdiz5SpQtTuRBEE4N5IETN
	k9xgy72X7OC+tsimj23tIaVaeDOZFYOxhP71c4vtHlfvFT8pNw3C9hvYV2eF8cBHFfvvTkpTFJi
	ss3LZCC7kWo4jT9IQyrXpb59GkXdQgeXfnsRWbdeFGd1KRXB9OFSd3kq/MQbidsPah9Sbc1ZZVZ
	/wYp3+dOUhlKarBBAE4wdV0hXdIUDVeW2I9oTQKBFlgKjgHE0L2pClF0Cw4mLwebNcO+jxDWpDj
	XKBSwSWm5YGkT3N6vgvPR9olfN9ULljq+jvZKzCatmYMAY09aA78ouiFYuualGsdfht5/9K8OCH
	gctV3bswfO6M/jFn+6x5v04THzM/4Qo6KzV5qT5YcXeddDkqqwpJ+kSdUQrWXh+1Hh/BYNs=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr3236643eec.31.1797142264730;
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm14592975eec.23.2026.12.12.22.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Date: Sat, 12 Dec 2026 22:11:00 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?utf-8?Q?C=C3=A1ssio?= Gabriel <cassiogabrielcontato@gmail.com>, Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax4xZnu0cN5CBRJk@google.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>

Hi Ethan,

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

This is not about availability of converters, nobody is choosing an old
ISA card for their modern computer. It is what is available in an old
box that one might want to play with.

> 
> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks.

Unless you are removing sound drivers as well I do not see the reason to
only remove gameport.

> There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.

That is likely true but we usually keep such old drivers anyways and
remove them when either there were extremely limited number of devices
or maintaining becomes significant burden.

> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

So far the maintenance was very minimal. Maybe we should tell the agents
to avoid looking for security issues in those drivers and we can leave
them alone for few more years.

Thanks.

-- 
Dmitry
