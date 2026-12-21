Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849163;
	b=If7rH4iwIBV+oa3xZLT64ohpeTRsvbubDtUsc24WnfQwfdnItyeTEHBNi+SsAncEzCGE
	 diFK0huV0z9ldOyYKJEnDeOzbzbioBaJTf35BMy3CSKsasAEe89eks885Cq6DHD1Y9xxF
	 rWjFJs9StvNYo1xCkPqkWqfuD6nSm8E0tMrKmLIKOx4yAonSGPw5BoHRUxRtbfV7gUxjQ
	 T6UOhtZRRRLEyvfx95lRFCqlx+rq7J8lQQeLn6Yh0nDs8wMPbEKhBk5H2xmiIQLqr6rXT
	 leAL183uT5rrGrWhbfcxr4jClx01ODe71jqvD/H//Fi7v7D/M062Ff73033RasjMQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
	b=YeM3jxLjr4mDOvr5qPxUkYGR2Zc8fKQaI7dmvsr2SSVj/xVi3a/D+MAWMedR5szJm3FJ
	 b/8Lr0vxgMsj2qjLKaXvt8ZS+B1fMEHveukoxEU+IwJbUyZSEMgM3eBAAYfYfeAUFP3GR
	 /Kr1q6FquYm3TBkN6oF8ldvh1M8QdnaJpduS5VVVtUAOaVllDIwctzUE3MUAEyzKBh1uz
	 /GCMFJA8IzBQjcn8hxOgIIQLylnISvbiFTweM15Xut32nkJCeag7Vmwg9R522WtywXGm/
	 GKvlucpIonMOQaSj3DdvI3jeSEVUjcGd5dW+iZrennZPcUNHxSTocH8StR49uTeL8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C016606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C016606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so29817505e9.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797849161; x=1798453961; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=ADmAyZKvtNtd3OcDwzM4oh0M8S3wcSBFuIt8nyI2QMT1Tu4E8csQIVZxnSBrf1pZg0
         mFCS1oFde48zUr1CuzipC0CLkT3eEjkmFm5FchXF0cV6nc78YEmhYqZj2DtRB/Th8G1v
         VRqtzf6rQb3q1GfSDmiWvTN+IDb2R5un7t0/oQo6GIrxbtcJaNlh9NI3BDyjNhK1pbAF
         lCBATGKi+Uxxuat9OywXN2p4NUU+yIo2PEpG2bMYHe7Vwp/GSPZQQZUT8+/cexVBU6MM
         iYWFXv+ReZh5kw2+Q1jHg3E7VHjcXeWY1E5UM7sb7SaQ4a4H/x7No+zVvjiarSJ5j4Fb
         vung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849161; x=1798453961;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=k1CJizCldYmviXa0UvFVJcWTflYQ+1GwLEML83RNprA1DNSRF4KxKanNmvXTA4IUYo
         X7bxsquHmYLcnAjzBTVKQfPWQLvSJ4tzp0vdl47ZldnnapclGJ0NxnVO2VcXBXnOReIa
         VcO+gxSZ3SQl6U0mKOnXqy1WXhOmGS3utmZCfvPQS5i1qhz7wR04+Prz0puin4K0rdNH
         cP7Zr9XWi03JLoZRyTrTq2N+tJG+x91NqZI9K5NYEgzNk1diR0DvzEDGJFrBjO+KWMEj
         2ZOK0Xbfq/ujBDtKDZGDf3LTuadPlWQ0N+a2MPeAIUXpXJl4+k2R8LCBEDy78hzKmI54
         4LIQ==
X-Forwarded-Encrypted: i=1; AL+hErGbj3G/EI+kwHA1pKtSFx49d/ELvY/zNkAitWHxNGdlJt8YKP639oTX31lyqMdb4G6g6tfsSUroUHD7@vger.kernel.org
X-Gm-Message-State: AB4q+uFucDd382wnLa1KsO6Qwcz6C1pxgCvPDW5o6FZZ8IHtLH+Y2oW6
	G7Fhtxe1UJ3JiNikB8XJwrvH+kuwE1+bTIT4bwZg/1bE8R2Twsnv1H6je4iFpm6jcao=
X-Gm-Gg: AZFdTZdFaMXQMSEBpZkbwe28q1xT1nrydGsYgwImyh1teDDJr51Hyh7sNcMF3A8qyHz
	sOw/YHdNTzWTVE+lOtEIT1g+5x0l2EPnc02qO6KKtGlVQLfhKpJWOM0gkmGYy1Xy7/lcaINn9sk
	LCDXY3oC2oYivHH27seaj2fbDaDLfBhEG5xbADnP42lrBFy4yCaPPlk4SD6tCLKJHJNWsZ72g9R
	ZppUK0HkI5VB0XTjNGSdX+/Gb8KIzuHauXs3B+VH20h/yFY0dTpNFHO7qQRwSt1SIrmFgqzK8wy
	7mBIHEurNE/Cn1Eb52oJgPyttuvKOTUOvtaCr3+ykOl0bVY4p/aWpiYslymXzwiULtkN1FCUZlW
	Fv3gpA4sbcJmfU/sAKBjBAdPl7LR+5nxrYKor0rVXfPKRP1duK8cEmMhiDzhU0N1FelMEMZfC+P
	5YALARPdCfsfMvUo86+WuMqiWw68bYJ7Bo3KF/h72N/9d7LFPOZQaur8FxT2iZ3sKHFwufc144q
	UpdMcblyIwgYNPmDl7B+vdJD7TPkjhtqw1+H5M8XFB8EkJiQgNWEf/6TYpDyaaVuWZg1GjNMaqH
	YKQLvnUhpel82sW6HwK+47Ozb4KODPr7ireQj8hJip3bbx94eYMTO7w=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr82235845e9.12.1797849161470;
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm183187185e9.0.2026.12.21.02.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Message-ID: <62ea66062d92e43b92db6f3c3c7fb1b2f4b442dc.camel@linaro.org>
Subject: Re: [PATCH 3/5] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:33:27 +0000
In-Reply-To: <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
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

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
> =C2=A0=09=09do_div(data64, chip->r_sns);
> =C2=A0=09=09val->intval =3D data64;
> =C2=A0=09=09break;
> +=09case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +=09=09/* Age is a percentage, 1/256 % per LSB. */
> +=09=09ret =3D regmap_read(map, MAX17042_Age, &data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09val->intval =3D data >> 8;
> +=09=09break;

Correct for MAX77759, too, but like sashiko also noted, this needs to be
clamped to [0...100]

Cheers,
Andre'
