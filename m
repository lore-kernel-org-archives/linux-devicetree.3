Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364770;
	b=hUuop1GKZ7OER32WSkHQ7v9Gzbd8tZHrKW4Tmc8LVV3o5yrtd7YznAWKKkdKaxlujcrQ
	 Hdo8X3GRDjG7isnhnStLAZ3gNlZM1Wa7iZC3SM5MlsOYc/p7o5h0UB9ZvHQ7ONZxtkH+i
	 M/N82tMxvdqp/lSUHI0YHgtLmrIt+Triaxt15ERhOepShiyTgkDoHaaxHc1JrTlSQlk0F
	 PMzx4Wav6RWmvNf81b5bhJX8DMtDACpsGdRYTF6QwpvecWmdv0SR75iutqazo1Q543pvF
	 C7dSwkaT7AzwGimw5Hgpw1Keonxvkk6odJ4Jl+nEtFxBQ+YDR5Za80ACoOc961QDDTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
	b=qCNI+9k0bi4Q2bM3uKWympMqNMQrJtsiTU4eYGgT9AytplFfDWrGv4wkFNj/ssZMPMW8
	 f9FvlXd+7q9prZlPSlmxZ3qeyvpRf8c9CsufThkkQgyA6cEr9xQskc8vUaG6PgJD8P2cP
	 XPTrnVjmXH1JKhoIQFtUmbpvoMhrXkdnSrJNNY/5xYZLnqJVER0fPPK1ohRDXMaJSrd84
	 glAx359v09DCdOSbc5BtA+V5cjdu7JyBq9itcrE4lLlruhu9bJZNl1sJu/q5Wt59/gZgk
	 mjd9AtKxs7Iafda02GHo4Dspx1VLPZoo4ByaHR1RKWvY3wncw9qtPVLSpgern+Dpdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9FA606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41744245e9.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364767; x=1798969567; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=U5L2W3wdH78Z/d27vyOkDZD+1PYl6BhNJgYj315baLRPMZkAsOfXBcVXJiMZB3CQfl
         gRaxxfWPNzh8Q+Dx7A5g6yK9c8hup4n/yoG3nAE745oYtlGR03mYiv6gYBUwn/2gcFoM
         Xbnwa2+6G6mFkTH2Q+Iz2hzmym04AE7zsKsJkknWG+hcU6Yqyy26CZYGsLDTMmYoR4RN
         nOBicJnyDTGodykSIcetpgo+xOMjCFM38ZLkUgDXbIBN67he8G+VfSOsXVpkhH3L5fmp
         9KWnggbigxHSb56ASs1QqBD8U9AWututTyajcwkTAgrsKpLwRaNWHd1S4NyUCQY5FBlY
         A9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364767; x=1798969567;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=Ym6WsMRIT3cTuzLmhrLC8dKdEb3hcSx4AJcGFOLaKCbJuNQxp1mc1uubWVv7Y1po6Y
         XaLKKNLvv4cp/E2K/nrkUYAVhA070aZTw9sx3Y6i0q0yobxXhhMcN6XhcnPX2PQjc1br
         rYUhow2A4hNqvEIV4+UbStPCn9eGszAFGB5udTNwT5V6Oi7F0GOI6xX4yAED6cRYEdd4
         HrOnFeg99yi4iR8X+8zviMv83FivCdt6q6Jr7yhax3ZZqLxBRqFezNz6vc8sMSpKkWmZ
         HizN+t4FSSfbei4nibWdzhDqU4f0i7xbKczqZV/v6Tkq8iPo6fH42XuCnIh6lCku+wmO
         AN2A==
X-Forwarded-Encrypted: i=1; AL+hErEUK2RnOOUWsCrOefaKdPqnVk454jaIZNxFqjOheld7FHTOBRd6PzTG3zEqG7U9fiNEuEijt9U6SOHB@vger.kernel.org
X-Gm-Message-State: AB4q+uE16SNxQ4sLA1J5v0QyPhHfx701Sh6aLqg3uXTCeVrAslftWz+9
	9vOU6qsiTLRzgsg/38RSijQQaf5hS0AgY18LoLdUmoo8TxnUqNaVWDq98sfOGpT2uVQ=
X-Gm-Gg: AZFdTZcJ5Lv9liUueVAjjpMTIsmp77Cwy92xzuGxiznZm1ELeS5qcsmhImbYJU5MtJO
	u+YjlRdLy/3BTEtf/qL5DwhrSV77aSgcRGbvQ9/OXEW2RfVdsx0giCVGAoGmgn/6Pz2fXC5alRi
	G4ocP1pAfrcK29cDe2lEUpzw1f3u3sNclq+VJ0MYvkzUaS416bEbpW6CrsJF3+BTRfo5bJRIBZS
	oDH9/XiHUe+RXL99AuwNjtGe9VW4K4V5J3FjQJcZJ+HBW5y0/T6Fg3Oz+F19touote8zph9OYaB
	dQecWNqttgRCXBbgk0epwRN82/oKyoExnQCKJPf8AHEvL+QRj8CVFC6A2WpY5cpqo/qX9J0cgJ1
	CNuYuMV4R1GdPvW353fsUK0SSpBfAMUYPMnQcagXNL6yMii0/sfm3/bcgA9CFoAph+kYlmfqhDc
	SmgZ0ETIa8YwNGDEeWCvVlD+a+PUfKYI1mMrH8PX2eYTWENQvFJFb614ocICalbe/G/udxTGQJU
	UZT6IDao8cEjYeL5CVJMFzTKSuoyOtfJycZh8txFu7svqXwq2qUzTyrqTrezqM6RotFT1gaxRQ6
	F8XxQGYuS8cC9Kp9RmxxqBULbCK/ooDc+Rp4QFvoYC1GzFvdxsqZtJA=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr273173135e9.21.1798364767630;
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm704189235e9.3.2026.12.27.01.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Message-ID: <a87ffbd9e82d98dccd24bf26961645829ec15846.camel@linaro.org>
Subject: Re: [PATCH v5 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:46:56 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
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

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> The S2MPB02 companion PMIC shares its I2C address between the
> regulators and a flash controller. Match it in the Samsung I2C
> transport and limit accesses to the common register range through
> LDO_DSCH3. As on S2MPS11 the revision register is at offset zero.
>=20
> Add a regmap_irq_chip for S2MPB02 in sec-irq.c so that, when
> interrupts is present in DT, all eight bits of INT1M (0x02) are
> masked at probe while future child drivers can consume the domain.
> Cover the documented IRLED_END source (bit 5) and group the seven
> undocumented bits under an explicit 8-bit _UNUSED mask matching the
> S2MPG10/S2MPG11 convention. INT1 (0x01) is clear-on-read in
> Samsung's vendor driver, so omit ack_base, set .init_ack_masked =3D true
> to perform an initial status read during probe, mark INT1 precious,
> and keep INT1M non-volatile under REGCACHE_FLAT_S so incidental reads
> do not clear pending status or trigger zero-initialized cache warnings.
> When interrupts is absent in DT, sec_irq_init() still returns NULL.
>=20
> Define the register offsets, regulator bitfield masks and regulator
> IDs shared with the regulator driver in
> include/linux/mfd/samsung/s2mpb02.h.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/mfd/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0drivers/mfd/sec-common.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++++
> =C2=A0drivers/mfd/sec-i2c.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++
> =C2=A0drivers/mfd/sec-irq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 20 ++++++++++++
> =C2=A0include/linux/mfd/samsung/core.h=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0include/linux/mfd/samsung/irq.h=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++=
+
> =C2=A0include/linux/mfd/samsung/s2mpb02.h | 65 ++++++++++++++++++++++++++=
+++++++++++
> =C2=A07 files changed, 139 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
