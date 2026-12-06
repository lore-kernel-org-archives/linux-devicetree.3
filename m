Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586281;
	b=XRH4kn0h3BnmoDmowp7xyZ0CZgc65PuztuR+IgB8ts9EdTmLhduJs+O128/SRZ5rOfUT
	 jqJShwO5XhGIoP3FoPAc8zvfWA6as8jVMF7VscttXaSK2TMgU8cm17k7cJVWnfATTyp4Z
	 ST71bAIQHdlN6uaZP59hMkic3MMwZZiZzZobqdyZEvG35MFafLgsEOQUjKmJ3maRwDfwg
	 xJal0MLjGKnAlV+ABWjbb/0XyyXDUTm3gizcPnpBUSrDoULwndFLzF8SU1xEudXe6w1TC
	 DtUa2cVHSRCyzD2gbwVi/2J8c/yOlCV5+s8/27tSBwBKLJtRZzERMMGJY+QEhLwB2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Suazszhuxs96Cp6fbczxYbhWXSeCEv68vji+J4WfDPc=;
	b=hBXL0X0iGmZU5HTN6zHvLn6nNrPZ+OkzGORNmbYyib5hXUExGLF4PHuZYzpAU1ful26c
	 mb1TBSBEd2YMfQvrqD6txLba3VskhVoYy3qDAKbUwKkrIfhOhBxwNyeUeMUCJ8bdlFzTY
	 /A4ojFuwVr8yF1iGZBFpWZrK8ZmL9GISBhSUPHZ7H916f0qtIOcS/fMGMT09ZZO8A+0gZ
	 mIJXHjvGpSvIMrE7FFv4QjKzkTGi8qrn7G4LrFMfIGbGQ3oGtL8dTEKvjFvx1TvEqeV79
	 bwD4GLSo4Pu8n8xabD7ovVzdmSEpAMG27SFkOB7Eln3dD8C9rUlE2jjHnFghLO9z/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+0MWBBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC34606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+0MWBBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9127B1F0092B;
	Sun,  6 Dec 2026 19:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586280;
	bh=Suazszhuxs96Cp6fbczxYbhWXSeCEv68vji+J4WfDPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+0MWBBM1+fgNZlXsBAtIm8KNpyzPM4Z6pADKzN3heZTIQEbyQK8PTt630W6hvI0j
	 AWJqp7eLISmaYcgCuXkzHbnOoNiNQ8R4i2PhACczwUtVKaAy+jBQxc2yHI4op6VTOS
	 8v093A14OAwTEezJJ9xEhz4uQ+iONxdEPzo6i/+pDmqTmqxtK25Shx1BnVDAo7fxcO
	 hXuHfHOZSE8lJQZpB+kgHkO8D2/SfbTVTCrDBZF5yQQcqCMMrLiZS7xP2MWzrppEXq
	 Fm2w1Iv8OxoEWpNhMFxSGdr28IDYyjdBr7rXhmy+k6E4Y7r+ZhY1j8hmQdV2NDA4gK
	 2JwEu8WWD6fdw==
Message-ID: <sashiko-outbox-252804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:44:40 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sc8180x: undocumented qcom,sc8180x-ipa
  compatible
- [Low] arm64: dts: qcom: sc8180x: oversized ipa-shared reg size in
  ipa@1e40000
--

commit d6b6f0c47df36d8bee6d1da4b0e5351fc110d61d
Author: Robert Ijtsma <robertijtsma@gmail.com>

arm64: dts: qcom: sc8180x: add IPA node

This commit adds the disabled IPA node and default ipa_fw_mem
reserved-memory region to sc8180x.dtsi, and deletes ipa_fw_mem and the
IPA memory-region property on sc8180x-primus.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index e67941cbe36d5..0c293a2c30842 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi

[ ... ]

> @@ -2253,6 +2258,54 @@ ufs_mem_phy: phy-wrapper@1d87000 {
>  			status =3D "disabled";
>  		};
> =20
> +		ipa: ipa@1e40000 {
> +			compatible =3D "qcom,sc8180x-ipa";

[Severity: Medium]
Is qcom,sc8180x-ipa missing from the Devicetree binding?

Documentation/devicetree/bindings/net/qcom,ipa.yaml does not list
qcom,sc8180x-ipa in its compatible enum, so make dtbs_check cannot match
or validate this node.

In addition, ipa_match[] in drivers/net/ipa/ipa_main.c has no entry or
IPA v4.1 data for qcom,sc8180x-ipa, so enabling the node in a board
devicetree will not bind to the IPA driver.

> +			reg =3D <0x0 0x01e40000 0x0 0x7000>,
> +			      <0x0 0x01e47000 0x0 0x19000>,
> +			      <0x0 0x01e04000 0x0 0x28000>;
> +			reg-names =3D "ipa-reg",
> +				    "ipa-shared",
> +				    "gsi";

[Severity: Low]
Does the 0x19000 ipa-shared size cover more than the shared SRAM block?

0x19000 covers the full remainder of the 128 KiB IPA aperture, whereas
sibling SoCs with the same +0x7000 ipa-shared offset (sdm845.dtsi,
sc7180.dtsi, and agatti.dtsi) use 0x2000.

ipa_mem_init() remaps the entire DT ipa-shared resource with MEMREMAP_WC.
If the SC8180X SHARED_MEM_SIZE register reports a smaller SRAM, this maps
non-SRAM MMIO space as write-combining and causes ipa_mem_config() to
warn and clamp ipa->mem_size on every probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-sc8180x-dt=
s-ipa-v4-0-ec706490b5bc@gmail.com?part=3D3
