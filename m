Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928158;
	b=4ypEYzoPQTmO5sDuH+K433AZH76AKTcGgeylyKAyeyO1ab64FMl8t8xfnnSEDt6+cltI
	 gyAafeoGZrIl9Xi6ZqOS27I2bf7ouOdOAj5obmCTWM1GI2Iek1voPOQEx7OjBs+pdCcN1
	 +m9aVP/ypEQMf2ilcLCCe9LdK/1dFzjdll2dquAvVR4cUu05WkoXPJo22l2oh9zL0CKL9
	 v+vQMIDV0VaLnBtArKkYGzhMxhiCM1jHgZNe8DlWOo+KmARyX+jc7IIz+EIuV005MZmxN
	 LkkdUFvjs497zHl9WDJHXKg/X5xrfVQhBxRovCxJbTnD+OpuF1VsdoMAh93DWq0iBKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
	b=l8uKBsx3Y7cgoP4a/LcVHfkFJgJt71h/WeUcofID4Ksmisj3kovObWVw6X3LLQubFoWx
	 IkCUC6LvyReDakWUXDtdPTn2YGnwiAxKrx3NbJ+Ky0eyC7Efcy0w4wX0DAuRl60b+mEyH
	 mh/88mfWy0aGVzG/atDk4UlwKoSMSIvDiUyLecZS6CwlKuG+whbDkNONTAgU96wyaxlDe
	 e4s5erkTZEnQmm+o7Cj3Ho41RgTm/wTtWidEQRrVSLmMnbxpXuKXprko/LtV4gDfDF1t5
	 4htSZu+2tCX40rG0GVsiRZlen18xja1yw23deqGKI4Xwv/3QlPrB0KjynUMTy3MIH0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF41E606A33A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF41E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adbe81e8dso584512eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928157; cv=none;
        d=google.com; s=arc-20260327;
        b=fJc2016JMapvX4/6HDK0R+/3ONMXcolqEsc4PdWrIsya3GRJnp9hOJfQcwIzaWrj5a
         p8zw1HjhziSbbbigmL7tdduXdQo1DD6CQ5h7P1RWNRM2PT/s/qvt4qM9j9pBTKLBo1Gr
         J29DqpMVDt36r2DqvsuOJI9oy1uBeA+URDexYEMIHPgNuNiLoc0t8/GzsbyrB6RJAw0w
         5NsmbLjuvX1Gt4Kn2sXyZimW6ZIoEMjNY08i23Z9JKI3UiE+bzz1ZAwEM9tkHT+Vrt36
         uJQJpxjN+cTjrNTttSRvNyurT4dVIZWahmCB3XGU2qjsMazN5JNk1JQJUtEMxAhVPiTS
         nQJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        fh=WYrrLtUwjxO392ROoaf+mILVUIAohy9CDr711f9VYRY=;
        b=IFCTF6t0MUVp+EUEjVa/4Jba4SX/vS0e4aTTz0RoNbcEKxOuXcCnBKZgGf3WDjGGje
         llIn81ffkUWBMsHs4UiFg26xp/2Dza22H8ZF1MnR0999StDpIVx8OMeKyYkbiT62Va6+
         VPYuNgGG3TBK5d1cbcz/fLpneNmHyTzLli0ksa1pt5NCsxkXdeYiuF7eqa+aAAOcAzqa
         3TScOy03nPsc15gqwJmqEzehr6cqzrkMhf+QYBBxcMNjL42EvhgXT91qmRPicAmjaUUY
         GV3sFAmbYu04RgBDnKpGR3PzcKSWkxI4mIPPoA6jlO4eRpyU1ibEbL+EAQ1PUMjq2Y3P
         c1jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928157; x=1798532957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=cf2oF3pudY+FsFP88i7q+22qE8KDnWRqntQAfPbSR1xfXLp716qXJ40OfLodT6C/lR
         LPagGgwhdGJTk6xbmQskyn6sN8qEw7/hi11dcHv8InV3cawkxccK9Pmn1Tc+DIQ2KeVG
         Or5ta1HmF40xYh1fZvHr+5dWj9cAG6h0/7bi1YaQt93BQxrMo2pzApEH0ptun7oes4S8
         W/z6gnvtEaywFUX0kTyvg1TE7id2x3CcKhCJym0zvGOo2Vg/y+6GpNP2PYWF5RQNseRV
         sWuy1uigl/vnFp+5bzE8SNJhNK3Qnff5rKt+0D4Q9gzXJWVsiWLoz5LOsWsFuoeIevBY
         rYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928157; x=1798532957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=uHA3Fz0zK1E8piCh2O0v83oUFEIDoCby+Xzb0+nIFSsoIBUy+zlk4OO09UOc1uaXOM
         fPMpT7PEibxrY/lq2+eB/E3ho9Reh2K6ZEj7xqHxwmTVWnlNmYy2Tgfb7kxikPT/AFG1
         77r21hKt/jdXetk9CWy4j+YanjmaN4LlfDiNIS1nVUTJo0WXgSecfUj7+lo++BU1ZOWF
         xVpklweEO6gtc23/ireR3As2qJKCstcG64sFzfHSHNsfzGPWDV00cO2/N/lXZttwgU7L
         r6e4GBtIJxUgdIU0d+7Rrh44EAUSvE/gmPK635MD9CWKiXIh35XUDZLVnzRF8b/7OQuu
         YwUA==
X-Forwarded-Encrypted: i=1; AL+hErFM96mvGcTAj0lygQsA++mBtk5wqAcn+We5Y1LPpBJWjaox/Zxm0J3HYJeVjxj/TDYLdu+VFlL5XjuX@vger.kernel.org
X-Gm-Message-State: AB4q+uE5fWWLZOFVxSYhUJN3jjTVRCcOHlFGWa+ckHbqL31QUxtzqL43
	xTcEEXS1h86ScGE+I06ImIzAD4Ylfas1GUqqq8CZrVX/xhZJQa7W2mE3M+fjoqcW9pItFYG3EMJ
	dWbVkT9D/MmQcV8gG0c7rzl2fmpWejRU=
X-Gm-Gg: AZFdTZdM0TH6HXqm0wynarOKq0G+Hw+xbfozWu4+a3F6e1nucBBXzHM5vV2w+HEBZdm
	kb6cY8NoNZCysBATD6Hm4Qd84ct2xocqPVJcxDUQUoNSX+M8p/5Le6GKi0AfdvVsel7yuBoeH2T
	tyyFRErP4cgVH+8ZSSI+AARZD6igRe8IDRI9Zh7xiuG5X6Vhd6rZeIg2Sb3j85TIK/LZQkbtxQW
	UE+iTRGqeUy0iJQEtp8QZ4hlHVcsifAnuRnqDTi/um+2Oe4DLe/oc/HHut+oB1wUrHkuzcOtlco
	mzEi3Kjysbbd9KQIym+BqKTm2bU0Xgdq5I/ycJWrhN9ygfuhi7B3o4ySWayYq/lzvkTNFLCSME+
	BrnQB19fBP8fQm+T4hfYCT5AvSLWNKPU7tskFz715GZXI2ky7f8GyiiKbhxP8lac31iId40Lo7x
	p439kN7tfFUvf4Wx5rflO2bXg9ImPlCh/7x3Aw+27wr9lh30AZKec=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-38b180cdf07mr2003139eec.3.1797928156813; Tue, 22 Dec 2026
 00:29:16 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:29:04 +0200
X-Gm-Features: Aa3M54pPA7b-kP_av5gsT_WkkQeHHUESKTbJUd1MF4ZuERwa5biNs4cHlPAPxZM
Message-ID: <CAPVz0n0PNq6jQHxR0YtrpspwRAw610m__GkrTF0N7-225o07GQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power supplies
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
> the PH3 reset line from the NVIDIA downstream board file, hook up both
> vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
> vdd-2v8-display so it powers down with the panel.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..dcae5bc66911 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -43,8 +43,11 @@ panel@0 {
>                                 compatible =3D "lg,lh500wx1-sd03";
>                                 reg =3D <0>;
>
> -                               power-supply =3D <&vdd_lcd>;
> +                               vcc-supply =3D <&vdd_lcd>;
> +                               vdd-supply =3D <&vdd_2v8_display>;
> +
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
> @@ -876,12 +879,10 @@ smps10_out2 {
>                                                 regulator-boot-on;
>                                         };
>
> -                                       ldo2 {
> +                                       vdd_2v8_display: ldo2 {
>                                                 regulator-name =3D "vdd-2=
v8-display";
>                                                 regulator-min-microvolt =
=3D <2800000>;
>                                                 regulator-max-microvolt =
=3D <2800000>;
> -                                               regulator-always-on;
> -                                               regulator-boot-on;
>                                         };
>
>                                         vdd_1v2_ap: ldo3 {
>
> --
> 2.56.1
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
