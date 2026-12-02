Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230119;
	b=UHu0HX7MpZQ24ejyu+WqNPxW7nouOe0KvuWW4fyp2RCjmRRvOOS7Kluyz0CE/ucOll9+
	 qIaHyLkhpwMR0yxmGDQ+rFmhnc9ysn6gbMYej959IyktO69ETxy5P4XWctWL6RuHuNj36
	 mNNcb/qXwYunOGPuW21VPq+I+esGkcHM2ciBsQbuT96IVzpqTeW7puryqkJMR3dDuSC+C
	 tC3ZHhP91H7yA3vBmMtElB7ei64R1S0l5JPZIHrMom6hcUzUMaNbg/FGZxGi3OecYH+OI
	 uhdpHZ2vz07ox3p0d5BfYiJTkB0hsAnzShw9cudYsYEl35y8HayO28DlF3R0aRR/TKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
	b=Emhx07u2jI7Lz+UNUNQM3WY9cfjUsJ5yH8QCWRvN8KaIQLPBj4JkLLIBZEnoAHjl+VqW
	 pAoXaslg/oFp70h01IqXpSnSDkTL9gOZLrL6UfULI2NUhFi5XTKSishA3JdFGJQ/m2qgs
	 RDy5SWf1LD9Q9WjYvwUBemy//srYGIVJrAKIGNQNzgYcc55ywoQRlQ9x9o3IZhhuqJGlU
	 wsHdUfbcWbPHp2CbbO02nFfGdNihux02VuIJ+/LUpsizP0ZV1l9wLnaUK2jSBabCEbkOv
	 7vJ9rDEq8DetaVXRt6G+72M7Je/BMI4oXiiESd2YH6RVzJEoNLNcyqh/YSEgXSuiqnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Apu/M1y3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8A0606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Apu/M1y3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so2547088eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:48:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230118; cv=none;
        d=google.com; s=arc-20260327;
        b=YP8QBoRfETVmBUueA0cQUb4lb5dL/wWeZ1iNCBHJ+5c+/5IAEs8bC6bOK9Lw2AXB2g
         FJ56mdeUR28roFgK4gLT0SrjtCd5ewUKgsCE/Z+y9JOVsna2jfuzNw8k5M26eKQONRiT
         KTS41zzvdhlqBCtpgOLu7rKRSQitwBPLywX8oIVrxVFwzyveqDVYDwuqF3h1837PQAOx
         rOMYqnXEJ46sM63W/YRfq1zdKx8lnstc5ugFJhisyxg9EeCDLcsRV0+edseCGlyD7js6
         UHkYBfR9MeKnQeAuqZ+vdSMbB/LrbIuOSxVmjwFPmORKmSGly4giB2u3/0qJzVWyevPt
         RsRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        fh=GtyKbzakJ7TNlZt7PNTZWaJU/o9Aw5mFM+V/QCIeeKE=;
        b=MzMB2VcbK0qN6VnPFMa7Bgqk+GDu4fdm4ZALiuCS1SlGJudDJ7oh/KKfDVpAZSOyHb
         3l66no1bFhloETIAnfetxeSSRclzT5x29kO22fM4Ev8aKxZMvXray8Oq0MUx4elGgXgl
         7tI4X/nkuTn+xqRVcCSu6dLqpJKXxA1YP3o+Hq8QCG2hRdfuOUr4lhoXhPJy9N24nxYE
         rAE8rc6b11zb5NwHxnh828eDcWdCZkcaO9CRd6q5/NyDk6m/vSm+Oz0/cDPt2d6Ioor6
         53uesia+vk0CZTYq4bvj1gAgn6KYtBpu3/wenm22DyGg8qIiGaIqgG4uo2jJ6Rg6Rj/W
         aH6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230118; x=1796834918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=Apu/M1y3PPaAt6+ol9eBvbb6tpW0kjQ9yQvn6VDBQi0WBEP1ssmBLq5bCK5oXvG4bP
         IW1bbz35tDR06DrWw+JLlnFOsOOSZflObU2nBJ0HlqwySRlqQrSP636lQKitmY830Cqh
         PVNu/6NzpD7muF4JD65ANm+3H8d1ooHmWLU26UEEIZbRJ9eANBtjFF5I/2hLL8yhAkBS
         9u9XU1QlkawYviO7YehHI5gTTJuFbH7FpJe8QWM9e+a0ZdGUzZ9PFFg9S195rJWUQsO+
         J6PLXb6vV+5ZWZF4qJxBrl1xLsPAzOKVkd+eKFHh+VdMOgOOJWCL5pv9FHNuE7D4JyrO
         EfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230118; x=1796834918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=o1rfatrBMF2EAKDULnKLDm33IH0KD5Co1NOC0DVrQKXKIx7jHzgEE4e1oZ5ujH/meb
         UGRcNMDzJ7LzVrKOht1+802JZff9XKW6hyVVrS+EZZJCDAkvst3+IuBX3bRMTMbDN4Mm
         qu6z2OyeJG25ohe66iTZGgaaf/l7/5szOMkGDFnOP+taXIOQDHiW1FqDOC+VBJQuLOGv
         5rD4VeSgAVqA3k49Z4k+FwaTFupQ/6m57x/wqJBADJi8M1yltznfltT7phl+BtxkiMmS
         08yb1Tq4ytnnBG6kDo00ej4ADc6/JT/dgYmBo2zTsrKIlZsAEUw9DP8ZS8XuXl+URLXp
         7qRg==
X-Forwarded-Encrypted: i=1; AL+hErGyR8n9RJuQt1r7l8MVYBw/StZXyNiES20OkyWzMbdW9xmbZVLYO1owyAinPXbCO5UQY4gxOwNl6P4N@vger.kernel.org
X-Gm-Message-State: APuU4Z9fAvoSfBjkECr9HvLfmUE+so2ubFKYs6u4BqJeCEbxeK25TWzz
	YiB1dQ+hKth3/UvpUlA8eybLP6uZwFgnk0oawRGidKADxhzPvjdQZXwvbUxBTuZqftzJ2u+88Wd
	oUcqcTBe06+6Ycc1yI10SNFgF+zMTTC8=
X-Gm-Gg: AZFdTZdjhx9u/GRuFlsGraioI/m/+L0qrUv8EM5LJbCunRU/Bn8yjh3+e1LSA9q3vs+
	gfSYMkRzxUvToZnl5zSFCEYPBIPaA9B919R5+K6ccouQJErBsXKFbUqFO17/S2sn52B/cJBSpAQ
	oLkH4Z3GQok4CXRkoepj3wpwRZM7RE9zOzfRvcQiXmA6hsnPd+pnEwjryYHT26h+ejzFc/QLzV8
	FApyn34UCc340ozrmRYnllnXqMTFuuZKAdFYx9ZJhvCT/Z4+QKFqLZniWKBsHh7XQlq83CxRvIa
	dZ2jlhf+dpsBx2nKOv0SqAJFslF7WEv0lo+mYYkk5GTRe5duBsZ+T8WImHhCCX5M3zANfT0o4E4
	ZwgrReURMvqslzVjr13PclH3gZMgfPWMicdNTwc81/RLxEoz/56yPf2Qvjp6uumFfrFi+XiCd5N
	jPy9qhdNgXC2bOtVpyMv4rS8GU2ugb7w==
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id
 5a478bee46e88-386a1ae6d5fmr38408098eec.36.1796230117856; Wed, 02 Dec 2026
 08:48:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-3-clamor95@gmail.com>
 <179568533810.32537.9645200165381940400@kernel.org>
In-Reply-To: <179568533810.32537.9645200165381940400@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:48:25 +0200
X-Gm-Features: Aa3M54pSXbcTIByy7HVwBdSZdzM5M-4h_nIemExKOggS299q65a0fuS_XJnFwzY
Message-ID: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:44=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > There are no in-tree users of this driver, but it supports devicetree
> > based probing, which means external dtb files may exist that work with
> > this.
> >
> > Remove the unused legacy code and make this a DT-only driver.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  drivers/mfd/max8907.c                 | 8 +-------
> >  drivers/regulator/max8907-regulator.c | 8 +++-----
> >  include/linux/mfd/max8907.h           | 5 -----
> >  3 files changed, 4 insertions(+), 17 deletions(-)
> >
> > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > index 2f91791410538..a0e0c480ff43e 100644
> > --- a/drivers/mfd/max8907.c
> > +++ b/drivers/mfd/max8907.c
> > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *i2=
c)
> >  {
> >       struct max8907 *max8907;
> >       int ret;
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->de=
v);
> > -     bool pm_off =3D false;
> > -
> > -     if (pdata)
> > -             pm_off =3D pdata->pm_off;
> > -     else if (i2c->dev.of_node)
> > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> >                                       "maxim,system-power-controller");
> >
> >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/=
max8907-regulator.c
> > index fd227fd136121..84de0c443c945 100644
> > --- a/drivers/regulator/max8907-regulator.c
> > +++ b/drivers/regulator/max8907-regulator.c
> > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(int=
 index)
> >  static int max8907_regulator_probe(struct platform_device *pdev)
> >  {
> >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max8907-=
>dev);
> >       int ret;
> >       struct max8907_regulator *pmic;
> >       unsigned int val;
> > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platform=
_device *pdev)
> >               struct regulator_dev *rdev;
> >
> >               config.dev =3D pdev->dev.parent;
> > -             if (pdata)
> > -                     idata =3D pdata->init_data[i];
> > -             else
> > -                     idata =3D match_init_data(i);
> > +
> > +             idata =3D match_init_data(i);
>
> In v3's changelog you noted:
>
> "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
>
> ... but that NULL guard around 'idata->supply_regulator' seems to have
> been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> node, match_init_data() returns NULL and it will dereference a NULL
> pointer, no?
>

It was accidentally removed between v5 and v6.

> >               config.init_data =3D idata;
> >               config.driver_data =3D pmic;
> >               config.regmap =3D max8907->regmap_gen;
> > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
> > index 4be3c2370e2a4..e222250f0cc1e 100644
> > --- a/include/linux/mfd/max8907.h
> > +++ b/include/linux/mfd/max8907.h
> > @@ -227,11 +227,6 @@ enum {
> >       MAX8907_IRQ_RTC_ALARM0,
> >  };
> >
> > -struct max8907_platform_data {
> > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > -     bool pm_off;
> > -};
> > -
> >  struct regmap_irq_chips_data;
> >
> >  struct max8907 {
> > --
> > 2.53.0
> >
>
> --
> Lee Jones
