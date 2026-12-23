Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066368;
	b=w5SmeUqwaTuvMlyroVx+R94JQdJgfhhNnv9etSsexo7M0KjP9FPwBYLDtUvXbh/GWM/U
	 OBnhnazDeYldrygiPWGWlsB1c92GRYbfQ2mQp6ZKNgdV8CKJjqEVjb3K6QpN2B+PXLG+6
	 0syv9bD4zDrItgNcGSX6DROI7rTqX09j1shUGgiEBXbZew9GZlubwIkF/YP2Px/v8HGmq
	 iF8wq1SKAbeuwRgkotRDbJdc7B7Mvc67CC2sJR0R3xcafb/3d31As9W2MRTtqJ5fo82RN
	 ocnThAnny3EbzjmIwJn9GzM9Nd36S6n8xAPJH3nCVZui5NtP5dS9cmfAN3yS/pmDKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066368;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rzc27wDK8cdxv/Bwm/8MBUfJmCbUu62sO88Qa/vPGf0=;
	b=NDzkmVCUaIg74mCK/l74GMXivdrD+gir7MOfkDwJsN2sIsC6S8mhrDJDTCtxTQ5EWoFb
	 fr8j3CM3JSInIiTGF9KwcB8Xz4n04FFKMkTx2LCFTPYHUrCJcODeA1WHKyigTiCqSMBJ/
	 iwqzalQ15EfIsWKq2zfu+D56mvxaxVyIO//uPj3lDFO+OemGebbzrbGvUIe4722hVES5b
	 +GHlC1u+tBx4logVO/CSo2F9YPF+16KSz3WKAa281EhIEfyr6IR2uMA+hegzt4R+FQocT
	 ZU4zc3sRUaQdv3yn96l+wevZr8rp9+uE/1luWCxaVWZINT4IbJoelMsjarU8QcdP0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh0UXSJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EE9606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh0UXSJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3DC1F000D9;
	Wed, 23 Dec 2026 22:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066367;
	bh=rzc27wDK8cdxv/Bwm/8MBUfJmCbUu62sO88Qa/vPGf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kh0UXSJCt1CNP+9/jtIn66kD5LuREzDTUOO1FMQnQTuRUcRsmL7AjNXTRP102Hb7u
	 onKtQTPaMsLnLQDCHsDhX4LDMSet5qWtFW4qjh4OwDUgstBC6txRT0sdU+RnHesAtm
	 t2di8oFKxNqVqFWxv/DEXDMntK1UtR8MpFGoy2b9cr+qHgWAEBQ5+fny8Dpb2EyyrF
	 wC3OryV3LEF6S0unCPIEqKQzc2kNu8j6ZtRMTmo8bakn0OaJxJON7JVHr8QumitMP7
	 f028+SAbAxofRGDni6F+HOp2cZg4YIyQ3dxtx8En1TRiGMQ5DVcNoTkXayXSDAJ2+M
	 lehp94XMPdbJA==
Date: Wed, 23 Dec 2026 22:52:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Shravan Chippa <shravan.chippa@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Daire McNamara <daire.mcnamara@microchip.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261223-translate-dreadlock-a6a43ecc6154@spud>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-2-shravan.chippa@microchip.com>
 <20261223-skinny-golden-leopard-dcfb12@quoll>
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
	protocol="application/pgp-signature"; boundary="FPPbULttv8pffghH"
Content-Disposition: inline
In-Reply-To: <20261223-skinny-golden-leopard-dcfb12@quoll>

--FPPbULttv8pffghH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 09:47:57AM +0100, Krzysztof Kozlowski wrote:
>=20
> On Mon, 21 Dec 2026 11:34:08 +0530, Shravan Chippa wrote:
> > Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
> > with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
> > built on the MPFS095 SoM ("microchip,mpfs095-som").
> >=20
> > Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
> > ---
> >  Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >=20
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

FWIW, you can just ignore anything for this file, since I am the
applicator. I just don't provide acks cos then b4 picks them up and it
looks wrong to have me ack and apply something.

--FPPbULttv8pffghH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxQuwAKCRB4tDGHoIJi
0jJQAQCIUJtmnWzJRD6SxhMjoD9mbyQMZa+MmwOM9UG/aju/lQD8CJZ+6yTxTUNm
hYPxuA8nzUHffoTb/rTckHBlQH+6RgA=
=rE3S
-----END PGP SIGNATURE-----

--FPPbULttv8pffghH--
