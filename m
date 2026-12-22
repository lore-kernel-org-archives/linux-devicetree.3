Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928354;
	b=21BeElyMIy+3Y76c8YBKGAKCUPWQFIlBGdXUKTYf7o4cEoaQS4AeNLty2nq0Lm4Rx6IM
	 cQG+J7mklVr+qbrez/fWBCLAmr47PTdqQIR3Tec8DzQIBvP+jCRlY3WuwPWgBCxMkcwox
	 WbU2lHQPSBCelN1iTyx3DuFWAaljNldRWRV9awH5TlFPTe69df0pgI+qsFiJvTPeCZK22
	 xeKC6mjmADyy5iH7iUCzE110xQC3cctZqkzdTwppOmzZlhpcpC5s/Ig/9h+CPuwyHbpxh
	 F+pyT5BwACRGapJaz4FyeRCNxD8PGucLVdYeXH3MDJJI3XRzE9+BHEqatx2kt6l45rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
	b=DDNKzi+UAKBNIGV3OcBhkzbEX8msezBMofXlhzFhYiI/FDrBhaF4rHkN4GvTyl5+g5KQ
	 zPCTNwNQZlGxeAY4x+omqIKZNsd9TJ72rB5CCO4+MaAMV8hm0kBW2Yq2K9MCjOIDH1mQK
	 0zZJo9qgHXmL35hG2VuFy/P/tV7kue0snppYuWLqOPJ40Dr2gvgBDwGXQyKxrJIqa80/q
	 X6uM/9bvPLzaSWX4nZKqJBs6gMbvq0dpXJogEgwn3pT1zKJGSrfga/VPszZxORjWY69KP
	 drBblobd3aWKKdbj6brZgYIkcgksLq0d+hTN+6gokHFBK4IzUOpYIkPrrqn89L42GSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B0E606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso653001eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:32:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928353; cv=none;
        d=google.com; s=arc-20260327;
        b=XxYVRBuEePv1CHhYA1TIe7H63YVOSBCShXx6FtTfLWB8MIEl/lNaBlgFwcH2MerJhG
         mm2Fyt7ozJynb+4rieCSOjs02jISPk1N3FPSCF3nBsQClvGtMLqkhuplGDIZ6XLCr+I4
         JfANdyTIAAh7i0xHgS/Lvb3WfGULPJjbDDHNGh0I8jCH3nPvswjbdnw1df3j24E3lcrR
         KnBLLdxfkdDXa0idHYIZnWXq4BEedl5A8uIdhghgv4RdNnvyhdDfRGWSjx/FENeFh94B
         47cuz2EXwqrvBxKv0Oiq1qFpCBm/IiUe6s/c58HM67XTIVAPXXIo7yO9LTTt+YWV1W2V
         OJcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        fh=gHMOzJDBhVO3ynjpXRhkkn3xgrt+uWD36uhJek5GyY4=;
        b=WfrE3Rb26h7/0RtiHCjEQuTAGBSQGIRzKxWHymTzIhQdSkCHqVVgqMI1ypO/xt7ods
         Zf1gQKYeZi0iBkvxN0B2kYHneFVrjekXv0e5F/lSUIvF7crjrXnY+kcNQlu+vW4A35Tv
         zKhDiTNjcZEC9nwZ44ICecAHRjyFKQ7Cp1IKjSC810yqElGnpzjOSZVpncY8RgTkgX4R
         MEdu+koIKKDyH87vHFWA45D4v5t6SAA0D7/cC/WWejolLvu7cCAyv2LRk6D1zLghKbRZ
         uDFy7VlPNkJDncrU89eRzDglGxk3JFKHBFwtAx5jWlhmFhDF5Na5z9nkljcTy5XpVumj
         7ruw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928353; x=1798533153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=zP6j1aET4feWO7nIyo7WsSInLZ2c4fdGHBDoKT0LaVxANxcj8WHxDpZy2TvKShj/XE
         R012hF1Cg41ofq6J4ryVn8T8uaOhfjQYiBCu9tQJNEw7bi1luzW1TosMLW87ZVo6CzQe
         mZ3xniP6sLQxNgni94mMz+aqxQJk+Bg6ip4XyXSv9riDBEF9FR5m7tkIBr2TZvXIAT3l
         jm8LNO9xXk/wTvEoTQg6jhZCcH6GzwHcUpu7qnBpomoS+YbE2RkO3FnqKHKGaUgootpL
         EnNOef9+aMgorCoHn12X0U7TMOeGjUBut4iYA0VMQWvLQeNy2lS8lmsn+ILsctiCr+t2
         Wyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928353; x=1798533153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=LtpselUVyKsKJ/uzhnpWQSQo51Ww6w6YAmShicE3fmHojUeWwYSO0FoZFRxqwSrAX1
         spvgnkR+bTBGHav8+scmr5BG/924A54Nq2aRX01f3/gJVNdiJMBeRpRg0rg7Q5kPsn7p
         Guxa+/Rar7foZd5AejnmpXLBC+6DfthEWA7GknWJCAbMQ/ESXlJlrUMM4jQAOubBeLrM
         bMTXEVwDlGl0f3FWZFxFSjPKN82rB5azKVFACoz6B2FUDiuJyEaAo/mS/gNixm7ZeXtj
         aC6muu727Lt22tNaRx9X/dJGUbJnigYZ4WLQTlhnBFLdyi3mQ7FP1Rq9AqUN/SN8IMXE
         hJeQ==
X-Forwarded-Encrypted: i=1; AL+hErElegJ7KkBnfI/Nzncf/zRTT3GrBvFsrLXHp19FAA3A0RTb2gY16kV8Yvj9OkCn4Jyeo05sk/SvQKpU@vger.kernel.org
X-Gm-Message-State: AB4q+uGO2AQFnpwb9bIZKm0/IYD2aJyzEIM9YiweJZ3B7vQsN2QXJjRK
	NRTZfFUcNdiitXIsDYdS6Zdi4oXisOCX+1Y1Guf9YZdwqLYH5S6RKdxc3tKUZmC493nqEKXJamv
	9bydwZDItI6v34B/46FXhNICLnuOKvVc=
X-Gm-Gg: AZFdTZdhSHjMV/b/yR9jE3WGQIGZ1eYdrD7iMkaiKycG3rSAYerejMj2OaBzMGO0bD6
	wrFvrj3xVqokwyDRF6P/viYyUC4O7OZkUpaGd4Wr8Erki5FbSNPRZQuiCHKJG5nR5CvEDLnp8l2
	fimPkblVkR+BpzaxSiP5CfzCoqToDJCt+MvCfLfLYsbSnLsu/jExMPc8BMnKNFECndqQVisBQCf
	08zrXAZBgzqgtubCnGRiGsd1oltK9bF6pl/vvV4AGSAEjr7qmbKeXXnrJmZuPZyBpTOwvdqhjuf
	sy3eWCH9mxEsRUvaj//jbxw7tAbESEAGqXh+PsQsr1govQzmRhGcNRk5UqjF0IY22JVGpkRBwas
	RsFjHgH51FO2Jl3LRT2/Gta1PxpkJVGE69PF3tIRcwl+C+AHNSgvMNp6Sjuz0cPpSRRIrHE0bCY
	6bI3I5HDPg42Lq9Rzgw1VsReFm5X0BiXsiML8n+TSELgPSIQ0nfkND
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr1944488eec.5.1797928353041; Tue, 22 Dec 2026
 00:32:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:32:21 +0200
X-Gm-Features: Aa3M54oSL2UXiH31XpQ4VEPVtikS9tcQBj1IFDtOLcZtDZvUIn3gg95fXNJIO2M
Message-ID: <CAPVz0n1Xw-FKr80W+5HoKrPe0bmwLKX07ZNaAi3-YGUwX1Nx8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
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
> Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
> 0xace23000 with a matching no-map reserved-memory region, along with
> its display clocks, power domain, and panel supplies so simpledrm can
> keep the display active until tegra-drm takes over.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 33 ++++++++++++++++++++++++=
++++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911..12ae1a658d42 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -9,11 +9,33 @@ / {
>         compatible =3D "nvidia,roth", "nvidia,tegra114";
>
>         chosen {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
>                 /* SHIELD's bootloader's arguments need to be overridden =
*/
>                 bootargs =3D "console=3DttyS0,115200n8 console=3Dtty1 gpt=
 fbcon=3Drotate:1";
>                 /* SHIELD's bootloader will place initrd at this address =
*/
>                 linux,initrd-start =3D <0x82000000>;
>                 linux,initrd-end =3D <0x82800000>;
> +
> +               framebuffer@ace23000 {
> +                       compatible =3D "simple-framebuffer";
> +                       reg =3D <0xace23000 0x713400>;
> +                       memory-region =3D <&framebuffer_reserved>;

It seems that you have not tested this change, simple framebuffer
needs reg or memory-region, but not both.

If you are aiming for bootloader replacement/chainloading (which I
strongly recommend), u-boot can add this configuration for framebuffer
without need in this change.

> +                       width =3D <720>;
> +                       height =3D <1280>;
> +                       stride =3D <(720 * 4)>;
> +                       format =3D "a8r8g8b8";
> +                       clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +                                <&tegra_car TEGRA114_CLK_DSIA>,
> +                                <&tegra_car TEGRA114_CLK_DSIALP>,
> +                                <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
> +                       power-domains =3D <&pd_core>;
> +                       vcc-supply =3D <&vdd_lcd>;
> +                       vdd-supply =3D <&vdd_2v8_display>;
> +                       display =3D <&dsia>;
> +               };
>         };
>
>         aliases {
> @@ -33,6 +55,17 @@ memory@80000000 {
>                 reg =3D <0x80000000 0x79600000>;
>         };
>
> +       reserved-memory {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
> +               framebuffer_reserved: framebuffer@ace23000 {
> +                       reg =3D <0xace23000 0x713400>;
> +                       no-map;
> +               };
> +       };
> +
>         host1x@50000000 {
>                 dsi@54300000 {
>                         status =3D "okay";
>
> --
> 2.56.1
>
>
