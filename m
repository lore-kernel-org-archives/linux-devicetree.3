Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170078;
	b=QCP6zzFrzSXa2+kpqIeErKeUAUsKhTA1RBcdjgcCEseTDAtqhgfaux3cvSXTkjyOztO9
	 CL2kQ+LEJphXU6rF87SyRfP2mSRTFzXrRKhts0c8q9KOQWYqa9Wn0WAjIg3JnxILAfDOn
	 f4hXFpx6a48sUypn+8DgmdCrzS17kKJUf6tA9m+4XkWEsgAFtfXz2IgUe1pAcDlmg6xg5
	 UDSFilht+Eiv56T3+HyBaNVW3ALrAY7BGYrLSJSQEOGpToNfNghcWZ9emTNxe7rQ8wSaa
	 uk0y4qY5bnfztC2LABSMz26wvf8h26HsJLeVviZinLB6lHoiHTntUekH+K8TRQU2feg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170078;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cBCovaYjvtGVrYMlLjE7Xxzflxuicz3ZdS0OH+qMEh0=;
	b=zEF6iUhAVKK1GulhHAk9q7M0b13MSuAbk9KIlM8SAk0hU+mrclBdX4yl0MQCVbuqoq5A
	 AtHy9oxqv6j5AbV0cqJCZXAvtn9w6p7kTqGv7SeMraTajXocBDh0LcZYlZGPQp19LXofm
	 kcnqlynvYQgmPvlhcx9eDHxxMaPfEUU1yU7J9Q/07NXqhucJ1k5MinlHm86SWxNn9Io2w
	 UmYp8CiDYML2lzkcATNSCa3jC7umegs86nOAFF6aYyLv1btgS6A6jFlKihK16OzIp39mZ
	 LQ2Jm/46/Id8UDqStzGaXfqNhIu/FRU5CyLT8SaZBhGnByvwgWFnbuL199klryTM25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=njvoXtrc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3796E606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 00:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3796E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=njvoXtrc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4862B176B;
	Tue,  1 Dec 2026 16:07:54 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 44FD43F86F;
	Tue,  1 Dec 2026 16:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796170077; bh=uX/NfQkY2QidaDicZnKftTUEIsbvinrBIEYZH8/Lm3Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=njvoXtrcoR+NfF32i920vijtUJdaBFDjM5OKBhAWwAJ2Y0DmHEIzdFxGInO/K6Ylw
	 uN2jTgu8SFBNpZfFQgDgRvily/oOQBRn4zRXWYzkdJmXVXvSPP1XENtlvdPEnSg2fv
	 6dOKpg5owjKSJtq1F6SYwcJKAQBpbzisYGH44HLw=
Date: Wed, 2 Dec 2026 01:07:24 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
Cc: wens@kernel.org, samuel@sholland.org, Tim Douglas <me@timdoug.com>,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Message-ID: <20261202010724.2c385279@ryzen.lan>
In-Reply-To: <cACh7CoRTFCbwq1N3-gbSg@gmail.com>
References: <20261201025741.74939-1-me@timdoug.com>
	<cACh7CoRTFCbwq1N3-gbSg@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 01 Dec 2026 06:22:28 +0100
Jernej =C5=A0krabec <jernej.skrabec@gmail.com> wrote:

Hi,

> Dne torek, 1. december 2026 ob 03:57:41 Srednjeevropski standardni =C4=8D=
as je Tim Douglas napisal(a):
> > Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> > These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> > and the PMU node in sun8i-h3.dtsi.
>=20
> This also matches the A33 user manual, which lists PMU0-3 interrupts
> at 152-155.

Since the manual was wrong before (A64), I briefly tested this for core
0 on U-Boot: a PMU overflow indeed triggers GIC IRQ 152 (SPI 120). So:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

> >=20
> > Tested on a Miyoo A30 (R16) with perf stat.

Please note that "perf stat" does not use any interrupts, it would work
with the wrong IRQs as well (we have been there). "perf record" or
"perf top" use interrupts, on the other hand. Also please check
/proc/interrupts to see the counters increase (or not) when perf is
used.

Cheers,
Andre

> >=20
> > Signed-off-by: Tim Douglas <me@timdoug.com>
>=20
> Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
>=20
> Best regards,
> Jernej
>=20
> > ---
> >  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >=20
> > diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot=
/dts/allwinner/sun8i-a33.dtsi
> > index 36b2d78cd..7348fb110 100644
> > --- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> > +++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> > @@ -180,6 +180,15 @@ opp-384000000 {
> >  		};
> >  	};
> > =20
> > +	pmu {
> > +		compatible =3D "arm,cortex-a7-pmu";
> > +		interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
> > +		interrupt-affinity =3D <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
> > +	};
> > +
> >  	sound: sound {
> >  		compatible =3D "simple-audio-card";
> >  		simple-audio-card,name =3D "sun8i-a33-audio";
> >=20
> > base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> >=20
>=20
>=20
>=20
>=20
>=20

