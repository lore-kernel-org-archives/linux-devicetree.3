Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070639;
	b=gjenoJagYSxUU/XWe02zdKdnr+uQDfCoJOHr1o9p+IvnVzaYMOuD+hwZpL/pVAfyhE5g
	 NZdlp3jt2lb5S8ib+0gyw3pDClJEosmpcHh5xi1rjYBy1BEraxX2X9r3r1LeC2wG7g9u1
	 DkHaK86P+eUla5N32P8V2rtx3LwkZceLps5C15+KP1vJ6AEaxSA0RwTLLpmN439NC56FA
	 w7QdquNvhw9SZKMnutRW+ynhO21CY97oq5Y0bA+jMDpSa4qrULoZ8IveU1wb2H02ailGE
	 fkgVIwdmUaPbDYdFDK4cnimHpeZK4fg6frQkHSkpGfbcQtuobIuS5lNnMMAme7ni8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ttPYOaMdBn9KEhXgngii4ZgCGpYGCgqyqicJrKdmMEg=;
	b=AQ5t2A6TkCHpjZhBLoMWcv3ILfXhzJCJ7C+cuONaQQxs64pwc6QWtgzRxhnAzM+YLAyE
	 GmM/I5lavbhMbFqGZfc0skr0+qFNpcuoUvPHtymZTZYu+8Wx6iikyMHm2Onxi7keeM578
	 eySEhSdSxT7+JrYJOWUZMH0LbPuqZjhvsrbrePYy334NZu2/rPhC0Z+S1KKe0ImbMKiZ8
	 Y6oj8TQKngIAwjjeF1Uv6G8ArKS+LCuhWf5IARoBCRNqLtH1lOS9hvcf28rKkAgFiT8P/
	 QBWBiSlnW7HDuJjtH/R8jQ09m8LVB2z61z0CqcollU6HaIqBvVgYFXRpLU9hVb/zjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEHcSkUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D99606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEHcSkUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6E71F000C1;
	Mon, 30 Nov 2026 20:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070638;
	bh=ttPYOaMdBn9KEhXgngii4ZgCGpYGCgqyqicJrKdmMEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GEHcSkUgMJ/vvz4l571SfRYoVAIwt/VmEm4n0Dpb10/Cstz3ymJEStFlXDmraHfKY
	 aypRYDava13PMEyd3PR71Me+8dvjICAePE0d/lj4FaA8+hzHny8bGPH8z3TVEE9D3w
	 dhLv2u1I3TOzY/JUZx53xQLmMzC1kS6hnob3lGoUS2PwbXKB/ZdhGgJQEFB62dpNHJ
	 GHyZg2JvfkrSLLh8ySFdltjaYsaDzcugORcLxipLWiLsSxz6Mlq1ZLkXqebNUJSmig
	 g+MWcetcIkUJw5jeTHeMvsdcl1u1TDYTuAcNKGfFD1fWrAQB3RUydhk1vz8QQpy2t3
	 y2Ek3PpLJU+iQ==
Message-ID: <sashiko-outbox-241958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: sc8180x: add IMEM and IPA
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130-sc8180x-dts-ipa-v3-2-141ff9b0d2ef@gmail.com>
References: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
 <20261130-sc8180x-dts-ipa-v3-2-141ff9b0d2ef@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 20:30:37 +0000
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
- [Low] arm64: dts: qcom: sc8180x: oversized ipa-shared reg region in
  ipa@1e40000
--

commit 639caa6789a911227c428e0f6f437f7888faa8a0
Author: Robert Ijtsma <robertijtsma@gmail.com>

arm64: dts: qcom: sc8180x: add IMEM and IPA nodes

This commit adds the on-chip IMEM SRAM node with the IPA modem-tables
region and the disabled IPA v4.1 node to sc8180x.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d1..0189b9d7d8a80 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2253,6 +2253,51 @@ ufs_mem_phy: phy-wrapper@1d87000 {
>  			status =3D "disabled";
>  		};
> =20
> +		ipa: ipa@1e40000 {
> +			compatible =3D "qcom,sc8180x-ipa";

[Severity: Medium]
Is qcom,sc8180x-ipa missing from
Documentation/devicetree/bindings/net/qcom,ipa.yaml and from ipa_match[] in
drivers/net/ipa/ipa_main.c?

Without the binding entry and driver match data, dtbs_check reports an
undocumented compatible string on SC8180X devicetrees and enabling this node
in a board devicetree cannot bind to the IPA driver.

> +			reg =3D <0x0 0x01e40000 0x0 0x7000>,
> +			      <0x0 0x01e47000 0x0 0x19000>,
> +			      <0x0 0x01e04000 0x0 0x28000>;
> +			reg-names =3D "ipa-reg",
> +				    "ipa-shared",
> +				    "gsi";

[Severity: Low]
Should the ipa-shared region size be 0x2000 instead of 0x19000?

0x19000 covers the entire remainder of the 0x20000 IPA wrapper aperture
after ipa-reg rather than just the shared SRAM block (which is 0x2000 on
adjacent IPA v3.5.1 and v4.2 SoCs where ipa-shared starts at offset
0x7000).  ipa_mem_init() remaps the full resource with MEMREMAP_WC, and
ipa_mem_config() will log a "limiting IPA memory size" warning when the DT
resource exceeds the size reported by the hardware SHARED_MEM_SIZE
register.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-sc8180x-dt=
s-ipa-v3-0-141ff9b0d2ef@gmail.com?part=3D2
