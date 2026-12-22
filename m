Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942531;
	b=X7JBIKsaIwkEV6LCwc/jCVRos8/kBhftccj1p+kVk+uY51f9Bm2R4jWSn/i9bUK4IhZM
	 3Cto+RS+5U6P0U4EGk26f9TBNKm4CNzw3FmBEp1LBe3/pB99LZ8D9RWLY24DIabEe9X0b
	 lg0AFok5xncOaWc7lBkNl7B4QQvZsTP/68Cr9cluWvKVyFmcNb6kga9r1BbW4xw+uBsnj
	 Zq3/Jex2sgI/2dsZYy34bmJoPeuDML0Cj/emEfZUHefShwjP658FUZqSw4oohkcghEq46
	 ibFSKpcM7u2GIoyKm4+35yaFe2MQj2Xp2ksl+oRotUlpWfOuZIxsf2VtLbP4c4mA01Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
	b=S/AqLLVGfDL1J3x8vVs9BxhK8zyoR1Q+WLNCBcedw2+r+kWwL7dQxng3Gbl8Mnp5M+hL
	 loVPc59c4m/c6OgCnztct2+8Oe4wsohBHylViMnj12G4ckUCdJBqMcJmo1kOMB9biatJX
	 YuvSf+J+PITcu4LcljHn6ar8sTzzjkqAyyy/8R7nqPD0T0aIk0B2hBzrawYnuOD0SQcdK
	 YIug3qsrCf7WAXzgzA8PUhJwXEAKAkuRr9cgG8k+Ca55CVL40sWdF/GuiOe8W5B90FJMQ
	 vQ4jxZs10VoLanC5p/Hq+pQCiZOYTdFJCVcPfg2Xw++CewOwdjQoJ+quh7FJ2F1+lgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846B8606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846B8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so138081f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942530; cv=none;
        d=google.com; s=arc-20260327;
        b=SFhkuJP8Tz+T0Hu1fUV4T247jWoPcgzaCQNqY2fnzsCNY4MCbBehMo8IsccO5kLUOC
         OTP2J5+VM040qpLBzLJsav/jcr3ItdjdV5tEc0d5iCFsz0r4P74EOkYIqF5TLwUr9vt/
         rr2fKeWIQdjyY17yQ/22knVD3z+LNcE+ufYk2hjxnAx8WkLLgTVWctIToRorwbglZF/s
         jB2t6dQZ/x/HKp6zTRrsnL5x5tCE8AE3e3FErF1HxP4xaZQJMaMOrDxDcoNh7olCK/tf
         zyB46RVeikLDDWcuge17Zt2nqTJymGMDoUICV808Mao9PSyYDXLVLyp4hl1ihAIbnF5+
         GXaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        fh=YaBEB2Ga8fSMt0kd5dckqpJmw7HKz8xYNSFhOkCC80g=;
        b=Ms/4V1c2EfT6ZVSyNgLJnqRAzoPw2RmQI6lejVOQX7xEwUpZb4yQT0CqTEXhi8j1I6
         D165XsT1lD7XuLyUW9f/4lpZN2EUCOGT0bTWpvHItcQG7bJEVg2TLlkF1WR9n221xBgx
         DGZZb6dfcIiCNtbqnep5wRvhqMG1J2KafYG5nc1mQlv39Cp3X9z8/2Ose+TjtTXKgTOc
         isoeo18Xffseyo+auUGD/KEMBTCbTwGRcAnbeypD/Qq87bGoiQxMcK5CQh9/abDiDWX3
         nIE5ASjmDOOtC/bfXVIFkJ6KZix6slOYndFtswQlqDcd0xdEDV9dvuZ45PDciDGh+jeP
         p4cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942530; x=1798547330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=lY1AXhqEqDypOXqpieB9CIEu+s/tAWQWBSqfU6mxtntlm4TYnahmj9FegA6STa7oIl
         9/NfHnEfP30kJgE0hnWm4O6EbbLd1TTZybObc5Zp1SS9pEjvFguh/DwZJLOpc5ezSgYk
         7hBleKYusDVVopJDAkkycyB3cVReUuRdSR1r3E6Tpb2sqcfe5wJW3Fta/nDVBcw3egxM
         9OKClTO8Xbnf+RYUjX3QxFL9lZzxyc6FhkuOgXndpdFalVB+BmZNTPp9Q2e2POVxfLf/
         xsHUP7gAE5j5Oqw9UAYZMSDhnHpiDGvJ50jrG34LnJ6dsUSjjZn1KPRmJm2vsOiI6v5G
         M2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942530; x=1798547330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=aXsS4YI8JDI7wcOK4qApVLG/1yXtNTv82i4IY9efktlgeEQnZDZ0kuOjcicdtJOmr7
         wx7DystkoFEm2a1Mi3CopqmKWDjTozZPwVr7bskd1lJ5Q6C3P2VOAhnGI2q+Rufry8zJ
         G8EAyWGv47QHcxsrw1xuq5JVjn1BeYNH63iWlVqXMz8cjiCspNrRYE9vMcyuBS6YE5wo
         /k79cBDEdvY74GAnfYx9BilDxdidb717EyPIVJPcSVer9C5OCAwkCRNxJR51/FhMNUox
         ku2RKTOss0sJqiZuWJYVQ27yKZagDjCHZEYASpYpQiEzTCHRRUWcjyRhBOL622Ztux80
         05Nw==
X-Forwarded-Encrypted: i=1; AL+hErFPnTuQCMA5ptV1/In1k64tT2a1C+gdnc8jIlUaBSVY6VQeAvnNxzq/qcXv80+4bnUye9xlABQ9WEmI@vger.kernel.org
X-Gm-Message-State: AB4q+uFtFNPX2klCEONhXgGg6tcPiMZmScsAbGba8BNLP7mAHO8ivxKw
	Z4KlVyqCgBE7DLtufyIcjMRoM6jNICmkEGpMkJ2pE7UMNLOqQ4kWj07E6Sxfufj5yviz92Wt96l
	Ar0+C3jDOB4Dl/WsY/6Uvns3ITTszEW0=
X-Gm-Gg: AZFdTZfDh142fmqnTnFypfkiGpL90Mw5qUlwa3XCUPa1qgnuMb7U+2CApVAljUMWRYm
	x2d3yYi5YM0xznfjnDaf7O/CjEUVCVNrHFoQeLhPQGNnKH570oZesdxWQ/7rzmmdaGZa8G0uIcl
	X/eLnQUD+AZxr09+wTSyO85hn3QzIAlX2qZu3H3iw10+6Wzb3b2TDNuZMmkvjXAuDGxrKpWxLMv
	QDloMtoRfSj3mGTsPV8DqeaMlyXjIEjB0g9F0lsu7zh2wFghKUbNF/wJOXuIkWhnUr/azA0PxE0
	z0+QZvqNUgah6oFLwns0DZ6Q6/8mKvj2Xf4g+V3Xg5CERf59S/ulQS2nig37wP/cw0hjcxYkf9J
	8KnDPetWbDk0KbEnzd6tFtiUChd2jyNiBQqC4vv4cwnyDEJDRx6whFRSwm2LqnDSOpcL5hvhuac
	m7t4azPN/LLcI9ESatwfmVbukV9K5ZxjVA6xv1b8gt3op2VUeEA0QmbNsh31O5i5TK9B5uik3Rn
	zFlqjkkhg==
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr3262392f8f.44.1797942529656; Tue, 22 Dec 2026
 04:28:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:28:23 +0000
X-Gm-Features: Aa3M54qvASiSZomeF-WzTxhF_FoIEyQ-C47ZtCTwyaoYX5PQNgacccf-QGEoetE
Message-ID: <CA+V-a8vPgoFaVt2++iap7EqeV-PixTNwbTGLxEJKXpz9d716Lw@mail.gmail.com>
Subject: Re: [PATCH 5/7] media: rzg2l-cru: csi-2: Prepare driver for more
 generic G2L-like support
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Currently, for RZ/G2L-like CSI-2 IP blocks the driver only supports ones
> that are fully compatible with the one found on the RZ/G2L: it hardcodes
> the D-PHY timing table lookup and writes to the CSIDPHYSKW0 register
> unconditionally, which does not exist in the RZ/G3L SoC for example.
>
> Address both of these limitations in preparation for adding RZ/G3L
> support. While at it fix an erroneous comment around the skew register.
>
> No functional changes intended.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 18 +++++++++++++=
-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 59bd0faea8c4..8f6f5cad0764 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,14 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> +       const struct rzg2l_csi2_timings *timings;
> +       unsigned int num_timings;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
>         bool has_system_clk;
> +       bool has_skew_reg;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -393,14 +396,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>         csi2->hsfreq =3D mbps;
>
>         /* Set DPHY timing parameters */
> -       for (i =3D 0; i < ARRAY_SIZE(rzg2l_csi2_global_timings); ++i) {
> -               dphy_timing =3D &rzg2l_csi2_global_timings[i];
> +       for (i =3D 0; i < csi2->info->num_timings; ++i) {
> +               dphy_timing =3D &csi2->info->timings[i];
>
>                 if (csi2->hsfreq <=3D dphy_timing->max_hsfreq)
>                         break;
>         }
>
> -       if (i >=3D ARRAY_SIZE(rzg2l_csi2_global_timings))
> +       if (i >=3D csi2->info->num_timings)
>                 return -EINVAL;
>
>         /* Set D-PHY timing parameters */
> @@ -413,8 +416,9 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *=
csi2)
>         rzg2l_csi2_write(csi2, CSIDPHYTIM0, dphytim0);
>         rzg2l_csi2_write(csi2, CSIDPHYTIM1, dphytim1);
>
> -       /* Enable D-PHY power control 0 */
> -       rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
> +       /* Set the default D-PHY skew adjustment. */
> +       if (csi2->info->has_skew_reg)
> +               rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_S=
KW);
>
>         /* Set the EN_BGR bit */
>         rzg2l_csi2_set(csi2, CSIDPHYCTRL0, CSIDPHYCTRL0_EN_BGR);
> @@ -441,11 +445,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg2l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg2l_csi2_global_timings),
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
>         .has_system_clk =3D true,
> +       .has_skew_reg =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -574,6 +581,7 @@ static const struct rzg2l_csi2_info rzv2h_csi2_info =
=3D {
>         .max_width =3D 4096,
>         .max_height =3D 4096,
>         .has_system_clk =3D false,
> +       .has_skew_reg =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
