Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900633;
	b=aS7Rb+1AWvX11R9uSMwqfUNu59tSuxAdw9Rs2ophR+D5nku2sh4X2Mjvdp+nNwH/gTz9
	 SV0BgXme/xeDsuWd9OIck4b35UgIE6hCYNoa78Z0n7sbiiLJGMwvofhq6rWJ2qQDMzm2K
	 Vysj7ejc1xGgew5a1oBQNgtS8Gm02Sb3Kv6uO4iy4858t3MP5yIbr+9ZU2kyHQFhKaoAN
	 8gJVJfbc5X7Or842+7j1rT7W1lHRKIE4qS+CRT5yNkB5h9hgWQooifMV0Wcwbvvif4iLF
	 +HN7mASOmtOYdxQ2z2elHglAMx61HR+V+qu+cfJyPKXW5yMAF7ViSf3pgCpBUPReuCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tLYbG7L9AMxPOn4sFG9aEOHbvaEoIeSEKBGQpSXf/vM=;
	b=5To03D4HaY3mWoaA9FS8yHg+GT7Q8bOw2U5RuS0ti4MX7dXCQKAleafTSzoz9O8ISLmo
	 ZCTNvIcBPVhvxwKAwEQCw2sirDhTzmm8Yt7GyPS+v5va3sw+GJnvQi7UmetL2zkF4enEP
	 uDax0Or1jjbMb8SYO+BwnVKrm7JHzD6wFz92nFa/at9K1zrxKbv+Q6QuY8s37mHNnrcjc
	 KzmRcPq2DolJIgKOSuZ2+MLPRiLvSfl6Bcs3evmoQeGnBW6mU0q4JpYnjkaxR0Z65CO5N
	 MweUNErNKFS0+VHOGcITT+rd0ndqJebakxR7mioAOXiWrA/I0WLuqjE3JizHxKzMusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRmjCc7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D10606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRmjCc7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27F41F0092B;
	Thu, 10 Dec 2026 11:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900633;
	bh=tLYbG7L9AMxPOn4sFG9aEOHbvaEoIeSEKBGQpSXf/vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRmjCc7+JZ9xf616OauY55GumNISf/rB9VIAiWsB1DU4vaWSQGeNAuzbc+dR2Gk/3
	 OtXBc3bflymvQQFSlkm388fkM/t5Vylxo2UhofP+lclHN9EbqI9pUjUSNEwJ1GhHPc
	 csOclhkDRmBc7tStz/MObQpHHZ2ilMxKt8pgrLkCcnv86fhUK73+agX1vhrxmykCCo
	 YAP0fbHbgU2wjiQQkw5Tn9iB8gHh6Yob3jKFFvDw1Uchi3eJQOW/ppURSXadAfJYTi
	 Puf+mZm+6LsmqsKpxIAJeDGqcVgSYPnLt/N/TWCenPVXZCQYVJVyJcKUYZzblmDD1R
	 0j1qXTSBA6mEw==
Message-ID: <sashiko-outbox-260869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V3 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support
 for eMMC via overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210105428.1539374-4-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
 <20261210105428.1539374-4-monish.chunara@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 11:03:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: lemans-evk eMMC capped at 50 MHz with dead
  DLL/rclk config
--

commit ce409b54e78d7eff388ac050a021456cc836165f
Author: Monish Chunara <monish.chunara@oss.qualcomm.com>

arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay

This patch adds a device tree overlay to enable the SDHC controller for eMMC
on the lemans EVK board and adds it to the qcom devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso b/arch/arm64/b=
oot/dts/qcom/lemans-evk-emmc.dtso
> new file mode 100644
> index 0000000000000..5c514f86132a7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
> @@ -0,0 +1,39 @@

[ ... ]

> +&sdhc {
> +	vmmc-supply =3D <&vreg_l8c>;
> +	vqmmc-supply =3D <&vreg_s4a>;
> +
> +	pinctrl-0 =3D <&sdc_default>, <&sdc_rclk>;
> +	pinctrl-1 =3D <&sdc_sleep>, <&sdc_rclk_sleep>;
> +	pinctrl-names =3D "default", "sleep";
> +
> +	qcom,dll-config =3D <0x000f64ec>;
> +	max-frequency =3D <50000000>;
> +
> +	bus-width =3D <8>;
> +	non-removable;
> +	supports-cqe;
> +	no-sd;
> +	no-sdio;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Is max-frequency =3D <50000000> intended here?  Together with omitting
mmc-ddr-1_8v, mmc-hs200-1_8v, mmc-hs400-1_8v, and mmc-hs400-enhanced-strobe,
it caps the 8-bit eMMC bus at 50 MHz SDR (~50 MB/s) even though
sdhc_opp_table in lemans-embedded.dtsi already supports up to 384 MHz.

In sdhci-msm, msm_init_cm_dll() and HS400 calibration only run above 100 MH=
z,
and sdhci_msm_set_uhs_signaling() holds the DLL in reset at or below 100 MH=
z.
At 50 MHz, qcom,dll-config, the sdc1_rclk strobe pins, and the xo clock from
commit "arm64: dts: qcom: lemans: Add missing SDHC resources" go unused.

If the board supports higher eMMC modes, removing max-frequency and adding
the supported speed-mode properties would enable them; if the hardware is
limited to 50 MHz, documenting that constraint and dropping the unused DLL
and sdc1_rclk configuration would keep the overlay consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210105428.1539=
374-1-monish.chunara@oss.qualcomm.com?part=3D3
