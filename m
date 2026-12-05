Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430943;
	b=hRkLja3EFtqsXOKVbvLo3nVpaJ1Ti6y7OiOOEQIHmxZguE8eEM7MY6Y9gx4BuJKZhE6o
	 SkYr577sBFSeWwCLajJaYF+ItO7GCvTvqk/j5Eqkg81/WIJ6/JEP5AwhOlerC+Nuw3Mk4
	 5VhgwV/kZjzmqdR0nSEJS/V8Jg/m+s3j6mRm0pF/1iDofEuIlaq0ejLRudVUpiTzD+eMG
	 tLDOVqunmX3ZW7y2ZtPrA6tRo+GNpQhKr3oyLfc+rPOLydG0DTI3k6ByUZt6E//mK8EYO
	 7MKIDbJD0tdVytTSZt5gogC9kW8chfGQtqAofSrJhh7AYMdwdvlcKZtDKBaegXOvdFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aMewkhIhwFJ7teGKV3rCJd2bheFmDpbl4E9Lr0INp/E=;
	b=B92RZ8/txj8IYAKi7boY6gl2AkHEbw3JHbuh/4SAhIGk7vKh82JjMr2EEzQBcJunn34p
	 I/qLpbh9sImaf0BY07kwsbfEM3d6UXonn8VFQLqQu0lKNhAj2cwK87eYbEWX8w3N8bYwz
	 1+ykEYpd2WVMx1PQGoc3/Fr8Iu7iD8t3C8K6S6WxVa5D0kQxT/65TEikAnfWp5sJLghFp
	 Tof8GG/km/gfoDdcDE+BWaOHYXLYdlF+I30mku6rbkWfhb1bBDCB9zdaX8evfH2h+ajes
	 7ivT3+rzmidao9SERxOllrJOsGU/ed2+WnHuKC+9JIzGh6YfZYtLCcjFTEqVtkAnniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJ+AHfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BB1606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJ+AHfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B761F00936;
	Sat,  5 Dec 2026 00:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430943;
	bh=aMewkhIhwFJ7teGKV3rCJd2bheFmDpbl4E9Lr0INp/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMJ+AHfN6zb53PLzVBBQbQBXGZsXGy5+Mm++N0tf01s2VcNWEVIg907tbQEwskPxm
	 oIpYo63Uw011stMM4IYPGHuIlpbFq6xvakNwFgmErE4C3LdJdKhI1Px9kCta2StBvw
	 mTzwuS0PvzLvKEwvmumRxVTN/0kz6Sb2/T6NNyTLkFING/AM046Amwizs8xUrtx5q9
	 6edxOi5W3Rh6OvlccmHDtmaGgbojuR23fn2+NiO9HMS4P1kggcWwkaW6wd9Qj2klRu
	 B2aXSEjZQCIKCLg2I+hjfESnh3bj8xg7E51kUOjcTSfZysGzZU4ZO9KR0fXSn5lv8X
	 PZvfWJYvaVlqQ==
Message-ID: <sashiko-outbox-250840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 v2 1/2] dt-bindings: mmc: sdhci-msm: Document Nord
 SDCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anjana Hari" <anjana.hari@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
References: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
 <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:35:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mmc: qcom,nord-sdhci collides with Nord Embedded
  vs SA8797P naming
- [Low] dt-bindings: mmc: redundant single-entry reg-names marked
  required
- [Low] dt-bindings: mmc: example reg address uses 9-hex-digit literal
  0x000b84000
--

commit f71cc97145dbc2a8d1da9006072225a9e778904d
Author: Anjana Hari <anjana.hari@oss.qualcomm.com>

dt-bindings: mmc: sdhci-msm: Document Nord SDCC

This commit adds a Device Tree binding schema for the Qualcomm Nord
SDHCI controller variant whose clocks and power rails are managed by
firmware via SCMI power and performance domains.

> diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b=
/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
> new file mode 100644
> index 0000000000000..883a607accb6b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
> @@ -0,0 +1,89 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,nord-sdhci

[Severity: Medium]
Should this binding use qcom,sa8797p-sdhci (and qcom,sa8797p-sdhci.yaml)
instead of qcom,nord-sdhci?

Nord Embedded (nord-embedded.dtsi) exposes OS-managed SDCC4 clocks and
resets in drivers/clk/qcom/negcc-nord.c, while this schema targets the
SCMI firmware-managed GearVM/SA8797P variant (nord-gearvm.dtsi, where
scmi34_pd and scmi34_dvfs live) and disallows clocks and resets.

Other Nord bindings reserve qcom,nord-* for OS-managed Nord Embedded
(e.g., qcom,nord-ufshc) and use qcom,sa8797p-* for SCMI GearVM (e.g.,
qcom,sa8797p-ufshc).  Claiming qcom,nord-sdhci here prevents Nord
Embedded from using it under qcom,sdhci-msm.yaml without schema clashes.

> +
> +  reg:
> +    maxItems: 1
> +
> +  reg-names:
> +    items:
> +      - const: hc

[Severity: Low]
Can reg-names be dropped from properties and required?

With reg fixed to maxItems: 1, a single-entry reg-names ("hc") adds no
value: sdhci_pltfm_init() maps the region by index 0 rather than by
name.  Marking it required adds unnecessary DT ABI boilerplate and
rejects valid single-region nodes that omit it.

[ ... ]

> +    mmc@b84000 {
> +        compatible =3D "qcom,nord-sdhci";
> +        reg =3D <0x000b84000 0x1000>;

[Severity: Low]
This isn't a bug, but 0x000b84000 has an extraneous leading zero (9 hex
digits for a 32-bit address cell) and should be 0x00b84000 or 0xb84000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205002150.2655=
647-1-anjana.hari@oss.qualcomm.com?part=3D1
