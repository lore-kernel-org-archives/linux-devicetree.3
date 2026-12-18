Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582729;
	b=MRIXx2KtYem5gFaeG2Cw5QbK2RXklc3FqaF9833A6/Gd2KDlghBjWqGWh4poYp3F45Uy
	 0aSAHkfVwd7o/xgWsrxAoS3Gmj593LJ5PlnzXAZ9eBXIX+E6V9zNlU9GCX7QiFdohdlaZ
	 zq6Jb1uM8olCa+/IBGBgy5rq+lIAknaCb7qWA0ZKE1KXCEetUqQEjbuAIZ6l8+9xwh4MZ
	 +qpFlEGzXFOhyFgLbOMVcQ7gryYpw+WpYgcT0tBU2Qb5VRYGyKqzNQsaeB3aCuDx7ejDx
	 mApmk79tF6Cr847Gbkij7n7s+W3fLYRKvQsC8YkiBMqxjPgHqw6uLROFkRt01NZoB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g9rS3rj9d9Yqw7CAZqkqd/rhjqpi18MKr0plh5ATF/c=;
	b=oW4K+xagnlEZfI4u53ZTlYI6BGPiGGhYsZkmzYjNzXqZMlx4Tqcn8Vw886Pd3RVyO/tk
	 3u8lCVXUHqqmfc06RAt3TaS/xwdgfg0JsgWwxnw3RcTxkWSNTvc1WYb1idiSl1G55msEk
	 Y+wkiXuFn0vy7G7RmDlbma9PBpkmcDiap5ncVHgJIAbyNnNoJrAPZW1C/O2Miw6W9Cx+F
	 JFdvSiKmmBveAZOPeo3aUQXAIm1DWqmjFhlFyjLKZc+q5eT/w2f4+4bDQqKotyKNy9YFa
	 niZMZCNE0KuGywQcYL2dYzMirWKR4odDa5d21pLEhGX5xk2bvYVutDabXwfBxN8bldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc2OzV9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427F5606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc2OzV9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6D91F000D9;
	Fri, 18 Dec 2026 08:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582729;
	bh=g9rS3rj9d9Yqw7CAZqkqd/rhjqpi18MKr0plh5ATF/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oc2OzV9KprYpyVjksbbbhlGLCLrX0QT7OH5YrnraVt6oyYaT/JHaN+ti/95fgk4iH
	 /3W+wG+ZzTzpJBYU43aZOw9MeUxy9UJ/eBwcWUxbocEPi6dX28KoKoX0g4jrcSWbA+
	 Z6rRiHqW12/0jwsyPmrc0XofyZHrTkLuHeGRPFc4AaIU0ILKReK3FrmFtQJy2pZyOA
	 pXiddSUx5Xw/Ft32AG6v/ews//GfEdO6Q1QuebMC2Me5E3FaigdunSlKuSYiXiDM/C
	 eirNEvc/iGFrjW1U5uXUol68K6Xk95aD2JLsdd/ygeKjUXYAn4Er0EiroFPxPsUU7N
	 yywVzE0IGiyeg==
Message-ID: <sashiko-outbox-277002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: pm660l: Add LCDB regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Minnekhanov" <alexeymin@minlexx.ru>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-lcdb-pm660l-v1-3-8c4a50f55cc3@minlexx.ru>
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-3-8c4a50f55cc3@minlexx.ru>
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
Date: Fri, 18 Dec 2026 08:32:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: pm660l: regulator@ec00 fails qcom,spmi-pmic
  schema
--

commit d31cc3aa7d79fa5e6c7a7e438f48bb3cce372a23
Author: Alexey Minnekhanov <alexeymin@minlexx.ru>

arm64: dts: qcom: pm660l: Add LCDB regulators

This commit adds the disabled pm660l_lcdb regulator node with empty ldo
and ncp child nodes under pmic@3 in pm660l.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/pm660l.dtsi b/arch/arm64/boot/dts/q=
com/pm660l.dtsi
> index 59afe3ba6fe6b..e2e0b5a5ffb5b 100644
> --- a/arch/arm64/boot/dts/qcom/pm660l.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pm660l.dtsi
> @@ -87,6 +87,25 @@ pm660l_wled: leds@d800 {
>  			status =3D "disabled";
>  		};
> =20
> +		pm660l_lcdb: regulator@ec00 {
> +			compatible =3D "qcom,pm660l-lcdb";
> +			reg =3D <0xec00>;
> +			interrupts =3D <0x3 0xec 0x1 IRQ_TYPE_EDGE_RISING>;

[Severity: Low]
Does adding regulator@ec00 under pmic@3 break make dtbs_check?

Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml sets
additionalProperties: false and does not define a patternProperty
matching ^regulator@[0-9a-f]+$ or referencing
/schemas/regulator/qcom,pm8150l-lcdb.yaml#.  Even though pm660l_lcdb has
status =3D "disabled", pmic@3 itself is enabled, so dtbs_check fails with an
unexpected additional property error on boards that include pm660l.dtsi.

Should Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml be
updated with a matching patternProperty before or alongside this change?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-lcdb-pm660=
l-v1-0-8c4a50f55cc3@minlexx.ru?part=3D3
