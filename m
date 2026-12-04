Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371191;
	b=SLpuJkqdEUPQW+T3y3WQAznuqFdC7o98cioYy1rBpKW/SnEBb9EOsWU0qmAfnvyr/RHp
	 VE/VVJri33ytWIrwP7h2jQcf03oJJFaDITSIiMoctLmj9o8d/e/0zkCQiC5mYIFftzC8b
	 11/laJXUvFP3dOK/+T7LuNeztaPUpH2niRcAFPHjFrYEEkTD4ah9uv3QQUT+8Zhw9GkFw
	 WTwAHSIDlgVuKL6wxyW1W5MQG6nQzkejk8GaVmPI5B9rPxCqIXidVonfD6Kh8AFYse+Ar
	 KetsboSCD0f3apcgeT1JH5ziFLaWA1opAKsj0wAJvE+vxCRAd9yhN56B0hxb1Q0QcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EJ2LDggAROQ9CI7cRYgd0HyXppoPhbj1NJ30+ruh/I0=;
	b=Ck9NObWE63zAQURYeuSIdfqMFKMv+Yi5bWVdk0J0cBk9rOb8JJn26kigux70w/dUAxNA
	 65Eg4N8Pc1lFCPs0C5yowTzIxb/92870uKwT0pcs0xlS7I2nxIiqeArNWPtHV1kcFsraI
	 sTh0tKTgKJnffrKQ6mhDaXtN+ojw30ZONFDuH8gtnJ/K1gCuatNuq61/AXxHaSWzzIKVD
	 VSxImIbJtlohbXllm46FB0bgCXSUxX54sEBc1biGYN1Zz911LT/GwsGxhz+4DT6as92wg
	 tbqdmhVoYCdeWHeP41mqtbog88bkJ0UTEyAklchMGjFgh5K7SXWdKWzt1Clw8uFrMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rqetxvf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12694606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rqetxvf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1EB1F000C2;
	Fri,  4 Dec 2026 07:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371190;
	bh=EJ2LDggAROQ9CI7cRYgd0HyXppoPhbj1NJ30+ruh/I0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rqetxvf7ReRzgqfJ8Uyp423GENptTm32vDXCrM6oFTNYDD9tGazdBh6ezDlDjXqhH
	 eM8i+UoXd4H0/0JD+LryNSBL/Rfm3/2570yK8ob/eql6qjEhlsuW2jy1DugV0q/ZLE
	 eWeix631Bgx3kx3I6DOgnY35UFIXraf7f8WiQ8isH73E/Gjj32jRQC9NwJZyRyMCe7
	 3YUqKz8Ds1D542e8A9lYFSgU8gzyc6b76rwdkbVBSl4Dh01L3rrQB04BspC6KJ7/NS
	 /8IWSMvdmPEkmU/dtTIN2sCSaQEBuBftgYXFeN8/Dk+Iv6GU7lSd4znhYZ6r1KzTzR
	 WP0vZveNeOsIA==
Message-ID: <sashiko-outbox-249356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: input: touchscreen: st,stmfts: add
 st,fts
Reply-To: sashiko-reviews@lists.linux.dev
To: "sthho law" <17236081@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_3ED5BA051BBD45CEA724F0EF5BAEAE089C09@qq.com>
References: <1796370440.32551.0@17236081.qq.com>
 <tencent_3ED5BA051BBD45CEA724F0EF5BAEAE089C09@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:59:49 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: input: st,stmfts: overly generic device-family
  compatible st,fts
--

commit 1d92223f6a309f91c58b758b3207a4d7c155be5d
Author: sthho law <17236081@qq.com>

dt-bindings: input: touchscreen: st,stmfts: add st,fts

This commit adds the "st,fts" compatible string alongside "st,stmfts" in
the STMicroelectronics FingerTip touchscreen binding.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/st,stmft=
s.yaml b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> index 64c4f24ea3dd0..c0fd879dda3ab 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> @@ -19,7 +19,13 @@ allOf:
> =20
>  properties:
>    compatible:
> -    const: st,stmfts
> +    enum:
> +      - st,stmfts
> +      - st,fts
> +    description: |
> +      Panels running the FTM4 firmware use "st,stmfts", panels running t=
he
> +      FTM5 firmware use "st,fts".  Both are FingerTip controllers with t=
he
> +      same wiring.

[Severity: Medium]
Is "st,fts" too generic to add as a Devicetree compatible string?

FTS refers to the entire STMicroelectronics FingerTipS controller family
rather than a specific controller model, and
Documentation/devicetree/bindings/writing-bindings.rst prohibits
device-family names in compatible strings.

No in-tree DTS currently uses "st,fts", so adopting it as permanent ABI
would prevent distinguishing specific FingerTipS silicon models or future
generations later without adding quirks or breaking ABI.

Also, the commit message and description tie compatibles to firmware
generations reported by panels, whereas Devicetree compatibles should name
concrete controller hardware models.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3ED5BA051BB=
D45CEA724F0EF5BAEAE089C09@qq.com?part=3D1
