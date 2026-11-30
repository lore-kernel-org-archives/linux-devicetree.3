Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029749;
	b=IqN7Hm0/xrG/Lv/veF7XLPqU2qVmU4t9R/9eN1jDlaeE9YyysRBgJ/i1HekLX3VN2UYQ
	 Sunu2SJhG5ls4556OHHq8T52IUr3S0C6VRMrGBEF/hBRMEfX0nvI3loLpxbyQgXIIbPhU
	 CCei5xWZEpAZr2rYwd5QBB5jGeN2kV7Kr0xhdhvNw8hyErkchkvNZBuwT7w/cFFx3Z5k1
	 30mBmCQC9/JhZjLg93LHphHLRznkq93OGSqcZmAJ0rvG6WmlGLaR01oaN12PSeqgSnqpy
	 6HNKIQhe4ssUi8sK2i2e4JViNZGlsuQjMOK21WFA/oRVdqI7e6ZogRzuFqxoElLGKbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
	b=12o15W6hzCMNsLlBvMj32QBdRH1vou8od+AtqidVF70XePeVpxVZ2EWoHBSTRSvqn5hB
	 Htq1NT8eFtiLHckQQyUHvVIPoCxf92z4Xo6NtmCbcQjPrQ/awBQ3CiyBUKBKQJFifuUcq
	 BLVd4EeaaOMGuKKhT+UzInwyFpGhv8K1wWdHmcWpX7hJsMsX1YAL7GaHCBFrLja3LV8il
	 6hbi3s2iS9Yne5eq/JPUeZ6vIg2W7gISZqv5QVbzRy5aN0LR+f18uGUOv0MtJbB6Fgex7
	 288d9PbHCYhkz/2XPoHU//FbCYRAKoEtJAM8yiM3dDUcX0LXkLvwHWnSB1xLTxVt9Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA92606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA92606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so2837081eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:09:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029748; cv=none;
        d=google.com; s=arc-20260327;
        b=GsQpyBy2OCM2K/hdvuej98Y/l5RM5T9cDwhLQiCqOSj015uP0GUCe6JJtyTrELEnik
         +yijvrp0fgjUemWh+3p5SFvak63yE+0uFzBUUItoZX646ISmoEmT5IT496Xfh96U0O/e
         +jic21JGZDM98kVp6Kfz/n7+cmb8vtbsvTqYpHpE6on5e10031gn2u/mQqjfpgkaWLbI
         Rp4fZlUSKWVvJgBxkabVDw5uwCpY+olNUsD2Sdq1efe102nzQEECZFcWcHo1UItKbwW+
         mKm8LRUKEJFilYEim+NZt91uarQavlDOhFdKDFRyERUmsPx3MF3QeQEsbdgsqGKw6hxc
         Ru1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        fh=nMjC7UHwJJGYjpJufHZrIELX03af1BZMY4QgLNyOhXE=;
        b=JRNvawbWo+8kZJJrjvGaf7afn+MSLfyfTH0l7EoOD3/uasPtJd/+u29v+ISNA/gkW1
         mvGTkZxlBTj2Zfn7GZIUWDeCGMGgpcTJOtgcbD7xAzWlBZdoczYlx7Yip38FJb9vRm7N
         L09b3fhv2Mmzmu9+m/gTsSylWEo8PgGg0ZUWJp/gOXZKIvz5JLegnPp/sPyDRE21AAAr
         XXk4M1Se62/b+jKc5x7ydBE1IYcSm9jTfZIW9ngHJL+ds9R9r2ED6e1auSdMWM6ngQuw
         Cys9JAZgGagVoYRnLY8qjjFFLtFu624KnUxt8hBOs8J3Sf6AaOW9bGkefodipAcyx97u
         GUVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029748; x=1796634548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=FBLXJPiSpR13sdfUUhw781syorKkUIouZWwbDDtADffTh80EZRuTZzfAGaD1qR7ElZ
         JneUpfT1MqhrreKHcuSmpoSF72K+ECcxT0s69lRHXa7rOdGIbOghDoO/1g+maRzZGBH2
         j7cUCGQKsoFimfK6RtObl1zBh6BMy1PsqH/sXbORDtekPIYROsaThBER3cOoBf9qNVlV
         cIQA7QtloWVtFNJArwgRfzfCV0ocxO3wFsO7BYm/0MrEXWdx5i/B+wbKRYV2qRhGvbKF
         +7CHFpVdiHs4m+c6Yzfw/gTMAvx036QhW6kVYCFAfR8+MqpWcLPO+/R8YFQhfTNOZ4FU
         a7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029748; x=1796634548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=TpRhjcBripMKvjf/0ustRvaIJJI81RCk2qTPh5eEu9yKDdLrvIkZFQDdyoo8UPrqSz
         unswCZt08mVbyzfioLRhCO8XEScUNJfmq65D5YggwkaZomFSTrbN5ZQsajsFx+9knufl
         u/R2iid+FjvRZOzv1kWO6LxwGBvKlhwvL0G7VsBnOyr6SPR3kx7dMQ5W5cEjzO9h0ZUg
         +ls0+dOsGOLFWJa8Ncgpzuglek9eeMFyTHZKupJwJ9M7WTU77Lh6QnWi6BjqbXuteotA
         bZR0osGQxi1PiSh4nJ/MQLUVbsLS/XWOdFF0KNtM7zVHbePOE5cjcDvJkmF0Aqjw8OM+
         36Fw==
X-Forwarded-Encrypted: i=1; AL+hErGXLet76b2tzMrkx1QI+fJ+idkXIlrspetpWvBCUgg4qrsrikMoEA7oTefwyjsU2ydJDd/8GXZ/enbg@vger.kernel.org
X-Gm-Message-State: APuU4Z9pGKKh0PbxRKz8XpvJBx458q9b3DTj/Zaqo9dvx5so8EDcrEz+
	GQlmLHrewfWcC9U7NX79eVvdKuR3rzsEsxmPBrhAIOh7OvEK5ruhacB5Yq6+epspu3YMMd4mBmP
	8Imnd6e3Ky3zDxv/szoRiHY8lj5MG2Y0=
X-Gm-Gg: AZFdTZdUmciOH8grbgAwXWTpj+xYhwSOxiwvb4YuwEeI1uhCAzeFS08e2+okFxrV9fe
	8B23UiPj682teWFa8y6eQp7sUHpkXc3dRIS3O070Nksgf/GyXConxLdD10ZchtCLtR4YV0p+Kms
	l/Toqtfu8DNaRoOAUOn2vMBLXTm53Kte0H1ZsXTA2fpCSfIpYeBF4OUA5rHEt/zjqGSvJU2fltm
	ElXVuzfMNhg9ZoQyRY6Ppq3iSvYU3PtxmWywvnu5a7JvqoMOItbwNPR5nnA/bhTmYOby/CrtPNE
	wnev6BwRYdv8GIg6KcsCVnYMGAnnTk/8XkhZf0VMA59vq/6fxNIY4uVsMKPn2l1gQrSG1KlVT1F
	t8edUeNK3Cz5mNKGyKZs6Gcx3uWXpY1SedeShpNEClYiAmPb/QTOn1LdzCBB54mK2X+6vQZIQyF
	rARQcWcITssKgIR5/LqKaPW6tAYoppOw==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-386bc42b660mr19899121eec.25.1796029748264; Mon, 30 Nov 2026
 01:09:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115085826.89641-1-clamor95@gmail.com> <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com> <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
In-Reply-To: <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 30 Nov 2026 11:08:57 +0200
X-Gm-Features: Aa3M54ri_oTcTvMJgqNsgzXMUc8eDl52AcCyXeZ0AoQXKhgf0CzxsWZ5nTaRJo8
Message-ID: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 17:0=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:50 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
14:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 13:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > >
> > > > > > The AAT2870 supports a dedicated main power supply input alongs=
ide parent
> > > > > > power supply for its internal regulators.
> > > > > >
> > > > > > Add support for retrieving and managing these supply regulators
> > > > > > (vin-supply and in-ldo-supply) using the regulator framework to=
 ensure
> > > > > > proper power supply dependencies and power-up sequencing.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > >
> > > > > Is this a build dep?
> > > > >
>
> On the second look, it is a build dependency. Since prev patch
> removing platform data changes regulator macro as well. It cannot be
> applied independently.

This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
on conversion. Let me know if you are ok with all current changes and
I will push update removing GPIOLIB_LEGACY.
