Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798538054;
	b=kXN0Sat/DeXxuWtbM2lSKVSeVKupc/BL3f10mEumxVP5yGkVpNWLjiJ7hYz6L3Vja8fx
	 10TZvLD4wbMH1aqCOEfArj/2WfTPn6xDcG/ZLk3Slx7yDg5gN2aMsoUgfPvRKid35K9+j
	 jtKNnxDDMnjqLxXo1q6uSuLH800qRWQSZ+DTyfnqAz6Ml+YRTW3YM4pmcklTFMggc60bF
	 PBQIrOFkcNgjKN7dAvCBNiQnukmF9+o096P1OJ7AiqJB7m47eg5ACaNi6/VnKFggvUsmx
	 sWZAA0QDa1sFPETgJvtvABpnTrQPCvr32d7rSj0+2NTJ9wFt7/PYoOaaMV2/16RBQmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
	b=V2JQZNjB2XIw+GlkiPfmzsf+Ml6z9MR/QykcCF9YXck3pODNZAyx7ygTDZI8CkBcfDf7
	 2xBhaCM6F7yZsPQ7RL8mY09Wq6PWVXl5gPZIfGNMOHpx2F+tc8MRawdKEAAOTapFgP1cW
	 KUgjwwmS+MVtUtyVPhC8j3vAzDvuxoQh/Nzjz2yTPf2Y4vY3UPbyHUEqVVquYiKrtAkf0
	 L8mH6uJYoDmFRCC4LNuqgtHAaShE2PJWjbx83jaYvle9nVA9uWQKBMcgPW9Ta8DM07dBc
	 GBCtT4eblLPoZGjoYg5fWDhgki0Njj3EvAeDI4aRSI1krnQdu/xYSLtHXqVrIj2BB7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=J69Icw2q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A56D606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A56D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=J69Icw2q
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso945029066b.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798538053; cv=none;
        d=google.com; s=arc-20260327;
        b=FvsnRfvFBvto1s39ophfO/IOCBlvqxnAVhcEjWQhhs5TZTaAR5YOm1OrOsX/CfNMdb
         kJM2ZR/xNuCDJ2hvIz5JlvTwYyi5TOgsIdKv/qfE8QascaqqCCH0d0FvYHG5A3vXyLYN
         ZmTJSxWUPJEeyCM2wPUXPnDZHTLM3IutSOAhdyzc2o88tKVNBIyutZpiJ4wrm56Vq3jW
         1aM5UNGjfKjXwOdHX9zHysoE6obbxE6Nx6/9LMMUVafHAXR6ugb2Q195HEDbWklFX6bW
         LTQL4JuS3yvsPu9ahOriRkwfv0YsSgr5rsIyw357SuPDQ8EJB8cPn09mSnik9LYf/2ba
         Id+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        fh=CVjPvYxmLdtegiqWHaivNsNiRhsgHg/J85GC3DzIfY4=;
        b=CTHiXihVLgAJM3dmS+4+4iPR3BYy8R6a7I2EwQhM9p7yt1ERi7iaafM40BiZ82zALB
         2mRC8s0FIR2b7c868nn1789a4nUJftXrBO5kcIx+aQKKuqg2SsRTnfyWcWUGzG8nl/0W
         62cQZKDK/oNmLf0uLeZ3Y6T04f0tsW8fw0TzIhL5diHvk/sQH2xBJ+uof5XfH9szOpJ5
         J22EGEu9KAcQ+5jzoImqEHROC0HZ7ui0wMfC+Yhp+xAm84GMF0x+urPuOARZtKlGkKST
         M5339Z1+2xZ4DrTYCxbVrWiplOkceIxcMXwTE/f+h4FJxw0fSh5pX6D0z5sykVfYstjO
         RJEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798538053; x=1799142853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=J69Icw2qepv7F1NlBKH2U62r5hT/ebJcDPC8ezPBOqOIZxz0T9l1YIgR1ivQTLzUxx
         FTinlWCCN+OhtGj55jZeojwUBhEQI2VVvS5PxnLP1I1861FbpFEG/15SWlkfWJ6mfK+3
         0FpOKGjhrsaBmAL2qyAGcIZHiPMynXWpQeemiLTm05oQP5X26AZcKP4ZrojbH3pWm1PD
         2idZw7It5L2DGEJBBF6XyrjAX8KreGh/CINj/fPvNmTTR71ImFrugopuC8MCyQ6Pn+bf
         zoFkzNbeJz1+M2tRAolRF00v0rGfIpZfz6dx0BhnM6llRoJ1vez9i1f3VK+an+LZN4Kr
         ZgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538053; x=1799142853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=mLO32MmGGq1jygXV9KK49TU+mU57VNGmdtLBWRcSve/ijhnI1+FV9JViNArZx5wWk3
         J4j1ydhtNN72Q3zzatUfuwHmw5kXZsqDWOtwIIi4ig92Z6VTJ4zOHjsPWA1aZv/h5ADG
         R7cPgpc2fWip5xFz8iZocLf9AvxQY6v/uAbQSfkDFnTrq6hHtp0zdaACoBDai3bUz27/
         esoJZP46HOm8J6N0wggwIPZj6dyl4LytA2ohqiwXAn9nW+UXoeRdlyqPaC/VxGkFDPGx
         6t13KucvMaD+PFRj6+tOTHCsVA8CvjJhVzcZiau+TyDW/TrHJR26qz2t076ilPdU6wck
         Rsnw==
X-Forwarded-Encrypted: i=1; AL+hErEYHkujVX0MJpurY5cGL8W47XfcpiXc/H0Z5GXxrojin9/jOdXDKZSEy44gUTiIkjbTX6WFzObIsL0S@vger.kernel.org
X-Gm-Message-State: AB4q+uGtwwwgBqxKucjAmgZa++jptGBVNVy0+ocuRsxItKhn4lQPxwlt
	Usr68l55lcwiqQGbvV4SW/nGnP0uBV4nyzzwfeC852dbubf0nomPOV4prLo94/gIsWxFIA3+fkR
	vN2y75mdDebSe2KC6+s6Cplw4DYPheQiIb3+yd2/TlQ==
X-Gm-Gg: AZFdTZeZFqPVXL2RiObKlNk0EYC0LH9SjWAvKOqAHDaMATJVPePiGl/cw0dg11WlpRI
	KTSdSWr4t6CX9G9wX0yNS069ruv76VSsti39ah4Lxf97Gr/oWfx8pmVGK9bc4EIW+04zspEARnu
	7s3FlIa++HbFly+Wcbu2RF26JUVlkGcAB7PrWfLr9XLac3DOgJcH+bOsf5GbK35fhV1kqvCZANm
	wG4vZKP6BN9qAgdfQoo/d+DUNa4orDtK59yrBeLH5S+gi8plemuMk6oHwfrBJaWE1nrR8MTkCTU
	ove+6h5ecn/M2E0F8oWUMaJzXAMVunyIToZRWpIyax+6g5S/0ygAFk4hoV62A2wno/5ySDsm+H5
	jK9zpGPwOEG3wAC2ckm4lMrpY4ZJlhskI0jghkU3sypL2+Nu92ye/t92GRs7s+yGyiZpErIsRYW
	KTylGoGFmeavdoOCJFW/QhK+tM2qfUifirMzgi
X-Received: by 2002:a17:907:1611:b0:c56:cc8e:ea51 with SMTP id
 a640c23a62f3a-c59ea5d8a99mr1204203366b.6.1798538052684; Tue, 29 Dec 2026
 01:54:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net> <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
In-Reply-To: <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 29 Dec 2026 13:54:01 +0400
X-Gm-Features: Aa3M54rqg0OtCKQHW6Kkp0KeRQnQY-fGogPCw8X_cOBEgNCzpyStZkXKQZnbaU4
Message-ID: <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Damon,

On Tue, Dec 29, 2026 at 1:36=E2=80=AFPM Damon Ding <damon.ding@rock-chips.c=
om> wrote:
>
> Hi Alexey,
>
> On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> > The PHY supplies have so far only stayed on because boards mark them as
> > always-on or boot-on, or because the regulator driver failed to report
> > them as enabled. Once a supply rail is reported correctly and nothing
> > holds it, the unused regulator cleanup switches it off, even while the
> > PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
> > under an active HDMI link: the display loses its signal for good, and
> > the system locks up once the display gets switched off.
> >
> > Get the supplies at probe, and keep them enabled while the PHY is in
> > use, i.e. runtime resumed along with its clocks. Besides the PHY core,
> > the clock framework resumes the PHY around its callbacks, so this also
> > covers the PLL being used as a clock regardless of the PHY ops,
> > including rate changes on an unprepared clock.
> >
> > Additionally keep the supplies enabled while the PHY is initialized, fo=
r
> > consumers which depend on them even while the PHY sits idle, such as th=
e
> > HDMI controller, without keeping the PHY clocks running for them.
> >
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >   drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++=
++++++++-
> >   1 file changed, 46 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/driver=
s/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > index 515646f9cb64..dbfa7e8e53c9 100644
> > --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > @@ -20,6 +20,7 @@
> >   #include <linux/pm_runtime.h>
> >   #include <linux/rational.h>
> >   #include <linux/regmap.h>
> > +#include <linux/regulator/consumer.h>
> >   #include <linux/reset.h>
> >
> >   #define GRF_HDPTX_CON0                      0x00
> > @@ -418,6 +419,7 @@ struct rk_hdptx_phy {
> >       struct clk_bulk_data *clks;
> >       int nr_clks;
> >       struct reset_control_bulk_data rsts[RST_MAX];
> > +     struct regulator_bulk_data *supplies;
> >
> >       /* clk provider */
> >       struct clk_hw hw;
> > @@ -430,6 +432,11 @@ struct rk_hdptx_phy {
> >       unsigned int lanes;
> >   };
> >
> > +static const struct regulator_bulk_data rk_hdptx_phy_supplies[] =3D {
> > +     { .supply =3D "avdd-0v75" },
> > +     { .supply =3D "vddio-1v8" },
> > +};
> > +
> >   static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] =3D {
> >       /*                                |              pms             =
|      sdm       |      */
> >       /*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv,=
 deno, nsig, num, sdcn, */
> > @@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy=
, enum phy_mode mode,
> >       return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
> >   }
> >
> > +/*
> > + * Consumers may depend on the PHY supplies beyond the PHY being in us=
e, so
> > + * keep the supplies enabled while the PHY is initialized as well.
> > + */
> > +static int rk_hdptx_phy_init(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                  hdptx->supplies);
> > +}
> > +
> > +static int rk_hdptx_phy_exit(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                   hdptx->supplies);
> > +}
> > +
> >   static const struct phy_ops rk_hdptx_phy_ops =3D {
> > +     .init      =3D rk_hdptx_phy_init,
> > +     .exit      =3D rk_hdptx_phy_exit,
> >       .power_on  =3D rk_hdptx_phy_power_on,
> >       .power_off =3D rk_hdptx_phy_power_off,
> >       .set_mode =3D rk_hdptx_phy_set_mode,
> > @@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >
> >       clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
> > +     regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->=
supplies);
> >
> >       return 0;
> >   }
> > @@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >       int ret;
> >
> > +     ret =3D regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                 hdptx->supplies);
> > +     if (ret) {
> > +             dev_err(hdptx->dev, "Failed to enable supplies: %d\n", re=
t);
> > +             return ret;
> > +     }
> > +
> >       ret =3D clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
> > -     if (ret)
> > +     if (ret) {
> >               dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret)=
;
> > +             regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                    hdptx->supplies);
> > +     }
> >
> >       return ret;
> >   }
> > @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_de=
vice *pdev)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "Failed to get resets\n");
> >
> > +     ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_ph=
y_supplies),
> > +                                         rk_hdptx_phy_supplies, &hdptx=
->supplies);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret, "Failed to get supplies\n"=
);
> > +
>
> I'd prefer to enable the supplies at probe time, not in runtime ops or
> phy_init/exit. The HDPTX PHY PLL can be used as a VOP clock source even
> when HDMI is not enabled.

That's interesting. I presumed the HDMI PHY PLL is tightly coupled to
the rest of the HDMI pipeline. Would it also work for driving the VOP
pixel clock while outputting via DP, with HDMI either disabled or
driving a TMDS display with a system PLL as its dclk source?

None of the existing boards enable this scenario. If it's potentially
workable I'd love to give it a try, as that would open up some much
needed flexibility for DP (especially once we get to the MST support
enablement).

Best regards,
Alexey
