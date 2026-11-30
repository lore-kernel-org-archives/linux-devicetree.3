Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048215;
	b=sIolmkmL1mmWd8XBGpp0/kYqUZziASPpwCuiQmS2jmosNvxvoabCF6xHz2CQf1gHklFa
	 yXXcqh9hnwGRbepy7k9XW198siDxp3EsUs16oNnPMLSa5lopC04rwjDy9N2XiK/EQVYV2
	 Hx78k4DXUqg1zPodKjAZUrejVvClyadiXTBvQMV8VzIczFypl7xJ68PNIFOif77RhQ/I/
	 YrmWEMb9i++z9idx6l77CxSPc5DKTYEqXcoBc+9SBjDp+X3PpZnRlOTqrWjzgALa0oY2R
	 wmyDrDp1eHZ2tgou1y01uQClV2QEYmsBl1jFyR3XZdAhZVurS6ut3jpsnSHpdh/ssXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
	b=vYjRILmtUHnRqz0ySyoJP+7X6fMYY1kUL/ynqZ5CNmZ4pM3DttUnSQOJqpk0f1tX9FGy
	 iWV1yWeARaNC62nDXs+mX8Fjuw6B0MVzHIye6cFOyMSsgVdlD1WNwFwcH01DGRHA8fsZP
	 gHPdzKUhRnerCncCF+WOTiOkPPMiuApdYAIea7QiJDtr2eIKPGTpu2n97cY5HbVAu8lOQ
	 Ij9AnSTvZGVL7X928Ja+41x8q5DfO181wSTBCQZG4YYd2KSmCVv9F4UbEZsSLOu2W4nA3
	 lCOBKFlAN14RSMZrWZV+kenzxvErNiWnbWfJKukuS883KBcNScWgB+3ySNjkqSbM0qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C819606A32E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C819606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862b98b2e47so4128012a34.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:16:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796048213; cv=none;
        d=google.com; s=arc-20260327;
        b=DpCXQd4emrJPudRsT9ZdQBsEJe/Sjm8SUrfeDxet6UTKOY1/kqVdHrISOheu9qQuDC
         Pq/V/D6CM1sWkfIFo/V3jxi+dUgM6KuEHaU+r/cfcLZVzfdeUfEiki+rk9EylsTtR6J8
         IzzXjjbZvNZ/rZeCzYbLPuT0+DuXUX8FUxTzFbd8M6Xk07WSecNvBFrk/d6ifl1Tcnsm
         KNNbiROuS0eDFNYparpAsorE0YU0ehRowXkRRMG9iPGNkNvet1S0+wewhlRo5Krr/vac
         VPdPbnc4HECfsC1AN84E26ZBHRD0ld3s2v3GdLtKUvvJoBbkrQiNnqtHVTbfruwzF6vs
         YwfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        fh=l22awgDqD0Hq7r4keXnzmQ36cydoMXdUee2EgFQ3frI=;
        b=ctGaU82vezf5XrHryKuXhyZnAsKVpg2x3u084+RRw5FHCfLPdyibAPGlorQtVohUov
         Vt0cHA8jgkGtwcKQ1rJr4hRWfuBGcCaXcdcuxyO19K2uiuEdn/AyfG3u5AVBGsnoQGtb
         3DbZVqpnReVLXzHeVY+crhHVI4wOIBkYr9PEbq0E89xV0KkO4KFLl1g5jRAXSVbjJ9+H
         Y50l5nGkCcSF8gRKMQWYlvVMS27uD6wxzqghnfA0u+jIG+fgjSD/iyiuc9nzT3ewMoHI
         G3U/wU6fveBFuJcoB5u/C/ppYE+vTDfDpT9uNOed9qiDXeZuQ8Q4KgYd8F3pZn7bKRfC
         nFtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796048213; x=1796653013; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=JH9hPZmzDX9fx4BoICT+nREDgRoRnexxSoC/u9BiK7EPA7HAvMXzmSRCBJcYQFTkNH
         a2ryyp5R7zkX1mQoppxBD/eT05zIdUX5TtjvI4VcBhlqL/adPn0aZKFyxn4G2kjlRmyn
         XhYy+fCp6j4qxwcMHmov1jNiy3PZ0ki4XNzvKa0qwLPCoVAxmwLr0G3Cpn2sTgUENht5
         oE6xzMdnJFGA2IpFp4atchOgNoBJCZgOXuwO+02FrwuiO2ufUk0jbr4ggSa0Jq/nDN+5
         Gv8xZUcx+V9lrCK2tW2s9QWGF1f6CVRvDkSNFfyjlEsRhps1qS31ec23o1Vk1uXjrX5a
         ls5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048213; x=1796653013;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=Nx3s0ZC0JP2HwwUWrS9QK78Tqfx6BEoHZ/RfqZqOCp1NxRW4QNf6JfDiGWoHmjkw9e
         oZeW/dFb5CdCqzTKVdxLATqr3sH2qe+CEb7c6fSyNiwGXQX0sOH5yFNvxUqUbAZIIAwp
         m0qRRtFqCnfLE5HXx3X0eGFq8+Xt+TJwiB1j1p20QpA/prWZoz3BCVhjaBMNydHXR08L
         0twZ958gWB6RE1JL6uoVVuKEpfkNhWaCOU1WjeD4QK+uMcn8TurLbHBXI6nMXmNRoFh0
         mLOj4VjxUkSsfqmxpkdY9l7/+mL/z6egEokYdyPDl4bl7nOOOLepa5UB9gk6nP7Lp+2S
         lH+A==
X-Forwarded-Encrypted: i=1; AL+hErHMfeP7gkgguDELlmiLK/1sqade5SLd7IvXHCOXYsn6cfaDBlrNfShB6X+1LBlKvwLYcebuk2cp2qZ5@vger.kernel.org
X-Gm-Message-State: APuU4Z8PVJDr++1Rd4701ECtdYJhuN2DHLUO0YZfnhidYxNEFaTEzQjy
	ccVJN8JkFi/RFXYi+WMG47tG7YzYR80vFIvL1+30+fie0ivkTEsBa6HsZCH32WrALUHH8Hdr0L1
	1T1NVgDg2h7utEauVgsb7wz64UiOGxUnGZIFaj9QNvw==
X-Gm-Gg: AZFdTZdNmNbehBO0Cb4m9RDH3KhzbJeaOLis+uKW5p59B3RUF163Oz1TJ1klTSylrJ4
	5flEgOTKY47nkZbPoeqcOaXVnWQlTEJJysSzP9ZFfHaXuAP5sMEzN4mZX8C9+9gchTKgG2Ri99K
	AyoIZ4z0fRLNAKZAMtkGOsHaukBf8T2XwMZdN0nvieDs5denW6gv9DyxAPtCCcOj01c7L6jKnlW
	eSxLmbpN5U9Hk9O3lzfQ24A77c4DeMrfZr3xJ5i0ecFdWedMLoUTygXoFNf0lgTa9gx2Y+Jzieo
	G+1+ymbhs9q7vmh0wgFvEHli6oOjWl6xM8lVlL3grgX2+ETSYi/lhiypfGgVsMfctjjIF/skUef
	CYCZomSJxqpjop5ZaR26zdnFwYF3O/hm00EaP50SmnJl18BXukMZmHLb/WzCzfkXYjyJYb8GwNO
	MnIe9hEiAdA67ihZEH94zdLVMtVHDtiETClxXKJEqkofZf/42lqV7+HQ==
X-Received: by 2002:a05:6820:c7d1:b0:716:d143:4692 with SMTP id
 006d021491bc7-71b39478890mr21665875eaf.33.1796048213281; Mon, 30 Nov 2026
 06:16:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-2-b33a1332fdfc@raspberrypi.com> <20261130024407.GC4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024407.GC4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 14:16:37 +0000
X-Gm-Features: Aa3M54o1BHSVkDAArTleQK0XDUm2lFzKtc7Ck85Mpg8MMvDxEBAjFpu7O_9WE-E
Message-ID: <CAPY8ntC=fkPetn7DTzCt1LSwWV6ub_CA5++go3rZAxCUfM30Lg@mail.gmail.com>
Subject: Re: [PATCH v7 02/18] media: sony-starvis2: Reorder link frequencies
 to remove lookup
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:44, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:23PM +0000, Dave Stevenson wrote:
> > link_freqs_reg_value is table that just reverses the order of the
> > link frequency enum.
> >
> > Reverse the order of the link frequencies so that the table is
> > redundant, and remove it.
> >
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 31 ++++++++++---------------------
> >  1 file changed, 10 insertions(+), 21 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index e62cde583324..134fececac5c 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -187,25 +187,14 @@ enum starvis2_lanemode {
> >
> >  /* Link frequency setup (DDR: lane rate = 2 x link freq) */
> >  enum {
> > -     STARVIS2_LINK_FREQ_297MHZ,
> > -     STARVIS2_LINK_FREQ_360MHZ,
> > -     STARVIS2_LINK_FREQ_445MHZ,
> > -     STARVIS2_LINK_FREQ_594MHZ,
> > -     STARVIS2_LINK_FREQ_720MHZ,
> > -     STARVIS2_LINK_FREQ_891MHZ,
> > -     STARVIS2_LINK_FREQ_1039MHZ,
> > -     STARVIS2_LINK_FREQ_1188MHZ,
> > -};
> > -
> > -static const u8 link_freqs_reg_value[] = {
> > -     [STARVIS2_LINK_FREQ_297MHZ]  = 0x07,
> > -     [STARVIS2_LINK_FREQ_360MHZ]  = 0x06,
> > -     [STARVIS2_LINK_FREQ_445MHZ]  = 0x05,
> > -     [STARVIS2_LINK_FREQ_594MHZ]  = 0x04,
> > -     [STARVIS2_LINK_FREQ_720MHZ]  = 0x03,
> > -     [STARVIS2_LINK_FREQ_891MHZ]  = 0x02,
> > -     [STARVIS2_LINK_FREQ_1039MHZ] = 0x01,
> > -     [STARVIS2_LINK_FREQ_1188MHZ] = 0x00,
> > +     STARVIS2_LINK_FREQ_1188MHZ = 0x00,
> > +     STARVIS2_LINK_FREQ_1039MHZ = 0x01,
> > +     STARVIS2_LINK_FREQ_891MHZ = 0x02,
> > +     STARVIS2_LINK_FREQ_720MHZ = 0x03,
> > +     STARVIS2_LINK_FREQ_594MHZ = 0x04,
> > +     STARVIS2_LINK_FREQ_445MHZ = 0x05,
> > +     STARVIS2_LINK_FREQ_360MHZ = 0x06,
> > +     STARVIS2_LINK_FREQ_297MHZ = 0x07,
> >  };
> >
> >  static const u64 link_freqs[] = {
> > @@ -914,7 +903,7 @@ static int starvis2_write_common(struct starvis2 *starvis2)
> >       cci_write(starvis2->cci, STARVIS2_REG_INCK_SEL, starvis2->inck_sel_val,
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_DATARATE_SEL,
> > -               link_freqs_reg_value[__ffs(starvis2->link_freq_bitmap)],
> > +               __fls(starvis2->link_freq_bitmap),
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_LANEMODE, starvis2->lane_mode,
> >                 &ret);
> > @@ -1177,7 +1166,7 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> >  {
> >       struct v4l2_ctrl_handler *ctrl_hdlr;
> >       const u32 hmax_4lane =
> > -                     min_hmax_4lane[__ffs(starvis2->link_freq_bitmap)];
> > +                     min_hmax_4lane[__fls(starvis2->link_freq_bitmap)];
> >       const u32 lane_scale =
> >                       starvis2->lane_mode == STARVIS2_LANEMODE_2L ? 2 : 1;
> >       struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);
>
> As far as I understand, the driver hardcodes usage of the lowest link
> frequency. The LINK_FREQ control is initialized with
>
>         link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, &starvis2_ctrl_ops,
>                                            V4L2_CID_LINK_FREQ,
>                                            ARRAY_SIZE(link_freqs) - 1,
>                                            __ffs(starvis2->link_freq_bitmap),
>                                            link_freqs);
>
> which I think should also be updated, otherwise the control will report
> the highest frequency.

Potentially, but rendered irrelevant by patch 6 "media: sony-starvis2:
Allow runtime control of link frequency" which removes this hard
coding of which link frequency is chosen.

> A side effect of this patch is that it reverses the order of link
> frequencies exposed to userspace in the LINK_FREQ control, from highest
> to lowest. The order isn't defined in the V4L2 specification, but I
> wonder if it could cause breakages in userspace.

V4L2_CID_LINK_FREQ is defined as a read-only control at this point, so
what is userspace going to do with it at all?

The likely only consumer that is going to do anything with it is the
CSI2 receiver, and that will just read the menu entry indicated by the
current val.

  Dave

> --
> Regards,
>
> Laurent Pinchart
