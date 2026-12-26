Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270606;
	b=vPcJnyeYEv4QGxtEa+WX6mRsyhIdU1gTSM+GsKPfo++IlfbPe09I5zmkmRnHF9twBN8s
	 zgJi9MgBV7R3gcjMFx+bKgRCMzoGbSIcsApS8bGiVvgTax+6u64+KisV+WfU/yuJnsdZI
	 1hM0Xchzma6MUG7s0APjQrx4a3ygciNMXrdfTjrl15Wd8pM+YcfYdWbHaQHZfRstkSIkH
	 Fb66WaW0Sh7gozD0KFsbfsbzvwTUBYu/97pcQj1g3h/CC1b6+ul3nRIWglvj95CARcn06
	 V6trbcIZ6pgf2sPnuWgQzJDdb7ye1H26zIs2usXkaO71Y4QCtXV/tUpn2OZ7nvlUPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
	b=d7t5iCmL5M1DPY/53LjfPmdelVMJgybE/rFvIhSDpj4jdnrdFQjbHaD8Ho2zyRw1Pwz+
	 dNAyNrDEPp9M2LOFv2ggOPPlKk4r57mDGsk17qsaMy9OfaOQ0mtywWRYW0WkKdj36eX2T
	 eKwLdVDpjmnIGKuqJIuJlq1XY2uyEPaNwM6kPsRQ0ehX5UP3kSXF5+DFlTPjqQ156hx4c
	 tz2mkWAOfNsfM8B52D7644KEwu9gk9CEcv0IK39WO3zm7TLvvAdlVMBQblkjI33WuGOg3
	 ATbLvhzdkpTQyYoH0QLDPOROp9lnvaj7F761pcSzPRZw8p43KqDWA6ww9qAFlbnn6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="H15iZ3/K";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C57606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H15iZ3/K
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2175087f8f.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270604; x=1798875404; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=H15iZ3/KMV1eQSNlglCCLc8SSZjqUDPtRhw4GmR/qNPYBjW5NyM3gf1t5+g1bAS3hr
         FSjSSqDDTrdvAIT0PGdIyWV00cACQJQSL8wpwPYEXdeqpioEDfGJ5gPpET29pQtTh4nS
         cv8Le//+RgoQVYsgSfbpObWBcibJBmTXJGuOoJDPXjSj8Ao2IV3+Z38DZv4HoEIHIpck
         aX/lLTUx5KJBdX0RGGm78GvRt+QTup6mGswlXPLApCNQi26LC+Z5sq9YnAlJWHUWRI9S
         sPNmQQMV+6UVUG+SarNXiW+uVYMWV/am7QVxoZxCkod2xGJ//J3NAY9DWC4HCOrbxu2Q
         UVyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270604; x=1798875404;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=DkT7h/tQAauEO7ayxtEX2QHyU8EkxMrSO2r4f6VK7cUsTFf4Dz0Lrxz6WQ+f+lmjaw
         8pswN/En87ItH8iiOFahkGVxkhpynyaykY9PKTM4v9MbnvDCYs3C1eP0aDX0Uu4h3Ho/
         aiR+vKbdfJCOxY1l4xcMP1+ThcEGl+iXQM8M+ZjL/LUmrggWLnZ+qDfJq9JdOmBD/yto
         k6QtEU7N8szdQkUvqm9MFgkD19Mbsz8mBg0UJpEPgdi8BORVg/UQ/VgSlhviJpC6tAXz
         /+6ZS5i+g42wZN8kWlcvIiuPo1ydbO135OU0szHlwRuy+B/P/zQP4/8VVkcM3OyqRbVK
         SyvA==
X-Forwarded-Encrypted: i=1; AL+hErHmZjbnlElMRyGqR6NST7qvjsIu/5/rhAXlLUeGrR64qShPMBRuQ9+2Auuch7Qk0p+TI67LczMaM+NL@vger.kernel.org
X-Gm-Message-State: AB4q+uHDI5J0mb1hhCYlhxqtEx6tzx/+wucGQ6H+bW+J55wYBG2JGZrE
	Nfe0RScT4JGUe5uN6xeUHOzsbjZiXfI5Pr1ZA+5zK1wXgLBJ/ZbGGxMeiJt7XxOiXNU=
X-Gm-Gg: AZFdTZcyilFdg9N1urzZ3A3WFuL5J8jndgg+tGTOs13x8vGDcrRHqULpfOkOjeON8+a
	coD9tJkP4Zno7cAYjq0jCnHNHfuEeyawwwBQbmdH69cTgITvt0fArtHbSTWOnrQ535ZmNvPnw8c
	6+kMM3GiBDMT3CbW7Ibsgvo00Fnh3+Tra3tqbnxZi/IvBPHY/XgwAY+hvBBw0VHnL2RaKQTppXr
	sxpgal5Emoz4Bw9kRmQQ9AETgb6OWCS2tEbmOoTsPa5skZ9hYvljePsq1BvvZQ5oQvsVb3LHD/v
	Rtk46KY8NJooNV+0lSt4KstAFrjCLOkvM11t/0YPQ1gNiv+xv1MuiBnOTjodOSal42J/OWPT7Gf
	ptuNHwKcEOXY5wxN07uHatbE2t+VJVhHVnIWDFG973+MP/CmByPIbZXwHCrmNERGkS9p1auYpV5
	5T5s+f3fSMUUduSSIjtWJOQWiaigEmP3k4WDmoD2Cn6T8xF+q5cLrr7wVlvSfm1GIQqL+N9YjFw
	jxAdotFuuE+ImUhBKVWBmY+8J3kGa5OEKYvECBK78XiUHtY6i3HZL1DmWQScwSHPhA9wKmi6zZw
	9xYN6trTpmTc9ZhemICDmdrZO+kcZL7WrSm3O+TrOazX2hvbj/UPJOQr0+wFYUkwn4wFCrgAzDY
	L
X-Received: by 2002:a05:6000:2305:b0:4f1:5210:8d10 with SMTP id ffacd0b85a97d-4f152108f2amr9493736f8f.17.1798270604491;
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm40686457f8f.1.2026.12.25.23.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Message-ID: <796e7bed2f9c5e241c887526f1bc05f277be5453.camel@linaro.org>
Subject: Re: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:37:34 +0000
In-Reply-To: <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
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
> diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max1704=
2.yaml
> b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> index 2d9bad1c658c..44ae3bc07844 100644
> --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> @@ -43,6 +43,15 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Resistance of rsns resistor in micro=
 Ohms (datasheet-recommended value is 10000).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Defining this property enables curre=
nt-sense functionality.
> =C2=A0
> +=C2=A0 io-channels:
> +=C2=A0=C2=A0=C2=A0 maxItems: 1
> +=C2=A0=C2=A0=C2=A0 description:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ADC channel that measures the battery's t=
hermistor, on boards that
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wire the thermistor to an ADC instead of =
the gauge.
> +
> +=C2=A0 io-channel-names:
> +=C2=A0=C2=A0=C2=A0 const: temp
> +
> =C2=A0=C2=A0 maxim,cold-temp:
> =C2=A0=C2=A0=C2=A0=C2=A0 $ref: /schemas/types.yaml#/definitions/int32
> =C2=A0=C2=A0=C2=A0=C2=A0 description:
> @@ -67,6 +76,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage threshold to report battery =
as over voltage (in mV).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Default is not to report over-voltag=
e events.
> =C2=A0
> +dependentRequired:
> +=C2=A0 io-channels: [ io-channel-names ]
> +

Adding the reverse (io-channel-names: [ io-channels ]) as well would reject
a stray io-channel-names without io-channels (similar to e.g.
maxim,max8903.yaml)

Cheers,
A.
