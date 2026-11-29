Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795968544;
	b=b697VGQY69A0L9zoZ+93ivzTkGHJzqEQYSuSvb4CiSiCCgsVxjGutL5kLDPJoIGXcgAK
	 LvU6yYUmyo9odu138j+OuMT+RRown4ei2AaRgUSWpTix6e5+x+Iad/TwDbp7arBvZDOZA
	 SmVRv8NHcdnnNp/xBir8B6FZuMNrB6Tp55ZnoCYdkmoWeFEypBCdGxjvQLtrLxH0Y07J4
	 At68MoLrtnoBQ0SD+Iivi47VsUMnyfxbVzhgrm0s6U1dYavLN0DRP/qK49racrgWtqnGP
	 32e8YiAx2fggMRZuTaGETnDZGF++5t6vjolEs3w0qG024c2iUiFm43awCIgdLwcVt+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
	b=HmoeXTixz8bwVzaRz0eU9rssGKvEDp8d9gB7R9yercc6LLVP3hims7hzeQnt3W3zcWqd
	 RNztTMJ8QRpvoEgEE+WmGNXbFR5SoNN2kCggNpo3arCGp4Kpo4efW1Qy5+Vk8cVrG2oCS
	 wn4XY2tTgpu82USoVwmuXgh4XiWuMJa/7PqxDzkqiAdBkouza4SyZnqCy3Hl6y+0lBAdx
	 MEVi5dHMOSFFBTIwUJ84Nb9fx4jPorDAvH3gtwbyvwgW6mvsC8Db7adosW7Duls+8YHWL
	 HcN3mtXVzD+7Gk/hee4U0+5Ku8Ji0nhGWrqSb2WFLWrl64VsAlTLfDQUJzGzH/g6f8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjWLwcR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D751606A32D
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 16:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D751606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjWLwcR3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so14115787eec.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795968543; cv=none;
        d=google.com; s=arc-20260327;
        b=VJXCRlaTwr0gvFZ9UmoKPZGDzycT1K1Wa2cWcLdGHQivvf1mRmIZE04P/6g/8MJL7g
         o0lLNIcyxB3bDvVT16FQ+lQ5slZY1YH2lqlbO23gtcPkd99zV3+x2kH4qWHLp9fO67Fu
         LKemtfvxtiFAkBMIy3EsgM98TEWQwwYmGunz+Cu+xcFJ6v0XPYodRDzy7Cd6kNszRl95
         KiKfUVr8YNC+wO/i9Nauqyp2MArZK5CstspDI8ZPRneIxAFZVIVKtE4Bzcrz7MXeGb5d
         pyKli6LrxviGM0CAVRdoaBhaHypN7lO0vq+s6Pa5ZlIFlP5kh+K9tqtFQyTZ1S7xh3mb
         jj0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        fh=MEm4zHjEJ9yXm/OavEWzBpT/kuZzPco26Rk82dKEryE=;
        b=k+oUZDBMk5wzsVD6oeVPYScO9GVl4YJnAvt3q87psOM0eyufPqiJB6xDvwOSWCrKwy
         FSUfM5YD05hV6Q0qzBCbM9oXkIYStlRjfNgc88KtBrExconXVmtArbOfSuPLiXBuAa2f
         X1kczUY0umvhFZxK4HlA+uM426aQDC41NU0Ra5wpNDKg/ebIaX/FB/HtGPh2fWgI+FL+
         I2ciUiNUJElABLE/NVuwr7FK40du3GH3MEJQSabTF9x0z/jEIbhO2kYraAZCmD3TAx1U
         pYiTEcDbT73wHMCanu1S93MgqQZrHv+hrdNwELrQQPyBr4dFrR0IZumLvCS3g1q6Zgda
         lrSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968543; x=1796573343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=gjWLwcR3ERFp83D83Ka99hxva+c+nqh357oy8nmC9Ysg6QgLHLv32zn+zCnesa7zWl
         WDJXTKiAvRGwnVQsEqnl5oL3qyQa7bTGyx+3wSZ7JgueURAJ0GGjITjDdToUQcdwFupV
         gLcKxd9Fk57sZzoF0fU5IiWOq7beAmYbNNPK5sXzOpgcMH/BBthuAHoFWVwCMUzDqQ5+
         rruAj0/lvbt3f7nktiYJFqyqnn+SOxncaZ4ylqQ+pD/B8xuv/tmcf1nwSEdLuodo4eQq
         MrBAdc5x+T95rSKBD3+gV915wRHHsGUeRZVhvSRjOg5SntviG6uvk7onQMX8zY8nYvia
         0jkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968543; x=1796573343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=Dch2PKjloXQE/COJtwMeMF2v2t8UjdKYrnz7w+J0ZDUltnVDf+PwGKu3sot9mhTXb6
         +GOVdxEMR2Yuq4eyXgY2ZmbA6PjdJfa+OnlUhAF/lFWCJe4rWK97z+BPk5uD6ogWhgFC
         m5ebkVQer23ieJwXJ30doBiO0yI9bqkE2g1E7H0D1e0W++6aY+H8/H3LyMvx9kCReLdA
         VH23jwhC6VecC79lPzX9uJKCSim7/Hx1MLRCox1vYduEdLlo48PJdLBRlwfLqV/iaLHI
         MQRQo6P3JopwKe2gT7/MAAMBTSGn3wSs+T9LOd8RxNiT58HzJTT/7GsDSaUk7MtV9lZd
         HrzA==
X-Forwarded-Encrypted: i=1; AL+hErG5KxhYnkb8E5QnVIECjq8ob5sJdNyDQamwYjdlBNdO8uwxha5ayK8kF++5w4Tzsw4XwpOq/HU0P+jG@vger.kernel.org
X-Gm-Message-State: APuU4Z920AiOGZAhywYHTNVg9LdzBebqOth4+qh0+ZRMsnRP7C65Tz74
	I4PC+s9powb+SiyBt2n+QPvH1OGOQWNDBVlFzyjsERZQQENiPDlt777TFQbw6JRRO3+aMoFpct4
	jCK+RagSyjssKCAN/b2GgeYeHOKS1WhE=
X-Gm-Gg: AZFdTZfX1NE4BMJlgA2oxCLiC45kMtM2Oo86/Uf3zJpkbW9XTjilQAds0shJkZw6Q3L
	jQA5AOXVc/6spvZg7xCnZP9BNgdX1hKeg3S6hXz/qPqm5x4c0ZZh5WJN6KdPsoX+4cdh666sL+C
	sYge/O/oluT8bJiDYjEATOHGgofi1uT3LpCZuJI03uv3CxXhrpZ7N6PpkXF+SCStDMRMvPVLAPU
	SvHuR/sSWhshAQ3Hxn3K7Cotp++7pRPCWFwZj+wghdl82pO+CxlTd20MyosQBU9Zn2HMxD5NGTf
	1qUvZqOeYlcYPTcXyS9b0YgaKQzveVcBgHg3iv2vcd4ZhEMFkIledwzo6a0zmihYHn5EYzoJGB2
	EV1RGAv98rCLk3vAukZKsS9tRp5Mnui/KPVifyd0Izdy1Dazt5+xpOm3PIk+NTor/XgpPLQb8d4
	vsUy2A+uBBaow1E13KLxbfCanEyOh3cpcyPVWoWcx4iYPZ37swj9Y=
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id
 5a478bee46e88-386b827e2ffmr21003796eec.34.1795968543013; Sun, 29 Nov 2026
 08:09:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150725.212836-1-clamor95@gmail.com> <20261123150725.212836-4-clamor95@gmail.com>
 <awSNc2piI26LgyAU@ashevche-desk.local> <CAPVz0n2yBtFh-TJ13cH8WXtiyzR3tOrbhACyq8MThi_6+7DOYg@mail.gmail.com>
 <awSaBqLabqZ68ak9@ashevche-desk.local>
In-Reply-To: <awSaBqLabqZ68ak9@ashevche-desk.local>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:08:51 +0200
X-Gm-Features: Aa3M54qQxLNyiUuYcJAkCNBdXDp23_HAoK0G6LAOhmUfEPNEQ4qx9r6VjUTt1OI
Message-ID: <CAPVz0n3VPNaVmvxZCdTA_CO=fb6Kng-=F5dSWTjS=H_-755M5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] iio: adc: Add support for MAX8907 ADC cell
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 21:5=
4 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 23, 2026 at 09:24:30PM +0200, Svyatoslav Ryhel wrote:
> > =D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
21:01 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=
=B5:
> > > On Mon, Nov 23, 2026 at 05:07:24PM +0200, Svyatoslav Ryhel wrote:
>
> ...
>
> > > > +#define MAX8907_CHAN(_type, _idname, _datasheet_name) {           =
   \
> > > > +     .type =3D (_type),                                        \
> > > > +     .address =3D MAX8907_REG_##_idname##_MSB |                \
> > > > +                MAX8907_REG_##_idname##_MEASURE << 8,        \
> > > > +     .indexed =3D 1,                                           \
> > > > +     .channel =3D (_idname),                                   \
> > > > +     .info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW) |          \
> > > > +                           BIT(IIO_CHAN_INFO_SCALE),         \
> > > > +     .scan_index =3D (_idname),                                \
> > >
> > > Using () means that you expect an expression as a possible input. In =
such
> > > a case the macro is buggy as it will evaluate it twice for _idname. T=
he
> > > simple solution is to drop these parentheses and expect that this mac=
ro
> > > won't ever be used with the expressions in the parameters.
>
> > You have a point but current state should not cause issues as well.
>
> I know, but I saw Sashiko's complain somewhere else on a similar situatio=
n.
> It might or might not complain, better to be prepared.
>
> > > > +     .scan_type =3D {                                          \
> > > > +             .format =3D IIO_SCAN_FORMAT_UNSIGNED_INT,         \
> > > > +             .realbits =3D 12,                                 \
> > > > +             .storagebits =3D 16,                              \
> > > > +             .endianness =3D IIO_CPU,                          \
> > > > +     },                                                      \
> > > > +     .datasheet_name =3D (_datasheet_name),                    \
> > > > +}
>
> ...
>
> > > > +     struct regmap **regmap =3D iio_priv(indio_dev);
> > >
> > > Then logically better to go further and have
> > >
> > >         struct regmap *map =3D *regmap;
> >

So if you want this, then it is better to restore driver data with
regmap pointer in it. Would be easier to read without those **, it
would follow established patterns and if extension is needed, driver
data is ready.

> > This is matter of taste, I was inspired by MAX77541 ADC which uses
> > exactly this approach.
>
> Not really, however it's very unlikely to happen IRL. When you dereferenc=
e
> something the compiler is in its right to do it as many times as you used=
 in
> the code. Hence theoretically (in this driver) somebody might replace the
> pointer and two consequent regmap calls will get different regmap.
>
> ...
>
> > > > +             ret =3D regmap_bulk_read(*regmap, MAX8907_TO_REG(chan=
->address), &data, sizeof(data));
> > >
> > > This is a bit too long.
> >
> > 101 char, yeah 1 char too long, though maybe it is not wort resending
> > for a single char too long?
>
> IIO is tending to follow documentation in majority of the drivers and cas=
es
> which is 80 limit.
>

So wrap everything 80 chars strictly? Just asking to be sure.

> > >                 ret =3D regmap_bulk_read(map, MAX8907_TO_REG(chan->ad=
dress),
> > >                                        &data, sizeof(data));
>
> ...
>
> > > > +static int max8907_adc_init(struct regmap *regmap)
> > >
> > > Why not name it 'map'?
> >
> > Because regmap is more explicit and is used consistently across the dri=
ver.
>
> And messes with the data type name :-)
>

And use struct regmap *map ?

> ...
>
> > >         ret =3D regmap_update_bits(map, MAX8907_REG_TSC_CNFG1, GENMAS=
K(1, 0), BIT(1));
> >
> > which map? bitmap? statemap? or maybe geographical map?
>
> Read the name of the call. This is really silly question here.
>
> > > > +     if (ret)
> > > > +             return ret;
>
> ...
>
> > > > +     /* Check for internal reference IRQ */
> > >
> > > Please, make style of one-line comments consistent ("all or none" are=
 with or
> > > without period, same for the first letter =E2=80=94 capital or small)=
.
> >
> > First comment has 2 sentences, that is why it has periods. Second only
> > one, so it does not need period.  "same for the first letter =E2=80=94 =
capital
> > or small" - have you even checked the patch?
>
> Then make the style equal. Two sentences can be written differently.
>
> And please, stop being rude. Yes, I read the patch, The second part is
> unrelated, I am sorry for mentioning it.
>
> ...
>
> > > > +     ret =3D regmap_read_poll_timeout(regmap, MAX8907_REG_TSC_STA_=
INT, value,
> > > > +                                    !(value & MAX8907_MASK_NREF_OK=
), 10, 1000);
> > >
> > >         ret =3D regmap_read_poll_timeout(map, MAX8907_REG_TSC_STA_INT=
, value,
> > >                                        !(value & MAX8907_MASK_NREF_OK=
),
> > >                                        10, 1 * USEC_PER_MSEC);
> > >
> >
> > hmm, replace 1000 (4 chars, pretty readable) with USEC_PER_MSEC (12
> > chars and twice wrapped line and needs tinkering or looking into
> > units.h), I don't think so.
>
> Because the point is missed? We have tons of much longer multipliers that=
 kill
> two birds with one stone:
> - avoiding possible typos when many 0:s are in them (one can be missed or=
 too many)
> - hinting reader of the units of the used values without even looking int=
o the docs
> - (and reading 1...MSEC is quite natural, without counting 0:s and thinki=
ng how
>    many of them and what 1000 microseconds, after spending time on the
>    documentation, means in practice)
>
> Please, use multipliers where it's makes code better to understand for
> unprepared reader.
>

And may you explicitly say how you want it to look?

> ...
>
> > I would like to hear what Jonathan has to say.
>
> OK.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
