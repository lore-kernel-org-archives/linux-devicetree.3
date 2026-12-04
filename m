Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403136;
	b=3i1D1+1ZoIN4qVTo/87N2YBIkV6vXZxv5N54QEPUdu+IET+gDfrfBG4kTMMJuSto6LAp
	 vpvOP+8nIzcflc1O8t/oEsEHTjpQ0VeNydt+f71v8E1u93et4mBwT7pyuu1+PpPqVZBc/
	 jNqawFv/+YlQQJrejzvYkMdgh2gwA3lIWSFyL50fAM6voY+mrN+1c357J7ON2Wy8ekhDO
	 mFqAcY7z0DEe9h+hXz0s5xGPmF8httxL52+1/nM2gUkD37SfYvc39roU12FQa6qZeSdNA
	 CLWSr8CHOjXASe5xLgYNu5lj7y94GGo1FhBA3e88mPKh4tPl6lclQOQoJNqOQ0UdW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a73vZ17HZplxPvE3ItRMUfzXEB31b/wokfxZoYzAGKA=;
	b=vAy9/py/VU1yB8CvVDo5yTiuAXgmG2GkGM+xmxfcQfxhLvvrrUo7bQkRQ4XhxDEqlhQL
	 ftqcE9sPr6g38mzTsG6wH6NBQ5VWHjCxKOiE1isyQ7+ldMgab9HO14tHMpBnRy0VYsnY0
	 l+OFe79gfrRqIojOYAXjqJYAFBUOJOlOGM7GeovR5i96pj+s7zGgERkpSdQcnTvfBbk2k
	 Kcuhz8tr5XqtFlgDBVUYhtDgHLKq80SWflUNntztANawW011lJlIGyLRu4CX/Fo0qsCZl
	 CACPDEEyxqRaXBfgcL+TKBCv1EjqtkATVfZ+U/c0twxHbeDqsBTupbV0ZTzcVGuMhAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCV4rTqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0A8606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 16:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCV4rTqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9CA1F000CE;
	Fri,  4 Dec 2026 16:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403135;
	bh=a73vZ17HZplxPvE3ItRMUfzXEB31b/wokfxZoYzAGKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WCV4rTqwXFOtjuti02fV9s6wXFwrkl5CgHhRtbvcj0PrXNdQ7rmW8EZBusE7/IzgE
	 Osr+OqafwFblmaFehQU6NVriJBDuIzd1h1lRpFYRX+AfuYx7ZLI/V8m6J7WExjXzHv
	 hoLm7vqTQUbTW9E+/qj+yhlecJvf8ENJkPh5ggEx0l9ixScPHXiVYCWFlalp2BYSoP
	 inOQZzIDLASFOnwxjkbXtIgrwWEiDcqqy+QMU2UJ2SK3YpRZQodwnzNOCjDBCq//BQ
	 LntvARIkrUPFRcNkfVLpqbYlq6bqP+Sw00ypHF00HcGlKjVi+jjhWw7Bo4T7kviqHP
	 2Gj+hqBXlrvnw==
Message-ID: <sashiko-outbox-250239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/20] ARM: dts: ux500: Connect the AB8500 ULP PLL
 supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:52:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: ux500: undocumented vintcore-supply breaks ab8500
  dtbs_check
--

commit daf2d8b1f2bb94de616956a9716184f62b3056e1
Author: Linus Walleij <linusw@kernel.org>

ARM: dts: ux500: Connect the AB8500 ULP PLL supply

This commit adds a vintcore-supply property pointing to the VintCore12
regulator to the AB8500 clock-controller node in the common ste-ab8500.dtsi
include.

> diff --git a/arch/arm/boot/dts/st/ste-ab8500.dtsi b/arch/arm/boot/dts/st/=
ste-ab8500.dtsi
> index 03cee37ae4783..30c3870c6cea1 100644
> --- a/arch/arm/boot/dts/st/ste-ab8500.dtsi
> +++ b/arch/arm/boot/dts/st/ste-ab8500.dtsi
> @@ -34,6 +34,7 @@ ab8500 {
>  				ab8500_clock: clock-controller {
>  					compatible =3D "stericsson,ab8500-clk";
>  					#clock-cells =3D <1>;
> +					vintcore-supply =3D <&ab8500_ldo_intcore_reg>;
>  				};
> =20
>  				ab8500_gpio: gpio {

[Severity: Medium]
Does adding vintcore-supply here break dtbs_check for boards including
ste-ab8500.dtsi?

Documentation/devicetree/bindings/mfd/stericsson,ab8500.yaml sets
additionalProperties: false on clock-controller and only permits compatible
and #clock-cells, so make dtbs_check will reject vintcore-supply.

The binding schema should be updated first, keeping vintcore-supply optional
if ste-ab8505.dtsi continues to omit it for stericsson,ab8500-clk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ux500-dts-=
after-powerdomains-v2-0-989e676de581@kernel.org?part=3D20
