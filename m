Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082926;
	b=kbRw7l8VtEpKCFgUiveNZW/xUWZ7Ujvj730EAxrV9KQoDCRe43Y7g7z6vxnsVFgyy4fg
	 9NVM4SW6tQf0uFR46sMX/A30VcGc1Je4ySvQRSw4AoU/6ZqRB3ozePZjPTd40xfMowfZR
	 ls5HNDNVpqyph8a7g2mMzgNQUh1TJtfVSwHk/z6eetRjJ3g7o43YVkBJVRaAxHhxOK4qc
	 qa2TbSa1oqt+YjcukDFQ61KV42qTHjjeH4UZOafT/pKpUfAQ6Q9hxzshLJSN3lmlZqs+1
	 mqakDhPTpzauYdBTBgEE1Rj8T0X3mfeSVy/jSJGgbdbIZo+wUhreoj/4iAPWodav5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
	b=bRNOFQTaiNSa4+0glL4C5HAiVzGcdfx6CMKoTKG1QPqwVwdpJsX7XMcC1sV1s3mIJkBF
	 nizUwt3W5gIBvmDxDxyrT8jagC72dGSsVz36NVpTbT+3Eu7ZudPWF99Gr8gWLbPCLfsDh
	 2wlB0uHC0jgX0fbmHRl7ekKcfxjwPamKTm98Qbrxdi1ehvfbYOeOk2InMWoPE/sic6dTK
	 Ja1V8aQ2cQ7Nlsf3iFqsXnYbjNzyozIcDnnduqxdbI/Mv8JziWLd370UIMLNxxemlbd+0
	 JyGNykWxi1OGq5PprgiSZj2+Uteds/l60BR6HPxUoNe02+MHmyPYSS4mjKCvnnQoiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32VgRhS;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336B0606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336B0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32VgRhS
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8633b750a12so4985238a34.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082925; x=1796687725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=Y32VgRhSuMgf0vv3PzVdAkBh4qZxyuqSnb38NrATIy2o7YdQqMmyq5jY2d7Hj/J9bk
         KwBoyqrSiyaBwV/gwmP9aJO+ieGzTUEsi/g/xa31y4jvP5H7A77hrFAfxoNc9mwb5Z6T
         YrGSADIb9rE7OHivWJxliAfg/3vN6rtXRAcl5ojVtOulVqJ8y9TccqAy4/ktTmVmebhF
         sTvGhFn7Vl11zpyMWS4+ijthOODfRHeTuqOHEhq90yVEcssQjsn416qFC6Ri0lvqlUqb
         IBjS/kb88XBQuc6Nn2gCn4wJxoiWy2HP+a7VIx6EihNJ7/GD7YZCwwRX8kwpGsFS6+B9
         TgUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082925; x=1796687725;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=t/R7A96dVH5eB7Ig+WCa0/w0QbMl7y3CQCUvaopZGTFnE3nlebQ737Hqy/1s5UK5ZQ
         v7By1N6/YtastRtyeGbsGj5crO4na6oU3lI/DVaiJ6FTHMjl+4Zk5+luRCZeRm9Qr73K
         T9GyaQDv6+9LL+I7BRxeAm1wf/Dr3cXfc/6Zzu8DxkkWohEsmPc9wDR2askZ6BuoQ9ui
         H6X9gFjX4Zb6Ngfn+q8ivilXKfIb3LCRFKUJSpzkc897f6lmJn47PgbEeJXvOKoh1nCJ
         fpXIQpemz/dL9gm4zbFZqEFeSW0RAhKLQVzLV8LLByuoomjlDEmJu765fKwTSUlZzOEC
         CZcQ==
X-Forwarded-Encrypted: i=1; AL+hErFAQgP0B/n36X6uwYo7xuvww8iLMehs3HVAP9IZZq2fK5xWE6Bq4KOZVRqZhfqhydTQNayQLDWzimW1@vger.kernel.org
X-Gm-Message-State: APuU4Z/0JXknmO8rrQTTNtJ2DGkMiwvJ1YzXRAgVekYRs8ryioPWiCHZ
	LxXLpf0ecE/V2GiwIZZbU1uxEjH//iOowjNf/uYfO/+mxaXWpoeNBF4w
X-Gm-Gg: AZFdTZfOKmWxPg4HINeztrLBegnBWs1h62Ge8C0DPdwE8BA9zJX+/Yf6FxO2M7OvE2P
	iA7RZ+k3k+orfeoojlLuf52D5MCwXxGBUrE9wvPMJSkDnUzDrgfnSiq9hi3IplDockwusZH8JTD
	il/6ogCF4Fiyz2Oqiub0HVOz64vX814lNCE5z16/v2yJXp/LPFTO0yFDhVNMuNcyv6gpFJPzPLq
	mJsTVV1QbB1pGvNkveyUv2BMwxa8WoqPbf4QoQZT75n6M90s2ymDGbm1SX46vF6LUeWXoo2TjOM
	GgV26WiF6ShPoe/Nb8FMULYybsjPRvHzrafpcVbMRE1GG+PBUd5tS09L7zgbKE7qt2oeLU0Wtl7
	ECX5xpfR0dBPsnfA9hoxcf6mZoeYfozrtiVag99yFmxZWeIvveFosLuK2u6jouzIzJWiq78BIaN
	I5vdd4A60Jv5OZ7hIPhR4RzaEuJhPn5zQVz5cEcL7DxtK2+jlff2sKku/MuOzvFcMEwqPFQ1I8s
	JuQLB97PuRurXMGSn+fWFAIxIF63p+VY9BFunKW6CyqfYWiuXw0PuYAS43XDm69hu0djrB6aGtV
	RxHyhdSmMiEWDYE6redUz97GKYiqGDQz/F7IPTgsO6C7lRVj5+TSGzDeHFFe5AlAA/HdHRY5wqH
	8bhDx
X-Received: by 2002:a05:6830:2709:b0:845:156f:58b1 with SMTP id 46e09a7af769-86315a2d8bbmr35501184a34.24.1796082924987;
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm24144680a34.10.2026.11.30.15.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: dockseed@proton.me
Cc: Daniel Golle <daniel@makrotopia.org>,
	andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Mon, 30 Nov 2026 18:55:22 -0500
Message-ID: <20261130-a733-dt-v6-08-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org> <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Enzo, the mmc2 node in v6 has no max-frequency. sunxi-mmc sets f_max
> to 52 MHz before mmc_of_parse(), in linux-next as in our tree. On our
> kernel, with the same group but without max-frequency, the eMMC ran
> at a 50 MHz card clock in HS400ES and HS200, with the same data
> result; with max-frequency = <200000000> it ran at 200 MHz.

v7 leaves max-frequency out. No board in this series enables mmc2,
so a higher limit could not be tested here. Without max-frequency or
HS200 caps, the controller stays at the driver's 52 MHz limit.

The board patch that first enables an eMMC should set max-frequency
and the speed-mode properties together, tested with mainline
sunxi-mmc, which masks HS400 today.

> Not every A7S comes with the eMMC fitted; one of ours has it, so we
> can test the mmc2 node of the next version on it.

Thanks for the offer. v7 keeps &mmc2 disabled and only adds PC0/PC1,
so testing it there needs &mmc2 enabled locally on the eMMC board.
I'll Cc you on v7.

Enzo
