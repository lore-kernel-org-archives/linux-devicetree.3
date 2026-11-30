Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053410;
	b=uMBwCS3OBWKbUTpVDuZtCqpvMFNBXwmQSlgLXbRM3RPLjRNU9tZoBE0hVOKrpNNBa3HK
	 OeLnHt69PPkAEd7L+ZsUp5go2ApBChmo2zHMaxtwj5oTvu6rewyujmDDR5Ag7v5JotZai
	 GftnT9sGyjS5p+Ee5qHrcblm2M4mln7aUS2koNi5nJi2jvbeDemUn9Oxta+v/g2bn5V4q
	 FXNyVYwnzCAXBi/V5CzH50sZvaUUjVE1vMEygLXIUWZVgePnKkg1BNneGDNn1aGka6QCO
	 hrxOyLgPQtNhTwN/pTqJQ1MdMPV5b5xr8eQOqgMB2Xjtl0+bB7ecmqY6dt6h9RXPG6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
	b=Ag70SPVx+Lc5sfRM37xdom8Otr/Pnkb7ixRK9pLa7QA5tliZ4Fo0PX9GmJlT85v9Kq+Y
	 Ad8szVYLkIUeSU54wbuewMeAxMzMGN421EVs7laetHR5AHM2dW6JKn7shAoEEWChjorlm
	 piK3O8gC1bbyLOas74yt8vpA/uOjy7KZfDrGY7S27VILHZDG8GyiBpBQOXKsiK/8FwrN1
	 xeNU/bhMRkpqkdX4/E+ULU7eWOAwJVvln1poy1Sx/SQZMTe3+ryEkvjxPmkSzMsl4NLui
	 EBrWaFAJPB5wKEhj4ue37v1oe1dfZBGltVtK4EP6YKfS93MFdKfACg0ZieGPd81HgHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b="WwVXt/ap";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204A9606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=WwVXt/ap
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716b58a4365so5919705eaf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053409; cv=none;
        d=google.com; s=arc-20260327;
        b=n1T/TUbJuENdMpX9ptMqlEx+DiyKva/ffBCM5poxma3g8PK+aq9jsiyQzb6GlO5gt1
         oYpHWHuoETGMO+Ph86uSKWGyKzpQ/fjQajJ8rz3mIrTSAJnNK9I3pIQtDy2PxsMxeOQM
         0L3r9PIVuqZfWD6L7HnVH0Lu79JDBxtoGU1uyqI1zkjqA3kbQyK04RQlbRGwIP0UhoPT
         SorwzVIGX4E9NM/cMC0/U1eJh5oQLWdCM2evacKGgpLjygUVBXMOmnVeaKccc8TMbbfa
         lJlWWX0xTRIsRm88TOXetHAfuLfDo7Hlrdwd/OquwOeGpO/cOrT3ACm45Df66ySvlHab
         kM8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        fh=y/U3K8Pc+rQNT0uniNJjSW/FCAiPqxutUiV+L1QZG+c=;
        b=jywXamRgpHTV1eVr979EWCZSv3saBqGWfw0c1Tf460QZzjuXGH5i6oJBOJ3NH2yyYA
         UwV4PoXV+7B0S6lljkBrmltqcbUCLS0thM+MkJbcBfvVfRd8dgwI0yw3OnhHhRHszC5k
         4ReFT4Fpbc4aKp9qFtmNlSCYz8vULE1N8mipKukLpZ8YjTfySm4MY/sHEoCWpFhZXNh4
         wYuQuDV1kO9PVh9XBLmYYht9iUjuBmdGvBpeSrKst0eiYuOTfPiD1abTF6nraffUbM+4
         RW3dT9aJ9H/PORESdVulnl56PLReS51N+wVeAwoWT3NaL9mLJHZY4Q860V5YrdEZuzKv
         uC1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796053409; x=1796658209; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        b=WwVXt/apXm2Wbd9qPpOcNLnfKgXF1CvOD+ioeGcY3Feo9wKuXV5FYx0FQl8BvtW0F+
         eiGOhouUnnNxAFqPYcnlMKJ/WoBoiy+W8WnrPZpw4a7/XCsUWSlvnJ9DxdPuJoNWdIXU
         Q3w32f95nnSDoqRmGm1fYkIfVdIlOZxk2kGRwaGkO/qDvChs+rKuRNeuvP47Q2GJ+v2c
         OjDX8mumq01f70Iom2y6k1Zfn8ZPmvAuxZN2zAry6cspzIQkUfohLzzEh/YmmXS+FGyB
         kdKcw/jTL9y0qMPWkeVld0HYG3nirbwViZXsMlGt+rbYcU+cR3GacP1cPZ1tohof7D1A
         6lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053409; x=1796658209;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        b=rwwkuLRS6Yr4wAgg0t4YDFOkMm7xY90g6pe41IgGbP1dOeytjcWo79z51zj0qdi+V3
         o9O/1+PZaUB1yJ/D9JuFLlO3DoDkFnavpoaUzerHffla1EQ5xZGHz99frpwQA3jFFchf
         5ysYPL5uQZB8qNCVvYXVGBHVrD1ui7hHfpREe1F6AuKBG5mgrzK+ocVQGp6Z72Llt8Lc
         HF4BikrART9uQf0DvzJ4EOQTozUZnamXFcVcCy4+MVXFrbV/lK94BAJQn98gCq29DRZ3
         JvmY+pXINwrIiPFrfyDd29nVJ/Zm243QJPR7Ynia/djSU+a3gMZri+IQyacIgeUCzyml
         jdlg==
X-Forwarded-Encrypted: i=1; AL+hErH6lSqkBwIBEIpHCeh/lAAXa27QQjIJFfrs1Se6s+k07NyCzwMR9eyKuqWfA+b/TamktikEQLXyLI7D@vger.kernel.org
X-Gm-Message-State: APuU4Z8R9HIy/eqp3Z3IzS+Sx8bvjoU+hJ/dg3uAgLgJoOL8xvNi+ydd
	NdtJU8OJdzP7o3+XOeoN46khwgkVQg67ge3FUy1OKFdROPYyURDOq/vReb3Uan4ex6ERgkbBgvA
	07xubMq68JUKdENP5gT+EOSaEelSxlN7yoN+cyfwqCw==
X-Gm-Gg: AZFdTZf+ivHYnt1WPsb6zPjyWXyPmGF2uax9HBkQnuCGWiRuNjNnOsBAwawp5kuD8/z
	fWDvrRsl104e+SH/wf3YIJjucE8nD49+kclJGq5iFQAHL0ew8yWLTfUsFt3Jmvo3KBWVwgk9Lva
	HNnJN8DceSRyN5YLxZlyeEliTJG0e8UXpjUfCq4R//7NIB1m6hoA3ecaL55U8JgmCcu0puKfjId
	i3sXff2t0FlQYMPepm9QpcvbzIGZvkYGyDCWIBWAfT2qWcnwdboWH88Ykknyiyh86utWYFc0fQN
	dYZaPWzUHm3wO6oy6y/UVyhSPcI4Tc2EpRQocPYqQO1Ltg96bIuoYdRCm8kHi88YX0IePPFMy+m
	YDFmh1NOZFbVPi7iXRq5WHfIudj9BXQGqppaifVVR0qxMjlRspX4qcvPB7paOpD5SIV43w5TtxJ
	+O7FBYCumM1Ps6kaT2OhHuaAxvY+FYK/u6LZab0/PZxEwuIUHfyH6cpQ==
X-Received: by 2002:a05:6820:81e:b0:71b:b200:2697 with SMTP id
 006d021491bc7-71bb20027acmr3861491eaf.24.1796053408953; Mon, 30 Nov 2026
 07:43:28 -0800 (PST)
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
 <20261029-media-starvis2-v7-11-b33a1332fdfc@raspberrypi.com> <20261130040811.GF4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130040811.GF4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:43:12 +0000
X-Gm-Features: Aa3M54pjj-0O8NN_tDEZJrIZPsdoGQMK8iLTxpkk6oU62ATcPDZGcFIg9NTmS9M
Message-ID: <CAPY8ntC+qNamsweAGYt5kuzCik3f571htdo8=BF9nQ9A+2AWmg@mail.gmail.com>
Subject: Re: [PATCH v7 11/18] media: sony-starvis2: Add support for IMX662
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
> On Thu, Oct 29, 2026 at 02:18:32PM +0000, Dave Stevenson wrote:
> > IMX662 is a 1080p Starvis 2 sensor that follows the same programming
> > pattern as IMX678, so add it to the newly parameterised common
> > driver.
> >
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 155 ++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 155 insertions(+)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index 27357cc293be..2db9ac28308a 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -8,6 +8,8 @@
> >   * Currently supported are:
> >   * IMX678: Diagonal 8.86 mm (Type 1/1.8) CMOS image sensor with 8.40 M effective
> >   *         pixels.
> > + * IMX662: Diagonal 6.45mm (Type 1/2.8) CMOS image sensor with 2.12 M effective
> > + *         pixels.
>
> Let's sort entries alphabetically, here and everywhere below.
>
> >   *
> >   * Copyright (C) 2026 Ideas On Board Oy.
> >   * Copyright (C) 2026 Raspberry Pi
> > @@ -663,6 +665,136 @@ static const struct starvis2_variant imx678_variant_def = {
> >       .hmax_min_pixel_array = 550,
> >  };
> >
> > +static const struct cci_reg_sequence imx662_common_regs[] = {
> > +     { CCI_REG8(0x3444), 0xac },
> > +     { CCI_REG8(0x3492), 0x08 },
> > +     { CCI_REG8(0x3b00), 0x39 },
> > +     { CCI_REG8(0x3b23), 0x2d },
> > +     { CCI_REG8(0x3b45), 0x04 },
> > +     { CCI_REG8(0x3c0a), 0x1f },
> > +     { CCI_REG8(0x3c0b), 0x1e },
> > +     { CCI_REG8(0x3c38), 0x21 },
> > +     { CCI_REG8(0x3c44), 0x00 },
> > +     { CCI_REG8(0x3cb6), 0xd8 },
> > +     { CCI_REG8(0x3cc4), 0xda },
> > +     { CCI_REG8(0x3e24), 0x79 },
> > +     { CCI_REG8(0x3e2c), 0x15 },
> > +     { CCI_REG8(0x3edc), 0x2d },
> > +     { CCI_REG8(0x4498), 0x05 },
> > +     { CCI_REG8(0x449c), 0x19 },
> > +     { CCI_REG8(0x449d), 0x00 },
> > +     { CCI_REG8(0x449e), 0x32 },
> > +     { CCI_REG8(0x449f), 0x01 },
> > +     { CCI_REG8(0x44a0), 0x92 },
> > +     { CCI_REG8(0x44a2), 0x91 },
> > +     { CCI_REG8(0x44a4), 0x8c },
> > +     { CCI_REG8(0x44a6), 0x87 },
> > +     { CCI_REG8(0x44a8), 0x82 },
> > +     { CCI_REG8(0x44aa), 0x78 },
> > +     { CCI_REG8(0x44ac), 0x6e },
> > +     { CCI_REG8(0x44ae), 0x69 },
> > +     { CCI_REG8(0x44b0), 0x92 },
> > +     { CCI_REG8(0x44b2), 0x91 },
> > +     { CCI_REG8(0x44b4), 0x8c },
> > +     { CCI_REG8(0x44b6), 0x87 },
> > +     { CCI_REG8(0x44b8), 0x82 },
> > +     { CCI_REG8(0x44ba), 0x78 },
> > +     { CCI_REG8(0x44bc), 0x6e },
> > +     { CCI_REG8(0x44be), 0x69 },
> > +     { CCI_REG8(0x44c0), 0x7f },
> > +     { CCI_REG8(0x44c1), 0x01 },
> > +     { CCI_REG8(0x44c2), 0x7f },
> > +     { CCI_REG8(0x44c3), 0x01 },
> > +     { CCI_REG8(0x44c4), 0x7a },
> > +     { CCI_REG8(0x44c5), 0x01 },
> > +     { CCI_REG8(0x44c6), 0x7a },
> > +     { CCI_REG8(0x44c7), 0x01 },
> > +     { CCI_REG8(0x44c8), 0x70 },
> > +     { CCI_REG8(0x44c9), 0x01 },
> > +     { CCI_REG8(0x44ca), 0x6b },
> > +     { CCI_REG8(0x44cb), 0x01 },
> > +     { CCI_REG8(0x44cc), 0x6b },
> > +     { CCI_REG8(0x44cd), 0x01 },
> > +     { CCI_REG8(0x44ce), 0x5c },
> > +     { CCI_REG8(0x44cf), 0x01 },
> > +     { CCI_REG8(0x44d0), 0x7f },
> > +     { CCI_REG8(0x44d1), 0x01 },
> > +     { CCI_REG8(0x44d2), 0x7f },
> > +     { CCI_REG8(0x44d3), 0x01 },
> > +     { CCI_REG8(0x44d4), 0x7a },
> > +     { CCI_REG8(0x44d5), 0x01 },
> > +     { CCI_REG8(0x44d6), 0x7a },
> > +     { CCI_REG8(0x44d7), 0x01 },
> > +     { CCI_REG8(0x44d8), 0x70 },
> > +     { CCI_REG8(0x44d9), 0x01 },
> > +     { CCI_REG8(0x44da), 0x6b },
> > +     { CCI_REG8(0x44db), 0x01 },
> > +     { CCI_REG8(0x44dc), 0x6b },
> > +     { CCI_REG8(0x44dd), 0x01 },
> > +     { CCI_REG8(0x44de), 0x5c },
> > +     { CCI_REG8(0x44df), 0x01 },
> > +     { CCI_REG8(0x4534), 0x1c },
> > +     { CCI_REG8(0x4535), 0x03 },
> > +     { CCI_REG8(0x4538), 0x1c },
> > +     { CCI_REG8(0x4539), 0x1c },
> > +     { CCI_REG8(0x453a), 0x1c },
> > +     { CCI_REG8(0x453b), 0x1c },
> > +     { CCI_REG8(0x453c), 0x1c },
> > +     { CCI_REG8(0x453d), 0x1c },
> > +     { CCI_REG8(0x453e), 0x1c },
> > +     { CCI_REG8(0x453f), 0x1c },
> > +     { CCI_REG8(0x4540), 0x1c },
> > +     { CCI_REG8(0x4541), 0x03 },
> > +     { CCI_REG8(0x4542), 0x03 },
> > +     { CCI_REG8(0x4543), 0x03 },
> > +     { CCI_REG8(0x4544), 0x03 },
> > +     { CCI_REG8(0x4545), 0x03 },
> > +     { CCI_REG8(0x4546), 0x03 },
> > +     { CCI_REG8(0x4547), 0x03 },
> > +     { CCI_REG8(0x4548), 0x03 },
> > +     { CCI_REG8(0x4549), 0x03 },
> > +     { STARVIS2_REG_WDMODE, 0x00 },
> > +     { STARVIS2_REG_MDBIT, 0x01 },
> > +     { STARVIS2_REG_XXS_DRV, 0x00 },
> > +};
> > +
> > +static const u16 imx662_min_hmax_2lane[] = {
> > +     [STARVIS2_LINK_FREQ_297MHZ] = 1980,
> > +     [STARVIS2_LINK_FREQ_360MHZ] = 1980,
> > +     [STARVIS2_LINK_FREQ_445MHZ] = 1188,
> > +     [STARVIS2_LINK_FREQ_594MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_720MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_891MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_1039MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_1188MHZ] = 990,
> > +};
> > +
> > +static const struct starvis2_variant imx662_variant_def = {
>
> There are no variants other than this one, so you can call it
> imx662_variant (or starvis2_variant_imx662). Same for all other models.
>
> > +     .name = "imx662",
> > +     .id_reg = CCI_REG16_LE(0x4d1c),
> > +     .id_mask = 0x3ff,
> > +     .id_value = 0x296,
> > +     .native_area = {
> > +             .top = 0,
> > +             .left = 0,
> > +             .width = 1937,
> > +             .height = 1101,
> > +     },
> > +     .active_area = {
> > +             .top = 0,
> > +             .left = 0,
> > +             .width = 1936,
> > +             .height = 1096,
> > +     },
> > +     .pixel_rate = 222750000,
> > +     .pix_per_clk = 3,
>
> 3 is a fairly strange value. Where does it come from ?

See your request to reinstate the comment
-/*
- * The internal readout clock runs at 74.25 MHz. In one cycle the AD reads 8
- * pixels, thus giving us a rate of 74.25 * 8 = 594 MPix/s
- */
It's the number of pixels per 74.25MHz clock that the sensor reads out.
IMX678 reads out 8. IMX662 reads out 3. HMAX is programmed in units of
74.25MHz clock.

Same on IMX908 where it reads 16 pixels per 74.25MHz clock cycle.

(More likely there's a PLL multiplying by that factor rather than it
actually actioning multiple pixels per clock cycle, but that's
semantics)

> > +     .common_regs = imx662_common_regs,
> > +     .num_common_regs = ARRAY_SIZE(imx662_common_regs),
> > +     .vmax_default = 1136,
> > +     .hmax_min_link_freq = imx662_min_hmax_2lane,
> > +     .hmax_min_pixel_array = 990,
> > +};
> > +
> >  struct starvis2_model_info {
> >       enum starvis2_type type;
> >       const u32 *codes;
> > @@ -693,6 +825,26 @@ static const struct starvis2_model_info imx678_autodetect_info = {
> >       .auto_detect_mono = &imx678_aamr_info,
> >  };
> >
> > +static const struct starvis2_model_info imx662_aaqr_info = {
> > +     .type = STARVIS2_COLOR,
> > +     .codes = codes_bayer,
> > +     .num_codes = ARRAY_SIZE(codes_bayer),
> > +     .variant = &imx662_variant_def,
> > +};
> > +
> > +static const struct starvis2_model_info imx662_aamr_info = {
> > +     .type = STARVIS2_MONOCHROME,
> > +     .codes = codes_monochrome,
> > +     .num_codes = ARRAY_SIZE(codes_monochrome),
> > +     .variant = &imx662_variant_def,
> > +};
>
> Given that the media bus codes are the same across all variants, it
> could be nice not to store them in starvis2_model_info structure.

Agreed, and I've just made the same comment on 4/12.
It was keeping the code in the same style as the original imx678,
although it was largely redundant there too.

  Dave

> > +
> > +static const struct starvis2_model_info imx662_autodetect_info = {
> > +     .variant = &imx662_variant_def,
> > +     .auto_detect_colour = &imx662_aaqr_info,
> > +     .auto_detect_mono = &imx662_aamr_info,
> > +};
> > +
> >  static const char * const starvis2_supply_name[] = {
> >       "avdd",  /* Analog (3.3V) supply */
> >       "dvdd",  /* Digital Core (1.1V) supply */
> > @@ -1528,9 +1680,12 @@ static const struct dev_pm_ops starvis2_pm_ops = {
> >  };
> >
> >  static const struct of_device_id starvis2_of_match[] = {
> > +     { .compatible = "sony,imx662-aamr", .data = &imx662_aamr_info },
> > +     { .compatible = "sony,imx662-aaqr", .data = &imx662_aaqr_info },
> >       { .compatible = "sony,imx678-aamr", .data = &imx678_aamr_info },
> >       { .compatible = "sony,imx678-aaqr", .data = &imx678_aaqr_info },
> >       /* for non-conforming DTs that rely on runtime check */
> > +     { .compatible = "sony,imx662", .data = &imx662_autodetect_info },
>
> See my comment in 04/18.
>
> >       { .compatible = "sony,imx678", .data = &imx678_autodetect_info },
> >       { /* sentinel */ }
> >  };
>
> --
> Regards,
>
> Laurent Pinchart
