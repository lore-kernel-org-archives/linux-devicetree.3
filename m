Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286690;
	b=LyobqTg2L3n9lsEV9MftooEK/54jen+Mr7sUzOmLRrRyngXSWc2+jhRDtCN90IoN9CVH
	 rqLzoaccdIFXKNY204OfwbBdla0vFrBiU/KXIscbPTB2B58zYM3UovwsYDnfclJgn8kMs
	 NMHrMnnQ94VyqGUKMejSeJqoXbdcF2ex1jmo1QI3Jt7MwIFVadkqpPMMjImtjOI34dlK9
	 fzkoZTBW5jeBqe2y1Mn1Y4YgLoQR16Bmwkv8ZVlk08wMx8gpfrgAcsfBZr2txJ8ZM/rtZ
	 NNNSg22koLXwlFVf5dtc4dDl4B6/HWj9O4059IDrpgBPQeZytbT7sL+FScilPvyNZGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
	b=r3sPTK1x9+LBhQTlAdEBW59SfKwDdpZgxW0EYte+1P/efYfy+yWX+PCMSUCR8p3R90e0
	 Szqr19qnQ9nt0NgpYTlt7z5oBqBLmcBqssX7h8xFUO1vX9Uo5JS6hW+KdktSivSjF+5PM
	 aTl3ILjVl6NeB99RAvxGMPS+jT88XfP6g40uLZPFI5b+O3pTwdwxhxZjWbBc7Y6nXK4OK
	 JOEW9GKXgZV9gu2RcL+PZYXHo/S8G6Yi6QqUo37HV5mX3RNnHdyCLq1tqdGQgNSz6Htnl
	 jcStUKz3e1AwyN7Sih01QE85+Jsn1gpG/ndY2M9V25HMSWg8PTgBi5yiAb1v4UieFpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnb1sezk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F6F606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnb1sezk
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so2288247eec.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286689; cv=none;
        d=google.com; s=arc-20260327;
        b=lGE8VnbinWp4XRAHdt8fhPINRPUHOvWxe5qibyobMDyGGeGtDqbTZ7X+ymccY2+ztB
         ifNpHICO77UytHH7WogaFd3zBET23hEJqbN/Wg3ymePZKHUmNF9dBllJtBB7VzdfqxSx
         sn8AC5SfLI6JkCtEXsDpUaqGnxaDd7ZBSkjkpOMDXzeZJ9zKqyF/GlVzLdHlnsR0vl9a
         zwPs1nKtICw5ZLxxyzxavcQcR9xQsPoOENEgn+pQojDOtaGGQzJbHcp2bNRnTIh103h7
         s1D+5h315UKvISdqLrR1ETHnFvrnNGH65PWi/h0MODTDH08OkIb34Q3zc8hNOF5D4QG6
         I++A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        fh=PW1FjunjnHWlLfqDeeQTKtfN59lajJje6164NhHQHuI=;
        b=YGWQJFRWYJBuE0S4jdAMzbEqJ2pqA9mYvpIjYi9eqwKSrwhoMIEJ0yU4S47L2qQMjq
         j48yQDHPFi1X3ChVdwu/nOloCGH5vVfsHSdUXBQ+vxyJ6Fq5uK2ZDmVzZBLSJFCs0eQK
         z7pGREx6rfxKR4/yJ6tkU9tLK0yoduDtl1MH4ePlYXlinOGJUc8aW3Uc2jDFx6jURtcf
         QkRh8IPiqYxMy98oY3iC/Z/oLks80lnpbhtkOPm1/V2KJDPjhf2CJr+L/bupSd6MQJhA
         iIcbusTD+udT5Og2DT8ECyI/Vjq/pbEqbEJdfNxepglLkDG/Cw5X4O+U/yE/k5wrFPCU
         VXQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286689; x=1796891489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=Bnb1sezkfHEnLQu8tDfF9D4LPOPmI+ac0TPDdAlyNlRBdrdae1PgPhNOPl+ofB1Dcn
         JJl46LsqYMuV1ZOlZq2Q8vx3j540/vHyUjhAHqdYUN6NMxdykVTYWczNlDgzoJ1OZ6iC
         MLn7wrJgMXayiaLVs2fqo1SIUlMV5OJcCWMFk/xqYmLGK2Y7tJYTgLGT1owEhde3Joxm
         BpX00UXUowegxr8SfCDcdCwoax0SG98lAGxIZ3Z0WY8ppNF3sTHE74SsfXu0UImxSwDb
         g768+ztWt1/hpDv0/G7RTFwN5jfe+m0xmaD9aDPX8F9YSoMa/V7mIEX4TXuTx4Pn/6ME
         wlkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286689; x=1796891489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E18YeH9j5pYDm0S+51zixdSnTUuNjQAEkE/DfSY2CHs=;
        b=AvCyLdkckNG3sL1pdRG8XYPLakNZEy2oJOF4gGYqDvh8zpiBYY1fB+oztrbjYOBgS1
         lBlxsWJLRY3JtoMHYKutaHi8wl8VYmzbljrVwkUbgx6mC/PX6kVkGdtUtXAOCvJ4nmoP
         n4ROcExt36o3rcP79sdwxfoikFsI2doCnIanJRCqZ/bewEuteveCxGRUgcD6rVkhi2Uj
         jk5jdikWgNAUX//THq6JCR2WVH5c7Ae9l8kNa40ea0x8vkwFa7On1JPUXlTyrCM+gixS
         1XeHU5qTkiO3UAhb79tOC5JZZY7BDoWhzUDbVrE6EDGOLux57YlIy/44O+ngk1W+Q2bv
         0gCQ==
X-Forwarded-Encrypted: i=1; AL+hErGA9W6q2P8D41aRCjsiQ5kfNt61mir9PeIZwd5ajKNgQ03GYT/trSACdzk0K438EjMy82Kvyai+gXVT@vger.kernel.org
X-Gm-Message-State: APuU4Z9cJLRPYBWA2aM5v9k9Ni/shcM+HME6ePJJ3Y5IcboFMw8qn9x1
	EMZn9MakYaj9cHEb52hJqhUby0mvSBnVMjhIzMZUQh8adjEax6VpOAvka4jP5ufv7mSTlRziVZI
	fYubJ6U0Zu3zube7XHg64H+NWEpx4Zgc=
X-Gm-Gg: AZFdTZf0By5sxCtIHRbKsYJtMRpQvzQ013NDT7Me6QsAH8DI6WKH9CiPHDDE5Psmv/v
	11BkiUixK3a42eQFCep8nv8hb+IWHbawavkmNGjyqPnMXFQl+wxaUVKgsRdnE2obzHIAWC7tpXM
	mmLsV3ujeQYDtXyBhIfl72GqgU2dHhb1uS4vyjLBWhKdLdOfmcg/3xHj7GFmQq7AhZ04ludacFU
	yqCEYqgKc+rBpv94tnyczlybznAxwtu9wjPpFKGXwULXuIpfgPlON60yPX4avCs8YMyq1R41TgY
	eQLZg7mhv2LLtkPtjau72hL7wAd5hQqczPpBO1LR5gCK6hM3TM34X/zak8GmlchdsbEu0SvtuQq
	/PPm6X/mv8TM8YS47IkVy14ti2d43CQmAxA7vIss6o3VmvnF+jf1G0KjlEacPyKCTq6aQzgkYJF
	hibH7s6nEKJ/11AgmKV6/z0C26PU3Zfg==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id
 5a478bee46e88-386b4a1daa3mr32888656eec.1.1796286688623; Thu, 03 Dec 2026
 00:31:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-5-clamor95@gmail.com>
 <sashiko-outbox-229503@kernel.org> <20261202164246.GN43081@kernel.org>
 <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com> <20261202201427.GG98551@kernel.org>
In-Reply-To: <20261202201427.GG98551@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Thu, 3 Dec 2026 10:31:16 +0200
X-Gm-Features: Aa3M54pyjCnjgqTtHQXCWYUQYw2AJrOnNZ75URj9tC5AVEVRTW1snRlu-vzl2m8
Message-ID: <CAPVz0n3wKOYJXT08LxTtr-8+hXEzwZJss_NPUie5m279+95_Rg@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 22:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, 02 Dec 2026, Svyatoslav Ryhel wrote:
>
> > =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 1=
8:42 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
> > >
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue to consider:
> > > > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> > > >   maxim,system-power-controller check
> > > > --
> > > >
> > > > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > > > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> > > >
> > > > mfd: max8907: Convert to use device managed poweroff handler
> > > >
> > > > This commit replaces devm_register_sys_off_handler() with
> > > > devm_register_power_off_handler() and switches the DT check from
> > > > maxim,system-power-controller to of_device_is_system_power_controll=
er().
> > > >
> > > > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > > > --- a/drivers/mfd/max8907.c
> > > > > +++ b/drivers/mfd/max8907.c
> > > > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_clien=
t *i2c)
> > > > >     struct device *dev =3D &i2c->dev;
> > > > >     struct max8907 *max8907;
> > > > >     int ret;
> > > > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > > > -                                   "maxim,system-power-controlle=
r");
> > > > >
> > > > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > > > >     if (!max8907)
> > > > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_cli=
ent *i2c)
> > > > >     if (ret)
> > > > >             return dev_err_probe(dev, ret, "Failed to add MFD dev=
ices\n");
> > > > >
> > > > > -   if (pm_off) {
> > > > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MO=
DE_POWER_OFF,
> > > > > -                                               SYS_OFF_PRIO_DEFA=
ULT,
> > > > > -                                               max8907_power_off=
, max8907);
> > > > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > > > +           ret =3D devm_register_power_off_handler(dev, max8907_=
power_off, max8907);
> > > > >             if (ret)
> > > > > -                   return dev_err_probe(dev, ret, "failed to reg=
ister sys-off handler\n");
> > > > > +                   return dev_err_probe(dev, ret, "failed to reg=
ister power-off handler\n");
> > > > >     }
> > > > >
> > > > >     return 0;
> > > >
> > > > [Severity: Medium]
> > > > Should max8907_i2c_probe() continue checking the legacy
> > > > maxim,system-power-controller property as a fallback alongside
> > > > of_device_is_system_power_controller()?
> > > >
> > > > of_device_is_system_power_controller() only checks the standard
> > > > system-power-controller property.  In commit "regulator: dt-binding=
s:
> > > > maxim,max8907: Convert to DT schema" earlier in this series,
> > > > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keep=
s
> > > > maxim,system-power-controller as a deprecated property rather than
> > > > removing it, and commit "mfd: max8907: Remove platform_data based p=
robing"
> > > > notes that external DTBs may exist.  On a board booting with an exi=
sting
> > > > DTB that uses maxim,system-power-controller, max8907_i2c_probe() wi=
ll now
> > > > skip registering the power-off handler, leaving the system unable t=
o power
> > > > off via the PMIC.
> > >
> > > Do I assume that your silence means that you do not agree?
> > >
> > > I usually like submitters to at least acknowledge the warning.
> > >
> >
> > Literally in the commit message:
> >
> > "There are no in-kernel users of maxim,system-power-controller property=
 and
> > all new users will use generic system-power-controller so check for the
> > legacy property can be removed."
>
> Interesting that Sashiko didn't pick that up.
>

"Based on manual sampling of Linux kernel reviews, the false-positive
rate is under 20% (mostly gray-area concerns). As with any LLM-based
tool, Sashiko's output is probabilistic and may vary across runs on
the same input."

Even being quite useful, everyone using Sashiko still should take its
reviews with a grain of dubiety.

> --
> Lee Jones
