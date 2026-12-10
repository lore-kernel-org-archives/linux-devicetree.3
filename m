Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918765;
	b=LI/Xf9OXMAvDwRYFHT3xPTm27HJkvdHsggDNWaOTiS2nQkxHyEjIouPquv//+8T7KS4j
	 VSDlam1RX6EKM/anmT1MBviY3YPKdTiuwjDKQ8z6+BxPGQZ7w+iWsFpDxlvHbZ9oH7f5+
	 Bj6OV3qO/KiZpgnIvfQwpxK/96wuMd7beblbI25v1XfRwy9PAEgZgeWzzu+i7LOYGRI1I
	 Bx7cJ+i7+dZxeQtz18ghhp+KxcjzpSUdiEx9zev+x07uLD+6AIv4qeiGxu5JhTUu9zTwJ
	 j5J2sLWl8siN7usgHeRO5sOkMxZ8LKsFbEndsWBhzZx+fcsPDLM3HXH7snUyNjoRJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918765;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W2DBR0MsLYUgoXgrkpqaF1X/EotPj34cre974eeXDZ0=;
	b=CqMRk4VllDN+/HFnSaJV0F3FMHrAXDTFKKLIyMF0y+VOkuiyCpvm0pUbRqOijBl6yyPr
	 7hvQdjqbkYSeUHboabjln2G6p/WbMVYr+UBRmo2iYL8C1bTbolrqr4vRCh/OBz1yq2pvS
	 87uPXmZtw3nfPAcSbvvgqb0HNb/ptSXRgxtwk8gqd4zpf45iSvxrP2ETjeC9UXv62dAAH
	 nskaF2sH06W2WuASrgxFmLxYvIS7NoJtCfI9rLJcLDYNJdtd3/qjVeHGr34z2imezTvlg
	 U75ZuboLjZWfducvrpZ8Hx3itBD3jnC3spjAzVfNIuQTevB+SKfYZV8KH3QfUNdbCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRBqJELI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5CA606A33F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRBqJELI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFCD1F00A06;
	Thu, 10 Dec 2026 16:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918765;
	bh=W2DBR0MsLYUgoXgrkpqaF1X/EotPj34cre974eeXDZ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bRBqJELIsKQZP8XMG1ZG4vUo4dEk02nIy67TYcIwHigtgGgvG83CYyURKkkINc0z8
	 ew3b3D1vhULXtWw5/gVvS+gyMTHi5ZrkNwm+Qo/UVp5LGB58yTZXBkpv86wt4CXM8d
	 ySGW5UJQnJkJnXjNeOMF9FwwAAQSEnXVY92jRqLcE/c29uTLGKKql7BxNeC+LqLlPt
	 HBZQETNMCFmcbQUDciCMjVqmCRKnHg04yrlMzYdeJRfdd/nsy9nS25z3hFEq5PsNpo
	 dIbukxELcNT7REFpcocnVvEaF0nLJu1lUOMZ15vkmtQa3Q3i/NTnGkpxXljkDmAfoy
	 Tk7NvW8Rlsy0A==
Date: Thu, 10 Dec 2026 16:06:00 +0000
From: Conor Dooley <conor@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Message-ID: <20261210-provolone-unraveled-c0bae76fc38c@spud>
References: <20261208212726.2578180-1-robh@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jh6bGWaZlqwbBGDO"
Content-Disposition: inline
In-Reply-To: <20261208212726.2578180-1-robh@kernel.org>

--jh6bGWaZlqwbBGDO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:27:26PM -0600, Rob Herring (Arm) wrote:
> Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
> controller uses reg-io-width and num-cs, but reg-shift is not part
> of the binding.

Huh, copy paste from serial maybe?

>=20
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  arch/arm64/boot/dts/microchip/sparx5.dtsi | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/=
dts/microchip/sparx5.dtsi
> index fd3311b22ebc..f4c4a6c13dcb 100644
> --- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
> +++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
> @@ -178,7 +178,6 @@ spi0: spi@600104000 {
>  			reg =3D <0x6 0x00104000 0x40>;
>  			num-cs =3D <16>;
>  			reg-io-width =3D <4>;
> -			reg-shift =3D <2>;
>  			clocks =3D <&ahb_clk>;
>  			interrupts =3D <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
>  			status =3D "disabled";
> --=20
> 2.53.0
>=20

--jh6bGWaZlqwbBGDO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrN5QAKCRB4tDGHoIJi
0koXAPwLK+eQIaz/yz3OLm+f1vVt+wVKjTn9qh8PoBqsWpFwngEA/B7nDtYnYvEE
d0kUstOW4kykXJKErO9c8evM/IfYHQo=
=I8wK
-----END PGP SIGNATURE-----

--jh6bGWaZlqwbBGDO--
