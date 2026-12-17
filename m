Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466795;
	b=sMf5Pfc/xsoUWE4CGAwRAsJ5tJYP1GBfoxDUX5j/PFl0f7U5/6FazKKm/iXvZqz44iMk
	 UpmTIBAInvxk2hGaHHlRlcNq1QQILk2BI2+MJS1zUqBZb3QMOJm8CN+/PLPvuSez3ztjR
	 oMKASxMpvIomX1y15iI6F42zfsfRNM7lApIl0wkoJ7UxV8b1PVVHQAcx1P6nQiC0YcMKI
	 zfPf3sQsUtdr0vxnM3Ckkg9jbpqi6WJAuldwTlR7+c4eByPyUGqTkYAM36ohTrEfTPCsw
	 L6qGrPq+OcpeW0vwPFsatY5uz8VUZAYeQgxDQlkAOkgMpF3DjOSTqHzI6FoctcL/qhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
	b=TsUxD2Ie7CD2EWqQt1tKlGeo7RMkIv0ayeNisBtiD8qYtUhGx9cyU2oBNcjqKn25D2Kd
	 ioNldpUdzusW5FnEago4fB3bOS8eQwyVDybk0SmIVutBd+Sz94QrqpLCePBAHDkFixqBN
	 TrzvxG5mXKIg9g4bT7YjhIH3o6IyNQDlOWB7v661cZbl+YkvXBNO8skk4Ywq5OV5qgKv9
	 +LMOQeB5dFhd7206yK87OgiyEo83UqO6bif8WKCQd5E/6qO0BFnQAVr4h5zD/9EWZoGmK
	 q5Q2hD5IVG2g7+3hnB0J5/GMguYPV8H9OBlMW4R89+mcRgMr6GJU6PwhnLKc8Tb3dbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E32606A324
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E32606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so85701f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=F5w1mabAzd2rFcBMHwDCvsTqIOZKgtip6hqqh3njmFrhluDShk9IydcoOgtmLBsfzp
         dIUilpbqC0f3EMuWy2WPu0mdo1VKQ46vliPZyenFrGov1dfGqTGAjCP4ic1bB8dHP7yV
         UV5+MEMvbwDxrezNoI3V+4njFCiIrKmtFDNOUrft1kSwUiP6liPtdDYcULScrAd4MhGC
         ithYMMxUBR0r/NuI9lXCZ45eSolxnt0MCAVxoz6nYC2K1MrMrFxdr/KzVrP6KQGk+jJ1
         7GWIosvMx8dKbQJHdoQJkVAIa2LiJYsS73TnO/eL9MKGfzqOFxq5dPpefET0HLFAespg
         O0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=XUXdlpg4MAqP8RINqdlGkbl1jT9RexD6upiTRaXDx1326aXfG1aOukQx1m5JxNg8z0
         ucch9gG/MSLK+5Vxfd6gdw6D8y2Yn2dFSTjJDriLuamv5dWEdHhox/mLD498aZUGM34l
         Lkb+tT/Vx7uIlupJ0oOT6FQmfvMzm4JX2NsUuF8B7lpIHV6806JmdEa+Ul5OBNR//Qw6
         +zuF1fMerucoOvI8y7EgUZ7X7czoHVhEjE/y1xdxkvUFiiR7+Nw9Fs9ViXg6/cJxxlps
         iQTLELNH+G2rnmxdFZIlW0hRFZbpYO9nQ+7WSgkQ0raPMXw9dzMxlh4twkrwPTlRJB0m
         rv3w==
X-Forwarded-Encrypted: i=1; AL+hErF7WPZ542SwomtCN2QDar7uF1ccsgs7CX2CJHokFcJDHSe1Bkj82yk4+BGM5s+yM0ok6JrPD7Ni2TbH@vger.kernel.org
X-Gm-Message-State: AB4q+uFgGihGI3y8i002ZJ59GYE65/DcYAGdRcm4bjUnZ8crh2dPXmvX
	I3/FBKu9FT79RtBtLxrbETo9BQLs5KNcnZyUoVKhNcAG+4gVjmgtqGd/
X-Gm-Gg: AZFdTZfpSZi80y/cUnh1/QQGPeJoZzOECyXKJsgdhe06Ay0G2SVV4Qnk4OH4cM9A0mQ
	HPeVeKoxTD/i02lUqRvEL6vSzANhtAeqYeGvgmja4qqWCr5JmP7jHitRU4vQMr0KrbdeXqw3pQa
	ZtDyWmRRzRUtOupo3MvSYpP2X+K9jtUrE0wwT216BVSjVtyilNhk4khKJSTzUCb1mO0NVdOlz1A
	nn6/WTajYtVsTt2By6wFs6XotTEGwBWSI9p8FcdZm/h7JMmOS6d6EFiThrob7j8EALMLIJgZaUK
	enGr3mp7rAvj+zRTAmXJ44KcE+xzUqRiCHlV9JH5HaesglC+HepCLAtlXDs/EhhV8eeG0rpBE9o
	30/vjvPXey0DyixOyyDBNvRINLI+B7XX995WRV6vlm4pSOou5qE81S50XHWXdaRwCVsKKwfQSLX
	yhJkcquqwkD9llzVAA0UfFwU3CmTl2U5H2tfQ5AetXE9iVmGI+MCx2cJwtmhk8B+xxzeX4DF8NP
	y4Z1PhHitunu3k36hYsCfVPyAOmjrs+l3SF0oJcD8qXyI/Bcs3FnPIjisrrfpsujKcvEirZvg3g
	EKpI6OuMpSio0FbMTeMJ8HAN9CMQb0zp3aXU7f1LHY+DiE6e+vW8Hgqn8d8vpu1iw2I/bZMbDZO
	X19XJgwvmZy4bBYFH9dde2sY6iU0UZr2oHKpUm/pLeNrv16x48Q==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!
