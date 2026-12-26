Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253266;
	b=NokrjkqaD+5YsKmt5IZKlbm0YErpEcJdGu+dK+ZcovQdCuOnkIcut9YvlNdw4qMEERn9
	 S00yHNnqc8Vksdoe+58vSiwRVSUB5sXKQkmeDTo4450bP6kAIJuq36kT2O1neLi/tU/hs
	 tTnpzptbCuRHGlpjN951sNiwHXczHuaSsw3hMSFuVuOf7zZD+f1S/EmHkRhM1cZ6VcH+U
	 mkzxSDaytOgX1vwVlRgT064LA9dd856b5EOq0svgorbkyzxjRg03Ta7Eb1MqCRkTwrtmb
	 FzKR95YSQbNulltLRhz5NJfMTon2flOd4EN0Sqlm/lb9tvK3iAhWdEVouH+qAxYWbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8/6kFDucqsuS1jF/KMt8tA49E+TtqKMOVpejUdoo54A=;
	b=WVp69WRwQsCwNW57+IrG8RQdl64AwXC7kGBRc/Zv0VpZSfOXz+E2/G51Xp1GvdKRlGPX
	 FGetBWLCFFF+x09fDwJ5hZ8p+k663mkrysC1FBpjvWpHenWW1Ojez0knJiSAFLGRoQhyv
	 cVXdmc0fC7Ajf7dvAWDAF94oOSjsipClkeiRsxZTAAlEv6e7/mJkgpGv7UGi+BVBIrZn0
	 SsXsDZCu9ntAEWKl146GvUpUPdoMh16M1RYaAHam7gckVfBJHoTAzJ2iOMsxmV6jblb45
	 kokwGmpNN3E7fwBpdsnWJqBFP5Ab1q180GcsAa4OQrC96PNW3SSMFU+3io8CbN6+e+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0AoBSIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD75F606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0AoBSIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF391F000DA;
	Sat, 26 Dec 2026 02:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798253266;
	bh=8/6kFDucqsuS1jF/KMt8tA49E+TtqKMOVpejUdoo54A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b0AoBSIEO66VErt+m5Q6UHaa9CumDO66A3jvKloyOPC80R6qWSPoMJCsbWti6kEKm
	 oAnEe+Q6Rdgt0L9RepmVFLvMfnyYMz3ynJxYv2/fe0Tx1CixJSUd7rLTeWYRZ72wzG
	 dVGs3zWuhkIJzNISvgFOYK3fC4yZ7y9FqfB3mw3jn8XeQbDo8TFrHauOYjkR6Zt36q
	 TqnWfusPlJ2Jp7NjcjEmTGgNZfBVE+GCadC29GeksLfCQN/TH4UMFPb9aRnOVNvhFC
	 ju07EfpBXTJK1ry4pDA0uPSwEJapYiotBeOVKaBAPPkOCROf2Z7WMLYQ1kupB3nsvB
	 IK5SXQFVl5tUg==
Message-ID: <sashiko-outbox-288609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next v21 1/5] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225024717.3956627-2-kyle.switch@motor-comm.com>
References: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
 <20261225024717.3956627-2-kyle.switch@motor-comm.com>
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
Date: Sat, 26 Dec 2026 02:47:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: motorcomm: commit message misstates
  yt92xx_series_table placement
--

commit ceccc9c0a814fc024ff8dca50ab8ad39de1405a5
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: initialize dsa_switch based on chipid

This commit introduces struct yt92xx_series to hold per-family switch
capabilities and moves SMI realignment and chip detection into
yt92xx_register_switch() so struct dsa_switch can be populated from
priv->series before dsa_register_switch().

> Add a series_mode enum to struct yt921x_info so each chip entry in
> yt921x_infos[] identifies its series table slot. Place the series
> table before yt921x_chip_detect() so the function can index it when
> resolving priv->series from the matched chip info.

[Severity: Low]
Is this description of yt92xx_series_table placement accurate?  In
drivers/net/dsa/motorcomm/chip.c, only a forward declaration is placed
before yt921x_chip_detect(); the yt92xx_series_table[] definition itself
is placed after yt921x_chip_detect() and yt921x_dsa_switch_ops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024717.3956=
627-1-kyle.switch@motor-comm.com?part=3D1
