Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335687;
	b=pYVa1htNOlcyZH5hZTEFi/TTGgIxMlAuBB16AFwq1fd28jhCMQGJ+yNSfSM/AnlEgbYt
	 AAAIHcTW8vXaeBI/aifGMyvIAgB++GO8Yb0s6a95psoHK5H3vjXCdgUlbKQe4Qs2H2SXr
	 +MnMWbtGld5rqDwjKU9txfnukJ7BPZJFeX850ujCQXDUt+wM5XIiS3VgXkZScM7lRjzRR
	 5O+dHzfKrnFpsXIDy0y4NdsTyFXMUI/1SrXTf3gGvqkGcg22qLbk/nAPPZTJl0qzCGOgA
	 HXB+1i6kOJATCJIrC+gKwBQgscW0OZPyVWqUwiwCVs1GKpojvtjTJH/uW9z8jaraHvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8iIv5LZmZIxeAfdRwQHnxEGFmi9JJEHWkg1+YaII/B0=;
	b=iTLXIKbewQYYKpuj1qvtjShWBhlqGZFDXLrI7Juht4imCW22aRKqGcrobnhb1837SVHf
	 cbGjoPCDUQ1CL/+Tv4f/EW+3U+Vo1jBGAeb1SRpAoiqnFUgwiDy+xitt64d9WRit86vH2
	 RK9j6EaPAEHNWE7VfDyYfNFygMeB/2/FhmN89Bl8Urxj7J06kerrr99+NVAFFr+Phqbg0
	 stwqARGr9NXoIiOSq6dPL17hN0GIba+V+mFih2SAM237tXfYvlEIqgS8CzuxZNGpJk84Q
	 jVDRUVYG9kqI7c+0S8wjfPDW8oGv1j/Of+IM4YITG53uXUEnXcjZ6sGcdcon5MZWNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aULx5E8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906DA606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 22:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aULx5E8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B7F1F000C2;
	Thu,  3 Dec 2026 22:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335687;
	bh=8iIv5LZmZIxeAfdRwQHnxEGFmi9JJEHWkg1+YaII/B0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aULx5E8Ywcf2+cY0rUQWgoSIyienPf3l7zWe3eCtsD60eZyU4h1U45tfUn+5YACG/
	 btIbCM08cR5IFuPZLjNwT7pSPgj2SMF7+CzIIshhshD4QW5yC+gKrW3KICsMW+o8CG
	 boQ+gGWqQuHkICBT/1x4TYfAx+8Rn02C48oYm/yIbZvSA6uUHPpuoMLhh1kQkQKSLJ
	 DjSUMBYqNWFK6Kk7jr+yXw2yi4/OpXK4NbvmBTT7/J3J/nXg0gDiAIWGr8fgf439Yy
	 HGNAaTNndU8MNPx6rcNPKVeFog+iY2cr4RXE4cBF+Ej5yOsv+giy5cxzdNDThXmUBE
	 +qAAc+RAi4xcw==
Message-ID: <sashiko-outbox-248729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU
 interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Drake" <ddrake@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:08:06 +0000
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
- [Low] arm64: dts: amlogic: missing Fixes trailer on SM1 NPU interrupt
  bug fix
--

commit 34328d3445e7a3d2372f1a7bdac63434b85e4b9c
Author: Daniel Drake <ddrake@baylibre.com>

> arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
>
> On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
> vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).
>
> Override the interrupts property accordingly. This fixes interrupts on
> the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.
>
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>

[Severity: Low]
This fixes the SM1 &npu node inheriting the G12B/A311D interrupt
(GIC SPI 147) from meson-g12-common.dtsi.  Should this include:

  Fixes: 18b542e544d3 ("arm64: dts: Add DT node for the VIPNano-QI on the A=
311D")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-vim3l-npu-=
dts-v1-0-66070d7ff83e@baylibre.com?part=3D1
