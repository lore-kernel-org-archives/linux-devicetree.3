Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399312;
	b=0hm3BMB/XVEBKSRi4KxmRKK8WY7QwQBLeaDELkmg+MeLEuuL04hdqkJKDzHNAfe0nfIz
	 gnKxlrAsHSd54KIialTlHM0q3xoMeX+H6iM0aFPpykQnL4Zev0t75RhlWrdKf2txBgvx3
	 d5cnsWO4rSG6J3NMwOXb6zy4PdFeJIptKI6RA3qWugP0bkvTGaIe9xPnzYmUp/1swAW1z
	 KMoGX3RSSp3tbPORSC0TxsuCydNFG1jy2DdJGZ//bMI0qZ7YsArp13/qUdXgqeEHFUoZW
	 m+sVmjWWmehQM/0PXnM/IaIWgRjjpHKnUXNwPtZ1kcRYZhWcoRbxulYs1WpYfo9/hxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZU7ybsCQI5y8GJUYgbELOMkXTr14BTV1intff2Y+PBE=;
	b=MZOC4vUioS3025WESCU4PK5g3huxxoo2NnoveRGcMwhwpJJwBBma2HKxosvVdGWdszhF
	 oPOO1BFgCO487SOlQ2JXaiK3HWmDRprnqHAvCmRno5gm2q7Z1B1cY+NstTed1rh693RLB
	 1dcbvJASBVVH1A68INJ50ymdB+vax+lNK7rSBW7/8B4WUAjlp3k/gTVUkPtR6CQfiEyy/
	 B/1QzDAizvsjQSvouMRJhY4JsuGCvNmIVErQ7KlsZYWUKtR1nJdIuubuzhdr31ae9MoTs
	 XmdgKUZ6OWWKHHRxV5wr9kKtkuJDvk/GE9Kvr4y1lL8z2fRhgCUp8tVlKF+V2qgAxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfjT3Okf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F06606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfjT3Okf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC04F1F0092C;
	Fri,  4 Dec 2026 15:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399311;
	bh=ZU7ybsCQI5y8GJUYgbELOMkXTr14BTV1intff2Y+PBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GfjT3OkfDkDTx01InMkctvy8gvbZrinLaETVwIE0c4doIrOgJwGRjMQMmbh7eAd+J
	 Vju9Ms8u0ZlpJQnT+b9PMx6zgLcBliWyK/Iogjnozp20q6xGrFz5/F62sKoYDjDXCR
	 S5Rth2lCVuz+suSWncP2fCVOAHImeuh+iq7s5hqeUAEOF62aMlNZLwLu44Qm7sRtM1
	 e7qNNQy1X1gtXNRkHRdphOHP8TfgcZ2d7MSMeL2cv/2bDBAE4yIx3hgRtq/sZZLcZi
	 mKK52bx2ab4Wjcb2dKboRcm6A0Uu8Bk2009/c14SXHD5ieNXAaEAQm1fJRP3JpdIt+
	 kjserQJunLGiQ==
Message-ID: <sashiko-outbox-250131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/20] ARM: dts: ste: Use valid I2C bus node names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-15-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-15-989e676de581@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:48:31 +0000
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
- [Low] ARM: dts: ste: Fixes trailer cites wrong commit for
  Nomadik/Ux500 DT renames
--

commit 5c9a19cc383942b369f566d3aca6350ad2819e06
Author: Linus Walleij <linusw@kernel.org>

> ARM: dts: ste: Use valid I2C bus node names
>
> Give the Ux500 GPIO I2C buses a single suffix after i2c- and name the
> S8815 GPIO I2C bus i2c-bitbang. Use the MMIO addresses for the Nomadik
> I2C controller nodes and update both board overrides to match. Use bus
> for the Nomadik AMBA simple bus. Found with CHECK_DTBS=3D1.
>
> Fixes: 451f2334f09c ("ARM: nomadik: device tree for NHK15 board")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Is the Fixes: tag accurate for this change?

Commit 451f2334f09c ("ARM: nomadik: device tree for NHK15 board") only added
ste-nomadik-nhk15.dts, where i2c0 and amba had to match the pre-existing
nodes in ste-nomadik-stn8815.dtsi.

Those nodes originated in 09e02f4d1d3b ("ARM: nomadik: add I2C devices to t=
he
device tree") and f8635abd3877 ("ARM: nomadik: initial devicetree support"),
and the seven ste-ux500-samsung-*.dts files were added in separate commits
years later.

Citing only that commit points stable backport tooling and history lookups =
to
an unrelated board addition.  Consider dropping the Fixes: tag or splitting
the patch to cite the actual introducing commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ux500-dts-=
after-powerdomains-v2-0-989e676de581@kernel.org?part=3D15
