Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853623;
	b=0y5+2jJrNI+UhUu39uGElBqoVyCZ7Aishjw67ZYNmLGRaGBNVI831AgaAv4ijk1jY6gM
	 +6giof6/8p0Qg29amzsA0aNJhMLO0j0jqgoes1N8SjBrkH756BpVlSm4w2Sr13NrwJ0f5
	 Dewh3HMuVjSK5uxVRNpK6WZ91I8MEV7rTcL9JvDqnIlwXwZuoOirdGWfYAMPjEOFc3Gns
	 7FsX06pbW1gZKcUYbN5xGYL5zEgZ8byBj0rYVR3zFmmuRrEU68oqxzazNcdkWduaaaszz
	 oHkth5tn1AamNzN6Gx84HLhYqLaSD/MWMoi5Gjf2zMV9+dkFcn/ldgwj1Tq4NnKWaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853623;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=R6Ecd5in8Uz17ODp8D8p4Zi5HNralHR0Gq3q5ays9IE=;
	b=uiTjQVfKOPrTADdiOllod3sEzjkvEU+W+JeOu8vaxwsR5u/ndLR8j5U1Pp8L1Y25XdjA
	 VyrwHTYNaLiE5qCnbIjZ3WXktijiPsxcph+o/1zkkaVinUq8fyBXhVZCyDxFH/8Wy3m/J
	 JrltG2v2+JQ/qnCEEIfdj4VvYHk5Z7rGanS2GiRzVdo7pr+YxE6n7mTEGwH/uWT4L23ec
	 CvCttZHB+bd2wMmnfBYGsmOE0aX6VykJc/q/4zVPYywnWlbLMyQr4nKU8Eh1TVxFzD5SN
	 xz/Y1rYobuMwpj77+A2hE/rUGpCH/UnJV+rFWm968n1raKL+yV+Vfnh46Y6vnXJAtiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Tr5jqyHD;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47952606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47952606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Tr5jqyHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=R6Ecd5in8Uz17ODp8D8p4Zi5HNralHR0Gq3q5ays9IE=; b=Tr5jqyHD/b/AME4mefQg/IBd2Z
	n9JCzjT5kRm+WC1b8rPgIn9eVhVUHN+BxxnB14k2MVRIKVuDbgcz1VSUt/eO9ehj8bKoL4aBxDb5x
	fD6+yR9Qckw69yjT417Vj9Pq8Y7zxj+67QNX2iLdmMGYb5PoYH5/KAFsDxapVcAyKCqGqHjlNzVSd
	V9NNbBQ5JJ0AJ04z8fkj5hvIaKTqXJyQ+fL8paRv7Xd5/+g4qHV3usbR/OKPLcee85nrN1oBrbNwB
	VIBXJoom6f53J8dhBEirxEuXwzsuZSnHveqeI+4k54VGidJGCvGIRgbcpVXef1C7C95RTHglvcTgV
	7y9dGOwQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject:
 Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 23:00:06 +0100
Message-ID: <STw72oZyRtis147ZnRKqKQ@sntech.de>
In-Reply-To:
 <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
References:
 <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de>
 <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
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

Am Mittwoch, 9. Dezember 2026, 18:16:57 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood:
> Hi Heiko,
>=20
> On Wed, 9 Dec 2026 at 15:36, Heiko St=C3=BCbner <heiko@sntech.de> wrote:
> >
> > Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Joachim Eastwood via B4 Relay:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. W=
ith
> > > pull-ups enabled reading EDID works fine on two tested TVs. Exactly w=
hy
> > > this is necessary for this board is not known. But there must be some
> > > kinda design flaw.
> > >
> > > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box ba=
sed on RK3588 SoC")
> > > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> > >  1 file changed, 8 insertions(+)
> > >
> > > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/ar=
ch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > index e869f7ecf93ce..8833d04480da5 100644
> > > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > @@ -348,6 +348,14 @@ hdmi {
> > >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> > >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_=
pull_none>;
> > >               };
> > > +
> > > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv=
_level_5>;
> > > +             };
> > > +
> > > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv=
_level_1>;
> > > +             };
> >
> > hmm, not sure if that won't cause problems down the road. With this cha=
nge,
> > the board has two definitions here and in rk3588-base-pinctrl.dtsi .
> >
> > And if for whatever reason the node-name in the pinctrl.dtsi changes, a=
ll
> > hell breaks looks ;-) .
> >
> > So I'd think the pinctrl override should do it via
> >
> > &hdmim0_tx0_scl {
> >         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> > };
> >
> > &hdmim0_tx0_sda {
> >         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> > };
> >
> > to prevent any such conflicts.
>=20
> I agree. Sashiko complained about this is well.
> Will change it as above and add a small comment on these overrides.
>=20
> Sashiko also complained about input-schmitt-enable being removed.
> Currently there is not "pcfg_pull_up_drv_level_x_smt" define, so I
> guess that needs to be added as well.

yep, I guess :-)


Heiko


