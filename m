Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280213;
	b=VpFArmtDiy/raa8IAIvnO9p1TaUAYEIpL1xckrZ0j21ZniqSDFOm4vwBOBx8k5qz1kZv
	 YahdkjeUZv3pfAm0OeKz1cTt+sVNxWXmu5dNglrf8DhyKKZOkODPjishp0pePnIauOuhK
	 d3XJvhe0RBpg4wGHH2a5du342GGdrUX3sIY3m2srYMbWG57Sx+mzXbviWUZ/xzdks1syA
	 2EYgTy4FevLmTFKomG+F7N5AobkZ4U0o78U45VAM8kbyyjVSJ/SEf6c9Epq6yOjsS/+Z7
	 ro78iwqex4F66OHg883Bl0oLpTxzP4TTi/MaFfbjVO+VR4D71FhrJ4UUsSUU3XwifyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bYjyahjlfc5V9GevO6T0EpFbvXNu+/q0Ixy8pp/Wun0=;
	b=zud6Utd0qegju2ZM0ye8rxzRxzje4CYcWzCUomdYQTCSGAnzx20yUcSysNdbchO4dVGe
	 OPTJ9j/3QOr8K0otBe2rTSvnI9BWBI2bYfbVCysuYznhEaVKQN+Vskudsrw4wENkgRVqF
	 CcW/soMyFJNWMN9Zyub9FksUUwTyhexojiSZjNypF7l0nQqXZ7pLWQorHg67/lZcyZfyf
	 IHWD0EeTwJ/JI/lmzLOq5A742ZeMxSGOZdJeY4INLHXCfIv00la7G8H3WwshW3CkrE3V8
	 EM1eTscUQPqYabrW5FStv6gPptz318/VhpSb2lWLd/LTUiJJ0MujN7mD4Vyrzb8WqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH+Ywz0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08C0606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH+Ywz0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93781F000C1;
	Thu,  3 Dec 2026 06:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280213;
	bh=bYjyahjlfc5V9GevO6T0EpFbvXNu+/q0Ixy8pp/Wun0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JH+Ywz0KwdaqOyR0bvcbbcSrkoe/BPOFG7zd0hEfhE3XKMH4GdHkcdyPBogqHjk4+
	 1w8gR7c968BRnFXluIIYPinOFBegxIzHHOc3SWrev0Vt6s5YDaN76W+ACbRRqBszbS
	 RJavZ+AGqcryWOTwgZCnnT/Zj5HULs+doGMr+efsqm6X/pP6sk55VdLmXFEeaO6xuD
	 XgU2foaZM3GtleT8zOdwOKDt1uShitOpJrDj4JO9ECiZzEodb6+9kWlp4kfgYyquxy
	 jKLdSTuzWTAIdbhgZp2iKF0qXPrDsNELQy7C7YE2ak8Y+2yXqHyCWbp95LWWrQo282
	 4LHkXQsgyzaMw==
Message-ID: <sashiko-outbox-247245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] arm64: dts: qcom: ipq5332: add reset to SDHC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kathiravan Thirumoorthy" <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ipq_sdhc_reset-v1-1-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
 <20261203-ipq_sdhc_reset-v1-1-eaf221188ac8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:43:32 +0000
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
- [Low] arm64: dts: qcom: missing Fixes trailer for IPQ5332 SDHC reset
  fix
--

commit 398b29ae5ef0956c9476baf29188ee36066d45ff
Author: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

> arm64: dts: qcom: ipq5332: add reset to SDHC
>
> Add the reset to the SDHCI controller node, so the controller can be
> reset to avoid timeout issues caused by the configuration left behind
> by the bootloader.
>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualc=
omm.com>

[Severity: Low]
This fixes SDHCI timeout issues on IPQ5332, and adding a Fixes tag allows
stable trees to pick it up.  Should this include:

  Fixes: 0360f0ea8c0f ("arm64: dts: qcom: add IPQ5332 SoC and MI01.2 board =
support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ipq_sdhc_r=
eset-v1-0-eaf221188ac8@oss.qualcomm.com?part=3D1
