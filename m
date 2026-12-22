Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942410;
	b=rovh/6M/wjunHN/MN0k9EyiTQGx2Weq2SoN1hFxP/1/EB3UsMoMtupxqTroTja/kRyHU
	 dLl2GgnVgRuHuiFlwxa86dJuWatqwnPukC/xbgsYH3p7Zr5VNWZbugu7xxyCEAJaskdZl
	 uL26XcCq+owahxKCemAm3bYwOWugVWGUBh7u8rfYsHMp4zTWz/wGQr2/zRlA2z1lF/NxF
	 S1isqZnQNzLCocu/MW+H07ptF2TgmuxzQUo2Vv2nnoTCZvtH0+v9YLxaXeFi3Ixv52KF9
	 qp4+IMQridaDWg0TD2zPO+2GbtQTBHll2pyfYeg5tyDiBiTogTOnex/Y8TZRR8y6VEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
	b=5Rw37bzkQuwoD3+YBj1sDrpYSx4GehgbxOphV0cHiG7stw2cnwcZRzj/HraIdPBqrMxt
	 X9SYyqNXAhEidIcGTJp2NaTazkD6bZAyFOYx6viErgi9C7HjjXptHRTbjaAk5S9HquyC3
	 jouSz2XhRHJNb2yl/qINQFUooe3Xg4e07HnGp2S7hZyC47gDkGlKuZWfNLiyvyLMAaauO
	 ULwif1Jaqa/g7MiHSrADPx31tWngzYCbBSu14yNxvVZvyGvt2HDqKHYg1WJPh8dy+Gic8
	 LWto+DGAECsLGVZKg9nwe5gkwPPy4kapwPDrXAsfF3waP49GXc+/ctI4Xp5guTxdfOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD5B606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD5B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso366940f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942409; cv=none;
        d=google.com; s=arc-20260327;
        b=A8dbDS1wEKQzGGRutr6UcZ63vl8wReG2apg/Mgbp8hvYgdwHLNUMJxc3/BiDQKnSWd
         3vmJi0gGCgIxaDY1Wcg2y9bbFmJOek7icjHny12tpyNPekKgJzUZwdK7wiBLtCnN4Fqq
         W4iWAj2Bnu8GcFBzTU42EoFVBJeMgksFZyByxFIUfivISEYfMrF/THNkm7AZjC9Dr5rj
         EbWvkD8WasN5xyhULOOnHFriVrcyOc6OIo2bzDtijdZzvQjbEF1hsCdzL46NjlNU1pRp
         AcsI9uezapJNcFDEUXYRu5rB/5YfRgjipkl1jFi5BvbsA8PA4h9/46bb2jcBUIud9nPi
         UDsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        fh=0ZfGhrkJ0km1YkOAzLh3ZOZpod2iEi0a6odRv1Byem8=;
        b=n2tMqN5mZge6qBy1u9oehFSpvq21tYhZE8WHTMrbJmBj2UPpLSm4kkzaFRPxvRKhEG
         MlUn6v7uRxC80ygvzXhc2PAa5TF8Beotxp2dxvAdaF+y6lecDXxVMB+yyaZl3OC0+cfk
         9YDABEO9xI4OCccL/Z9pntdAvlysf/aQOA2CRqH8oCRUgEB9w+QzzTH3SdGhpl46Tq2H
         enLX0TOsur9cYJEf4lvXdBHC1awsUQBGh56VzfxWXbOHRAvwekuRwxgZ+QL6Nk/2qEPU
         DcIvO4RGPuX1AnkGglEz0CTILeWOnthwj9MO3xYIShFOIOCSawPYb6VZJ+0GwgPvzlNE
         zkuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942409; x=1798547209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=usNDcIQxLHZo+Nm2xFoguS+1Ebt15RAKVnEfSp9tkMKcyO9DSQsM9oXWERHwVPkw3O
         zwdih+TtrdtDzEJX3RZchqbBs5QixUVY3kNFn7sFpJkwTfy5jHu7YKsnj6EDaAOn28nn
         9TYFVax6kFB0YMXDM9IDeIB869LG+jp9FQtzFQZmcSifeIYQBSUsrc9LuTJTMWIjks0d
         o2cDQ7fNqCogqA+/W+uutEUm+wXU6ugH7B/osi4k/vPoyc0xf2w/SC7f2noFqhQkyMMc
         7z3t5qTfMw9KKYFwSuswQbe6NtbZb2Qxo8brOgM1INXkvh6g5u0i5zEbf0o1w77NicZ1
         R1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942409; x=1798547209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=wtezkX2eDfuITv7WnhGk4lGnploQ2WqSfjlTHEaqgTGI7uJgXyW8JXDwIhJupEScny
         E3lFeb++P74AtrhfsPeJ6VHd0/uANzF+VsaoNzGFoQsMI8sZbxUteY3EWxB0uZPEUwBD
         lSSJNKEQprKR5d+GWNghwj0SYeEQmVUzjJzK9PMVIJZwV36S48KsgApHUe4wyA9x3HHS
         ujHeZW5XTRrvsFKXQdV6tdJyiEV5ip86F87Ry7EZR2HQISbK5NcoYx6o5LX9qbk8w4rG
         jEtJ6/erCqoehpjjLrix/ONCu79DhsdF4yn42Jc6Y/i+15ZMnCYcoAyflnDRiHMoco82
         pVPg==
X-Forwarded-Encrypted: i=1; AL+hErHNS42okP1Saa13F6cE+oxj2T7RHRaiSlVgAo2xf8NUc57CK3EAg9PmSB8uHKgSJBQktO95y5nNdSok@vger.kernel.org
X-Gm-Message-State: AB4q+uHea50cTAwS8VhwJJ5tye/XTA8wmxYUPxC90aU2RuR6nT7uoqWD
	dvCxOs5jMGwUUTU7Bqzpq0of/Nx9uRssfoVvarROa8rLkfnW7c+UN6EmhnQvk85Rg2ZdEDUMBOu
	pHvRhAfFx48zgYar/Y0xf4eDtbGvvePQ=
X-Gm-Gg: AZFdTZfcyjFw9DSWFtPm5Pr5AwmrP8g0WsY3f3eC5jXd+1tr0LJ0dQOTtdStppszUKO
	ed6I5y6yWI6g/rP4Mx3buyaAWR/MLeEb7imwzrv8wwzUhlOVPeQF3BssgMMjSsutvR22rOk6ZLK
	2VbIgqQU4oEPst9gtxitjZJI04KOswx54tCxPykem4WvylpV7L85azE5bGgFkWln5/uu2HpxUI+
	WaM1truOzHGHF7cfQKePUvy5HlGnTY9mzXmMD0SNCtccvAbOe6ScuVXVKKECITd7IQGyGx2BHW2
	OgRh7Eu0FGSBUq3niSm7fTy0o2kcXSiNm6m3vvgOQAO0LxJle+Mb2tTZpL2z8g3E2Re5K6KBi5F
	gSvj/Xh2mbgU8vSho+VO6WYMMNnZom7sXMvZhWgjdpB0ss6UV5IyTjLMryR5e1h2RihIQVEnQLt
	tiG7B4bwcmwJyGsiFBv7qxyT5M8c+kbjfRdeD3Etx+ZWGAurN/nBu81qbujNlYrvm8rUc0MCZz+
	zCZc8WEGw==
X-Received: by 2002:a05:6000:45ca:b0:4ef:bb72:d9ca with SMTP id
 ffacd0b85a97d-4effbcbb84cmr2665816f8f.13.1797942408600; Tue, 22 Dec 2026
 04:26:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:26:22 +0000
X-Gm-Features: Aa3M54ryrDzMFH8UxqkU5kEDyOrP4UhoGb4MwLfzS0V37CoRqUsBp0GrljSvV94
Message-ID: <CA+V-a8s0OhU8YJy_bPEc2Opoq_trFNhhBdLms9pWR94nD6thwA@mail.gmail.com>
Subject: Re: [PATCH 4/7] media: rzg2l-cru: csi-2: Reorder struct
 rzg2l_csi2_info to avoid holes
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

On Wed, Dec 16, 2026 at 11:42=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Move the bool in struct rzg2l_csi2_info to the end of the struct to
> avoid holes. Move the assignment of the bool in the instances of the
> struct for consistency.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index ffa2f138cbac..59bd0faea8c4 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,11 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> -       bool has_system_clk;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
> +       bool has_system_clk;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -441,11 +441,11 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> -       .has_system_clk =3D true,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
> +       .has_system_clk =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -569,11 +569,11 @@ static int rzv2h_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzv2h_csi2_info =3D {
>         .dphy_enable =3D rzv2h_csi2_dphy_enable,
>         .dphy_disable =3D rzv2h_csi2_dphy_disable,
> -       .has_system_clk =3D false,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 4096,
>         .max_height =3D 4096,
> +       .has_system_clk =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
