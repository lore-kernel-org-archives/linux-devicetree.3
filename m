Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231833;
	b=YI4SPLcUticAOPxXuIe6/pcv1h90Z7+law6DgQHlE4bDi3DFg5ZiABJNvZyHMgJ3+KpU
	 IynCVwroEjoRMSDnKXji6YzPw2HGkva+h1r5gPuMMZ5VFKwLF5NUj+BULIM7ZXxLxok54
	 QJLaB8J3exjeROZgkmxXrm0tfVy+rSQ+9DKmFALema97S4kQpLJXqG/JovzOdBB+HOQ06
	 GfWl0Yh/aI7mgTf54KaAz/IIuLh8zVCsUtAa+NmdUgNqSWZjXjCGHTU1MRgUnI/mERRrZ
	 ypN2dsAOefvW0re9OsYAqe1B7P/bVAK9+zPp3Xtn1oYlYtsgZBEVGeeVplGbgVURzIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
	b=tS1HOjw9ilSizhD8y4qlsSrUcVo3nLWinforiAKDkfyALL/HEUyYffyLebvRu8uaoWf0
	 msuPm5Q54cos0K4GkFiUdd6xqqXGEHfeTUFwVSGAi5cNzLeX6p5ITq6r2x4IgZF360/v8
	 ChIxNM91rzAJeMaF5G4I8hzsZaSubxPE0FDAJYFK70AdjaUHI/zk21I8j3CapKojkV+kv
	 iTTitzAY0dFIuR0l28Bzo06hU5baxoOaSHl1I2n63eof1juLORX9soap1hiBuKd6ZBKnU
	 Lp8ut3tN9oUv3oVlbzIGsabhf5R58+rbxkI4JvvW/tazkyg5HS5gaSBuCvFWXZAWMNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYzflbZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B714F606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 17:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B714F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYzflbZm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so2629915eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796231832; cv=none;
        d=google.com; s=arc-20260327;
        b=DdVBbDJoyg3Rh/hFWLwISCOyNV1zWEazU1UbLnYc5nzyIZQdALBMRIOdMHNM81ogMH
         f6OulmzhcuHk45WIbcCWsq2Sw2k/HG4lx+BSGgUR04VNy6p8VDU9YDEySx+99yxgn3p6
         w7DLUSEby7qAbRFHp5B81EsrBhQw7c9BURK21lNS4xQtg6qqXcwk8fkvoxfiNVnlqiCu
         R+kvxCGVzH/1i/+uZoUOpb0YmZ3pWGn75NtATM+kEhXNOUKdsuoI7/Ufuhch5yN8EquJ
         BDdh/SsJ5X2auNXZ+D9+VqIpQrhCzeWInwkLNrtfGu3PMaV3kadkRVB24Kcfr3/UQsRZ
         YTSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        fh=ENtoduUpKkH9XVXwSgdHOAyiq9MG7p6Ms5v4tt3okE4=;
        b=J7g++tsB+V5Y9hc3sgR1sKAj0CvcaJGGziRbr6F8URz42Eg9Ul5rWK6S0fBmcSTRhd
         570jXgfsrdmsZ/j0+M6m2EIxknS1akaEC6uEqK5OA3UCDIuwQ3pIbW0Nq8zYXq5LM6lK
         WMWiYewfWGhTKZVITpAbqB+W+ZFNIvVajzKm8z2BrMgnPQAD3iq9CwwFADYRRBcvZtIN
         Bn28KFAKxlBgrk6svxSqKmKXTbLo0cXse1FnvoF37rLppPnLaytPUv/q+3LAfo0FzptF
         s21oQ2BlvagGB+jqiBWy2ATKoFPKCIWv6gqcO/Fti9R6LSLQxyMK0TAJgadxE1bS/Gds
         PyOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231832; x=1796836632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=fYzflbZmErKAzf6TZEToQSGTIO+S99vTZHnM3tqqaia5UGiT/8azTcGLexGkPm8tfq
         W6tKQ5f/0eRKjHbkaVqiazQyrYQOUumG4fPTi6ydZiQ8rn4xWjtcpIlXGA1vKcVYM75a
         Zg3BCO8Sv4IPJXihUuUMP1C4E0No0PY9nLT6vu1wyk3/lGkcyWe/HdgWrC3iKevAMpv2
         l87r4nmi7URbt56bKHoVm0jToER5l42XcIA3HhTHCEq0550zqImWhpzO6cIJO39WFkwt
         WIDqv14pJzOkobBWM8m/rgRD6ArgQUwiKAbiUWZGA+nFY+LUCbSfSPc4CYXnEFqK+XSK
         aMRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231832; x=1796836632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=VK2lZ+IO4s1eNFyPRKJZXy3Zc7zuvwoeWCHqyrXAhCAu2PWTeRaUB9gb+S1mi2g7GE
         ExuLEfawIM2ZhO3u7pA7Prfs1X2pI733KlMGVZ+ewaUKo+wr1RjgBKanY5knDp8eud0o
         B+rOQaRzLEBycyCotGzU0SnZX2IaPNxt7frvb3faviTfYChzpKYBHxZ5A1F+phJKFIKC
         fgfTVqJebEgv18MiYDMqxP+uEyQgB82zLmBXkRkrOa1lvm8tWZJF1xmomJzV4R31G2Oq
         eON1++7nE26DQiIe+qLaQ6KaZHkg0aS5edzDOeKGCvekJPNsTcLAMXn/rapxjbsJsHsB
         RuIg==
X-Forwarded-Encrypted: i=1; AL+hErF8n3G533nDGpBJzvZIkvvL5OL2zR0CNXz/TM6ph9OyLOkRbOtVdav8zqoyr1fO6In8DO9yN8YwvPLa@vger.kernel.org
X-Gm-Message-State: APuU4Z8tliXBGluuiiclulGsT2BTzWk3e3R92toTPBr24UBl9o37y1F5
	eQWNbO9jJUUpyoMDDxjeJZqW+utxZ+SmMWhHxGOYcmuZ4EtbPTjKOnDlVy+uoiR9Eic+MjnNSQL
	8MEzzEnYJRb9Kx4PgwhlN5yghMlB6vZ0=
X-Gm-Gg: AZFdTZe7hTf2PVQYp1UlXqoWlT/UKYOt9O5n05XoSMNjBL5238JrQm9+oZBYGjS+50/
	D8hIG21fvjg3kzCdsOrhg9tr9Ae0dNFxD9Prf6Ui7u2jNTW+ajlO/YGi51gtRbulslnAsEOA7Iu
	Sh27zydYr9X2iKDgt+8KLNzB8YB3HdQq9nl3BvMMU8pA+Smd7mPpDQxF2nJSyj3QLoyvxefyJXt
	jlS8CmUUMhFL+fv5pqSP+eAg0hq0GMWmNQoHYM2JnLHZ68prPBMEviNRh/I6ia/cOilW8w9Myig
	NbDbP0vDVdtGEumhd71TC8+jp8OxkshScTOLxDnOqW5PKja1v0lFe/IeTe18pibZn23PehfZJaK
	Pkh8e/1DspBNkb/h+BPi3MNxIn4Y0DRXAnClPRiQyBThjBjcxQa7AiI710mwwSSmrZqYsrx8yIN
	bIMK5B5DRyifiwJlUeNddBi/LccEzeV4A2hn94ZtpFOWE5s+PM0wE=
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr3362401eec.11.1796231831557; Wed, 02 Dec 2026
 09:17:11 -0800 (PST)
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
 <179568533810.32537.9645200165381940400@kernel.org> <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
In-Reply-To: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 19:16:59 +0200
X-Gm-Features: Aa3M54piT_ahdwyhc7cFKhCG01skzpel4yy2CMkGrM_qpupUQ0ReBBlGdq3b7Sw
Message-ID: <CAPVz0n2yqS-UEzuMHDvxGeW+GBXhsHy603yaBEmQM0NkSZuTLg@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:48=
 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:=
44 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > > There are no in-tree users of this driver, but it supports devicetree
> > > based probing, which means external dtb files may exist that work wit=
h
> > > this.
> > >
> > > Remove the unused legacy code and make this a DT-only driver.
> > >
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/mfd/max8907.c                 | 8 +-------
> > >  drivers/regulator/max8907-regulator.c | 8 +++-----
> > >  include/linux/mfd/max8907.h           | 5 -----
> > >  3 files changed, 4 insertions(+), 17 deletions(-)
> > >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index 2f91791410538..a0e0c480ff43e 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *=
i2c)
> > >  {
> > >       struct max8907 *max8907;
> > >       int ret;
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->=
dev);
> > > -     bool pm_off =3D false;
> > > -
> > > -     if (pdata)
> > > -             pm_off =3D pdata->pm_off;
> > > -     else if (i2c->dev.of_node)
> > > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > >                                       "maxim,system-power-controller"=
);
> > >
> > >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulato=
r/max8907-regulator.c
> > > index fd227fd136121..84de0c443c945 100644
> > > --- a/drivers/regulator/max8907-regulator.c
> > > +++ b/drivers/regulator/max8907-regulator.c
> > > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(i=
nt index)
> > >  static int max8907_regulator_probe(struct platform_device *pdev)
> > >  {
> > >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max890=
7->dev);
> > >       int ret;
> > >       struct max8907_regulator *pmic;
> > >       unsigned int val;
> > > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platfo=
rm_device *pdev)
> > >               struct regulator_dev *rdev;
> > >
> > >               config.dev =3D pdev->dev.parent;
> > > -             if (pdata)
> > > -                     idata =3D pdata->init_data[i];
> > > -             else
> > > -                     idata =3D match_init_data(i);
> > > +
> > > +             idata =3D match_init_data(i);
> >
> > In v3's changelog you noted:
> >
> > "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
> >
> > ... but that NULL guard around 'idata->supply_regulator' seems to have
> > been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> > node, match_init_data() returns NULL and it will dereference a NULL
> > pointer, no?
> >
>
> It was accidentally removed between v5 and v6.
>

LOOL, it was fixed BY YOU!

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/=
drivers/regulator/max8907-regulator.c?id=3D8c7542439d56f734fb6598b141c14e69=
b705e2fc

> > >               config.init_data =3D idata;
> > >               config.driver_data =3D pmic;
> > >               config.regmap =3D max8907->regmap_gen;
> > > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.=
h
> > > index 4be3c2370e2a4..e222250f0cc1e 100644
> > > --- a/include/linux/mfd/max8907.h
> > > +++ b/include/linux/mfd/max8907.h
> > > @@ -227,11 +227,6 @@ enum {
> > >       MAX8907_IRQ_RTC_ALARM0,
> > >  };
> > >
> > > -struct max8907_platform_data {
> > > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > > -     bool pm_off;
> > > -};
> > > -
> > >  struct regmap_irq_chips_data;
> > >
> > >  struct max8907 {
> > > --
> > > 2.53.0
> > >
> >
> > --
> > Lee Jones
