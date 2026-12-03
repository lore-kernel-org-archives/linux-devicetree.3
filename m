Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280172;
	b=ZlQXwNs+0gh1qAPk2enKvjs3vZi0ipRo/aDHo6p9NkM+ImOTRvRvRehHezGiWgzqY8vI
	 qaC5beIlSqv5YHYchcYAHAi1IhDCgUn/fp0d/bw2xV7uutEbDUJg69+95G6wjLwdIeAHy
	 c96x+b9IpvQX7usShVG+nrA2oaLWhp4VjeblN3PdYdFK4Zx6QWmoxBKgCRATOehPq3FcS
	 j6GvUxUCFWhBn4PjHKM6cpgMFbxcuYZ9o2qd+cNXHFPwtJDg082F+4UJxyGOOn0xISwNZ
	 SHzEy4ugcd/UEq7CHeqIFYjMXkWqePpC35M3nGxMks1eHF3mlOoXOs7krMCqI/49/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=m/qJVdVV2PHAVuwqAXpzpMJpxTU0K6AEaeqNM/zL2CA=;
	b=g/XO6Q5e8krf8JPdgvr4AxmiJ+9vBJuxpo0TQLeI11bQ+a0yW5sHr9OATA9N3jK3nTlT
	 w1xTeSFQWJbn3rJBM8rX0NyXGIQcTvaBX50X5i5jnrZaOLDA+WXxvSIe9J1EkNB9rVFgt
	 CjcMl+RgI2JsVB7tXE2a1hzTPy0NSOu7noLmGhpIF1OmlDaYZGpJgcI5EBTxF9oxPQkYU
	 7wCOllqTzuGIjMM2WDfsBoKOGDHjeK5V5zu8KJUouJPvZngDyC3VOPHO+H3LWWOm/twRA
	 FFDQPRxJs6hmJ/eTEbBjhW6SM1boTpfDy/l6ZWcmo7RrCm/IMHAuygCLc8uvgBGmsOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSzVcOCP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D1E606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSzVcOCP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E491F000C1;
	Thu,  3 Dec 2026 06:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280171;
	bh=m/qJVdVV2PHAVuwqAXpzpMJpxTU0K6AEaeqNM/zL2CA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSzVcOCP1FU/xyrF74sNy2QYIpwev+bMXvRhU0bN3o/dzXcl469dzp5I1cDDKSeXz
	 N37wywlFv6x4NMnhPNTIzNL1/veTFHAgW3A6bE50yJLw0EA6eP8e6Awa2dCHXRF3Vy
	 V0EOeRGXHB+jEXVZXSjhXPUA4VXzBp3bo44zEvKi35iJfezY1FxQruNQKKULI++7Ow
	 8lDi4HRArsidDTUsWgOcXorYJivli9jIeYmpU4FYCGXBte7wdrp6+jltwZ5d8hDg2w
	 yVtJCTHKRRzVC0TH/Fv+dvDhrFRUTsR0vq5g9vNE/22buLgBELrx/WDJ32a+ascMBw
	 vGIIype6EW6TQ==
Message-ID: <sashiko-outbox-247243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: ipq5210: add reset to SDHC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kathiravan Thirumoorthy" <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ipq_sdhc_reset-v1-3-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
 <20261203-ipq_sdhc_reset-v1-3-eaf221188ac8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:42:51 +0000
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
- [Low] arm64: dts: qcom: missing Fixes trailer for IPQ5210 SDHC reset
  fix
--

commit 7d9a36e3da2c9ae6c44fbf990d15bc2fb12f85a9
Author: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

> arm64: dts: qcom: ipq5210: add reset to SDHC
>
> Add the reset to the SDHCI controller node, so the controller can be
> reset to avoid timeout issues caused by the configuration left behind
> by the bootloader.
>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualc=
omm.com>

[Severity: Low]
Since this fixes SDHCI timeout issues caused by the sdhc node missing
its reset property, should this include:

  Fixes: 4073cf900eb9 ("arm64: dts: qcom: add IPQ5210 SoC and rdp504 board =
support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ipq_sdhc_r=
eset-v1-0-eaf221188ac8@oss.qualcomm.com?part=3D3
