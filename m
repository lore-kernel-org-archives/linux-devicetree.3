Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507182;
	b=m1CYyy7ynTyEpsvNrxlIXaWVo5CPWkCgiRhB7JIqvZ/piXkYd+asLfbPC6Vap9s1uuFt
	 ev35PPA+LJ6jJULF35N8CZf5EX6IUGxCmM8Qzlqej9ceu7+VDE0MdAhCkNjzPsm7MPCE4
	 pHbZmc+WTBOsj0GMhdXLk9mDCj+ILws8cGOCbnuFjN186av5rw19MecZVXEMx/lBmZev3
	 D0lftCU5UO8ftJ/2Q5/GHLKsK7f9YVd8sod57lhrz05WUgBgi5weJI6Fm5y+Bg9nQxDAP
	 jsYiCQkQNGKsq9MgmoWOLGlkRqzhlMRxO8nAsbOpCON0/g+Dt/KbGE9Yf2/3xTPN+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
	b=KBCTnIJEECIvkW+mDJZzjZM+aCUbDjNF9/IJ+9ny7qkT7hCHHzDeYlvDveMPbY9i5WBk
	 N2Sfc9+rqZ+w5Q8QJ+1YaRk2ZlprtdF8dBTVwWWO+ahdLKRU0DIzNd0TF/P0NJVc2ilI/
	 FPNnS5I6Thvp08XrJlEhPjudL01Y0liT2ZnRiI8S59RFjpO/5K7FZH+HxKp+LBQrdfZkp
	 Z8Vb/0yPOVGT4SpOaQJHLcJG5PUFxg0i35rYkhGzgFLZCym4Fv5pyhr8eS0aMLfCwSHy9
	 F8BVtOy+5R0TGKwhbaTLlLLPyeM20x7jvCniKKNHvPI6s6eGZgbfDQh3EpIwueduBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B153606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B153606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so434427f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507180; x=1798111980; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=icB5v81HHDLgXL0X+dbdfoiFk7zafyE54tKlQsL++36UvChZ9w4wNemXX54sFdKV+N
         N5ZJGU6/EDK+T4ep8OF49aILXoqIrMtAKc2ceBE0MOZzrSWm2/R+WZjY+le2yED0E1K9
         LJPLQa880peirHAze/jPOGezyGRrCPaL7XWfTasrIyWxouNsc2QmHhHFiM1IZU5ZDlm8
         1uDr0zqWXFBzpU8m+6w4neUWcuh4Oy7vatDzm3RspFDyhi3YLr7j0LaQ3Y5m3IM0B40U
         s1/D0075PeA6O0zARu1nTY+9X/Wrv/jYIeJH6L1sNp37ENoJSH0DwfD9RkLiHsYa4nwH
         D0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507180; x=1798111980;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=XdUbqaDAewJ7fRLemXKPdZdBqSgVFUW8zjb9AalmwKkTsmW+8RD6juaLvRiEHf7Vkn
         oDosuNk4nqvYEOp+3p3K6lc7mICpYcQo7d7ZyLj2U622ntG/y69IXjGYkusqziagPBG8
         qGf069YHY9Qc1LqYCz7JcJS+vqYc/VYuT94MaX8hBZi6GgHueQREhsgMWrSGo2i5QsBe
         tvBWsqoMPAS2BR2S0CehMU7Vtv63R6up3ykLVWrP5sAAZDoM8Fc+8IJPNmsEoXvmCaz7
         hHI/P7sPvydccLIP/29YSl9OHZNwn0D3uSaSTzmWSh7oFRs865gy51wbiLXhHpA7nWCA
         QUzA==
X-Forwarded-Encrypted: i=1; AL+hErEvB3+iK0R2d2TBA7pnadxkOaz49ZzouM3HntSeKGXpHMn4S5cltMwA/iGcwLVhEsU5V4CTg/mh4eS9@vger.kernel.org
X-Gm-Message-State: AB4q+uFS8WBVIOJAN4wMj7boQiNdbze2PAGVVWJC3Z04V5gjk4u2/ntO
	B220uUUz15XMlTpf1hwRqLmbSR6CeJuAiPqXr2Usm5HErq/BvfFZt/Wz+tADRpG0mvk=
X-Gm-Gg: AZFdTZei0g91ofH7wctUfHu2uAYJF/9UYJnCMw5N9j3A8csVDEe/K6TEdaUFE62T3cG
	/sptyw1KpP2sPPLjmETPydnq0kZXaunp2wwGf2uWjav14mqd9lunVSjHIymIcjn6Wf9xHCDVyU8
	9olh9zjry8IWoxgoxK5vwj+FIKq7s6oMJ9XMW4VaR7uD7F0adkXxzuIpxSYvXmR7O0nlKwde8f7
	mnY7AWrRCwo/0W3XQPoxRIj7A5ri8YHrDDJKoy22U5b2ZR7fBshS3IBgsoPZR4rfa4CDjY4iVbV
	CND9USIch6B5FYUVU//H0Px7qqtX8a+FLKB/n5vHhMws57MBgUgFGFJKprrciM7YDDQUwfxiF1T
	Cfa9WGkoTRt+gY0XjEirFFPcau90zmQR5keXtjiOagQnrAON2WvxjlOtfbO0KOr7GdoLCRM8C+7
	iltYucP/Utl0wDCxu1FlshKnfQN8xQSn+a4n7XyJRarxTJI5yFExDBukXiXM+xHvz2qQvz3TzQP
	TDhm+FvEP4Z7ivlrEmzaqclORPLSEyz+JFYsjFFEex/KZlyiDAkz8Q/HwgTJH7xCMMhCA6DqnO0
	D49lv7CZMAQA21dfXo1kgjQj7fjdq78MaMdeQSPnDn0InIi0eHheHrsHoYJNy3RF2k+kKNavNAg
	cVg==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre
