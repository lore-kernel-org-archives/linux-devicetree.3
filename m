Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628431;
	b=JKgBwAEebPfA3JRFGPAfPJAm9eF5FCcQx4YqgpYm0bVFT4mfc3g/R4axl5vEuAFcasNk
	 kgnbF2TzQGGXAtPE9w+4ltohZ1M2G1J+ZfERn6QykgEg7LK1zDRtRGcW+tz9LzB9erjfs
	 cusAZqV4ZKxrwXk2l1B/gn3NQgTc1fDbgn1zfenAQ63OvdPM06hjxE9CGZkdRM64fFxou
	 /ErSZZzYPAIN9P/A86TFgsezlB3dNw9XUzpCU/Ax8EYALJLTOFpg54gwlceGmrbBLgAR3
	 unCS6T3xUTwU9p26sQBy1ft+ea6iLk1YzVopBu7wHHvWx802c1Zmuld5oKc6ra0PQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ot6AvtJ3Lh+4WUqtqFlzlvGdcmezpnhd58sTA9cy2tw=;
	b=NSh9brrOk0xTHAUrgyESTpz4IrG/58HZcqdsAxfJJEcShlrD24iH3qjSy+bnIOvV+Pt1
	 8RJ/U6tkWKYHKnbdwQK8tMOWAh01dOFn/dj+JTKbeN8KJSnq+0a7pngLeOB2cnXvTy1vZ
	 16nD8K/fR7VSVB3RUqBVGE2i/bN+KTfAf9SHCfAH80IQvUBCEaw3pAtO3AlfdB1uPtLgr
	 f+7fbTyby74ZnsDaugjI3FlTJqWrwD/bVQdKqs0GPx/aGb4oWTK3+n5iPt+7vGB2wu/ZR
	 tHO806OxBR/pcPP1aWfrWVYmFJgHwd468Dx+VQoCzQhv0P2El6G8ZP1RKKcqOL+dfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA4ZQFf5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C658C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA4ZQFf5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AED1F0093B;
	Mon,  7 Dec 2026 07:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628431;
	bh=ot6AvtJ3Lh+4WUqtqFlzlvGdcmezpnhd58sTA9cy2tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bA4ZQFf5aJNYArRil76lo051hIMR1+4vWrOUI3gTteR3Dmk8jZmQE1xRvR72muRlE
	 9LLKPC3qO4ieHYFOxQe3XdZyjd3h6et8x4u8t7eqoomIe39QH9S9WrbMzR7rjs0OSY
	 2li5yXCJdh7LccZNhSjuPLDZnO638t78eYFmekxIQHumkf3WAa14Vx6mA03DBQdceI
	 Lu/tcyDP6A325lz6XAkHUYGQXyIcoWivrlyKysZIc651YKa2aVAZszUuvOW/kw882n
	 TJOKwxaoUa/HlszhqUeR2mhOBAtRjHcZBk1Ht1akEt5F+CbYwzQzBNG/PcyPWOy6Fo
	 Ds1RcSrvCkH/g==
Message-ID: <sashiko-outbox-253489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD
 card detect GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Minnekhanov" <alexeymin@minlexx.ru>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:27:10 +0000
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
- [Medium] arm64: dts: qcom: sdm630-sony-nile: potentially inverted
  cd-gpios polarity
- [Medium] arm64: dts: qcom: sdm630-nile: sdc2_state_off disables CD pin
  pull-up
- [Low] arm64: dts: qcom: missing Fixes trailer for sdhc_2 cd-gpios fix
--

commit cc18930e3685b9b3f93009af5ec69b6f0ac1db9c
Author: Alexey Minnekhanov <alexeymin@minlexx.ru>

> arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO
>
> Similarly to other SDM630/660 based board designs, and also according
> to schematics, TLMM GPIO 54 is used as card detect GPIO. Missing
> cd-gpios does not cause problems for linux (driver falls back to
> polling), but is needed to fix SD card detection in e.g U-Boot.
>
> Another note for Nile boards, due to combined slot with SIM card,
> this also can be used to detect SIM card presence (schematics call
> this GPIO line "SD_SIM_CARD_DET_N2").
>
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

[Severity: Low]
This adds the missing card-detect GPIO for the uSD slot enabled in
e634d8196f7d ("arm64: dts: qcom: sdm630-nile: Enable uSD card slot").
Should this include:

  Fixes: e634d8196f7d ("arm64: dts: qcom: sdm630-nile: Enable uSD card slot=
")

> diff --git a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi b/arch=
/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
> index 2461ee6475b8b..14b7f369febb0 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
> @@ -637,6 +637,8 @@ &sdhc_1 {
>  &sdhc_2 {
>  	status =3D "okay";
> =20
> +	cd-gpios =3D <&tlmm 54 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Is GPIO_ACTIVE_LOW the right polarity for GPIO 54 on Nile and Ganges
hardware?

All 14 other arm64 Sony Xperia platforms in arch/arm64/boot/dts/qcom/
use GPIO_ACTIVE_HIGH for cd-gpios, even when the schematic net name
ends in _N (such as SD_CARD_DET_N in sm8150-sony-xperia-kumano.dtsi).
Once cd-gpios is present, sdhci_setup_host() no longer enables
MMC_CAP_NEEDS_POLL and sdhci_get_cd() relies solely on this GPIO, so an
inverted polarity would break SD card detection in Linux.

Note also that sdm630-sony-xperia-ganges-kirin.dts (and mermaid via
kirin) includes sdm630-sony-xperia-nile.dtsi and will inherit this
setting as well.

[Severity: Medium]
Does &sdc2_state_off need to keep the same bias on gpio54 as
&sdc2_state_on?

Adding cd-gpios attaches an edge-triggered interrupt via
mmc_gpiod_request_cd_irq() that stays active while the bus is powered
off.  When the slot is empty or a card is removed,
sdhci_msm_handle_pwr_irq() -> sdhci_msm_set_pincfg() selects the sleep
state (&sdc2_state_off), which configures bias-disable on gpio54 while
&sdc2_state_on sets bias-pull-up.

If there is no external pull-up resistor on the board, dropping the
internal pull-up when the bus powers off lets the active-low CD input
float, which can cause spurious interrupts or missed card insertions.
As in dfbda20dabaa ("arm64: dts: qcom: msm8916/39: Fix SD card detect
pinctrl"), gpio54 should use bias-pull-up in both states if no external
pull-up is populated, or bias-disable in both states if one is.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-sdm630-son=
y-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru?part=3D3
