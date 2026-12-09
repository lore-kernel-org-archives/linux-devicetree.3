Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804820;
	b=u/aJ7h/o9yBEAMow+2SkFEQfzgUXJGG9341UOIzI5PrxkNLyII3xvauRlepxhlcqOVpX
	 IIcGtzbEiOg3fq+Bveo7Ogd9sVyZRlaI3t24pa99BmLSLlsaH0kkIaCepKUCAt8X9E2cT
	 +yjs4+5d8i5/0NzJ3bkBUR6x5RnU4KdsW2c22oJc0A81+8Bng6Hfv6RGxYVBEQtg8YQG4
	 9eyJfR5tBz9kxuIoLyp3b8kJd45xIeyd5xL3tr8SfRny3oICzWPEZuKeJyK6xLyPoK/FC
	 tT8fG0SqTMSW0DNuprAQkAWaoiSMqmDm15KfirN7zCSzs2rWKApHgR9tke8fIw1HHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
	b=XAR0ymYssYtJb79aUBESGazLGdlNLD4qIyrYAS1YNqMBMC+9053wd5q1DctoL788AmVl
	 TXpAkgI1tsgBWpqCX4j0PT1AhkL6flldHNCgHPZ7DqxL2duGaiSjKeygHHijav1XL3WOV
	 MPbo8uDGbl/p+PvBQ2AJJH+2Ewu0afwA2smAh/vI+fty8EthGDVTtGSzBooJzaTvxFqF5
	 /cKK7ZgEKAIbrw+weIUZpbYMiHpp6ywu7Byk24XN8jTbq2LY/rqPTctiS0vQSUpOakmNF
	 ix4UyHyiKkz9y0aXWIHmJSPwlsHuPRkduKkYQfFLu9hp6GdrzOJQ5iHvjGWXqW5YJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A2B606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c527383d51eso109546266b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796804817; x=1797409617; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=N7ZdPxPMtynlYCDoY/h1z2pm50si6WQEpiXpRJ0Qj1crJWzlzsfq2y26UNhR+uhQBk
         Gt1+Wnn2eo/SEvMVbtrGTz5PGpFMrxmZlYhOO3UpDUAYPhzaOsuOXBJE1AlDdhwKsXJT
         C61kwx2miqshDUcbbPTEitzLSoxpMIW32vmaWGsTbKjKB90vGwyJFGTdBBFy52jw1te7
         27nA8kRx9+VFdom7XMj0iismgC95ZX8fl1u6R4OCFpS52ecCEUuhImo4+gudzt5dFrF3
         /Fn3I2EGZg+jOwpoUktCf7lH20E19FWsdbqL7NdddU3Teb35HFfWOeN/J7ZzGsGwB/qx
         t4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804817; x=1797409617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=E0myx9zXQkeny1Hhlw7f7fAZHOrrNnLGRBMML7enaB3yJ2vjZDvnqSpZktrmsCgBTq
         icV8NRsKYwt8QDxWA2ga7eGiRMEUMEaKrmjxjXCLdw5qi/XCJShrDmbidPsnq0yV0m+h
         +lIUBRygeT0mA7j0GtqDIjGguTB+JWlQrJhHHZbCKJ7zmyh00DyzCCig0f3TvUqSvWiA
         yhcpJDOOKyfr77/LOO4VRhJeDR+gKs6+f9ShYvoMlSvdz0KGknrc1tGrrYcO4RwTUzbM
         gtVwObqJ87N3CcebECzdSYCwzcgIDu5j029GmNLHwzJgHVA1sHNF6V308Sp4dwHvwvH0
         Av6g==
X-Forwarded-Encrypted: i=1; AL+hErFMmIToywrVqwcRiwq3ngaoFABWD8v5V8HCMMTxNBcXYW88G49bJcJr0VAsvWunoXiZcTQfLWJryhQV@vger.kernel.org
X-Gm-Message-State: AB4q+uFI8duCjqygeYzlrvve4Mw3i8JDgr5EplOWlsQfac1UMBgtCUhk
	ls02S7k4yt5LTp0TyXwOosgGTNOtJmq0ehe9PJfEOuaC/wDGlsB2+ush57A9QMRmCn44Z1ZG49U
	MvNAY
X-Gm-Gg: AZFdTZeL122QrR/gP6/csYrLxmIU8tfPRQl4SO5txsYXlP87B915bO8P5qcUCgTSl1r
	JTUCMBnEhiQyv+17/u3rOD9kdH+G1TpaSPdPF30Lrm5HEFBVen4H3sf/LZM9AzFftQVCxrwash7
	IRTPM9VlaC4UG3PCJDvXXECg3zOKOM8koWayTKQ2G3JwV8Xpn8lPb2/y2oe6P3uWJbEjwfN13aG
	1QIM5qTY8wQbb9+OM6UbTHavuJ86SunJAcuMnHKeCL4NLdxbIqdmA63rf1O4OHf1kgY6xAIbuFo
	emVxie2TVwtPfFsAuTyXklY08uXQ1L3mwAwXVkK1u4H1q9XHWZv/46yf2TI5NqIZk4QhBzXqX+/
	1/Ae2eg9LtkPYK9UI5mg2Jyr2xqoFkILfwwqUTdRvf/Rwo3ddtSnh/P3PzqXEOoTbIeK/LHYQh+
	/siNYPUVIE08AH0ka5qXXIJx5YWL9tM48irj+5AUBXTfm6c4+vCqcRmvXImmzeVuQZzU36UIykv
	QYaY6FVft7aActCLOQ+YDXpv6ZZClOzfHGclRaWkWyCypeMMn4eBcx4ml3Xvl2PEQQxll7OLrJN
	rIGCjYWnelhyLWsc0ptWaweyrmPjg7/x/36BN3JJuncUjhHsEEWLX4nrVK6cJf5uuqv6JZTXjQ=
	=
X-Received: by 2002:a17:906:d54f:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c5595995b34mr163739866b.1.1796804817422;
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm59087566b.34.2026.12.09.00.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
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
Date: Wed, 09 Dec 2026 09:26:56 +0100
Message-Id: <DNG25D9Z31SU.NWOOC9E85025@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bjorn Andersson" <andersson@kernel.org>, "erebion" <erebion@erebion.eu>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
 <axM0l9pKpBmsjAGD@zenbook>
In-Reply-To: <axM0l9pKpBmsjAGD@zenbook>

Hi Bjorn,

On Fri Dec 4, 2026 at 10:46 PM CET, Bjorn Andersson wrote:
> On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
>> Add a node for the camera flash LED found on the Xperia 10 III
>>=20
>> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
>> Signed-off-by: erebion <erebion@erebion.eu>
>
> Please use your real/full name.


As per latest versions of the docs
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#sign=
-your-work-the-developer-s-certificate-of-origin
it says "using a known identity".

I have met erebion multiple times at different events, so I can vouch
for them, in case that's what's needed here. And they have their website
and everything under this identity.

Regards
Luca

>
> Regards,
> Bjorn
>
>> ---
>>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 ++++++++=
+++++++
>>  1 file changed, 15 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts=
 b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> index 6e2bbf4f060ac..4d78c500d00d3 100644
>> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> @@ -4,9 +4,11 @@
>>   */
>>  /dts-v1/;
>> =20
>> +#include <dt-bindings/leds/common.h>
>>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "sm6350.dtsi"
>> +#include "pm6150l.dtsi"
>>  #include "pm6350.dtsi"
>> =20
>>  / {
>> @@ -302,6 +304,19 @@ touchscreen@48 {
>>  	};
>>  };
>> =20
>> +&pm6150l_flash {
>> +	status =3D "okay";
>> +
>> +	led-0 {
>> +		function =3D LED_FUNCTION_FLASH;
>> +		color =3D <LED_COLOR_ID_WHITE>;
>> +		led-sources =3D <1>;
>> +		led-max-microamp =3D <150000>;
>> +		flash-max-microamp =3D <1000000>;
>> +		flash-max-timeout-us =3D <1280000>;
>> +	};
>> +};
>> +
>>  &pm6350_gpios {
>>  	vol_down_n: vol-down-n-state {
>>  		pins =3D "gpio2";
>>=20
>> --=20
>> 2.53.0
>>=20


