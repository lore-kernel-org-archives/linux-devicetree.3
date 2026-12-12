Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074951;
	b=OyScuor+rxNUfuKdvWRsO9/XcWiA9KVkoDs2QuorXVwqCVMr2qxbX68vKzw9brQCB3us
	 W6O6b6evdSbKcOSJUukfVN8VBYtwifhWaJ5i8VN9jzRrzBGSbDdGnD0FXdurwVnmbhcUK
	 yIHRlHQYU1Ag7fSVKOfboUrZ5pLiWY8pMrGyn4rhDZI2W6b+Sbyn5fvI6HxFMq20OgSX1
	 DURRh9R6el8TrTBYKutQfO8Xve3E0HzDA20MSjJ4M/KorunH6PxHT8U4DWSsuziKOceQr
	 x8xMttA3M+/fbXpf8fb8DEKR7mPyV+xElh8BV+1UyeUX9DpFmwIcPdCJv+ydcfcuvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=26qT3zgLnjej8XbvCCdKYRbDgeKrcXVoplUYeokXg5c=;
	b=X6vJWY4MwuEr/gFNL4TzViribQITdIJ2sQvvv//noPw4M6ErPx29vX29I0OiJtK3dSVD
	 kz/zqIik3ddiSfnH3wOUGSsRtYXdXEY439aBXvnIjlyU3BaC4cFJgtqHs6TUggx93+fYC
	 AQSVPeZBK9VPLB7kB9t83TXAUHUAhcx37SjMudKqbN7XttLTJA7d5tF2Kcus5FxUUrlCe
	 ArY0EIuyyXmaKZdEH4KUWtkwaSF9jnoBcYf+PR11X5DTyLc/munAvnZcDvNGHqu5dXTK1
	 qTqf1p5nGRbBUeVJI8+ElCIwDvOJyyU2robEpdrhtaFRR217QkJVZjacloXPDbissrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HD/ya8Wt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478FE606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD/ya8Wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A711F00936;
	Sat, 12 Dec 2026 11:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074951;
	bh=26qT3zgLnjej8XbvCCdKYRbDgeKrcXVoplUYeokXg5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HD/ya8Wt9c3QGMlDG7V99LSLWPrlXgFUnx+tLyRl9b/TqhFM4w7Z7jMkdbkAmaNSa
	 fj8V2Tr52Mz9EzJprWBP5EMGH7w/CL6kAHm8YGQeQSxwEqFWESiULMb+GHdszFiuO/
	 qKkqIVyZYlA5oQjICgazpHN2yZhLe/tMcBLnp8wtqZe5ttREicSFXDBOEfuqqMpJJ1
	 6A0EiZfX/Vvu/aAhE0OSa5DVYjZ5A15L6XJS51/H3g6eDORLgJSubXPlbshz5Hm9BE
	 iboXbW+HztbQYPCBSHRJmKQVK+xjLN761Wz7vws6VoW7r3aAQfjNz8wn/1brAIyFzq
	 5KcZeyWX7lTtw==
Message-ID: <sashiko-outbox-265479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-shikra_audio_dts-v5-5-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
 <20261212-shikra_audio_dts-v5-5-169069ec1cd7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 11:29:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: defconfig: CONFIG_SND_SOC_QCOM_QAIF placed out of
  savedefconfig order
--

commit bcf3bcd1ac0dc21cfa07289db67367a8d8cf7cf1
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: defconfig: Enable Qualcomm QAIF driver

This commit enables the Qualcomm QAIF audio interface driver as a module
in the arm64 defconfig for Qualcomm Shikra CQM EVK boards.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 2b815cdf0b638..c0669a2dc13e5 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1127,6 +1127,7 @@ CONFIG_SND_SOC_PCM1681=3Dm
>  CONFIG_SND_MESON_AXG_SOUND_CARD=3Dm
>  CONFIG_SND_MESON_GX_SOUND_CARD=3Dm
>  CONFIG_SND_SOC_QCOM=3Dm
> +CONFIG_SND_SOC_QCOM_QAIF=3Dm
>  CONFIG_SND_SOC_APQ8016_SBC=3Dm
>  CONFIG_SND_SOC_QDSP6_USB=3Dm
>  CONFIG_SND_SOC_MSM8996=3Dm

[Severity: Low]
Should CONFIG_SND_SOC_QCOM_QAIF=3Dm be placed between
CONFIG_SND_SOC_APQ8016_SBC=3Dm and CONFIG_SND_SOC_QDSP6_USB=3Dm to match
make savedefconfig order?

In sound/soc/qcom/Kconfig, SND_SOC_QCOM_QAIF is declared after
SND_SOC_APQ8016_SBC and before SND_SOC_QDSP6_USB.  Keeping defconfig
entries in savedefconfig order avoids unnecessary churn on future
defconfig updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-shikra_aud=
io_dts-v5-0-169069ec1cd7@oss.qualcomm.com?part=3D5
