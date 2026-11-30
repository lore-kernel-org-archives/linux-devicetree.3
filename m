Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052830;
	b=OgH0FJr8TnSU1e9ZY1IlaAvc3eorQg7bNHsuuqkKYB/SPrs9MSTNCHu0HiYOo5pVeTdJ
	 Bbck6PnK/f5navpYYOqQ3kFqzEuNFf6T5fWhsmM5uhFJASCYb82nn3oV0a3cL/mSHpBhw
	 i+JGG9JHcVLwBbosbhrAWoK1qxDkruUxh9kWD3miCSMCx2IYrXBchCmMUbJYP126EPaui
	 ep9VYtj/gT6uHT+uGsnQv5DATiJEa8JjTk+oKTkz8UI0G0LLvMuWTBaEO6o3JPTtkND/1
	 vwqK+EHJEA/k3t/KoSkgvARjl2DqDlEC+hm7IjIjxlaxnB51HiULWp5GornsJZMKx+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zo/GKYiBnyd+3cwuyDiyvYsa2fQn8FmsdTjvj7pGwQo=;
	b=MOKv95BmloL41+6/kLVbHZoWqQyrRcsNSH5oVeLEWUh0GhjMlY1uEPPTVGWeywyu//wW
	 HNTp8f7VSK4vVEpOTNJuU6hkeT53Z/KdnD66bduZY3wCu/hvOYs1qyNkDnPoEtl541jZs
	 B34LkX3zKqnoiEK5E3p4SFgnLVEgdpM1KBYxThKBMW2LHQWyVXB7RBDlTYirokEYyFlnq
	 2n6UJmhXkBbqGazkt1bUcKUMt3oRkTSjG8+Xcs23fRmVOZxz8e2pr8P6GIUEh0/QDYwBe
	 oPrRTPxnzvOoibP/BPWINF5tl/l5DkI07S+9ZRsvRjwbn6MN4Qaud/KMqYKZr4AH7wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=K60VIBUi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ECC606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9ECC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=K60VIBUi
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4911df1e196so5676119fac.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052829; cv=none;
        d=google.com; s=arc-20260327;
        b=KL0zcIjeaiPcu4jsGvV+RsZD9T6qHehes6lZNEdCes2NNnwrXKoKa4PTUOhX5CbnO0
         AMU3M75s+cDGE+QI+5XIVKfRmUdCi/1w5kkLtJv3vHsIpcBhsorfQIQFRbkEi2lDcj91
         2AZp08TnTbZjSejBaa3Or8p9v6omu0oA0jYBmTtrwF4E2yr/IoBs8xQGN0qtlxUOaSHG
         hxjTYZZQ0bQxAat6PGZAIhATzfD9NVLta3NrwlmK+pPyIHKgbuj7OhBKuD1hJaFrTIdN
         4+pSC6NMMOhNwfUrbwD3H8xdHR6eolyc5G/QIILwGuU6PRoMCE5doUi8O8oZkvWP8IyJ
         bTgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zo/GKYiBnyd+3cwuyDiyvYsa2fQn8FmsdTjvj7pGwQo=;
        fh=SBNvauOAstp+cqrA2+SBhjSL73APzfpzNuuplMltJqc=;
        b=Q3+SHvTk7dFFlC97uD9858+7R/AtcSTY1HFeAwgXGDWnqw+LXxElMnk3sF5Y4NNfdM
         H1ViVFyZ91kZNi/L/sPLCRJJrlsa9lnparWcv4JJ0g9OoxLM/gZPQHS/gUbsYJ1ZWy6f
         ZT1lCrGDiWBiYUCVzHN54z6IzM4Kp+plGFX9O2cXV51p0zxRJr0S0VxDRncrjvIGVjwL
         IV0MGQEt1iObNbWQC7R51zdE+kf/9otDNrE+T3+7OqFwzUXC5DMIafSDomidVdRBFqOD
         q0crtpNqjsnbiMCdHfS8znUQMnRygWhGeepJ+Fj+V5S6guoScY+Vzg9DQwpvG/dDpjp0
         NAlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796052829; x=1796657629; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zo/GKYiBnyd+3cwuyDiyvYsa2fQn8FmsdTjvj7pGwQo=;
        b=K60VIBUiHvlFXvO9T+8XNnplSLq5TTgENo0bSUiz1pxfuvDE5+jURSaQ/1X1eLqdtg
         1W/yLlH14TlDOR8e9YkloF7xcSuHJn5zgVmAjF+F3IJAWpxo2MjNd2fwNuIu7ktnrSe4
         a2Uvpyll+hZJk6kTo99jlbuhTEdRCsx/KkpGEpvV0btp7axbCaPKZ98v4LLNnjq6E5pp
         /BEE205Z/M+vCLntnWfbPOoAZ1A3ul4aI9CZZy5KpQh/XZBZG8Gwaqu0zWdzfw708uVe
         JVCXIYuT6afnJgtkAVD4tHOCsbB/9RFnYBinoyqBUp/y7xnx9McL4frXv77NFtG8YkQ2
         B/Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052829; x=1796657629;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zo/GKYiBnyd+3cwuyDiyvYsa2fQn8FmsdTjvj7pGwQo=;
        b=S6Cc1+TqkLx/7NAG7Dj4EtwD1tJuDOpFqbE0jJmHoiaki9WaC+RYyRGuRIcseH95fQ
         NCJozrr8E1zary7dQUwl8PhKDooGiO9sL0bdLjdBPmMs9RIqd9mitIeJCZD1y3x9ICBm
         liYfQsRJPuMC8PQaqX2otjzFxo6DgC80PcgnGQ5IasapYqwFZoKVGT6uWS4ZGrTUradb
         FVRMVAT2SCLuYQ22I0oBlxUt1C+NNJUCNzTABNmaCaorAYIMT2Gj7pn5+QEYo8ZseTxw
         p0MGWlNHo1ZAMcXYV+IN4ikPC35To7BsG0k0sWFJS4rp/qiHfh7/5PCnsodFRhkjAoVn
         Uqmw==
X-Forwarded-Encrypted: i=1; AL+hErE70nBrsbuwuvflIMQAqY6yav1N1CSLQECKKr93YJHyoYUI/eWGzpDXzB5hH2ERFVTOY5fe4FT7P4iU@vger.kernel.org
X-Gm-Message-State: APuU4Z+PXEVNpeeHeIhljCC9AZL7RG0YfjDylwi8siv++RFpMnc6CKlv
	ZQB/kAGVTtv8S9v3Y2fSEuWaSlp2MinLG9s1xFYeid7m/U4dECXNXj2/g08pI1f61Q+PfisgP3q
	Uc9s8nvDxDsqZemU1fMpplhAcAbiBnfmVspu4NtI49A==
X-Gm-Gg: AZFdTZfKmXR0Y49ArkZ0cnkhwSYEpb2927Mr3FCKtkdiO/AR1aXgS1zk5P95sOyJjAY
	DZWEDqF0gwD0S6mkYDQEmbtPwb8shTcOFUTfF5nTd2cR0j4YwLQOSyiuYTe8iE3l3Uh3kLAuhsc
	uzVzNUzvM/G602mHTvvcYSr1LkapJY0eLuYlfaMz2t9Be8oNalnWrO+Dnyl51GNCKD8/Mts3Nl6
	q/QJBAw+0OCntyiQshx+JmeCXgH66WNHbEo+HLKsMqhGB1t7Tvs/LK1NYf+M5Jl2igGWOmumXAf
	Vv72p1ZonXBMDye1h83Uiik9yWv16HpMzR1fz/nDHcFVakpP85sWMdhoQyET1EjvpbYsPdrA/0Q
	KOPYw507b83NL4RXATkX90H6Ogdt+XWkZpqIRXROYkFvOf4jVf9Zyckn434vMx4xfCPdt/2m57d
	yfDzkH18UN5iyIjscbca18IymUxIX2FvxCbuiUiSa1LFeKnpFj9lBcYQ==
X-Received: by 2002:a05:6871:5d18:b0:4d3:7b1a:88ce with SMTP id
 586e51a60fabf-4d37b1a9334mr6491258fac.54.1796052828547; Mon, 30 Nov 2026
 07:33:48 -0800 (PST)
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
 <20261029-media-starvis2-v7-4-b33a1332fdfc@raspberrypi.com>
 <20261130031352.GE4286@killaraus.ideasonboard.com> <20261130040801.GA29477@killaraus.ideasonboard.com>
In-Reply-To: <20261130040801.GA29477@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:33:31 +0000
X-Gm-Features: Aa3M54ooBH5Rb2ChOxHhQxakoUj3x-SzwTngCINBOFBXzxvPZXT4SW01vaozdzw
Message-ID: <CAPY8ntA07Qt+Ee7KevB6AXOzX1WkVfv7iaXVdDDCdqY6+EWmFA@mail.gmail.com>
Subject: Re: [PATCH v7 04/18] media: sony-starvis2: Parameterise the
 configuration to allow for other models
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 04:08, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> One more comment.
>
> On Mon, Nov 30, 2026 at 12:14:01PM +0900, Laurent Pinchart wrote:
> > Hi Dave,
> >
> > It appears Sakari has merged this series without any reviews. Could you
> > please address the comments below as follow-up patches ? Same for
> > comments to the other patches in the series, if any.

The series has been out for a month at this revision, and Jai as
maintainer was well aware of it. Sakari's entitled to review it
himself and pick it up.

> > On Thu, Oct 29, 2026 at 02:18:25PM +0000, Dave Stevenson wrote:
> > > Several of the Sony Starvis 2 sensors are identical in the
> > > majority of their programming, but differ largely only in the
> > > size of pixel array and some timing parameters.
> > >
> > > Parameterise those parameters in preparation for supporting other
> > > variants.
> > >
> > > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > > ---
> > >  drivers/media/i2c/sony-starvis2.c | 178 ++++++++++++++++++++++++--------------
> > >  1 file changed, 114 insertions(+), 64 deletions(-)
> > >
> > > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > > index 31aa1ec6ba40..b54e1c68afa0 100644
> > > --- a/drivers/media/i2c/sony-starvis2.c
> > > +++ b/drivers/media/i2c/sony-starvis2.c
> > > @@ -52,17 +52,9 @@
> > >  /* Lane Count */
> > >  #define STARVIS2_REG_LANEMODE              CCI_REG8(0x3040)
> > >
> > > -/*
> > > - * The internal readout clock runs at 74.25 MHz. In one cycle the AD reads 8
> > > - * pixels, thus giving us a rate of 74.25 * 8 = 594 MPix/s
> >
> > This is an important comment, please restore it.

As written it's only relevant to IMX678, not any of the other Starvis
2 sensors, and the define it's referring to is deleted.
I'll add an extra comment to struct starvis2_variant pix_per_clk / pixel_clock.

> > > - */
> > > -#define IMX678_PIXEL_RATE          594000000
> > > -#define IMX678_PIX_PER_CLK         8
> > > -
> > >  /* VMAX - Frame Length in Lines */
> > >  #define STARVIS2_REG_VMAX          CCI_REG24_LE(0x3028)
> > >  #define STARVIS2_VMAX_MAX          0xfffff
> > > -#define IMX678_VMAX_DEFAULT                2250
> > >
> > >  /* HMAX - Line Length in Cycles */
> > >  #define STARVIS2_REG_HMAX          CCI_REG16_LE(0x302c)
> > > @@ -103,8 +95,6 @@
> > >  /* Sensor Identification */
> > >  #define STARVIS2_REG_MONOCHROME            CCI_REG8(0x4d18)
> > >  #define STARVIS2_TYPE                      BIT(0)
> > > -#define IMX678_REG_MODULE_ID               CCI_REG16_LE(0x4d1c)
> > > -#define IMX678_ID                  0x02a6
> > >  #define STARVIS2_MODULE_ID_DELAY   80000
> > >
> > >  /* Common configuration registers */
> > > @@ -137,7 +127,6 @@
> > >  #define STARVIS2_TPG_COLORWIDTH_320PIX     2
> > >  #define STARVIS2_TPG_COLORWIDTH_640PIX     3
> > >
> > > -#define STARVIS2_REG_INTERFACE_SEL CCI_REG8(0x4e3c)
> > >  #define STARVIS2_INTERFACE_2L_4L   0x07
> > >  #define STARVIS2_INTERFACE_8L_2x4L 0x7f
> > >
> > > @@ -154,32 +143,11 @@
> > >  /* Subdev pads */
> > >  #define STARVIS2_SOURCE_PAD                0
> > >
> > > -/* IMX678 native and active pixel array size. */
> > > -static const struct v4l2_rect imx678_native_area = {
> > > -   .top = 0,
> > > -   .left = 0,
> > > -   .width = 3857,
> > > -   .height = 2201,
> > > -};
> > > -
> > > -static const struct v4l2_rect imx678_active_area = {
> > > -   .top = 20,
> > > -   .left = 0,
> > > -   .width = 3856,
> > > -   .height = 2180,
> > > -};
> > > -
> > >  enum starvis2_type {
> > >     STARVIS2_COLOR = 0,
> > >     STARVIS2_MONOCHROME = 1,
> > >  };
> > >
> > > -struct starvis2_model_info {
> > > -   enum starvis2_type type;
> > > -   const u32 *codes;
> > > -   unsigned int num_codes;
> > > -};
> > > -
> > >  enum starvis2_lanemode {
> > >     STARVIS2_LANEMODE_2L = 1,
> > >     STARVIS2_LANEMODE_4L = 3,
> > > @@ -208,7 +176,7 @@ static const u64 link_freqs[] = {
> > >     [STARVIS2_LINK_FREQ_1188MHZ] = 1188000000,
> > >  };
> > >
> > > -static const u16 min_hmax_4lane[] = {
> > > +static const u16 imx678_min_hmax_4lane[] = {
> > >     [STARVIS2_LINK_FREQ_297MHZ] = 1584,
> > >     [STARVIS2_LINK_FREQ_360MHZ] = 1320,
> > >     [STARVIS2_LINK_FREQ_445MHZ] = 1100,
> > > @@ -268,7 +236,7 @@ static const int starvis2_tpg_val[] = {
> > >  };
> > >
> > >  /* Common configuration */
> > > -static const struct cci_reg_sequence common_regs[] = {
> > > +static const struct cci_reg_sequence imx678_common_regs[] = {
> > >     { STARVIS2_REG_THIN_V_EN, 0x00 },
> > >     { STARVIS2_REG_VCMODE, 0x01 },
> > >     { CCI_REG8(0x306b), 0x00 },
> > > @@ -651,16 +619,76 @@ static const u32 codes_monochrome[] = {
> > >     MEDIA_BUS_FMT_Y12_1X12,
> > >  };
> > >
> > > +struct starvis2_variant {
> > > +   const char *name;
> > > +   u32 id_reg;
> > > +   u32 id_mask;
> > > +   u32 id_value;
> > > +   u32 interface_sel_reg;
> >
> > I suppose two per-variant register addresses are not too bad, as long as
> > we don't introduce more later.

The alternative would be 6 identical boilerplate drivers which just
vary by a few dozen registers and the output resolution. Which is more
manageable?

> > > +   struct v4l2_rect native_area;
> > > +   struct v4l2_rect active_area;
> > > +   u64 pixel_rate;
> > > +   unsigned int pix_per_clk;
> > > +   const struct cci_reg_sequence *common_regs;
> > > +   unsigned int num_common_regs;
> > > +   unsigned int vmax_default;
> > > +   const u16 *hmax_min;
> > > +};
> > > +
> > > +static const struct starvis2_variant imx678_variant_def = {
> > > +   .name = "imx678",
> > > +   .id_reg = CCI_REG16_LE(0x4d1c),
> > > +   .id_mask = 0x3ff,
> >
> > There was no masking in the imx678 driver, why do you introduce one here
> > ? This should have been a separate commit.

Too late to fix as a separate commit.

> > > +   .id_value = 0x2a6,
> > > +   .interface_sel_reg = CCI_REG8(0x4e3c),
> > > +   .native_area = {
> > > +           .top = 0,
> > > +           .left = 0,
> > > +           .width = 3857,
> > > +           .height = 2201,
> > > +   },
> > > +   .active_area = {
> > > +           .top = 20,
> > > +           .left = 0,
> > > +           .width = 3856,
> > > +           .height = 2180,
> > > +   },
> > > +   .pixel_rate = 594000000,
> > > +   .pix_per_clk = 8,
> > > +   .common_regs = imx678_common_regs,
> > > +   .num_common_regs = ARRAY_SIZE(imx678_common_regs),
> > > +   .vmax_default = 2250,
> > > +   .hmax_min = imx678_min_hmax_4lane,
> > > +};
> > > +
> > > +struct starvis2_model_info {
> > > +   enum starvis2_type type;
> > > +   const u32 *codes;
> > > +   unsigned int num_codes;
> > > +   const struct starvis2_variant *variant;
> > > +
> > > +   const struct starvis2_model_info *auto_detect_colour;
> > > +   const struct starvis2_model_info *auto_detect_mono;
> >
> > I don't like this. There is a comment in the match table that states
> >
> >       /* for non-conforming DTs that rely on runtime check */
> >
> > We shouldn't extend non-conforming behaviour to new sensors in the
> > driver.

Policy needs to be decided: Does V4L2 wish to support autodetection of
sensor type at probe as eg imx296 does, or only support hard-coding
from DT/ACPI?
You've got the secondary debate about not powering up at probe, but
that's currently only an option under ACPI.

It's Jai's comment about "non-conforming behaviour". The discussion
was had when that original binding was merged [1] [2], so please say
what in that original discussion doesn't apply to the new sensors.

TBH I'd go further with a simple compatible of "sony,starvis2" that
autodetects the sensor type too, but obviously that requires powering
on at probe. Sakari implied he'd be behind this[3], but I only backed
out as I'm currently not in a place to take up the discussion with DT
maintainers, and nothing in what we currently have blocks it being
added in future.

[1] https://lore.kernel.org/linux-media/20260520-imx678-v3-1-8b5f9676486e@ideasonboard.com/
[2] https://lore.kernel.org/linux-media/20260605-imx678-v4-1-58e57c67143d@ideasonboard.com/
[3] https://lore.kernel.org/linux-media/atc9Uxt_hsyYu2o5@kekkonen.localdomain/

> > > +};
> > > +
> > >  static const struct starvis2_model_info imx678_aaqr_info = {
> > >     .type = STARVIS2_COLOR,
> > >     .codes = codes_bayer,
> > >     .num_codes = ARRAY_SIZE(codes_bayer),
> > > +   .variant = &imx678_variant_def,
> > >  };
> > >
> > >  static const struct starvis2_model_info imx678_aamr_info = {
> > >     .type = STARVIS2_MONOCHROME,
> > >     .codes = codes_monochrome,
> > >     .num_codes = ARRAY_SIZE(codes_monochrome),
> > > +   .variant = &imx678_variant_def,
> > > +};
> > > +
> > > +static const struct starvis2_model_info imx678_autodetect_info = {
> > > +   .variant = &imx678_variant_def,
> > > +   .auto_detect_colour = &imx678_aaqr_info,
> > > +   .auto_detect_mono = &imx678_aamr_info,
> > >  };
> > >
> > >  static const char * const starvis2_supply_name[] = {
> > > @@ -675,6 +703,7 @@ struct starvis2 {
> > >     struct regmap *cci;
> > >
> > >     const struct starvis2_model_info *info;
> > > +   const struct starvis2_variant *variant;
> > >
> > >     struct clk *xclk;
> > >     u32 xclk_freq;
> > > @@ -771,7 +800,8 @@ static int starvis2_set_ctrl(struct v4l2_ctrl *ctrl)
> > >             cci_write(starvis2->cci, STARVIS2_REG_GAIN, ctrl->val, &ret);
> > >             break;
> > >     case V4L2_CID_HBLANK: {
> > > -           u32 hmax = (format->width + ctrl->val) / IMX678_PIX_PER_CLK;
> > > +           u32 hmax = (format->width + ctrl->val) /
> > > +                                           starvis2->variant->pix_per_clk;
> >
> > Wrong indentation.
> >
> > >
> > >             cci_write(starvis2->cci, STARVIS2_REG_HMAX, hmax, &ret);
> > >             break;
> > > @@ -852,18 +882,20 @@ static int starvis2_get_selection(struct v4l2_subdev *sd,
> > >                               struct v4l2_subdev_state *sd_state,
> > >                               struct v4l2_subdev_selection *sel)
> > >  {
> > > +   struct starvis2 *starvis2 = to_starvis2(sd);
> > > +
> > >     switch (sel->target) {
> > >     case V4L2_SEL_TGT_CROP:
> > >             sel->r = *v4l2_subdev_state_get_crop(sd_state, sel->pad);
> > >             return 0;
> > >
> > >     case V4L2_SEL_TGT_NATIVE_SIZE:
> > > -           sel->r = imx678_native_area;
> > > +           sel->r = starvis2->variant->native_area;
> > >             return 0;
> > >
> > >     case V4L2_SEL_TGT_CROP_DEFAULT:
> > >     case V4L2_SEL_TGT_CROP_BOUNDS:
> > > -           sel->r = imx678_active_area;
> > > +           sel->r = starvis2->variant->active_area;
> > >             return 0;
> > >     }
> > >
> > > @@ -878,12 +910,12 @@ static int starvis2_init_state(struct v4l2_subdev *sd,
> > >     struct v4l2_rect *crop;
> > >
> > >     crop = v4l2_subdev_state_get_crop(state, STARVIS2_SOURCE_PAD);
> > > -   *crop = imx678_active_area;
> > > +   *crop = starvis2->variant->active_area;
> > >
> > >     format = v4l2_subdev_state_get_format(state, STARVIS2_SOURCE_PAD);
> > >     format->code = starvis2_default_mbus_code(starvis2);
> > > -   format->width = imx678_active_area.width;
> > > -   format->height = imx678_active_area.height;
> > > +   format->width = starvis2->variant->active_area.width;
> > > +   format->height = starvis2->variant->active_area.height;
> > >     format->field = V4L2_FIELD_NONE;
> > >     format->colorspace = V4L2_COLORSPACE_RAW;
> > >     format->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
> > > @@ -897,8 +929,12 @@ static int starvis2_write_common(struct starvis2 *starvis2)
> > >  {
> > >     int ret = 0;
> > >
> > > -   cci_multi_reg_write(starvis2->cci, common_regs, ARRAY_SIZE(common_regs),
> > > -                       &ret);
> > > +   if (!starvis2->variant)
> > > +           /* Powered on during probe to do detection. Variant unknown. */
> > > +           return 0;
> >
> > Is the common_regs_written logic introduced in patch 01/18 meant to go
> > with this ? A separate patch would have been nice.
> >
> > > +
> > > +   cci_multi_reg_write(starvis2->cci, starvis2->variant->common_regs,
> > > +                       starvis2->variant->num_common_regs, &ret);
> > >
> > >     cci_write(starvis2->cci, STARVIS2_REG_INCK_SEL, starvis2->inck_sel_val,
> > >               &ret);
> > > @@ -908,8 +944,9 @@ static int starvis2_write_common(struct starvis2 *starvis2)
> > >     cci_write(starvis2->cci, STARVIS2_REG_LANEMODE, starvis2->lane_mode,
> > >               &ret);
> > >
> > > -   cci_write(starvis2->cci, STARVIS2_REG_INTERFACE_SEL,
> > > -             STARVIS2_INTERFACE_2L_4L, &ret);
> > > +   if (starvis2->variant->interface_sel_reg)
> > > +           cci_write(starvis2->cci, starvis2->variant->interface_sel_reg,
> > > +                     STARVIS2_INTERFACE_2L_4L, &ret);
> > >
> > >     if (!ret)
> > >             starvis2->common_regs_written = true;
> > > @@ -925,10 +962,10 @@ static int starvis2_program_window(struct starvis2 *starvis2,
> > >     cci_write(starvis2->cci, STARVIS2_REG_ADDMODE, 0x00, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_WINMODE, 0x04, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_PIX_HST,
> > > -             crop->left - imx678_active_area.left, &ret);
> > > +             crop->left - starvis2->variant->active_area.left, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_PIX_HWIDTH, crop->width, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_PIX_VST,
> > > -             crop->top - imx678_active_area.top, &ret);
> > > +             crop->top - starvis2->variant->active_area.top, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_PIX_VWIDTH, crop->height, &ret);
> > >     cci_write(starvis2->cci, STARVIS2_REG_ADBIT, 0x01, &ret);
> > >
> > > @@ -1082,11 +1119,16 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
> > >  {
> > >     struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);
> > >     const struct starvis2_model_info *info;
> > > +   const struct starvis2_variant *variant;
> > >     enum starvis2_type detected;
> > >     int ret = 0;
> > >     u64 val = 0;
> > >
> > >     info = device_get_match_data(&client->dev);
> > > +   if (!info)
> > > +           return -EINVAL;
> > > +
> > > +   variant = info->variant;
> > >
> > >     /*
> > >      * This sensor's ID registers become accessible 80ms after coming out
> > > @@ -1095,7 +1137,7 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
> > >     cci_write(starvis2->cci, STARVIS2_REG_MODE_SELECT, 0, &ret);
> > >     fsleep(STARVIS2_MODULE_ID_DELAY);
> > >
> > > -   cci_read(starvis2->cci, IMX678_REG_MODULE_ID, &val, &ret);
> > > +   cci_read(starvis2->cci, variant->id_reg, &val, &ret);
> > >
> > >     if (ret) {
> > >             dev_err(&client->dev,
> > > @@ -1103,9 +1145,10 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
> > >             return ret;
> > >     }
> > >
> > > -   if (val != IMX678_ID) {
> > > -           dev_err(&client->dev,
> > > -                   "Chip ID mismatch: %x!=%llx\n", IMX678_ID, val);
> > > +   val &= variant->id_mask;
> > > +   if (val != variant->id_value) {
> > > +           dev_err(&client->dev, "Chip ID mismatch: %x!=%llx\n",
> > > +                   variant->id_value, val);
> > >             return -ENXIO;
> > >     }
> > >
> > > @@ -1120,7 +1163,7 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
> > >     detected = val & STARVIS2_TYPE;
> > >
> > >     /* Prefer to use sensor type specified in device tree */
> > > -   if (info) {
> > > +   if (info->codes) {
>
> It would be clearer to modify the type enum as
>
> enum starvis2_type {
>         STARVIS2_TYPE_COLOR = 0,
>         STARVIS2_TYPE_MONOCHROME = 1,
>         STARVIS2_TYPE_UNKNOWN = 2,
> };
>
> ('UNKNOWN' may not be the best name)
>
> and replace the above condition with
>
>         if (info->type != STARVIS2_TYPE_UNKNOWN) {

STARVIS2_TYPE_AUTODETECT ?

> > >             starvis2->info = info;
> > >             if (detected != info->type)
> > >                     dev_err(&client->dev,
> > > @@ -1129,11 +1172,12 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
> > >                             info->type == STARVIS2_COLOR ? "color" : "mono");
> > >     } else {
> > >             starvis2->info = detected == STARVIS2_MONOCHROME ?
> > > -                          &imx678_aamr_info : &imx678_aaqr_info;
> > > +                       info->auto_detect_mono : info->auto_detect_colour;
> > >             dev_info(&client->dev,
> > >                      "sensor type missing in DT; detected %s sensor\n",
> > >                      detected == STARVIS2_MONOCHROME ? "mono" : "color");
> > >     }
> > > +   starvis2->variant = starvis2->info->variant;
> >
> > If starvis2->variant is always equal to starvis2->info->variant you can
> > drop the former.

It just saves an extra dereference in a lot of places, but if you wish.

Actually it's probably better to:
- STARVIS2_COLOR always gets codes_bayer and the size of that, and
STARVIS2_MONOCHROME always gets codes_monochrome and size.
- remove codes and num_codes from model_info.
- copy the type the main struct.
- drop starvis2->info.
Then starvis2_model_info is only referenced during probe, and it
removes all the codes/num_codes duplication from the different
model_info structs.

> > >
> > >     return 0;
> > >  }
> > > @@ -1164,7 +1208,7 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> > >  {
> > >     struct v4l2_ctrl_handler *ctrl_hdlr;
> > >     const u32 hmax_4lane =
> > > -                   min_hmax_4lane[__fls(starvis2->link_freq_bitmap)];
> > > +           starvis2->variant->hmax_min[__fls(starvis2->link_freq_bitmap)];
> > >     const u32 lane_scale =
> > >                     starvis2->lane_mode == STARVIS2_LANEMODE_2L ? 2 : 1;
> > >     struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);
> > > @@ -1183,13 +1227,14 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> > >     if (ret)
> > >             return ret;
> > >
> > > -   starvis2->vmax = IMX678_VMAX_DEFAULT;
> > > +   starvis2->vmax = starvis2->variant->vmax_default;
> > >     hmax = hmax_4lane * lane_scale;
> > >
> > >     /* PIXEL_RATE is fixed and read-only */
> > >     v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops, V4L2_CID_PIXEL_RATE,
> > > -                     IMX678_PIXEL_RATE, IMX678_PIXEL_RATE, 1,
> > > -                     IMX678_PIXEL_RATE);
> > > +                     starvis2->variant->pixel_rate,
> > > +                     starvis2->variant->pixel_rate, 1,
> > > +                     starvis2->variant->pixel_rate);
> > >
> > >     /* LINK_FREQ is also read only */
> > >     link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, &starvis2_ctrl_ops,
> > > @@ -1201,23 +1246,25 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> > >     if (link_freq)
> > >             link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> > >
> > > -   vblank = starvis2->vmax - imx678_active_area.height;
> > > -   max_vblank = STARVIS2_VMAX_MAX - imx678_active_area.height;
> > > +   vblank = starvis2->vmax - starvis2->variant->active_area.height;
> > > +   max_vblank = STARVIS2_VMAX_MAX - starvis2->variant->active_area.height;
> > >     starvis2->vblank = v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops,
> > >                                          V4L2_CID_VBLANK, vblank, max_vblank,
> > >                                          2, vblank);
> > >
> > > -   hblank = hmax * IMX678_PIX_PER_CLK - imx678_active_area.width;
> > > -   max_hblank = STARVIS2_HMAX_MAX * IMX678_PIX_PER_CLK -
> > > -                imx678_active_area.width;
> > > +   hblank = hmax * starvis2->variant->pix_per_clk -
> > > +                                   starvis2->variant->active_area.width;
> >
> > Wrong indentation. I wonder where that comes from, as the next line is
> > correct.

I don't see a correct indentation being specified in the kernel coding
style nor the media subsystem addendum[4] for this situation.
Closest is [5]
"Descendants are always substantially shorter than the parent and are
placed substantially to the right.  A very commonly used style is to
align descendants to a function open parenthesis."

There isn't an open parenthesis to align to, and the line is
substantially to the right. Is there some extra criteria you're
requiring that isn't documented?
Checkpatch doesn't check for anything specific here either.

[4] https://github.com/torvalds/linux/blob/master/Documentation/driver-api/media/maintainer-entry-profile.rst#coding-style-addendum
[5] https://www.kernel.org/doc/html/latest/process/coding-style.html#breaking-long-lines-and-strings

  Dave

> > > +   max_hblank = STARVIS2_HMAX_MAX * starvis2->variant->pix_per_clk -
> > > +                starvis2->variant->active_area.width;
> > >     starvis2->hblank = v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops,
> > >                                          V4L2_CID_HBLANK, hblank, max_hblank,
> > > -                                        IMX678_PIX_PER_CLK, hblank);
> > > +                                        starvis2->variant->pix_per_clk,
> > > +                                        hblank);
> > >
> > >     starvis2->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops,
> > >                                            V4L2_CID_EXPOSURE,
> > >                                            STARVIS2_EXPOSURE_MIN,
> > > -                                          IMX678_VMAX_DEFAULT -
> > > +                                          starvis2->variant->vmax_default -
> > >                                            STARVIS2_SHR_MIN,
> > >                                            STARVIS2_EXPOSURE_STEP,
> > >                                            STARVIS2_EXPOSURE_DEFAULT);
> > > @@ -1358,6 +1405,9 @@ static int starvis2_probe(struct i2c_client *client)
> > >     if (ret)
> > >             goto error_power_off;
> > >
> > > +   v4l2_i2c_subdev_set_name(&starvis2->sd, client, starvis2->variant->name,
> > > +                            NULL);
> > > +
> > >     pm_runtime_set_active(dev);
> > >     pm_runtime_enable(dev);
> > >
> > > @@ -1438,7 +1488,7 @@ static const struct of_device_id starvis2_of_match[] = {
> > >     { .compatible = "sony,imx678-aamr", .data = &imx678_aamr_info },
> > >     { .compatible = "sony,imx678-aaqr", .data = &imx678_aaqr_info },
> > >     /* for non-conforming DTs that rely on runtime check */
> > > -   { .compatible = "sony,imx678" },
> > > +   { .compatible = "sony,imx678", .data = &imx678_autodetect_info },
> > >     { /* sentinel */ }
> > >  };
> > >
>
> --
> Regards,
>
> Laurent Pinchart
