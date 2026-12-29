Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549205;
	b=R69aUzI+b76ucBNNwT/SUgdKVQF4PgRMYgMM5vNEgZKjmLG7qNdvdE2L+7fkwuuNUQPA
	 mFuDjVwNu99PhtVno3uWo6h530eDgSy0mekTuSoyg0ocYr2Xe4Aeji7TgTg3Cu4hj+fbe
	 YOWqzqmiVlgF7GzuqCk/v15LEMY0zOkgV3VLq5JIiLZp1XWD28othq9F2phIVUKnDQS3e
	 QV7Yay76MRQkwNZgX4ySUCatfDsNekjyyrcwhcsoC9Gi34eGeBio+0wfj4sStMcPrbPQM
	 vErajjqIfjPTEj9N7PzLr+qvEGW/cBuaityh+c/ORMBBvVN9ANjN3k+z5S4i7XiWxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549205;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hNcWZCCDgx5yiUpT8MKOCmejcomxf/MXECb3rq8UA/o=;
	b=04YtzvDFUvorhR+YiR73oO8dWvgksE+EP4PDdJClg4+rYZrPYxbY9gcoApYA7qir7Bdp
	 bN+9KO6S/lzjQM53STfkf57qiK7/eyvIUrO+LVKn+QdNkVnt89Jg5H9xCiTcbn5gPYx7m
	 Fv1oJuGdVE3FM1xv2HmKd4eI2rHHkinSOdPG16VjhuVHBK/EafUpfbe9InbraADNGuy4q
	 X5zV7L3tzohR19ioQyG05pe9rD60LJmRND61MpiEF6WHZn8jIzPiKDL+C7lsS5VIqv9sK
	 DdohMPSB3ZWJWvB443m8xPdh+lDXt/KBh4KffczZMzbytCm/8ghUx0th4xzZM6xDQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOkS+DdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E72F606A31F;
	Tue, 29 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOkS+DdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51911F000E4;
	Tue, 29 Dec 2026 12:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549205;
	bh=hNcWZCCDgx5yiUpT8MKOCmejcomxf/MXECb3rq8UA/o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cOkS+DdJ32/cezfe2J2l9vuCy2C96dLiFnjpC8KVAy+5X3Bo2HGkV86CzoGs3SuGH
	 gSQkNSeG/0uLl+ErCj+bLMSkWzxNX+H05IiXB414yQUK4oQ4RdJCyLE+Lsru3MhUdM
	 KTyh2+45jttlwGu7NsH7WyfdehGrm3R9IegmbYQ4tcjHgxYUMAPLf46yR2bpWnSVG5
	 JB1ovDoaRNL/peE1x1LXCMS5YFR+zjGEtildUKleg+YZgUISN2SAd5IgJv145kFaRq
	 OS0tb0KW/bBmqDLpokBZP/CZ1maQbTtqwD7CT1sUw5OC3uSsqSS1hPMNV8FnA6l4Aj
	 AiDBJ//hrhztg==
Message-ID: <553dce41-ffd4-440b-a353-8e718e2b59ba@kernel.org>
Date: Tue, 29 Dec 2026 13:59:56 +0100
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
Subject: Re: [Letux-kernel] [PATCH 1/2] dt-bindings: clock: fix indentation of
 constants for ingenic, jz4780-cgu
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, devicetree@vger.kernel.org,
 Stephen Boyd <sboyd@kernel.org>, linux-mips@vger.kernel.org,
 Paul Cercueil <paul@crapouillou.net>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, linux-clk@vger.kernel.org,
 Discussions about the Letux Kernel <letux-kernel@openphoenux.org>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
 <20261221-simple-teal-capybara-4aa084@quoll>
 <C06A4434-BCD7-49AF-BA0D-FAC564EF704F@goldelico.com>
 <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
 <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
 <537FD691-8304-4C6F-9F24-6DCA3D83A8C8@goldelico.com>
 <49871786-C57D-4A7C-81CB-0C702F22B720@goldelico.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <49871786-C57D-4A7C-81CB-0C702F22B720@goldelico.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 11:18, H. Nikolaus Schaller wrote:
>> This shows that the values of LCD0PIXCLK, LCD1PIXCLK and EXCLK_DIV512 start at column 33, whereas all other clock IDs start at column 41.
>>
>> The patch adds the missing tabs so that all 75 clock IDs are consistently aligned at column 41.
>>
>> So the misalignment is indeed present in the original source, independently of how the web frontends or text editors render it,
>> and should be fixed.
> 
> What is the status of this patch? Is the explanation now sufficient about what I have fixed in the indentation of constants for ingenic, jz4780-cgu?
>
No, explanation in commit msg is not sufficient. It tells nothing about
what is being fixed. I already asked for that...

Best regards,
Krzysztof
