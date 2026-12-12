Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073627;
	b=DpapGDSSbHDyIyhRhZQmCRU3nJB5Wi966Bn7jaso7CoaBovgHxt2wkXMkeYgraPVjXwt
	 pJYNaZBKwtPPQvzJtKlMA2XlKAWmHCWXtgeknzv1uG0wnv003Sz8RKikM84pMkiJh1jQb
	 u6eUvCvcOYWKeEaeTfUdg7XQB/UUGaGXpVStLZ/nzJYXQs0Dc8ySowWT+yHFcsVXXj7f7
	 jrMY1zmE633z2mtvbehkOcBlmdEPAFOCgZAXjwVzOU/MDP8ehLFqW7fGGQppLq6Kw206O
	 K8ayZwuBw2I+ifrnIrzcJk4y8nMDAUFEKlPcAXDJAj9IOB7ofVEt0wzbNStdSl/UR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wA5BiChVzLNlzr9MyDQJkXzYOGlStLXYBXwimCQXw/8=;
	b=ktfOja+jqIFhATPjyu17i1a53XPYJyBW2tTX/YZgMGlqEDJL9Y+nw3ow0wlwnZiGh5os
	 KLVNbA0PQRcZM3Wm4YJq8JQuPgXdkGklfLsZOzVZ2+1xDMrVqauPzBJkfpRY7Ir/Y1DJ+
	 Pv/nEZavF17YZ7aLXn7+iv6yIf4BessF/ccq/r1IMBV0nk7nPGH+1shqYXfzXsNJoBQWr
	 cOhQQ8CEOfC4fFKeajtTarvVwjTzxpOhReCwPzSOPVLn4Nq1pPWJNAPhG1jR3DwP4XsjV
	 kA4eSTAfVNks1fR+PCKHoCe+UpxxEusQKcFBDLNe0Uaob9B06VF0hwPy7xA5bneX24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS3NO5LQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FE1606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS3NO5LQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503D91F00936;
	Sat, 12 Dec 2026 11:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073626;
	bh=wA5BiChVzLNlzr9MyDQJkXzYOGlStLXYBXwimCQXw/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YS3NO5LQx0Nh4rhvrOJ+yOc2DGwhrCDGtVHLVtp22T2plSdFPm91jVmEcCLLfkClV
	 KDubd6zGUVEFB5SHDO1rRVgi7DhXKAQolms/RHVKJ/8O+zX+FFTF4XfBl3xrs4B94l
	 w70yGv6PXCtOFXD9/dDcUkOOlh+qGVuEel3GDoKudK3tkT1YRUJTFxQ/5FmQy7EgLV
	 ke0n1OE4oOzyO0q/O+8VRSnusLk2EU/QT5XkbcvbBJZDWar0C+2ufNTwcfz77ZfZO2
	 AhoRlLICdbPmXI6POsFF7m9Kb1QZ0Uo+pkVDhn/sAdMxxuqUmqd6xLBmzlZOGnLAIp
	 XQSzW6/TAjSoQ==
Message-ID: <sashiko-outbox-265461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] arm64: dts: apple: t8140-j700: Describe the CS42L83
 headphone codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-8-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
 <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-8-54315d7a72ec@aurorasilicon.org>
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
Date: Sat, 12 Dec 2026 11:07:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: apple: use generic audio-codec node name for CS42L83
--

commit 1460750abc44cf25e0bf811100f1bc1aa0e87222
Author: Ryan Murray <ryan@aurorasilicon.org>

arm64: dts: apple: t8140-j700: Describe the CS42L83 headphone codec

This commit adds the Cirrus Logic CS42L83 headphone codec node on I2C0
and its fixed always-on supply regulators to the MacBook Neo device tree.

Link: https://patchwork.kernel.org/series/1199888/

> diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/d=
ts/apple/t8140-j700.dts
> index 8d4ecbc610925..801a18e3dc851 100644
> --- a/arch/arm64/boot/dts/apple/t8140-j700.dts
> +++ b/arch/arm64/boot/dts/apple/t8140-j700.dts

[ ... ]

> @@ -52,6 +85,25 @@ reserved-memory {
>  	};
>  };
> =20
> +&i2c0 {
> +	clock-frequency =3D <375000>;
> +
> +	status =3D "okay";
> +
> +	jack_codec: codec@48 {
> +		compatible =3D "cirrus,cs42l83";

[Severity: Low]
Should this node be named audio-codec@48 instead of codec@48?  The
Devicetree specification and DTS conventions expect generic node names
such as audio-codec rather than bare codec, matching the example in
Documentation/devicetree/bindings/sound/cirrus,cs42l42.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasili=
con.org?part=3D8
