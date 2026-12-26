Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270292;
	b=oVw4O1hRuDQEWeawlsbEhA0mQ+rXJb9F97Q6zZGbc2U/gQb/xj4YAFSq5o50tH5Me4CM
	 1nmr6JyZ7Ou/q4tEEr8oRrdZy3/UvbzPTp9a5Owd+IUrne7lLHlQzKs92UmEFUSQc0dWd
	 YSBJ/W4TTXnB2NXTC/QEkrmquA+D7LwZ+b0WT3PTQVIEYvBmNSDPFfBQfw8okHEH9GBWL
	 NmnFcbHmBY3l6GmCxQNzlkAzzMJZtEGK86RKhIuRS+chjJthiOzlmnpGGvMroRHzI/k1g
	 iq+IKYfXtfLnbGQ70RP5hc6EDHkhd+xRaC8d/hw3Ujtxed7BGdCumz42CZbBRsuq9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
	b=a/wUiwVixxCJ6KwZ5/QFBR6h2IejRNQ6JQbOcBIkdexnTJDSrmMIBs0fjNpNU/Lyp1kg
	 xCQlY3AdEFwl7GsYhmUm8wj+y8rJsapTJopFh4pS03ywDxiX1oeWctZpIiA2ESH6m4WyR
	 FK2o/C5kfW7BJwa6m0w12pr5yuMs2HZtEZvoGUP6940F1+vaouvj5zW70sMrRFx0dzGln
	 E2kKPp1adyegC5xd7SKRT/PVKGlRxD9Hm6xgey7p81PKq3hhlLVe08x0AGKbPNc0X2J4n
	 +nfuSyDe2YvV1uPmwsjSptJoU715BsDeg3eugmdrgZpvV+IeVfuPNclGcbfel5Vp0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B9D606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3081073f8f.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270290; x=1798875090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=xxK6A1WdvxDnzDiaOM5jN071+cd7j4AMcOcwN8MESVSOkjslzrurH8tKMj0/EVsFpz
         uBb2W6Pelg+nHDsC4B/7JA/XBKgBYV4olhPx6D3r2cfgkPsXGyuvDnJR2AMl1FkAdgWq
         c9uSK/xpwgYxPDKZDtkuZqBpvcYamLnZaqqPECHfF3qWjwSBg2RFpzBkihZAfAdD3slv
         eJBvRO7eWS0Fto4EYuiOq8P651D2C33XnxDNP7dCXHO7KjyR7xqmx+Ysn/sdmwAZiq73
         5B5HJs/sBsPOHE7yrPvRiJ3pgR3sgjyEAGNDhoDvFPpQ7kM45HEz0j/pjv43wnpOMUaN
         wVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270290; x=1798875090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=dEzisw1r1aX2lrF5HPGk3nLhQ02aivGwiB+vcwH9GW8BMFXu4O0XwiBWQHhJG5gVLt
         02avf53BpvulPCf8jRDLdQ+xxKYZXacG7DAvaWBfPIjADfrH14wRnpRH4QR5a5lA5Fbg
         sOQpq3sYJdUkh1iRi+O07sn/JYy1carR4gwYmfs64yVNGXSzyxyy5fdHSFSANquJLM1W
         VFlFRdGdQLjC0i0EiUWld06LytJ3tQYQu/SPs/ePKPn2AIeVvWRQWdV2eiXtLEWLa5pD
         iNaGt5fa/qKSLHar/ZBO/geuVMcKAkqLzCsueHd7NShjd7AbLFNqwSpGbpwFEvl3Y11L
         84Qw==
X-Forwarded-Encrypted: i=1; AL+hErEwa8kU1ANs4tfJc32R803cu3runMuB+BWXr8+F3a/rMI00EntiYYAr9L4ifyZFP+jilqlpeC+RVbNO@vger.kernel.org
X-Gm-Message-State: AB4q+uFf3JR7FwU1YQlOHOj+n0hjW3JvtufSkNAe+P+1pPXjLbHser0K
	au04by50e51FWy5U4D6c6Yab1Do3hqwJY9rbJWoYr8TAMkGe3vIIhM3zt6CWHwAnEG4=
X-Gm-Gg: AZFdTZflonQ9Rzx+/eW9QQvGMkxFEUQPgT1gxKkz3A7z20uNhy1APZzH3ZS7ZaI8CZF
	TXGO/RX02Q+ceca8JkXNDsF40Pm6veDyECVtXvbD7S8kRGLXQ2PhLnR8gOQhu9/yuR+X8FwaAMW
	vZuFpDoX+LPuIAoVX8uv8K9RyobFrpD3LR+P0tOfQXbq6810tZVkQBIr7g5JYtS1CVD5FfRgO64
	K44rfr92DV3feEGRcCSHuyf4eBA7WQ4aAyk9xF4QdxbE/t4USydcF+KSMXuADctMMTG0He1YObO
	UIJ3Rayx2aMIaRo+HVfVK3m0Cw9MVgL5tDaVZXAUVc2BArutzXpPUyZNrFpuNUr+55ZBzmtO7BS
	CvuwMr+NBHe/L8W+nkIzBKrlRjSe6k+SG3Ri60EE1m7t6uuslhDjmFd8NtCewU5oGyQPF2yUiVc
	ytn6JcFZK9GSU8ltAoKhNBpZRESkiAn0ofMR6wQwIfkiq7qs+54Tg8VezV9TVp4r2lBQc/zPiP5
	JnXCns9Grts9O6dMgahJCTz5LsQLyJTQH4cfuFeo5CWiaGzB7H08+1mrifu89ArFW+6g9hVdDnF
	Mbjxl72XnWAq7P8F60KzJHTtb13KaJqBdFZtftRdMqkfJLRUBjTw304=
X-Received: by 2002:a5d:64c8:0:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f1580e47f1mr6349714f8f.11.1798270290362;
        Fri, 25 Dec 2026 23:31:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm21759083f8f.36.2026.12.25.23.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:29 -0800 (PST)
Message-ID: <a5187baae012826e93ce998fe01f6ab03e67d6a0.camel@linaro.org>
Subject: Re: [PATCH v2 2/6] power: supply: max17042_battery: Report
 cycle_count in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:32:18 +0000
In-Reply-To: <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>=20
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>=20
> Report the register divided by 100. A pack with less than one full
> cycle reads 0. The MAX77759's gauge counts its Cycles register the
> same way.
>=20
> Fixes: 086ef502c202 ("power_supply: MAX17042: Support additional properti=
es")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
