Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871236;
	b=bIPGb9PQgBJt/ozRqbSjLnJXUbmyFpaFM1WkiZd0pUbJ0a3Wk6qP2P6iB8fHp3q5WqLe
	 iRcnC/ezYYAaRTh8NbN6KcUg72kGhicIyxtPVFdx5C9iwHBIdno6UXb9m2pDtBnc3Rrgs
	 0XebiuyEvbsK1lDS4Rh9mUTHcH7TUwEBhIhl+HVPgerjJq1sk9b1xVQMn46PcP+Vy9rsf
	 xcJW5yJ4ZwVZwAYil1/IiEPi9zjaz0WHbpVToiyhNDeHEqUrwq1npA//yKSt5qw3T2ERo
	 sKcziNNc0taF343/oAlcM/aXomGtgxSORmub6GytzMb8I674dTLP5bguFNholNvq+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9uni/czi1ws10yUKkUiVihfYZSM9BbcCqD+yPiE69LQ=;
	b=SJlqfhhfm+vjuIqfMTY9QE7qhHlQipm26VlFXiW1JB0hmpYpQPlFMQM9A1NxvRX180oa
	 fcmIAZnN5a3ByjiJLrUryuXLz1SDAQ5XPQrZaGq9/9OP1mIZfu3eafc/Aw8a5FrjNInwM
	 BargwqoklNd5MJ8s3nCpxBXNZVu9mwA57fHqkeLRWMkVdxRy2AVtmuONslfmXrqCSrRjX
	 9vipy/U/SH2W3LdmiTa6TW2RV93u+abCi5XdRnOLanDWhkMfvHPHVCsRImgXHxLiw4hos
	 P2pMZ4PNL69qE0ICF2SuqGdqKRj2mcrtkhWTlOtBdJ+YGrtNbCk1QJgRcnfJ9TxYrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrVGoahl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC29A606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrVGoahl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71F251F000DB;
	Mon, 21 Dec 2026 16:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871236;
	bh=9uni/czi1ws10yUKkUiVihfYZSM9BbcCqD+yPiE69LQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QrVGoahlQR9cJY0FBlO/EeWIq0p+IP9Liv4fr1n5UUp2xayEgyqKj43HWyDLFlBDk
	 pRmwY070IQfD8XdF92FdlrGtDqqyIo/DNssIAg+HtY6wI2ZdzUv2nho9yZVeyBfnIk
	 bCv7BdIlo4mXgOQpJFqt4KTfl0e4JSMIvX08/QQUnDBfUkydrgn5QqOItQELWIIOm3
	 LuU9oGtBPOlr8Rcoz9+TcTXF1QA12JnoLdxUkEcImT52wUpN7ZeBdTD/HoDihasy/m
	 5WVnL+z/naPpTMHi53ZPku1DxU6oz1pzpHiZ61HSpCma/bLT05rJwGH8oylSHM9Iu4
	 WSLPtq4mT2+kg==
Message-ID: <sashiko-outbox-281940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: thermal: marvell,kirkwood-thermal: Convert
 to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorena Tanase" <tanaselorena3@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221163640.15639-1-tanaselorena3@gmail.com>
References: <20261221163640.15639-1-tanaselorena3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 16:40:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: thermal: unfixed 88F8262 typo contradicts commit
  message
- [Low] dt-bindings: thermal: 2-space example indent fails strict
  dt-check-style
--

commit fcb7c5c99cb5c7c3612746b0fd4d3994939ebf07
Author: Lorena Tanase <tanaselorena3@gmail.com>

dt-bindings: thermal: marvell,kirkwood-thermal: Convert to DT schema

This commit converts the Marvell Kirkwood thermal sensor binding from
the legacy text format to a YAML DT schema.

> diff --git a/Documentation/devicetree/bindings/thermal/marvell,kirkwood-t=
hermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-th=
ermal.yaml
> new file mode 100644
> index 0000000000000..4e8e439f89d73
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.=
yaml

[ ... ]

> +description: Thermal sensor found in Kirkwood 88F8262 & 88F6283 SoCs.

[Severity: Low]
The commit message says this fixes the 88F8262 typo to 88F6282, but the
description still says 88F8262.  Should this be updated to 88F6282?

[ ... ]

> +examples:
> +  - |
> +    thermal@10078 {
> +      compatible =3D "marvell,kirkwood-thermal";
> +      reg =3D <0x10078 0x4>;
> +    };

[Severity: Low]
The properties inside thermal@10078 use 2-space indentation instead of 4
spaces, which triggers a warning from scripts/dtc/dt-check-style in strict
mode (see Documentation/devicetree/bindings/submitting-patches.rst).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221163640.1563=
9-1-tanaselorena3@gmail.com?part=3D1
