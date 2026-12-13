Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200901;
	b=wZJR+YWuFXcGR8lR6CYhJKO5FYx4BaUNe9Ys6723XRgQlXixfvJ+2uk/QgwJ8g675TqW
	 lFGr3902ZD5ShRkhHl8HJo6bS/VBKvEDqGOl7poHLWiHwmfeg/BGfK5bw+++EmZ/NqmBB
	 CUUBwgVmeiPPIKrrlFqpLM9bjQ6hzfuObljKYqS9x9yJU8MVA8yLny8bIWM2SoqzwYiQU
	 qVv9evHH5fRKL4yiVqbHQAMgynT/RwLJc9FuYtfCI/VsvlI19cyyQIYQv89TvxSb+3GuM
	 h67neASEoIWXuGMT5rrLWCsXAAvKOdo2nluD984orl+UO2BRVgsy4YRFnx0aOQ8Q3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	b=5keyVzIbkaxqobznsBTUN+0DKpi4ypKZ4AMpAtK06hf5ClmkXCM/YAgwzM9zwO1JoLeU
	 Yg28MYSxlqNFDk5Sw+jxSWpqASApRXGWYMa1ZBUwAGVnSe2jrmA2XXNA7bBOv6VqcKbvH
	 xPNWVhlD7oJRVLD2oDSRpSGHt93i4e0/TAJjtSmB5/fQcudcuChmB5/R1KlWkTwlUfeXt
	 Bo6hijtNLA/9oe0Wvc5I6znwTKlpxjOj2lgQLqEko+0YKy+vyk3jdcRa2JGmd7e0WWkrw
	 4bJ7GQGaqQyVYWFiL8YCu8EIbnSHyO+wPUS652W9yP6WGRy44EudR0v1i0Tjp9qZYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EBOfQc/1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B2E606A327
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B2E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBOfQc/1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6PkcM2503254
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvbne0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602169ed7bso6255081cf.0
        for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200899; x=1797805699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=EBOfQc/1q6w4XwZMBYRb8j70NiQXHGIZUBUWPIxQD717M+P0rk24CGOHo2QSL6vMov
         H/VS7rlqqbihxiMZ41Ou/Va3xrbfp4G9Ka/FmLDRuSF4WWv4x4yKd2NQ7MzAF3QZCbEP
         5JKGGUCdrgpsMqKT3C4svweagscf5sT3wzZvwJhi32N1Fkb398inEfyD1rav8drDZSaD
         psS2dizwzpBFH8YgxkwXDVbZX7X8WX0mloJvX8uhBPA+Orgnr5KXrWjSarIfTrM+3oyO
         Lmjsq5eoJv1eX2qZehZZin1ZuQd54kRVMYGKFB6PqGGajhKC6cVlOlNYk/jImLHlQMDm
         4Udg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200899; x=1797805699;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=Sk2dXgnCVMGs+vTXavGMED7nAjCIu5jZozJslHpJqsA8xecZWdWu4jst+Ys0441QQp
         rqY2K75ANiRtkYwM9+yfUw4QzhKL8a350GIpF+dH9hEhOvE8N5KRwMLTu9LUoUcyETwV
         fuct0Wum9VA1T/EBcrKqOxoouhj2jsdsyT5PqfiyQWoDptiTQmQzrfK9qJm++tUPgb9u
         cXAN8L9vClKGOhcoF1JVw3Qf6dGJQyy/+rDsWL2EuAoyNBYMbigEXoUlYQdd6zULf/ok
         /MchMULb70u1nDmF5S0YzK1wdOCWrqkBsTP+/w46QA2rwfYCvEEfam7jwCO2LCYq0Vti
         LJfw==
X-Forwarded-Encrypted: i=1; AL+hErFCQDLdXkkuSPV3Kxd79ZZB2eqG2OHNOupnosQDSCYmODlRYaf23V1Kmy1bFlTlNFsavpysvkBCKlLJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+dlgzDZVBmTq+jjbG86gxQCljqML/FDsuq0ac+4oAMYzwOkBo5
	n2mAvfh3S66JYDBg1CySC+UT72tRThOJJ0CV2bZsk6YMyPCu3e9qUbZamBiSOczIiQessU7DUcH
	53pBzM7jbX+fgvae96nwSTdRibOinq/RYskyMzS8atB4dnzH4XzyL83f51ykYC1AO
X-Gm-Gg: AZFdTZclAWMb72NPOOBJnRFviVqrBKAXWcVB12SBL7IASrgAsluePKz+vyYVXBWpd5j
	RhrnsnxkEhvHHaXC9UkcgFZdtkJQkVojROkeUeQaSt/wQVsTOXgJPraJ4fWQN7PtoSVfJoQDfrR
	qyWoHrqKIOlxZhMKtNN8RMPed5mVo2ymivt91nUKuAflQvbX3scHJH6JShV4X6YWuauqtFFse0c
	3hqjO2hsL31Zv9IKpYZyEntZOAGapFZ0q4uO7rjyvPEMmBDMJlmeI4uAMJN1Uir7VqymZXrKKkd
	5s9hPiQeb7rElKzMS9SuZM+H0cbGbcTi52rW7CISu0Q2qI4TSLTH5hzDrfjybZLs929xxe7VGtk
	/744PrgiI+0ssTF10bhne9aIOC5vpD08bgyQW6hESngMnHfr7uFMkA7gExpBmrPgWmIYzoazhgg
	5rrUYZ3VbmmjQPSxWOqA==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250941cf.74.1797200898629;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX064Vx4HZz+Jr
 d3UJbXXGR7b9t1fTcKfOTvzOgzAH3FXU2rPM1nD7pJo8nVVbEOTJnIpMBqz6Iq2Wht+YsjH7xT1
 apHaJ19TfWqlF08BTiVZvOFesxWssdo=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f1c03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 9W7sFSprgc5F-ek7Lv20t21paYQAyThJ
X-Proofpoint-GUID: 9W7sFSprgc5F-ek7Lv20t21paYQAyThJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX6b7HelwORCQH
 NvvmCuA02JlKU793vZCiwy426r9abAjUcNy6BL2c15Cc/ILUb9UBT9uff2lKs0DtoaIDPZbunzv
 5fCjNxQ99pZApvDEM+tDNclXL3KuJXCJOGcvylQgIwvK7mo2qWYTEyHPMimLKiEvy4gR2RdRM+P
 21t6js42JkrISAPahVM6ISW+VBudfAmXhdid/iBWkNdVxckbGQrIyFb2Qj4dqkIUz8OXvvR2wPY
 29RL0oywfxqHTIM6oyvNWJiz+v5ob+KS2CvGBnLsb15EFGV1uZPCniLQAxpmXsvKqQNFlETw0vx
 Pj5boNJFMPMTOVVunKegb7zxTGzzYK7KsDjDPZQZi4c2lfGXvc8NPnbgOHTjgthbV+8U42d9xIX
 VZVl9BEhEXIbBk/W1ByIuFxTM4MJAlY1IcVC89PtRZMI5gO6gHg66HverICZfZvlrXoRWjpddRy
 aeYsU+FF8p/1bHHYVOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130088

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)

