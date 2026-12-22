Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981452;
	b=FX4ABXckY2YnqGO9RRodfh/6fRSUAPDUWk4Z7FCha8K4tlxG7NLxCY03HEu0aqh/h49g
	 4pun0uFmgw8gI47QoHp9Z8JH4u8Ut1+Pj/HiTwCVk4pt65pzPzeXutlO4k2GfOhRFhe6/
	 /9+MVvWeRSbxsYlwnxmKlhxlQlYXE3Z8v1FPuPnaQFEXUQNSM+UxVQQAXhUCEpjydM62b
	 Itv8HZ3U23rseMXu1Hxp/lgJjd81LL5h7u007X71eSxcMDIIAH98SquAIOHgmLS8ZX/RR
	 jLY1RaWxtuLh2v0YwFsd5fnGk00LYqo8uzv1KJ2uaUC+3OWBO87SFGKQxh2yOJ8vplQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981452;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=Grln8iXMmWvm1/McSq5wulC7UXZhWYt5KmyomAFVoto=;
	b=imjJf2U4Ag7OEuVi9GWqWATeXbp0g5S8p4EXgt/ec4kSDR11CqOTHouOU8oQYF03qiZL
	 NeYiV+qs5QAdqgHPTZGw7IPIrCGAcJG8c5TH0248JCFMi1cqf93Su868i63QATDFc9QvA
	 HqOO0g7MrGB0A84zAhigBtV8tBOE0zYOElvWM/+2CBdeG0lN+ri5h8CrJMEjP4W9azqpr
	 mdPCiuHuT0nkESt4+CPsboEOKCIYV0eQtt7RkRfKRm/yFm1ngbxEKIRLZyw7HpVpEgbej
	 5qJ4phE6SjCqzjAMi52RiGW5YZDIukUihch94A2YNuVcwXYOuCsqSz4Al3EaBGsMAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=lYsAeiG5;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Mw6jmDCr;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D4D606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D4D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=lYsAeiG5;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Mw6jmDCr
DKIM-Signature: a=rsa-sha256; b=lYsAeiG5DdSCco7x9dP71wlVgHDVe6S59Dcm79n40MjSPKpQcreQPGrFXvCBk368xxjx0jE7T7ks5zhxxcsjKGJn7hXRfmNzFzW3MlekDqFXGL22YPXY1oCjy2oBSywKPn6hYqfD1HL6A9trpAyGLm7qASp+5Knz/C/NVoVjkNMQHF8VyrE7Oa4diok/SZEjHAt+kkevr6rNIIfesZ9XYCkwPG07IUyWQKqe1Ae1OxEMkQjN+Uc6b8IcKWqNnPkCWIhnJo0qyoKajJbsxMHNnDKP0pcoelhnfWDTsMFNh1vautI9KT+DjhGO+XqUYpC4j7uAiI5D/amW59jPQKaI9A==; s=purelymail3; d=jakkapong.dev; v=1; bh=sNxWVm3fpIAfRW6i4z8sBdDELX69z72XnQya5L8sDwc=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=Mw6jmDCruNWcSeIKeWstx6NTDQAJbcQSyDoajJTPtRRKXi2W+k89UBgIV4uzERwU5C7Qu8PFk0kKKwzFZaiZhvHZw2tRDl28uVCfNpYTFLAbey03KK4Mh9xNdsmVR4/eE+ueb5BhDsPhs+r85ryHZ/SN+nJ7igJovRVpEGE/pyIeo2+1JbRWhlE/xdhTLP6BK2PkwVO305YIpl521QeI/BGV9SwOP4ZKMkO/I/NF+7PX3uZVPeK3vL03VGNwO1hvnXK7bMAPvr1IvezG7eG/iYSScbbEpT98xu3wqxzwFpstkKCwI4hidin8cmVbOSfBX2bMtqNVAP/f/QRgYGJLIA==; s=purelymail3; d=purelymail.com; v=1; bh=sNxWVm3fpIAfRW6i4z8sBdDELX69z72XnQya5L8sDwc=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 553645339;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 23:17:13 +0000 (UTC)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 06:17:08 +0700
Message-Id: <DNRN81GWGNVC.3BX75KMD1GYPF@jakkapong.dev>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: iio: magnetometer: Add Bosch BMM350
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <cover.1797947225.git.me@jakkapong.dev>
 <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
 <179795444483.221401.1012248411714220111.b4-reply@b4>
In-Reply-To: <179795444483.221401.1012248411714220111.b4-reply@b4>

On Tue Dec 22, 2026 at 10:47 PM +07, Krzysztof Kozlowski wrote:
> On 2026-12-22 21:04 +0700, Jakkapong Saksrisuwan wrote:
>> Add a devicetree binding for the Bosch BMM350, a three-axis magnetometer
>> with an I2C interface. The chip needs a VDD and a VDDIO supply, and has =
one
>> interrupt pin that signals data ready.
>>=20
>> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/download=
s/datasheets/bst-bmm350-ds001.pdf
>> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
>> ---
>>=20
>> Notes:
>>     AI assistance: a local model (nemochonk-nano, run through the pi age=
nt)
>>     wrote the first draft of the binding. Claude reviewed it, added the
>>     interrupts property and the supplies, and drafted the commit message=
.
>>     The author review logics and refactoring for readability.
>
>
> Speaking about this in third person means Claude wrote it, not you. If
> you cannot even review such trivial sentence, I don't believe you
> reviewed anything else.
>
> So LLM slop?
>
A fair push back.
I find first person writing to be awfully casual in comparison to
passive voice. I'll keep that in mind for future patches.

>> +  compatible:
>> +    const: bosch,bmm350
>> +
>> +  reg:
>> +    enum: [0x14, 0x15]
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +    description: Interrupt pin (INT), which signals that new data is re=
ady
>> +
>> +  vdd-supply:
>> +    description: Main analog and digital supply (VDD)
>> +
>> +  vddio-supply:
>> +    description: Digital interface supply (VDDIO)a
>
> Looks incomplete... and duplicating existing bosch bindings. Why this
> cannot be part of bmc150 for example?
>

I guess the overly stict address reg can be dropped, as Jonathan
mentioned it would also allow for a fallback in the future and everything e=
lse
should fit with bmc150.

What I see extra in bmc150 is the mount-matrix and additionalProperties,
should there be more field?

>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - vdd-supply
>> +  - vddio-supply
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    i2c {
>> +        #address-cells =3D <1>;
>> +        #size-cells =3D <0>;
>> +
>> +        magnetometer@14 {
>> +            compatible =3D "bosch,bmm350";
>> +            reg =3D <0x14>;
>> +            interrupt-parent =3D <&gpio1>;
>> +            interrupts =3D <4 IRQ_TYPE_EDGE_RISING>;
>> +            vdd-supply =3D <&vdd>;
>> +            vddio-supply =3D <&vddio>;
>> +        };
>> +    };
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index db097828036f9..ff1ab117b02ef 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -4953,6 +4953,13 @@ S:	Maintained
>>  F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
>>  F:	drivers/iio/imu/bmi323/
>> =20
>> +BOSCH SENSORTEC BMM350 MAGNETOMETER DRIVER
>> +M:	Jakkapong Saksrisuwan <me@jakkapong.dev>
>
>> +L:	linux-iio@vger.kernel.org
>
> Drop
Noted

>
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
>> +F:	drivers/iio/magnetometer/bmm350.c
>
> No such file?
File come with patch 2/2, will move the entry to patch 2 in v2.
For yaml, it will be merged with bmc150 for v2.

--=20
Best regards,
Jakkapong Saksrisuwan

