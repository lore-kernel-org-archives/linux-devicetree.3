Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106352;
	b=Y0UF5CkQQ6cJF5D5zsoe1nBHudXDegBITW8r64m+MlJT2kl2bOlZOmpXLQmFxJ522Seq
	 XseaaUFGM75LjyVQMQnBnecn8x2iSpiel/bZuSOE22C+f+SvZ/yfYRhmfCXj0N/ZOzA7j
	 VvRXr0tVhr6LeZiqJj9HthRERLGzbuutlPifTX1qSXrnm1sSmLvX/xVG38hgRPBkWjGJD
	 /b9AYh2S+BMuT4bup6wH1ISpHW0tyNc4LCtTdPzAdkryomlnXWcpvy4mOSsLj/SZ9AHYN
	 gSfV089Nbw2G2JSjEEDItaaVMnpZfnYUoGn9FmdTjS3ZYkZ79eI0q6eOhAqCmkTXrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hI0uoeLz1ZqOdIMKawVeL6cQIZQYMjH0Z98QJ5jYRwM=;
	b=FSdb4C42oIgYoJKNaHLi6ym8/20RH5YjA9ALt/VDTc9u7XTRbxmHjpltrusUfaHoD5T5
	 2reFl4Xr5lxLImCd2y+TRGH8m3PiiYw+sxpFHBIDi7akYMfA2zYylgLo3hQYHFQ6D0uWW
	 OutFSGodDo5UMUG+jMFKG1y4vD77AM32ddX8TQZ0rfckj1xrQzh/jgQF11TalCgxCGNbR
	 0GNSN0WsfKa/95lUrhCIdD4xwEXFoNBB9Rgp9LSmbYHDlJZ3c9LrWBo2gT3jGd8ARD90t
	 Dl4ufrMOwA+AA3U29yPG5Oyyqzgk5qsNX9umKFFZW4I1f7HcirX5cH7ww2nDoVIHluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mX0IFAJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B343606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mX0IFAJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7D11F00936;
	Sat, 12 Dec 2026 20:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106352;
	bh=hI0uoeLz1ZqOdIMKawVeL6cQIZQYMjH0Z98QJ5jYRwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mX0IFAJo0fwh62AfRIjvsQDfLXTTvF/q/Jn5KE9cItWEcr/CC8rKI/PW1b9VtJ7Dk
	 SDr7hKJne6zcewXWch8A7ym/ObuX4R4H2+2zQpkSRBiO04Y7paliuebctVgYrojqhA
	 2jQb+gD2b+ige04cV0bzfhSLtO0M6aUqzryYNh6DVmCJ90FbvsLSc4i7two7x2j3cv
	 yMOkguFiPt1oQV8qkvSmYtwCiAhSPYemI9KACz1oou0GNI5XC0TflLp1woa/8Iqgyj
	 YIjhWnJD0lETvh88dcWVJo/2WTPvSuCtesiyu/O9aHfHGB7hvTr74vDTiwyDKiO9FP
	 gMlVt2GsIub0w==
Message-ID: <sashiko-outbox-265980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add ON Semiconductor
 LC89821x VCM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vasiliy Doylov" <neko@altlinux.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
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
Date: Sat, 12 Dec 2026 20:12:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dt-bindings: media: commit Author and Signed-off-by email
  addresses mismatch
- [Low] dt-bindings: media: onnn,lc898217xc example uses 1.8 V rail for
  vdd-supply
--

commit ef8bf580a8d47b2a91738c4ec99ec81a36a277db
Author: Vasiliy Doylov <neko@altlinux.org>

> dt-bindings: media: i2c: Add ON Semiconductor LC89821x VCM
>
> Add devicetree bindings for the ON Semiconductor LC898217XC and
> LC898219XI closed-loop autofocus voice coil motor controllers.
>
> Signed-off-by: Vasiliy Doylov <nekocwd@mainlining.org>
> Co-developed-by: Frieder Hannenheim <git@fhannenheim.net>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> Signed-off-by: David Heidelberg <david@ixit.cz>

[Severity: High]
Should the Author address match the Signed-off-by address?

The commit Author uses neko@altlinux.org while the Signed-off-by trailer,
the binding copyright and maintainers entries, and MAINTAINERS all use
nekocwd@mainlining.org, which triggers a checkpatch.pl mismatch warning.

> diff --git a/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.=
yaml b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
> new file mode 100644
> index 0000000000000..2508f88313bc3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
> @@ -0,0 +1,59 @@

[ ... ]

> +  vdd-supply:
> +    description:
> +      Regulator providing the VDD supply (2.6 V to 3.3 V) for the contro=
ller
> +      and voice coil driver.

[ ... ]

> +        camera-lens@74 {
> +            compatible =3D "onnn,lc898217xc";
> +            reg =3D <0x74>;
> +
> +            vdd-supply =3D <&mt6358_vcamio_reg>;
> +        };

[Severity: Low]
Does mt6358_vcamio_reg match the 2.6 V to 3.3 V requirement documented for
vdd-supply above?

In arch/arm64/boot/dts/mediatek/mt6358.dtsi and
drivers/regulator/mt6358-regulator.c, mt6358_vcamio_reg (ldo_vcamio) is a
fixed 1.8 V regulator, which contradicts the schema description and can
mislead board devicetree authors.  Using a 2.8 V supply phandle such as
mt6358_vcama2_reg or reg_vcm_2v8 would match the documented range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-lc89821x-v=
1-0-6cf5f1e1f5e0@altlinux.org?part=3D1
