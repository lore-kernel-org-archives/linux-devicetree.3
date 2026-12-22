Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942997;
	b=dVx37Ayci1l1yeNpAeCn0i8Mhsrw+EQphbas1xvHPrLY5XQ7/3N0SRD4ASYFCnYy3qof
	 0qjXqtAR91WYsBpXbqOgdJ4UOfv7rCsVkXXYCZz+Mhwn3nCnuYXScWUWtqRMmhzmVuwq/
	 YEFV0fo0hefFQ5YFXEpCRw2486DEGrtIiRkkbjj9WKzI1t+0GA/P3LXuuHyikUdAOV2kT
	 n8NGadfs8l4mYT+FwPTys41duARzsfX1APmnR781fMQ3JUVOVgzThj0aFwzR1kichX66/
	 PgCtbcokKewUtphlm0g+TQX2fS+7ZYtoGeMooCUqCP98e0yAHNVfPlKftSuKnzQKC9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
	b=kxIsOyg2tT8EXbr5AlVWWtUNojWDT21Yu3lIjPeZE0uhR4432l90dJoORcrqfnm6QcXA
	 DrL2mZw6sIvkuVoFluyW3+ErHPWJUoCYwJQmXtW98IdzWELlV6rDYK4z/D6Xuzg8Ye86i
	 u2roHItP8LeW85ilzlOsuUSryXSkWNu51WgaFvDdqD4vji+XNW0IfGL3XdHXhM72ZORSm
	 /jdonL4fxtF4nqyJPrTkiJT8xGpvblJG0tKFwqgNZ04xdKIcp0EdNTwO6czjCBLH0DZCD
	 hqqvSd7pl0f0TKDNsamYvRZLTiaHSmGjkeWo/5iNo0NnO88uMP/4c861hXSynbkOBwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EDF606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EDF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso428632f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942994; cv=none;
        d=google.com; s=arc-20260327;
        b=Fp+7ozzYdD4cwBqPczd36BV8Vfhwq1DoLnLLA3jLtU0SApvjBJT0YLUYoPIBEtfHxJ
         XYYNUnJ7ODf4izNZ2JNgaAdBZEDYkWmQdcqERT2SV1eDYbOG1Ysljwa2JcTvYDSxsLSK
         xYg/HrthH1PMJE/gFmKdF1xojFjKxs8nKL6rvS7Ma+UGZoZGWJGCf2M1W5nx7xD9nawZ
         r6/fA3Jpgih8qKBwDmhsv48oLr/ASL2/FLbMnzeMhcubRjzffPLRQLgnFncF5Of4tQ41
         T65PIBgacpn9suW66Hcn9ZFYWloQrzOWkY4h05iawLUmocmM5ysT77bYY+Jr4QyWxlFr
         WFPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        fh=NKHo2E4SL+3Q0//ZK5tmjtbGUX/gptyov3rp3i1f4LA=;
        b=iN6AxR745OuDdCMc0Gq4nhmGAJ1whR/9GfBfoLX/eWv+t8vK5YmNIAhkYmJFHYznEc
         bztEv+8tWisepYLEDPDH7jDEY1WqufuDjxQXDLu1MCgW2du2R8Nt9fZbfxlSPOgp8sJ4
         OrQAFVh4lU7hggAXMYudbgtBqVUQcS1MF3XOXWe00DpXQBMlEHC1lwF3VFV55MEpk95B
         cIqDabFETeheFlYaCjoPB/gQ7rJNRnrfHQ4KxxV08fxbfV5gIc4eK04XAtBSJOwaX+Jt
         X+/01B0szEteoArhMPZNu6EKJarbUyoLzp2uiET5DGAIvLBpVTYVIydUm7kW84WZg2ZA
         Sb8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942994; x=1798547794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=GBHTaCb99COT/VkR37L2Fl3WPB2NY5tZRIX6WFF1wlhL0OTGZnCuF7GwWjmifZWuZa
         OKWqtUyF1EU23Ce9JeWGg7PJDbpF/DWlAkss/ybkaxxRRrm4qK3PYKN48qdRvanhLo8Y
         saweclkNrAeLYa4e82cZRe5xwwusYqwSFy7OuMunsT2wZmvrNgQ8wu6uLEYnhShNiOQU
         RgP379hWFjIOZVVXB2v73/Mc6l0AwPG0ozXF+yQMz3b7iFwPPZQIfndPfGicC3YMEuzG
         +Owi3D/4CzD87rDDhNVDLJ8JdDOPL+fptERFFrlMYGLBx7wPBcvdZava4scNCeAk8veZ
         EUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942994; x=1798547794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=M6YLuVMmFiWNdfmA3fulLUjmMAMl0aPGO87OrLJ1mLP54y5aRdlCRZqAoo06bn30Z+
         SeEL7lGY2jXTcuSosb+B6KDW8NVPhDItccn6wYJAuJx6atvRuVgpYNOoLB3knAeDwfG1
         dkcCwhPtNlYb50mp/VtTOuD2je1NPpodMe4kEvnNQSRTPHk4RiDDt070x/vdWApOg+ZX
         2P5F9yBKwtGQ4T6sQJLXaXT6Mi8LogP500rc/Yy8mFl1iY92qOgtxA/sKZOFjteaf5Au
         mDzro8BEVBe6CvPa9rxg1Lbw1oFW4zwjGQAwZa5xstq6RDpFlUrS1XZBhGt5P+vR5aBr
         g+Vg==
X-Forwarded-Encrypted: i=1; AL+hErEkzsBjiKsa+9BJnyN5lyTP2nl2SsUiN4eE0qtob9IEob343vBZtim4juRT3AcTw5UDj/2TR27tTN6c@vger.kernel.org
X-Gm-Message-State: AB4q+uEn6o35O93UyShcwxMw3pKGrNVfkragdolme/JGrqGyfzmErhuH
	TTd6hS+wHX9m3O0m6v9eOMYErT54ZQRDFkbQfkfwZ68TyPDDsFTF/Rme1P2UpUsYn00k3hGIsED
	LwvMGHK1Eux8UmEHeKpn5f64Zk6FYUEw=
X-Gm-Gg: AZFdTZdrTPhY1O8vXwjuZp66fywgMIZzeRwevl0xMxNSj8Clu8XbbQyEHWeZfKlgx19
	lbd4H6TCLx32OMjarR2X/2hGIyIwJRTmLmkkUVXpjybgwoltOJXjWTlPoxC296zeZIZdByIqdtU
	5AagBXqKKkT6hrJqdxtx/xT75gBIeuB52h4luec5pHC8lG5erPGVkXfOvWO62uSvrE2IK/ed0Ni
	XXSbTI0dwgRxPEioKPXR+iJUm5nyEjXDwdvEml2LWSDUbsFPA2fI/xUhrUCFmgSnItLkPy++yt9
	DGc2EUco1bpXlBRCe8SJFcviukXaXWER8TLr2ZWb05485QfB2ZZHhj9x7Un/9crs8LEqRsyWgmo
	Xe6Rh/w+NhhCpP3FgoYmz5+pAd/HtyTtf02Q16iqbUfciL3fgp1Lc9ydpkWddGhWoqhYMSqBNTH
	RKqLv250ulUMfjXsZ9yWPHA/oUxdvd2YhV+y+HJHE8btYniRpy0eXeH4408AQ9HePbxcUDuzvas
	9VvEeQJtw==
X-Received: by 2002:adf:ef8a:0:b0:4ef:3c12:8837 with SMTP id
 ffacd0b85a97d-4f00e1d8e68mr2628134f8f.49.1797942994555; Tue, 22 Dec 2026
 04:36:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:36:08 +0000
X-Gm-Features: Aa3M54onF_y_EIO2RBRHjuAhJdcp4EhE7ALKl8Sn2My2GR15yEHtSzsOdtARc3o
Message-ID: <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
Subject: Re: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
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
> Add support for the RZ/G3L SoC to the CSI-2 driver. The CSI-2 IP block
> on the RZ/G3L is similar to the one found in RZ/G2L platforms but
> differs in the CSI-2 D-PHY timing values, maximum picture width and
> height supported and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 92 ++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 8f6f5cad0764..5fee793607bc 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -248,6 +248,81 @@ static const struct rzg2l_csi2_timings rzg2l_csi2_gl=
obal_timings[] =3D {
>         },
>  };
>
> +static const struct rzg2l_csi2_timings rzg3l_csi2_global_timings[] =3D {
> +       {
> +               .max_hsfreq =3D 100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 20,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 19,
> +       },
> +       {
> +               .max_hsfreq =3D 130,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 17,
> +       },
> +       {
> +               .max_hsfreq =3D 200,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 15,
> +       },
> +       {
> +               .max_hsfreq =3D 300,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 13,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 1000,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 11,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 10,
> +       },
> +       {
> +               .max_hsfreq =3D 1500,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 9,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
> +};
> +
>  struct rzg2l_csi2_format {
>         u32 code;
>         unsigned int bpp;
> @@ -455,6 +530,19 @@ static const struct rzg2l_csi2_info rzg2l_csi2_info =
=3D {
>         .has_skew_reg =3D true,
>  };
>
> +static const struct rzg2l_csi2_info rzg3l_csi2_info =3D {
> +       .dphy_enable =3D rzg2l_csi2_dphy_enable,
> +       .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg3l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg3l_csi2_global_timings),
> +       .min_width =3D 320,
> +       .min_height =3D 240,
> +       .max_width =3D 4096,
> +       .max_height =3D 4096,
> +       .has_system_clk =3D true,
> +       .has_skew_reg =3D false,
> +};
> +
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
>  {
>         struct rzg2l_csi2 *csi2 =3D sd_to_csi2(sd);
> @@ -1067,6 +1155,10 @@ static const struct dev_pm_ops rzg2l_csi2_pm_ops =
=3D {
>  };
>
>  static const struct of_device_id rzg2l_csi2_of_table[] =3D {
> +       {
> +               .compatible =3D "renesas,r9a08g046-csi2",
> +               .data =3D &rzg3l_csi2_info,
> +       },
>         {
>                 .compatible =3D "renesas,r9a09g057-csi2",
>                 .data =3D &rzv2h_csi2_info,
>
> --
> 2.56.1
>
>
