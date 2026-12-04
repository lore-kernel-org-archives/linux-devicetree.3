Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392135;
	b=EQo5dCXt7JCJ6Usa90ZClRl776zNM8TgLOKS3xql+Fg/nrV7/sI9EnHy0j4OoFp6VBc3
	 asjzrvz666OPJ1kz3VsGsN0cWBRJY1PBd2hkNPoVCRWeH1BSqSVKTFkveYaPWKP7bFotV
	 11iAI2T7pT3Cvb/5zUiqDfwEnq24IDC0bNXXCNY7vqOtTablVOV+gjhL6fvcGaBw7JJ1r
	 O/TG4RBs2J+nSf/FnuRply7+AYwmvD0lpLsYO+3SkmolFyn/g+5P48RwHsLBN0Gv1yP1a
	 SxTV/g2eFPifExjZGpY/rOyUNbDGdmAdvk4WygObI0AFRWG2vT2YTZNPN4PsFDgjpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392135;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=BLxqPpjHxIRWwkWsCq/A8l445f28XTo8DyPzcE297Wo=;
	b=bNxBBmPiezfQv+IRMwwLD153ILUKHsrgOZanEu2pd9VfSI+Ez183o8dRsg9ge8UizYPC
	 16OcWChKD4k5siFE988oIsTxCUDrPmmVtJSP7mMsKywlsh0juZOGYxv/BfwEA/6Gzmkei
	 dhkZCWXGV+zm+pOBhCSo4dTrCNsPBocGfXovlOg++qxwKRH+aYLRDF/S2hwn4njsuiL2o
	 BJwtL+abEhevpY+QCxlTtQXMFzqN8hTRIx8pRzsgjCY6DsUH3rX/hnlHPFe5/HJ0BwWT/
	 eYFwDTjMgR7POvWU+YsqpUKPyXbkkC81LvHgw8y81faZaTWh453civlMxOoRrrAKAVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=c1j5k3Ky;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEB3606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=c1j5k3Ky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=BLxqPpjHxIRWwkWsCq/A8l445f28XTo8DyPzcE297Wo=; b=c1j5k3KyKf9QUCv0C1PdNaXoSY
	z780GO8JacQDrPld7Ern1SrFpKscNcSEP7L54Lj63ST3Exl/Onz3ABbSueFICYvutl360QG8QA7eh
	94mJ780J6j/KWwUnNbPYAl1SsSU2/n0LFnA67gHKwqJOJYTpv8Eb/+ZJeY908dlhIBWf4LgOILIuK
	CBVvt+l5i6WBch2lubibbS7M3jRi9buRcKy3Zk//427mwQqRonsgUNdanRmaCXvR5Dcdd0iadmukx
	4k9qM9rz8Bstw8e2cQR6tbFbXo9TGZMvFH4FhvBUdnXOkTdy/v+1Agr0Ro+Rsw38BLQnRIIGAh63R
	UhmV5paA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>,
 Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject:
 Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5 and
 NanoPi M5
Date: Fri, 04 Dec 2026 14:48:46 +0100
Message-ID: <AXdsrwhBTt6858K1mivVWA@sntech.de>
In-Reply-To:
 <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
References:
 <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
 <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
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

Hey Alexey,

Am Donnerstag, 3. Dezember 2026, 15:54:17 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Alexey Charkov:
> On Thu, Nov 26, 2026 at 2:08=E2=80=AFAM Heiko St=C3=BCbner <heiko@sntech.=
de> wrote:
> > Am Mittwoch, 25. November 2026, 22:58:09 Mitteleurop=C3=A4ische Normalz=
eit schrieb Alexey Charkov:
> > > On Thu, Nov 26, 2026 at 12:21=E2=80=AFAM Heiko Stuebner <heiko@sntech=
=2Ede> wrote:
> > > >
> > > >
> > > > On Fri, 20 Nov 2026 14:48:08 +0400, Alexey Charkov wrote:
> > > > > Both ArmSoM Sige5 and NanoPi M5 boards use the same Realtek RGMII=
 PHYs
> > > > > which currently share an issue preventing them from enumeration u=
nless an
> > > > > earlier boot stage left them out of reset: at power-on, their res=
et lines
> > > > > are asserted, so they cannot answer an MDIO probe. Until they ans=
wer, the
> > > > > OS cannot look up the ID to match a driver. And until the OS has =
a driver,
> > > > > nothing releases their reset line.
> > > > >
> > > > > [...]
> > > >
> > > > Applied, thanks!
> > > >
> > > > [1/7] arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by the=
ir ID
> > > >       commit: 693e0c4f00389a097d710577ed5c24c4ac3f75a7
> > > > [2/7] arm64: dts: rockchip: Describe Sige5 Ethernet PHYs by their ID
> > > >       commit: 5d839ad9553f90c727157c45471a911f64cd067a
> > > > [3/7] arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
> > > >       commit: 9c83b53e6c858a9a8f00ca82ecd1f46d2d723b70
> > > > [4/7] arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs
> > > >       commit: 620ad5b09bec5abd83d35bf23c1af1fb68eed80b
> > > > [5/7] arm64: dts: rockchip: Enable ALDPS on Sige5 Ethernet PHYs
> > > >       commit: e48f1d304f7b69b47c6f98b701aa6f8c84ffbb9a
> > > > [6/7] arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset to=
 datasheet timing
> > > >       commit: 5efab9e7c28448f6035e7216255f7b76b28ff97b
> > > > [7/7] arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to dat=
asheet timing
> > > >       commit: a2a390e7fa9e73ff07d2a9fc002114e299483202
> > >
> > > Would you mind dropping the last two patches here? Sashiko pointed out
> > > that a later revision of the datasheet prescribes longer reset timings
> > > vs. those in the revision I had, and with those in mind it's not worth
> > > the churn.
> > >
> > > The rest should be fine.
> >
> > I've now dropped
> > a2a390e7fa9e arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to =
datasheet timing
> > 5efab9e7c284 arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset=
 to datasheet timing
> >
> > force-pushed the branch and re-created my for-next branch, so they
> > should be gone now :-)
>=20
> Sorry for the back and forth here. I've just run into a Sige5 board
> which carries Motorcomm PHYs instead of Realtek, so patch 2 breaks its
> Ethernet connection. It's revision 1.3 and the schematic still names
> RTL8211F-CG (like the one I have on my "main" Sige5), but apparently
> ArmSoM swaps them randomly.
>=20
> Could you please drop "[2/7] arm64: dts: rockchip: Describe Sige5
> Ethernet PHYs by their ID" and "[5/7] arm64: dts: rockchip: Enable
> ALDPS on Sige5 Ethernet PHYs", too?

dropped now. Hopefully that'll be the last changes :-)

Heiko


