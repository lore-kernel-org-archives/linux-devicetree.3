Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363033;
	b=dgYPWTwqRJwC7sKQ/5GlLd6TQJBtGKhq+55MJLp25iDT1PcnC49LNdpWnct+GjxiB2+R
	 Wym/XcU8JgcrmtdmlFRgUU+gIElbhlPLAA+5QMy55DUpeu/a4HEtZARwugPuu4BhDYRU9
	 eNQj/41ixfiEmVPG3TKCApQUUcmIvFSYQMtntq7AimDRwYTxlHT/ln04QwUKCxgdy2nfh
	 59ipXJaWdMls7KmbNZwn5InNk6aeLsPnxUSBoyiOX83zyZjvYq3fv9wBuisBcGkyGQe+b
	 exFGhGX8VUHLwJz1UG6HGjRE//4s68VUx6g3iP5ZCZePvrws9iWiNw3V7NirBGt+59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iYJ+SsiNRNP1bjicsfx0Hlo7SZj+NQtKWfYufAvO6AU=;
	b=SCaILSNmiO2JPC50Jrpfa7qii0y+jjdGB6jOQyk4w4bXXEYnC6GXINsS9lqtwFHtcNKt
	 RGkXC3TGUzBWpcnM6l+UyXov7e8xGEg4ThlZil9CEnlA2OECxdS7snrW1hOAuqZbfXBtv
	 b8+26PkpLw9OYWM4twSosK9TJtC8VroUVcLDbjiUT46ksS0kn420ojQ7RXpposaR6V7yQ
	 yKHkrkYDZPfpRXC1d23hHPieMoXOyuTMsRvr2ZtH/9hedPaUArL3SfvvVJdxUPYVVQomg
	 4jA8GLHz0DH/iqdzvelUsicAQhcm9BkvF6QUiAuSeKhtnZrhPERYeC9GKUkJyChEMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6cxlCiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F6A606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6cxlCiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5100A1F00936;
	Tue, 15 Dec 2026 19:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363032;
	bh=iYJ+SsiNRNP1bjicsfx0Hlo7SZj+NQtKWfYufAvO6AU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y6cxlCivZbELKCPD7gLGVxwDFtlKNAAJNSz9UR5aQDV9ZwKnsMumJtjsPq5dA6R69
	 2Sms3QSPeeLsAaFWTvfOgS6h/UyHERhQaHvVr3fBslOJJpBMFKzvdZAM1zH5lTqn4l
	 Yul4EvY7GZpbJVpkrWTdgF4uggrmhaT5W8DYs+iK57alIfUxFlOQ/hFHmH0VxYp5oc
	 ZLfH7CCT2S5SJLD5Djsm0Vl+DcSb+IJLkoIl0veKVd3oQu0ELKYmSiPHzGjGqzLsnC
	 BpUrYYY4Uw8y+LDeKGdajTjs6iUmTlmXLiftO7H0P4se+RcO9rXtPKOs9Ml32nnB10
	 UkkPfaRgTR7uw==
Date: Tue, 15 Dec 2026 19:30:27 +0000
From: Conor Dooley <conor@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7
 compatible
Message-ID: <20261215-posting-tray-d0c018ca0a4e@spud>
References: <20261215103611.49320-1-tanure@linux.com>
 <20261215103611.49320-2-tanure@linux.com>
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
	protocol="application/pgp-signature"; boundary="XOI8E3CL5PLKL9Vw"
Content-Disposition: inline
In-Reply-To: <20261215103611.49320-2-tanure@linux.com>

--XOI8E3CL5PLKL9Vw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--XOI8E3CL5PLKL9Vw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGVUwAKCRB4tDGHoIJi
0maLAQDyRZspGqGv40aJTToYrHZsdx4/++pMyUBSNhZPwNgLkAD/cVLs3m4iS9We
aE47Hss1S7s3zbfYNCwDh6NFT5mEPwA=
=hvSu
-----END PGP SIGNATURE-----

--XOI8E3CL5PLKL9Vw--
