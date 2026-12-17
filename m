Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476234;
	b=sxtd9yC7kSXPccJxjU3G7XqN5bXph84IixTPrrEsY1XrxuwIorj80k/NkGxneC1r3RSx
	 Qyr2fvUwCfDwe0H4vXryYNuxRFUDvAX0KnMqQzEQKips+UmeV+E+b7nv2iZMLmHm1bMH4
	 hwFGtB+vywkw2hHZlXbc3Iqtf/wLZoUPoDu6IXXujlUBD732jgOc7GRdvPAUWSDFPJEj/
	 DH2RUtOGumv4YjPywi9X6wHS95OWaaBDBHPKga3tu2Ph0yq+60G/vxDBP3vFIBgtB9fqJ
	 5XtiZY/tXczZgtHzKSweLsdF+qyhMgUu21Gk2sz8P92/RpdjcDG2VxVp9WfKCRrrsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
	b=r9hpc87JhwkrNiBDhNtejYEpE4n5WJolkpcuXPRR9Ug/wvjZfhV59WFWYIXbkM/6M/OK
	 t4SHD7RKUoe4F9bAQEA46I/DgpXEwjcEfqxvVyWsq7Ed6YUcnzr7qdnciveW87LvQYIiq
	 z2EGd1DSyAr1Oc1CG0du+ah9TbWoz/bxmOv+QYtHgG9M/aXPGCOI32dbtpg+Y8SPty3ma
	 hkouzKfHWgx98lISuBEflSV7TKeZjiLFsEj3OlwqpvVi/NH5e4Kx/g+9nnr8VWlk+LWVd
	 CrqyUzN+kSaY+eCczHTPn0ig3msZ5iX0PxpBnKueJUr42TfvQpowFD2VHdCnQdh3gNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6FB606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6FB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so204071a12.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476233; x=1798081033; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=Zl29CW9X3W0HHLcQd8s1xYV6f4gbUXl+XQ3Py4DkJ8jtIxD5s5BS3tmMV3orXD7S6q
         0Gq2MEvYXpfvgA+a/RvzPjtIMZl4nrmyokSLZxhX9Fpzx/KQbkbRTxbN+GUwhR5g/V5S
         lJf9mUqclSliHifoqQVmOdLlqx30LeigLxuSqkZUJpSGapdNTtbvVi+qQY0AabB+QbgW
         J4Ow5SyK8rVNSvQ9ypfyZ+OkWAdNZ0EXf7MLXbsztC6d59yF6FWtznXwMIJdy+8tYI2U
         g7qlH8ytsDUx0PEuQ92VUormb3Kao4vMBXA1K8xU9z9NhjZcIcEcoyhL4JcFt4hNt0vk
         fXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476233; x=1798081033;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=Y/zICmb4DkwLBxRPtJ+bM1kvCBbKDeoU8O6D7HVDrUBqYyeE0bFd1tKTg3SvS+eRv6
         lfI15ySyD6mV36n47i9+N1cw3ha3eJS9ihIsSiXj4WjUM90WuEdFy+Flbk9Alvsg33SI
         MUbaUgR7UsdC7c4HgKqQ8IbYMnCw2xGJF2lgyM/eFYwePqZ2r649OmWoP93vljhkrl7G
         j/ivNG3BjX2TUmdlTtoJq+7mDmB2dafV6w02apocQIQGYForik9nEybcVodl8x1W1pCb
         ZIWqY1TQvI4pwsdMj2PwhDEXcPa1aUIth9E1Hex9g6cPKFcINIQmx4dC8muenjblr97u
         uqvg==
X-Forwarded-Encrypted: i=1; AL+hErFwmb7tghKpSSJ7yyU+tWvC4EwlhNHyr2IZ2/aoFrr8RUmjcMEHF93DcyE7OCFCTUrI1EY4mmglGA2i@vger.kernel.org
X-Gm-Message-State: AB4q+uE5arzDazoMiPfVqxh8oOA9+wH7811kiavdfn09omPGYT4fSQk5
	g2gkEA1PBnfUw98JJ5Mfzf6c5as8KY6tuz/D7YrTh/WsZ8CzuEVKLC+/
X-Gm-Gg: AZFdTZcgGHRJCyerukzbqv+EwFBA0Ihn7Y4uFc/VybGDI8sPwhRpyYQxdi2CBbaClGR
	iUzskCu4ZW8xG1HpzNIws0rP1Jpj1/Nly857S6gVH/7OsTzuFQBmwCEiFmsGwOIbnuXz1KULG72
	haNy1/0C527p8pFjhX3Dvgp4jZZPq/cD3kGLLmNfqYYeLvzoahssWUSFe7v0b2aKrdj+7/Q7EXd
	L/x4zpwIu8bJ33EZ8dp90h7H5oou6SU995dkRr9snyU3qbr+9dQmcSAgZRcqbHuB2SqHKvVAxCK
	Qykkhn+hatacmRj6iocRE/So43fh5WiqUBs2F6tTMf+pWEg/A/unJxpqCRrfDdN2zeYo5Y/DSoB
	lBSTDrjCKA0Hj1FhnjWGLYyx/uPVjYRte3gemBxBh37Stk9pVmOVLazo0c/eG8xrjPtpNGzfPkK
	xN0mbgOCIEyn2+K/0sz4rGNMk0zdR9+E6bUN8+CpMBCg0BJ+gc3JEEQOjWimHj8+ciJMsDmAaz6
	IQdu58Bov8Ol2U34pfgnWK2Im+Pu3dwJLiDa34iDJnCr+2aLypQYoTg/qAt/BMlxFbf7CFk2OBp
	qYQNZlKs7nxOl1VcwdnRTNzSJ+QmFPfh5E84R8YnR8+1LN9NeYlR/jCixzwjj3stETVu6q/cn7v
	1CT7KeM8Fjq0Qa1tlQCJfPUQ=
X-Received: by 2002:a05:6a21:8a84:b0:3f9:ceaa:90e with SMTP id adf61e73a8af0-429e8f8dda0mr592707637.23.1797476232892;
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76c0:450::21f:e7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm4273200a12.3.2026.12.16.18.57.10
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>,
 Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Thu, 17 Dec 2026 10:57:08 +0800
Message-ID: <179747622893.10034.884584617892123141@gmail.com>
In-Reply-To:
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
 <20261206023035.36598-3-zhiqizhangg@gmail.com>
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

> This patch does not apply to the pinctrl devel branch.
>
> At this point maybe wait for v7.5-rc1 then rebase and resend?

Thanks for the heads-up. I'll wait for v7.5-rc1, then rebase onto
pinctrl devel and resend.

Best regards,
Zhiqi
