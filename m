Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525650;
	b=mEPSkz9uJi+8jJhgbHFDwREcpoalO3G3A/Et9uaaRNCJ7k8ypSEMo5i51hFywe7qLxMn
	 RsFk8i1K+r37RYUOtQfYzb/uU9lDzGrvnykxvG7/V0vHoxMKn9ZehNMTj72+dA49A/4xT
	 kv5HGZhU45A1+NkM8Gxsqc3fVOA+y2VCQXngPxh9w2YLAI1gPK9QxIDLbq9JDNpF8aJOT
	 zYvMNXrsawX1DlWm96KH5cQJ3O0/oHeJLHqFnYFi8pHhk0jf4pm3ELqUq/AdocwrTD213
	 BvE80tgp2v7eDDaSKOknRiK9JlTnMOCodBuOM+h2tPNpTtjS95hn9BjwjmPYMsLUbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525650;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=mW197A1TSKgMxQvevl47kSXLdX6MCkYAz6rUa05ZGVY=;
	b=3IdxXGDNWTbv9qUWfxAO9qMcPmoMPolU6vOvrrk8SPZtmRaAhlaPWwDH6kX1u8lK9hhu
	 UjIqdZUB7fsCmqR8orgnAE7EmCMN6R/d+dLdq2LYLWAzI3GcMqyIYlUm8lZBnfHAjKbeW
	 51eJuDXhBDqzgegllGkZWGvvc6tEzuxU0btLKWV/7kSwXUnakoGsTjP+0zg4vUe71Lu+n
	 C+1QvbNEDJuUXJqzQZusLVe9uDLZ8/FHItlGkvA5cbvrsUhqfk6NjqFLe1r+fquK7mXjw
	 eDATSW6COC0J1dcUiDUkVXTRROR3UYo+Eha2v4kJ8fgl+RRQf2FfWPSv22SuHORqTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMw9iO45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F66606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 02:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMw9iO45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B4CB1F00A07
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 02:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525650;
	bh=mW197A1TSKgMxQvevl47kSXLdX6MCkYAz6rUa05ZGVY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To;
	b=PMw9iO45IjIzuFA/buMBqWh4nUqNBuxryEMYQgZAUXgbelnN0M5hRVvbaH6NM8QJ9
	 0XAc4e5/4iz2RLH8M8lp6Y0d0/EnAi1azNMFEe6PoTjgL3hCSQg29RI7TtURWCd1QN
	 RCx8DTJtfbx1fWBWlFWibJJijvRQZ7K0rCnzKxc7oEmw3To5ErFwljdLtaEePgOe/q
	 5/QOAthTjNK0KnupBU4ptdaMgVZInrkW9ObmSeg1h0cISIMo0/M45x/kcbSkNnWQ6E
	 JXCbIqDu8oBfdCzWGYPORGKikx4y0+ayFnF8Oei/pMbmDlX9aktnMq7JivWqF3brS2
	 /gqwKbAeEBhCA==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso23024111fa.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:54:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaThieNAQopHG+4dz4CjRWRqLulJNwk8O6Ks8Ij5/aHudKQMjhYNwIYlShejY1blgMxZfWOfC0o+je@vger.kernel.org
X-Gm-Message-State: AB4q+uHJREGB9Xsqb6EkQot+fK+d5iZenGa6Ej6DNLabXwPzgb7Wsgp/
	tmm+20k6CDPwS7zUJU8BJYFNFQitrfLgWF0+9iCINN4h4TRXIVo+uDDLTFjBmMtNsKuD8lrdLaw
	/es9ODMcjyn9kA9avfjSlVUjDXXus7eM=
X-Received: by 2002:a05:651c:2105:b0:3ac:45df:83d0 with SMTP id
 38308e7fff4ca-3b00406093cmr15641951fa.2.1796525648517; Sat, 05 Dec 2026
 18:54:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-8-wens@kernel.org>
 <20261205120946.6c6c953e@ryzen.lan> <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
In-Reply-To: <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 6 Dec 2026 11:53:55 +0900
X-Gmail-Original-Message-ID: <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>
X-Gm-Features: Aa3M54rtXA81u1Hp-6WfKULiPYhQ33U_w7cp2p_x4zc0EhthRUKyJdBP8f788xA
Message-ID: <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>
Subject: Re: [PATCH 7/9] arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
To: =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:55=E2=80=AFPM Ond=C5=99ej Jirman <megi@xff.cz> wro=
te:
>
> On Sat, Dec 05, 2026 at 12:09:46PM +0100, Andre Przywara wrote:
> > On Sat,  5 Dec 2026 01:12:57 +0800
> > Chen-Yu Tsai <wens@kernel.org> wrote:
> >
> > > All Orange Pi H6 boards force usb2otg to host-only mode because USB0
> > > VBUS is hardwired to 5 V. In host mode, phy-sun4i-usb never reads
> > > usb0_id_det-gpios, and because H6 Port C has no interrupt support,
> > > specifying PC6 or PC15 only forces unnecessary periodic polling (in
> > > addition to conflicting with eMMC on PC6 for boards with eMMC).
> > >
> > > Drop usb0_id_det-gpios from sun50i-h6-orangepi.dtsi and remove the
> > > board-specific override and deletion from Orange Pi 3 and 3 LTS.
> >
> > Shame that the 5V supply line is hardwired to the micro-B(!) port,
> > but that's from the era of micro-USB power supplies. And we indeed
> > declare the port as host-only already, so ID-det GPIO is pointless.
>
> You can use/power Orange Pi 3 from microUSB port and use it in
> otg/peripheral mode. ID-det is not pointless. It's how I do recovery with=
out
> network. ;)
>
> I have adbd running on the OTG USB port, and this would break it. I patch
> dr_mode via fdtput during install. Having to patch usb0_id_det-gpios back=
 in
> would be way more annoying, since it's not just a string.
>
> Anyway, just saying that there's nothing inherently unsupported about
> having otg enabled instead on orange pi 3. Just don't connect anything
> else to the board.

OK. Let me rework the phy driver instead to not do needless polls.

> It'd make more sense to just enable dr_mode =3D "otg" instead. Maybe with
> a comment. In any case, connecting power supply while having board powere=
d
> from microUSB is risky regardless of dr_mode value.

I'm curious how gadget mode works though, given there is no vbus detection
to trigger the gadget to start.


ChenYu

> Thanks,
>         o.
>
> > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only dr=
op
> > > usb0_id_det-gpios from usb2phy.
> > >
> > > This patch and commit message were drafted by Antigravity (AI coding
> > > assistant) based on the board schematics and user direction.
> > >
> > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> >
> > Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> >
> > Thanks,
> > Andre
> >
> > > ---
> > >  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 9 ++++++-=
--
> > >  3 files changed, 6 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.d=
ts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > index 0d1a899a7446..a571fb1adf89 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > @@ -109,10 +109,6 @@ &mmc2 {
> > >     status =3D "okay";
> > >  };
> > >
> > > -&usb2phy {
> > > -   /delete-property/ usb0_id_det-gpios;
> > > -};
> > > -
> > >  &usb3phy {
> > >     status =3D "okay";
> > >  };
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > index 1b2181ce603d..27bba0455093 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > @@ -106,10 +106,6 @@ bluetooth {
> > >     };
> > >  };
> > >
> > > -&usb2phy {
> > > -   usb0_id_det-gpios =3D <&pio 2 15 GPIO_ACTIVE_HIGH>; /* PC15 */
> > > -};
> > > -
> > >  &usb3phy {
> > >     status =3D "okay";
> > >  };
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/=
arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > index f77a6c496a75..7e97d72a7bfa 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > @@ -286,8 +286,7 @@ &uart0 {
> > >
> > >  &usb2otg {
> > >     /*
> > > -    * OrangePi Lite 2 and One Plus, where this DT is used, don't
> > > -    * have a controllable VBUS even though they do have an ID pin.
> > > +    * OrangePi H6 boards don't have a controllable VBUS on USB0.
> > >      * Using it as anything but a USB host is unsafe.
> > >      */
> > >     dr_mode =3D "host";
> > > @@ -295,7 +294,11 @@ &usb2otg {
> > >  };
> > >
> > >  &usb2phy {
> > > -   usb0_id_det-gpios =3D <&pio 2 6 GPIO_ACTIVE_HIGH>; /* PC6 */
> > > +   /*
> > > +    * USB0 ID detect (PC6 on One Plus and Lite 2, PC15 on Orange Pi =
3;
> > > +    * absent on 3 LTS) is not assigned because usb2otg is forced to
> > > +    * host-only mode and Port C has no IRQ support (causing polling)=
.
> > > +    */
> > >     usb0_vbus-supply =3D <&reg_vcc5v>;
> > >     usb3_vbus-supply =3D <&reg_vcc5v>;
> > >     status =3D "okay";
> >
