Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838153;
	b=BTff7MPho8Skf/wlXjW7kywzMOBNotqmF394AAc/FX+/cl5Ek7DKrxi5C55gjfGKDF8E
	 txDVhX8SZVrrMBd1Mg+oDgwJ2uWkIwF9XwPQBZo+xL74gU24dCOn4OaPfxGdKMOYblwSy
	 8ikl6FfDqvdPjn9iMcEHCP0p+ULieTOkESBvtecu6tkBomHflTpujWb2+fomy+/gXQNcP
	 DeCm8lJUT4cxsuaG7TaJDUkjEDX9Z741eGSto55wLcO1h8CEN0t+aDe7EQLTJPYFifmkO
	 3EBDgxR+7GhkpRLLjWZjgb5wddW0AFYwqo7t/6qq6qgi7krq+bkXAvzw80J+FzxOpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
	b=4I/TM4qnvtWIXxrzoaiZkKcvNkHky1FXBZhjo/bHU79VO62jhcC33EQHu91w//UmFwk0
	 5Llj816ZSpPd4xwpm8kYTtzTDVbuyfI4U2EwWUBYsxKOYQHuIQAh/pzpJfy5QWdD/5WFN
	 SJ1VnpAOCzka8mNZIHPj3yG5UoLbmot+tcXHrRLa9b35v9IAMLvmTBdd3OKJre2Se0X4T
	 348fDReQu3rnJGWqDOa8+zqLcY+VbCiGdHwMbLIiq4GvZE5jYvLQSNZ8jPfCZjMS09fJQ
	 ZnsIH5ngV6LJ4FxN7ALaNrHkU238zKM6doUF7zuiUmSbUpJ3zKRGQiVaEa28vGGrMUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6dLPFts;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5005606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5005606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6dLPFts
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso14855945e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838151; x=1797442951; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=K6dLPFtsNNxbkwIvtdNxi1dbsm6moHgPQeNiT46M/iYRhpt4bzzlWg+qCxQNl1JDkx
         E84nrQES3D3CYrJM9uPZI1FUsRAzGPkbY4eeAzv25hFeqwC9B1g9A7OP0hL6hvLgBLeU
         5+F8WmNhDur2qt7nPmB8yZDpTlsPzvkVIRF4u0EYHysQg8JDRoIaNJsdqXsoytbBKMSv
         RzRuaX8fP/pMhSSTDuGdes3lpdlBAbEaAeiEtM29qElUMHPyxe4ynKu5Q++vYcr3PGCh
         Ks9L6JJhp3ya85AfTEdYmIgEwQnbphWlMXMtPj+coFxD0jTBFcGETaSaeP6t30fT9TvK
         2dNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838151; x=1797442951;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=r9mrd0372DxDbvztl0Wx2FvrjAu+fyiWts9bDB/2FPwwqFjtpgkRvfk6tPM4wAoChh
         w3oOZ2ERRv9xe/kuhI9KfP4vIy9ga7dlt5e3VMCrQRMM7tveJt/1rO8E1Cio0uyaVlmj
         PLAZR+VLJydO+umP27CO4A6XkiinnRG7m8u2fASdmSBHfdhQ9hyapj7xiX6rNS8YBPXg
         2D5VRlXsduzOW6EEp2saTxFeuvHLiKIFyymMvhiw6eHJSgwpbhaHvLBpJ4Pr8BuURDRh
         EFH3Ivx8ZPn99a4TYbwnLq/pyU7z1SBtqB5lL7WAOHLnBiTuyaixw9MhhAzYmsVF7ndp
         4QEg==
X-Forwarded-Encrypted: i=1; AL+hErHsQ9Ej+UdFDL/IEtd87/R3uc6/0s6HvJ3uDaFC3055T1f2+up9hwI45EBq6YiqHpObIi2so1Nqhx1S@vger.kernel.org
X-Gm-Message-State: APuU4Z8pVjclY1s5/0BXuBObUaTu8UMTtCO7YvJSQy29FSatspx+Ultp
	9kr2UPE35PlLa5LP56L0MQ5jXG36IWBB/lL4b8FFH9yvIQlivNE5XwAY
X-Gm-Gg: AZFdTZcIw8gDsaiJx14GF7StiVVzKwJ8ty2bJn5UBrWe+BTXWAxHUHbD68dAbhU0+A3
	9qS4S7FryGCkDh04UChxwYvWZriSMh/TsbnxEY5pV13t3qMRgrTyZEbmobbAR8WoMVQMQpwb69z
	zXl8ScRClRYlfL4LTFjqzKjUhWbaaj0yGkhBcAqwdjlIOSFN8B675ApMqOjvvuZsqa/0Z+vUCOC
	/OaG2dup0ApvnGuI+CxqCUZBzKyikC5kNnmcTocHWuYT9sDs5DLbqze2LYzQqAgVU1F7LH0K1kZ
	c4akTsZ4RvQseZBiMHVb+VVLtT1l7KFEhZ2X05ItUGVSmSH/sTbZQAaUYpiLGfT86Lu5bUoxy+3
	UkBs03QYrxEEdCShOJlRxG7wiuhlEIEI38IF+IGstRA0zJ917GKBz8HIdJvWAMitN1PrGyqExdj
	kNfxrRrzyv9z3pTCM2oMX7y65OVq3QQpwODVxCGH0WhJcnqRrFCSX1aSfy55J4Uk0FL7OYuohSu
	G9eDe/CBt8nCzSfKuwqrQO0YAYtU5PDmIRXg7R/Wjy2kZOau5vR5VnL6PSi+nmrZr/4YISrVAZV
	GB8j/0rlX10VKU77gGP+ng4Hxl8wwLXnvvMtsrChV+Dl/WMBlrGCsjGuT4fiCRWRfUGIHODOCPO
	KvCWFDf0uw48oqueyMs4tCNZbfc9VmaYpSEjUQOoS/vixhaSzXfTAJvLtYCNkjygFPOkmFx2K7f
	p4PRC+JUPSnFx60uilAV/wdam3p9SapiIp2pqFccdIFfoW0OfWfpTSB8LiRnxciiskYC/9nDVnQ
	K+i9hmfP+4l0mM6QJfEjXyTm0dJM7vGvOeXZhpKlUlVh+8XWF031pOUFrWH4uAwTA==
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr3728735e9.14.1796838151055;
        Wed, 09 Dec 2026 09:42:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e58esm2413235e9.14.2026.12.09.09.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:42:30 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject:
 Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 18:42:29 +0100
Message-ID: <2mk0OT7mQT2pOBzj9kgIkg@gmail.com>
In-Reply-To:
 <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
References:
 <20261204171319.745792-1-wens@kernel.org> <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
 <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne sreda, 9. december 2026 ob 17:41:10 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On Thu, Dec 10, 2026 at 12:30=E2=80=AFAM Jernej =C5=A0krabec
> <jernej.skrabec@gmail.com> wrote:
> >
> > Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=
=8Das je Chen-Yu Tsai napisal(a):
> > > According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> > > all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> > > than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8=
 V
> > > vcc-wifi-io regulator.
> > >
> > > Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> > > and One Plus configure Port G for the correct 1.8 V bias, and drop the
> > > now redundant override from sun50i-h6-orangepi-3-lts.dts.
> > >
> > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> > > change pio vcc-pg-supply from aldo1 to bldo3.
> > >
> > > This patch and commit message were drafted by Antigravity (AI coding
> > > assistant) based on the board schematics and user direction.
> >
> > AI attribution should be only in cover letter.
>=20
> I'm getting slightly confused by the rules. generated-content.rst states:
>=20
>     if a tool was used to find a problem addressed by
>     a change, that should be noted in the changelog.
>=20
> And changelog in this file and submitting-patches.rst seems to refer to
> the commit message body, not the footer after "---".

According to https://lwn.net/Articles/1099594/ I understand that
it should be mostly in cover letter.

However you decides, RB tag stands.

Best regards,
Jernej

>=20
>=20
> ChenYu
>=20
> > >
> > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> >
> > Patch is correct otherwise:
> > Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> >
> > Best regards,
> > Jernej
> >
> > > ---
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
> > >  2 files changed, 1 insertion(+), 5 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.d=
ts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > index 06d872a78ee5..4c500ccc34ba 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > @@ -125,10 +125,6 @@ &mmc2 {
> > >       status =3D "okay";
> > >  };
> > >
> > > -&pio {
> > > -     vcc-pg-supply =3D <&reg_bldo3>;
> > > -};
> > > -
> > >  &r_pio {
> > >       led_green_pin: led-green-pin {
> > >               pins =3D "PL7";
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/=
arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > index a6e9731b4e2b..0fe3e417f134 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > @@ -116,7 +116,7 @@ &ohci3 {
> > >  &pio {
> > >       vcc-pc-supply =3D <&reg_bldo2>;
> > >       vcc-pd-supply =3D <&reg_cldo1>;
> > > -     vcc-pg-supply =3D <&reg_aldo1>;
> > > +     vcc-pg-supply =3D <&reg_bldo3>;
> > >  };
> > >
> > >  &r_i2c {
> > >
> >
> >
> >
> >
> >
>=20




