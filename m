Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839115;
	b=01JuVH1euS4cy2BELJvu51nELKIXVjujxinMqu3NCFsq+EXnrMPN2ZvGI20BOOd5aIo0
	 6fRKxLvkKb7u5xV2+4aVyuenX8ujfibKJpUsDVY7xzAlSKZxR+O6Oupwy1hQHkGsFKpkx
	 Yo723+GJ/4CF0pc+9y9yXJRD3EMA9lStCFFcBi4QCw9Ez3nB/zPZlkbo9zVqQHVr0o6Gw
	 17UUnTbrYwF3QDgFb49nFJa8sptihKIBnqWeh1SHGTZqMbUSRz9x2K7PwzkE6LE2+eeRV
	 BkoSIdojnBfa3QWeXo6ADovRmMsf23w5/TciORG6mLckx8TmHtVP6SRGWd/FHsI907g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t0uCYX1zOLIWKwr96oVn0zBi6KNLMYr7OsvRSFkSPtU=;
	b=sTUgkh/mYxD/gBsY7XgDzTs9UF31yAlC8N7c2A+bMTfNH6H9UPRJGX9lz+Xp6d+YJ5pu
	 UiaY5+x1Jy/fm6ZrzlnlTUFzDjdI72aqvuqRp88Yg/obgvJbNc0l3+HaXMl8HtYMMcmKY
	 r+Q7dFfXOjjKSXuETzYJqDSr3NaRm3gGRxFyFFQ3TQqeZPL1OI26vZqkOOw6TuNhcaR7C
	 sN/ts5oo535npXmidAY9AYtEp/GLifDJPN+I+EGHRG3dpKlYv7YuYZ0lJ52rYYYBS4x1J
	 3gOZjrFAbT4Rw+aF+ApWEnTVeuE7HdjFtQ7vbrucv7zi2MsO4TEBOlGY8r8asHbUMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD6CA1CA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB28D606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD6CA1CA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63721F0092B;
	Wed,  9 Dec 2026 17:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839114;
	bh=t0uCYX1zOLIWKwr96oVn0zBi6KNLMYr7OsvRSFkSPtU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VD6CA1CAD89ykQz43pX6aKfGS4SENeFC5PM7b/MjRFfCWZAIy6GY312byCGq0Wswo
	 Lu6ZdpSloBaSzJDe8tRuk/TNK1mh2HRDvzJ9z/xtS73mY9+o1B/DAZLVxjY3TnBYUM
	 nobF9ZXNvTQMh9TiCS5loGcomuWswCpx7u5dVsQEcGHkPUSFMqx17GE0KL0hga8tNw
	 36i/3FatnvmsUDM2tda6RJ19u4pYKFN0s/UMzUYw+Rz07oWK3CDtrBdDkm/q5REIZW
	 ogWWki09KnHXgn2737CV78364JmwEfL2kSwPHzKiTVWgY4EuJNSnIWq6BL5dUdBawd
	 5PfwJtHKJ+Utg==
Date: Wed, 9 Dec 2026 17:58:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH 6/7] t-bindings: arm: bcm2835: Document the Raspberry Pi
 500
Message-ID: <20261209-launch-heading-02feeaea0cf8@spud>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261209153639.727669-7-pbrobinson@gmail.com>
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
	protocol="application/pgp-signature"; boundary="E3or6oDgUPhVDmtV"
Content-Disposition: inline
In-Reply-To: <20261209153639.727669-7-pbrobinson@gmail.com>

--E3or6oDgUPhVDmtV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:36:26PM +0000, Peter Robinson wrote:
> The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard. It uses
> the D0 stepping of the BCM2712.
>=20
> Signed-off-by: Peter Robinson <pbrobinson@gmail.com>

Missing a "d" in the subject.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Doc=
umentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> index 7ad6583f7fae0..45b635d915bc0 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> @@ -33,6 +33,7 @@ properties:
>          items:
>            - enum:
>                - raspberrypi,5-model-b-d0
> +              - raspberrypi,500
>            - const: brcm,bcm2712-d0
> =20
>        - description: BCM2835 based Boards
> --=20
> 2.56.1
>=20

--E3or6oDgUPhVDmtV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmWxQAKCRB4tDGHoIJi
0mZNAP9u/wQ0iR67I1TqNpsvra4q+P+bEmg8AjoLjul8NRvenQD/SC42YU+Tukxq
qeDmSzn2aUpBgaUnh4jDytVuGpv7nQ8=
=iys6
-----END PGP SIGNATURE-----

--E3or6oDgUPhVDmtV--
