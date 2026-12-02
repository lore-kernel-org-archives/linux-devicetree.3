Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229886;
	b=RUGXU1Yj6gmu6KxCL2u5/ybp0MOAmvvjpAUhutc1mQLA+o+HnmT7El4BiuEDedZmdNPZ
	 pFhiMaEELgE1wZI+W7SfTh4TZRRH/zHAVApR1K5El8/SqI/j3dMEnZiSIGljmBi1X0QOi
	 pL7f97sCBotb+l1qq6mWUnPk4HyXiFgwsDM2MhtXUTpIqsTytagA75703Eqbt0m7mqKyl
	 8XH7dF22L9NDYkcwX9ZjZv1eJ+2esHeEq8V3DCQvZkGhCMAazlNF8MOBW8mex7sD4BOU3
	 ulBJhHCaY5SdGnH1HZ39gFQt0cPzuoczynqlOx8NGqN3wUQoQAyby7xU2XO5kZXGcGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
	b=Y229/Kr71sbjDNoTcr7SzHR6bHcGh1pu0GHnhCGCIMB1Rz+CEZN3TzRzFJkm6IA4wXmP
	 XdSsDfxP073UI04ZCKw1htwWWbj7R2NuJPZjHzFLEfDZpKHEUdEuvyGv4KTbQ+KgRVGk/
	 UoJDmiNUpJLNBrL/d05sW4GsZcdGsNC6Krsp3fzlOvrDD3gPZJrizLJqKBDHh56g/xZaQ
	 pYqX0WfMRU5JLbuQyP/9l/F6QVAIKRQLq3dpbkxV5E4w9P844kBiaPzgcmAelDFQJhssj
	 1aJt1OqFcbwAUoJRG3bQsRtSyxyQ67k9RLZy8Jl1L3ufSNkWGURBXD8KW0lgiKPNvMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H34X1rtR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52937606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52937606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H34X1rtR
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38644aedba1so22374675eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:44:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229885; cv=none;
        d=google.com; s=arc-20260327;
        b=d1DTfWmGn56zrycMbDiW2oTuHlHt5y5/VQhz7RUvXoHjiLokpRfpQh4HmtA1ZycQU8
         Z2Wl1vU2vL6OH2t1JOvvzg9b//pPzZUyU8R3KyXjQc9pVCqTeLVWQiMHBPVE/TtqTH7r
         9zXruOVtUoqUqgkBt0Dvx222kQgVrWApjlylj6dhnjNEBA1m14T5ylvLr9WDye8Pc7fJ
         jEtdhenWwUqIpNTGSbIC75Z/5d9MmJNFsPuDg26qs9l8ALryNL9rzXIcOcrpNLWzfdkV
         TTQ+ts/UHuxWVaouEgSMDJpsznnaUzArJSehQsE8MBhXLBxO4AB0nm/zvHc9nNAXOccv
         vZHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        fh=ScWbQ7Turoi78whzjk+gRsTFurk6KCxvRpetJU3ezNU=;
        b=caD9mNDrqyhUrRJOaEssP5K2VLGIQIhfHN4vOAypEi9TDoKncZ7MhCpc2B3jsI4B8o
         7zKCGCxk8QTB+lmB71ZUh1/1Goo8/jsFb10oG2Bqr2B38oMfvOJQI6PKKqA4wrwZ73q7
         O+PWZNveLVy6dlZs7gzFnr3mmwOab7riip7cmNCgngP/s0nD1Uau+4LRbksDZ5/7MruM
         C0yltvfUDiqcHd+1hAXl01GHVf4RBmd0L5hf+p0AajM3ZOCBEcmrPRT2rEkcTSDj/mrO
         bKQPCb2aWnUz49hU9rs1/YMCUTHrU4I7y1Co5u3tBpmwYeVSesyBTyJG1CPDNtGkOLwK
         ErxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229885; x=1796834685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=H34X1rtRohntRUse7108HAfuB6ZMjTHfxRXlRGnwObkmmYhtV64F9sEhtzt3cFvWkW
         EHDClKcw8CQRZE6Nz3WUKJ3SbanPRPcmFOHuTPwu1h3vH82Do6eW2KGWlJnv4wgyy4XM
         B3qvtF9JE+dGHDqdA/fMHcVyWbTHUUFMdti5d50j7y9K1GGjsLeG5NnEQuuN651bpkQm
         iagcEK/8ehqRjyzKyxfs6msUd5G1C2rQQ8v635KRAzKCc1x1kvx472qhb1BkuDL3l2HG
         wZxaU9TuF4zIsrJIJdv0/G1S9g1W4+Ol1dY8hKxuiFsNLV0nlSo/6CvB/3O1kZVZ8ukP
         rf/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229885; x=1796834685;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=jQXk2jgElJGk8S7xKYTwutOSDuv8bMKpPSUPuQCuJyldMlQmwcXcWlN95IcMewHjgt
         LaEePQwUOts7G9q/A6NRWXSZqfUsiv3Locdt1qrEIZnwoEFHMDOnoGnOUNBKDHn9xH01
         bqzMFLnpWrrFjb4pCVbg3WBhE+GFZ1hTMamHEAJIJfs4wST16g/GYyK+ewAGLximSzuy
         Wyw7Ct+tQuD/b8FE8zuDMiTHD5vsv/N+5L6eYMvK3/RR6Ryca9N1aU2fpSMC4QY/Dj9V
         OTFSLkGZDETz9AQnBVJrFmX6jS0W/OIlH40LG9t9uHcrH/cdtjATsZdNIFFihbhNOdCp
         D3bA==
X-Forwarded-Encrypted: i=1; AL+hErGULImNjhimBoktDeluvnaedyMyC61wrhJgC0+Bk2A7zKUQFYOaLd2HMy73mabdMAiRaLkVFkMaqRVF@vger.kernel.org
X-Gm-Message-State: APuU4Z+/ecncdQTTCh2RhfExFA3FlN1ZLdZTUAjR1aZzmQhvqid6chmy
	uSnNF7Vy7Jf7wp3qT510MsCVgouiTk9aWYmpVVUnk8X0+iDYgekxzy8gzCxOgeGr8MCHyTiPrf0
	VyQTL+kHcF1GYJO8HSMe6auiqJ0ypBGA=
X-Gm-Gg: AZFdTZe7dh/moprv9qYGpSAbfVZAJ959BAA78hFgIXeLThOkSaReO69kq6Oki3x6Ynw
	Gjr1FFgQQ1ih2NhnXGSsCc3qQV561aVBLgzB5d1qDwn48329sLew94+QADDV+gQgMtCXsIuyi7M
	VczbM3HtuVSRM+JmWjOprPo0m7zpKYC6wvOkawiSL3VLjQKLNAMaUgf8qbUy/T62UYQxfkDTxTW
	HjJx0WZT3v+2A9iaXyFpyPC5LR8BKCEo2hBZ+Hjjy4UvU0/leEdan3lYLYhHZYiioYZUCyN1MPU
	XZEE2VCTvJ9hvdQ4DBTq3jdMdwTYVztz4qm+8eXD1tNFpcQic+wW0m9+Y7VFvHKLA7+dtQBWDn3
	cNr18yh+ahBef/R/OztElRWV0lAeKtFpqTUpi2wH8/SFt3joqIUze5XdS4BQwrGm7Z5woIEd61w
	SpE5GEmvCZv56OfuTXCUHUmNmNaPiRzA==
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id
 5a478bee46e88-3856ff5db0bmr55859574eec.25.1796229885332; Wed, 02 Dec 2026
 08:44:45 -0800 (PST)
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
In-Reply-To: <20261202164246.GN43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:44:33 +0200
X-Gm-Features: Aa3M54r-stY9--vJmOy4zup4uBrpQj0HVB53PFw80UOERiM-W0Hb3tt6SrRJxxw
Message-ID: <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:42=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> >   maxim,system-power-controller check
> > --
> >
> > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> >
> > mfd: max8907: Convert to use device managed poweroff handler
> >
> > This commit replaces devm_register_sys_off_handler() with
> > devm_register_power_off_handler() and switches the DT check from
> > maxim,system-power-controller to of_device_is_system_power_controller()=
.
> >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_client *i=
2c)
> > >     struct device *dev =3D &i2c->dev;
> > >     struct max8907 *max8907;
> > >     int ret;
> > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > -                                   "maxim,system-power-controller");
> > >
> > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > >     if (!max8907)
> > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_client =
*i2c)
> > >     if (ret)
> > >             return dev_err_probe(dev, ret, "Failed to add MFD devices=
\n");
> > >
> > > -   if (pm_off) {
> > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MODE_P=
OWER_OFF,
> > > -                                               SYS_OFF_PRIO_DEFAULT,
> > > -                                               max8907_power_off, ma=
x8907);
> > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > +           ret =3D devm_register_power_off_handler(dev, max8907_powe=
r_off, max8907);
> > >             if (ret)
> > > -                   return dev_err_probe(dev, ret, "failed to registe=
r sys-off handler\n");
> > > +                   return dev_err_probe(dev, ret, "failed to registe=
r power-off handler\n");
> > >     }
> > >
> > >     return 0;
> >
> > [Severity: Medium]
> > Should max8907_i2c_probe() continue checking the legacy
> > maxim,system-power-controller property as a fallback alongside
> > of_device_is_system_power_controller()?
> >
> > of_device_is_system_power_controller() only checks the standard
> > system-power-controller property.  In commit "regulator: dt-bindings:
> > maxim,max8907: Convert to DT schema" earlier in this series,
> > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keeps
> > maxim,system-power-controller as a deprecated property rather than
> > removing it, and commit "mfd: max8907: Remove platform_data based probi=
ng"
> > notes that external DTBs may exist.  On a board booting with an existin=
g
> > DTB that uses maxim,system-power-controller, max8907_i2c_probe() will n=
ow
> > skip registering the power-off handler, leaving the system unable to po=
wer
> > off via the PMIC.
>
> Do I assume that your silence means that you do not agree?
>
> I usually like submitters to at least acknowledge the warning.
>

Literally in the commit message:

"There are no in-kernel users of maxim,system-power-controller property and
all new users will use generic system-power-controller so check for the
legacy property can be removed."

> --
> Lee Jones
