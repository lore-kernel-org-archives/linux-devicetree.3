Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064097;
	b=UPXguptzSo8TAMOnwPAVTNiJqSBoV/3H2+WsCeWLEmmT8hLt7VW7wq5bHurpNP0iCxmm
	 5ydIsIiSb0mEtlzqhzzZp4FufUZ3f3sRjURPBTObKR/4nKD9WLN7tIitN0RJ+kcRsnuk8
	 Pvgd5Cq+yxvKsyMJMpKOpsgm75w7Wu63UbVHTXYwqGpswtJodNAYGQcpiKkD8y4aA+5js
	 3G+VwiqDOHRwjiKOb6ISKS5JZScEr3xdqYQiAhga9igC14fmwXn9v7dZd8V5LN+HZtXls
	 l80ltwJvK9HzPE8lwQ4lJ57zAVjWctlNpHusnLc+4ZVh47UZD2PEywDa1+wp1oDSTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gIuqBg7zkisPgz+SwbrIF1zJdoqEWKsncLH+Ln5BERo=;
	b=sDbSimVC31dbEQqWInMcfF3Peucyy8ibcI/6r8w0McA7lvR0FhM2+SyCiUe60uYBp2x6
	 oQBWiX0HC7uPVdwMgZ+gjzp+xTPv+bq5EqgFjsGY8Ak07suwbrJikdMy+qj8dslKeHl2t
	 c46+YRhhlkd7vl8f/Jh8wdaSgSv3VFhz8Tvp9uOblM/FrYIhz3A9JwqRQXs6WPknAgNud
	 2b2qfOutK6z/yxzLrtBMQ+aOQQ/BB9kcLiCVPK+rYBtTD7mUuXgulrJfZ5PZzsC1JUxPx
	 ehGZPd4itRtTPjaVNdD6eBDc72hXcKibDbOWqrocs1T5ErBTB5J9KVZM1ryL+cVidYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYmvxQAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E66606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYmvxQAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABF91F000D9;
	Wed, 23 Dec 2026 22:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064097;
	bh=gIuqBg7zkisPgz+SwbrIF1zJdoqEWKsncLH+Ln5BERo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HYmvxQAKa4ZP1aCBmPmmS7Mo4Wvu9Ut7Z+JTpWEHStNr2pl58BXaTLZNs6deg7I+9
	 Scy3P+X5V8c3omWLivJzCJW3uZ+Bi34sO5Z+uOCzke00oqX3oadRTsTUKPL1Ye0K9H
	 wfH8SRcVja3YTwdnl7+xsk0wi65yJY/78ljN1LxInkjdJ7lSJJfJtAy0tSgbmM1n2o
	 KI/HgfpHfYUBIomnhWdD5y+zr6Dym9BzSqPv7AZUf6eL6fzFeL9XH85V2RlHx0jtet
	 npwfNmb3dJdjyjaBSSaDzq2jJKrFWI3iiBpWl8OomnUtFmvokDDeGv8sV6KimSUwkB
	 9sO8kmQRBDVng==
Message-ID: <sashiko-outbox-286617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 22:14:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: r9a09g087: ethsw uses undocumented
  compatible strings
--

commit e22e34c6f729d84c4a4f3d219d0857a2e37dd545
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g087: Add ETHSW node

This commit adds the ethsw Ethernet switch node, along with its interrupts,
clocks, reset, and port definitions, to the RZ/N2H (R9A09G087) SoC dtsi.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g087.dtsi
> index 0e8ad031e14d7..fde3bf8f83141 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
> @@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
>  			};
>  		};
> =20
> +		ethsw: switch@80120000 {
> +			compatible =3D "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
> +			reg =3D <0 0x80120000 0 0x10000>;

[Severity: Low]
Should the "renesas,r9a09g087-ethsw" and "renesas,r9a09g077-ethsw"
compatible strings be documented in Documentation/devicetree/bindings/
before adding this node?

Neither compatible string has a binding schema in tree, and the existing
Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml only
covers the RZ/N1 switch.  Without a binding documenting these compatible
strings and their properties, scripts/checkpatch.pl warns about
undocumented compatibles and make dtbs_check fails schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.1699=
70-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D6
