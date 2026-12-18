Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612857;
	b=cZTRMzrVzGBYK4vpWhsqMe0s28orA7cOO8jEvZU+fImTOmrMmG3TvbjnEzQbyNNgBMSr
	 QXHfvEAcxsGElPDXCGj6zUIDRIQOOI+SgP8Mwpe931zD5UGrvyTsRuiLJbmYzLeAj5xYT
	 BQIRdEb8CIB0ocrZ46Kz/f/h9TTkMUhcoAbmLd4GU5iDtT0sn9mDQw3kFE9vyZQ97549V
	 1wHcQSp2qZNw7h0KQb9ZQSljinOs/y1QXdfYJ6+KiD/4sVag5zjdstvSiX70V/CXASHVT
	 lgtWPBEbf8dvjFfNw6b2RBFY5U14zOeVoAKaatFKXE9UYSrhGUbpTmuOh7SzXv3xofQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
	b=NcmQRZWbSiOj8zSvUCc3dNNFlzKi/3TuZT8++Xnb589l8Kg7cChN8Pw9mtrMhOjmFH1p
	 E06OEC2Bgtv/YhvjW8wABFWKcBsPnv6THBStS3AUuG/1S24UZN7CfXAklP/GdzM95bImU
	 fNKVYf8tbCRCevynSxhjV4pQ2JK07p7bP5dyoETXBoQxpNlIK1rWCIAy/rI2ZDdbCAhjT
	 4usETtw5zk9UQd4utLrngff/90IG6n78B5TNcbbSdTwKm725v3Winj4WvK7ckRNEr6EHa
	 CJIf8lMfPP0qzeVh4nLz7N7a696IdeCXHE+ku+g99qAlTh0Pq+UU9GIWbw4R8ltRZ1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF0F606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF0F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so2761795eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:54:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612856; cv=none;
        d=google.com; s=arc-20260327;
        b=hNp/tHPL1t7yjwMbzJHecTYv3s7H9w1WOMO8Pmbar9LGuGJUpfOM9DoOLiIPAJmuMD
         fi1DiDrQDNdPj0kCUI/ZLRg+pC2OSfhli6HDEWol760sDcUPqRMaI71V4QRuC0/wuTc8
         ZmRU1kFjwdUFWcpiJIjf/IdeMtIUySUV/rjaPut0gE/DXEowHwFjsAJxLLAwaScvk7EL
         qDmSFZH/3G6Kz0UGdQQVaCyd+M13Qs2pG4kh+S5gPoAi4CjoryELzaMl/rM4EG26E0ay
         tZpj9AYI7pzB99b07vmAI0+PMX+w61BpEpyMg+2cXpfxpCnifs0o9MSOZX3B4hgz38Er
         8IKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        fh=1CUZYuq7OPRVZUe6RZlbwCeUOxNPfa87iW+VuWZQiD0=;
        b=TJnI9bBpCw6cs+z01A1wOrcCiDLR/ec++RL++F+SQ6aQupOwucUO1HibNQ6iEW4bKw
         /Y7w1e02ciSOROyeUrKWpW5o1EPe2WEE3ly8U6cQmE8bYCD6+6be0lUwlWBu7tbA4RYb
         2+/W9OfWSLi0OyHE9vR8UPwYN84XEHT0FnDTHJvy6sXCrvGcywcu2ozJ7iez+Cf13mBL
         mbKTgEtdpsrvZJeRhE6glDFyZN57pS2ObPzJiTL+N2Og6HJwlOIJ8lisPZtO7kl0tA+q
         O5h15ApkT+awu89GNV90av1G0eLZFyy6Xpuau8ffw2z14CM85sng0HAEhBIMD94QIB2C
         NsPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612856; x=1798217656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=eT2EeSu20f9tlCKo6OJHmM8jJ3hlwC23qI7CTnTVZRjbVy5JNSn5iV2l90Xmn0fMB+
         JycphYS3ee1fKofnnItXH2HFZJo/q2ldSK/XcjmgIqAabmR1sxiIFx9jyiIgiE1mxvxi
         zurnpA3dX3dSbLJoRxb05VxS8M9IkXwpRvFJKansm1qWp7B70w2axYnjbANTQqomk6KB
         u5r1JGmCCk2W1qOCwag/ibgjRpmCMCmK1s1wXRxmfGaBNARZDN/FXg5c6jm/spvXQuhQ
         A4X8hXU2bCoBVrAGI3c4dgScjJLTyiy6g+KiauHTE3ZKDPXTgn9ytuLXOdhYSVXsEecT
         hxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612856; x=1798217656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=ZZKV3tO0k3mxsKCA3+KCWY+x6QoU4X41dL7qFnpYZsQfzybYJ5ZQ0+5P+fiLG98pGx
         Ac5kIg98VanxNoZ0tlQQb9M/cVOGWb83/kY/iWr+ADBKZf0kLzGMJurg+4RTETlfgP+d
         fsUsEy+YZWKReSt9Nmak6+/OhxcavULcwZkVzQgKaXmaeGHFGHyv7Fy/XUwj8zPY1jsJ
         qO5MSvGPh7BhLe8Z5nYPiE0yJSeEHbfnfR7wbky10raqs2yKAnJCzm4/svdluo5sEdaV
         iASS/2Vd2+RrS+4BCG0z5pnJhmXqYBPxHU9sMhTZKhlLewfvxlwG6UNhxBWPkbIYVX2N
         mUVg==
X-Forwarded-Encrypted: i=1; AL+hErG/a24UtYNeXitshqEe+E8Q9kZRKBKY1MM2FZowD1RdmTkP4YXfjs49UC6vEkVD2ZCxHbJN2PuJG1GS@vger.kernel.org
X-Gm-Message-State: AB4q+uFF6R9amVNR7ZvlZRdLvN2ApHRlEuxDERc9XbU9qh+Ws+Glc/Ax
	SkO+WPxfYRGPPwfJwvm41eC6J9SR8LfBYaMXgQEXc1n+0vvdNKyXQHuC1a6CRyh39nrXOi6NA6u
	rcrsv6y94XxAttCnE6+0wUI4FZ2DG5gw=
X-Gm-Gg: AZFdTZf82RiplhCeTWU7ps5aHhZcy0KzG3xYOq1hwlUvrjh3ZIEhs5D+uN8qKnOoK3t
	rN66lAzPdEU8XGB25sRWkI9WrivAK3/JuJD6bGwkLarjCU7FWXW5n7Ez8MvSmORn1PrgckJ4qhQ
	C3gtDFW9TR8RB2b2Sti8YsOlpM/Tmr5WBomlN1Vzy8f5J1/CupW8mt4TFwRG3umRpC8YCf/hoov
	GTIQFnu/2ESDQYLqlysqln0P3RVbOLKAqIG1E0ZJkYTKdFr+M5Eiv1AszzheDgjpZ74YJTltqWE
	5PAmgzc1mVbEonSBZnv6cxKyNTJvCSpf7KnH6Z0SydYEL3hzSvlT42t8OEJU0n1ab3TG12SfoeS
	tjCtpoUUgcK+2R7A1CIcpyh0KF6JPIbopz5qSUmwMzvvkykOSsWE/wcdLalwi+wDj/4Zt48XPRk
	IUN4uzSvDsUfU+Zpe4V9H8gJUbmWnAlVEqDoefFXI46qNKqjrOfIt7Pzo+CuHx1Stj8g221z27
X-Received: by 2002:a05:7301:1984:b0:38a:7bc2:f802 with SMTP id
 5a478bee46e88-38a7bc2f886mr5954819eec.21.1797612856374; Fri, 18 Dec 2026
 08:54:16 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:54:03 +0200
X-Gm-Features: Aa3M54pUo-3DU1vL1a1gZW-N0RGFLSL7gJ5_bh-4mHT5OMhAXL9ftSIUG2ElWx4
Message-ID: <CAPVz0n1JOVeyyhrsK-VUgnYOEVamwj=KmCNYafDD6F4=ZGiXaw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: tegra: machine: Add the SHIELD Portable RT5640 card
To: azkali.limited@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 18 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:3=
6 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The NVIDIA SHIELD Portable (Tegra114) has an RT5640 for the headphones
> and two TFA9887 amplifiers for the speakers, all three on I2S1. Add a
> card with the amplifiers on the RT5640 link.
>
> The link is limited to what the amplifiers take, 16 bit up to 48 kHz;
> the RT5640 alone goes up to 96 kHz.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  sound/soc/tegra/tegra_asoc_machine.c | 34 ++++++++++++++++++++++++++++++=
++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra=
_asoc_machine.c
> index b73a6fbee70b..8db63bcacddb 100644
> --- a/sound/soc/tegra/tegra_asoc_machine.c
> +++ b/sound/soc/tegra/tegra_asoc_machine.c
> @@ -904,6 +904,39 @@ static const struct tegra_asoc_data tegra_rt5640_dat=
a =3D {
>         .add_hp_jack =3D true,
>  };
>
> +SND_SOC_DAILINK_DEFS(rt5640_tfa989x,
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()),
> +       DAILINK_COMP_ARRAY(COMP_CODEC(NULL, "rt5640-aif1"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi")),
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()));
> +
> +static struct snd_soc_dai_link tegra_rt5640_tfa989x_dai =3D {
> +       .name =3D "RT5640",
> +       .stream_name =3D "RT5640 PCM",
> +       .init =3D tegra_asoc_machine_init,
> +       .dai_fmt =3D SND_SOC_DAIFMT_I2S |
> +                  SND_SOC_DAIFMT_NB_NF |
> +                  SND_SOC_DAIFMT_CBC_CFC,
> +       SND_SOC_DAILINK_REG(rt5640_tfa989x),
> +};
> +
> +static struct snd_soc_card snd_soc_tegra_rt5640_tfa989x =3D {
> +       .components =3D "codec:rt5640",
> +       .dai_link =3D &tegra_rt5640_tfa989x_dai,
> +       .num_links =3D 1,
> +       .fully_routed =3D true,
> +};
> +
> +static const struct tegra_asoc_data tegra_rt5640_tfa989x_data =3D {
> +       .mclk_rate =3D tegra_machine_mclk_rate_256,
> +       .card =3D &snd_soc_tegra_rt5640_tfa989x,
> +       .add_common_dapm_widgets =3D true,
> +       .add_common_controls =3D true,
> +       .add_common_snd_ops =3D true,
> +       .add_hp_jack =3D true,
> +};
> +

I would use *roth* instead of *tfa989x* since this is roth specific
configuration.

>  /* RT5677 machine */
>
>  SND_SOC_DAILINK_DEFS(rt5677_aif1,
> @@ -1216,6 +1249,7 @@ static const struct of_device_id tegra_machine_of_m=
atch[] =3D {
>         { .compatible =3D "nvidia,tegra-audio-max98090", .data =3D &tegra=
_max98090_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5631", .data =3D &tegra_r=
t5631_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5640", .data =3D &tegra_r=
t5640_data },
> +       { .compatible =3D "nvidia,tegra-audio-rt5640-roth", .data =3D &te=
gra_rt5640_tfa989x_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5677", .data =3D &tegra_r=
t5677_data },
>         { .compatible =3D "nvidia,tegra-audio-sgtl5000", .data =3D &tegra=
_sgtl5000_data },
>         { .compatible =3D "nvidia,tegra-audio-trimslice", .data =3D &tegr=
a_trimslice_data },
>
> --
> 2.56.1
>
>
