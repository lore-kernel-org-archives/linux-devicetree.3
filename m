Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053677;
	b=t9dF9K2Bj1F98Ct0bfTi8rReI2dx9jmhrumZLeSo0pOG/1UcKlF8Pdr2aI4iyte5bUko
	 wHsngycc6WPX1hxvthBNYXVszO+ERCmba2bL27IfCTBs1p+Cd5pAHTRjI1kBHLTVj5hx3
	 0aC4Bo5s/gR2DDRi+HQkVYYEwd7u/kQjBthyA9q8O4i97rYUGRL1r+ZEw1w+KslPC/CZA
	 qn//rjJu8LNS7ZGDKZUcNLAc4crcIYuNepNOMgUEiPyqoj5zuNOuDpIXoMky/Y5WAZqAm
	 BzskT/lDuMfDnt7Jc9uSEyuZ1Mdt2jU8Zcmy63He5YlIAy7ZBpbB8wPaH+roYy7wWVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
	b=4dAgaphwH/ju34Ql7UA7e2RhGplxC6JQ0NHsuGTdvDNDC/IsV/944GDvmWdraZMWHaPy
	 oiu75vl4EDvYi7xy9ZdHvgv2d/P9SmLIxdj0O2Pow8CsOzZe1BQptKeUf7TlGW0YrtQi5
	 5h6JiF8GtTYDBuMWdOxlormz3Zo+pvRoiVakgecNLGRxuy6mCuGtaD9sSnHrqbPInS0WW
	 +CI3pNob/DLWbvnQqV9Kxol3mH2BnUSnhhWKzyCHq/mSZHKiVoNO6pXSj6V3X+hyyFG9e
	 lYF9Z2mB+Pn0aglMuuSGx/PVxgE7kSW6q8u8/dU4CR8R6IkXPt+54+hSFiv0mSBUdbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CE7606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4cde21f3efcso2716369fac.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:47:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053676; cv=none;
        d=google.com; s=arc-20260327;
        b=DlwlkVMavmNmYf7dFuClhgpUg0/3kAQ/tDYMy2zVkuN9mXBSG+k950/RXX5HAtBR+s
         2ApMpWS9+iq7m/TAQbuOLVRGtgfDJigsR5CiIiDT1RLPvd00McQqoJRmbRVuoONTDBcM
         86jTfPPiOk7WcoDzZcR2m5MnERP7dZ0zUGYb8c9Ft8F7sQEFcReojH4joz/rwaZrBRN6
         eXqEewuM84JL1/ZhB0Q1RQd+CDEcJw5UkpUxmsB/YGZqNZyCScJl0ObNBGX3m/vgTch0
         yUyzSLg3QImsNMXfFsG2iGOw2CGKI9JWG4AJdiiDlcxQrNOKCCh3oPKGWTdw/gg+Sp4Y
         VfuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        fh=wOehUJD0rlsXVG1JXQip7/KMGjsoylRI+JYSiD9HGHE=;
        b=V8x8rUiew2BBPFZlLXkOwv4oYHfod13iut7pfSweFETu9CNsa7pUpd7W+NOKUzrPR9
         ukLtXP70cvIAilqMP/g2ziKrl7PxH4VGSC5A8h894LozlIZ7B0EfJXusl4N66Vkh+JZe
         jJCBcvSUV0Y1v1Wr6OEHZm/K6YQehBRbvS0SQqcyCyFh7vhcEqAX+EeJihQ6ivD+9W8a
         Db4x6a1JdvE7TbzLukmrEhAMx1ljc3MW2ZSFYjjZO4FO+icdYTuFqDi0Dx4n1XxUUCFV
         wwMwfcr+6JRL6wTMPAD01F6O54fWaI9HHc9l0z73kmQqeNjSaIR9S54mNaCB+WQ03RMA
         z08g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796053676; x=1796658476; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=AoHcl4GRO4DiEXkXI/hbW1AhjAyAYSu9G7CvSjgpJvFXF9ejDCEg2qd1hm7uiwPaQK
         yCvIrCIUfKJ5Pv/4jBXZj3dXlhg3piXmwyMaaBw58eHUXdnRs3tzCaIIQu9VK0MjCHnx
         15YoDxEuHwsYLTqJoYwZ5CqBanp1ldKq6dKPtqyCLUFWrYtMUoOceCSt7Lbs38i+sbPg
         7A7oSQnv0jup8PZUOEC+0c+u5KaWMzpKxkdqdWz5BYxo/cFma8fy35NscuzAs3UMUxN4
         LtmQTdgZ3cItM5Jj/e7l6wsr7O0bhtw7hqNv4Z4Bzt94hR4hJB5rJbn3bew7tqnp2Y9Q
         rq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053676; x=1796658476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=E20uvX1OQ2QLIajfyjgl+6xb2ZM1j71Az4vxgvAfvRpcxoHul09dCalecXgENF781v
         ZO9io1Ks9rfofyG5KUBAk3gsUuNHynAlBkfdIgqluUj380PQKKG8LzljR2vG9YWHtf0F
         YVOx2vzEYJKHDnMLtStRuf27JtkkGT2Y4rAECbHqRJVZPXWl6NpX6A530G1wgNSH9AWN
         Z0EtNOA6h4YCw880MZEfvGUWZuFC4ClgYHHXxc5JIk78/6CX+CxH7G3M4BrJbMcJqgQt
         zjGM9ufO68kgbd4Owl4zgvXXya3C8wEe5IG4W4+te5mN5EzR5v3ppCVdiA0u+J28wAsV
         0yBA==
X-Forwarded-Encrypted: i=1; AL+hErFBtkYoCpmOpmBiHUDGllebHz24ZUfFqj4hnykn663Vm4Zbt2Cz/3wKUMl8XAqJjKf/bb1jTr23+WtP@vger.kernel.org
X-Gm-Message-State: APuU4Z8UiA5NiiHSjJC/zkfttHYQQpryeaGKANdm7mN8qzUFSh+OrJH2
	5oneM9kspjABLNRBNyTc+wDa6HHgeYzTl1LH/miDTZiUeisxzr6VLhKTg4fXfi5CZmv2oaEG1Yw
	wZfrAXB+v+5LwlD/gl34L40xkNCQQwkByQNQ4zgfBgA==
X-Gm-Gg: AZFdTZedSz4TLh05W65JOl35RQzlvgNfqnQVZDA2HYDl5TQKsKfquIY/RyhKWraBnuH
	m9MCt41Ol0pVrBBamrWuTRzf9Eq6OYGtqR4KoLqlK+nQNDy7F8rGDvutjLQYRflvBPLMZyUL88t
	ybOruWcOYrldkoMjpxlBWc/BEok/RHy++2uCrwvQ7EGWZ1vyJeMR9MEOhOfN8TesDokB7QkBuV3
	GG/MxLMOqps2cQ6hNAybxvszKp3gwSrzBi3uQjgVoyvDB39Ehoj/jU3xt+NaqCUYIMZSL/HkTY8
	DRNePbyvnJJHCOkUfQpEH0oRQvPYxBAHjs0cGEWqQn4RVnnPoex8qecRoEobQIkDiqj4EzEasa6
	5gZVD3ki2mBOkOneKkB/GPWHtMLjVrLj1VHkUUiw7AyfAImklyHUx09KXjRm4clki8DPI3WCGSN
	/zh+ZTngunAvKGAQRnuRvHYw9/abKVujCMmJU0J9nTtAaLp5cC+LEom1QGgMwr
X-Received: by 2002:a05:6870:32ce:b0:4ad:6718:e6ed with SMTP id
 586e51a60fabf-4bc829917d1mr31624295fac.16.1796053675841; Mon, 30 Nov 2026
 07:47:55 -0800 (PST)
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
 <20261029-media-starvis2-v7-3-b33a1332fdfc@raspberrypi.com> <20261130024638.GD4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024638.GD4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:47:39 +0000
X-Gm-Features: Aa3M54pz6mV5dRA8E_nIXf0tWpDGAZkxe8Y095FASPYbNtN75RwJNF3L8KZYesY
Message-ID: <CAPY8ntAED+U0R4pJ-QEV7XpvTEQrQe46wfXWXk=jE1=Eu_0SVQ@mail.gmail.com>
Subject: Re: [PATCH v7 03/18] media: sony-starvis2: Always program the sensor
 in window mode
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:46, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:24PM +0000, Dave Stevenson wrote:
> > If the requested region matched the defined active area then
> > the driver switched to all-pixel mode. This left the possibility
> > that the active area was incorrect and not reading out the area
> > expected.
>
> That would be a bug in the driver that should be fixed, wouldn't it ?

If you can find documentation from Sony for all these sensors that
says exactly which pixels their "All-pixel" mode reads out, then
you're a better man than me.
It was partly self-preservation having got it wrong for imx675 at one
point resulting in weird images, and not wanting to go down the same
path with the others.

> > Switch to always requesting window mode to avoid this potential
> > mismatch.
>
> This simplifies the code and (hopefully) has no negative side effect, so
> no objection.

No negative side effects that I've found documentation for.

  Dave

> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index 134fececac5c..31aa1ec6ba40 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -923,9 +923,7 @@ static int starvis2_program_window(struct starvis2 *starvis2,
> >       int ret = 0;
> >
> >       cci_write(starvis2->cci, STARVIS2_REG_ADDMODE, 0x00, &ret);
> > -     cci_write(starvis2->cci, STARVIS2_REG_WINMODE,
> > -               v4l2_rect_equal(crop, &imx678_active_area) ? 0x00 : 0x04,
> > -               &ret);
> > +     cci_write(starvis2->cci, STARVIS2_REG_WINMODE, 0x04, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HST,
> >                 crop->left - imx678_active_area.left, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HWIDTH, crop->width, &ret);
>
> --
> Regards,
>
> Laurent Pinchart
