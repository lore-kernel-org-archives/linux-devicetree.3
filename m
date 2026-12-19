Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655635;
	b=pmyWfhogphFj5dKmTo00kY5JvSgYQHEOsbLyrtLcZM+PGGC2LwZYAgYF59DRxlEpYh0C
	 mFpzPyhb879g7Eb7mxiSXXjFdlnuub/9LPJEuaD4JjJGZ9SvwuuTMPTpcDEjrPNxK8Szd
	 qiFczNA9i9zU2rH53XmLGRN82EKtoAslcRao8mPbsFwfN6zNHEVWl9S26GfKSMFmt7K10
	 ovegl9b+t0Po3nrjcFAWyOQ5dgXT8eOW1ZwJz9arMnHepLln1Ht51syZmUJUDBNhq2AII
	 l8OznkUi+2bJiH58/BxIM60pBYdN0VU5xQ7lFxBBElj3KjpmdFncATdDn1Ne3IbkRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cILMtYonvYNkU8XlYZQeBwf0ZJ5+OCuSQLh6LzfYo6g=;
	b=UAwP3SAir1rvUYU67ETOuAmw3ghBuIaCns8SVzNv5UiZQv5VXqq0r1pi6pBpFYblzD23
	 RVplAdKD78yi5so8k2R41YJZ1ufnQrHVRyQEPk2tiAqR9+LK07ISiE12cUOiyevTNhNqK
	 SCOE60fyBHj/MVboOKoGfDNmKia6uiNNqxuvkOXUQ4UCb+DoVcIIPFPmZ6+WM0nGOVgGY
	 WUC0f1N43BXaQQKz3ZVJ2+rCGz4RF3qAj+f/phGO3U2rIUsJWFrLLes17qjnH5fp/3g6N
	 WZKNk65CUSpcXNDkcdQnECZK5DKEzmddM9K51Y95vTB2wza6TdWDgtPFgrkDT6dQp2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfYwFUco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4E1606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfYwFUco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F124B1F000D9;
	Sat, 19 Dec 2026 04:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655635;
	bh=cILMtYonvYNkU8XlYZQeBwf0ZJ5+OCuSQLh6LzfYo6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BfYwFUcoOrqzTJ2nIncOZuzBrH/yX3G2wC0N2bm4f+2OynA8A+AnsnOohnZTYamHO
	 xe6l/PoYmuA1gHQQuF/lwF35FM3x6DGEupqsbEvCEO3d3jLkbVCBvN6eDNqUp4hibY
	 20GnSgMSLuQNcIbsYS/EcRHy7tf6I71AMIh50XaOZQBIuxkEIwCp5EcLq9jjwcDUVp
	 TTtFeJB2UFMcfyu5HxWHLf7jbnKeVu/u9AtJftn8D6BUBuZ5UOsiY8IOe1eJjKOGul
	 2pM5/kHJGFHEzBRQL+m24jG6wTqqJENbxLAWuRxOpTdonAX+0aeWdYt8fZldlhFj2P
	 jRL9jiKsLCadw==
Message-ID: <sashiko-outbox-279004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 12/12] arm64: dts: qcom: ipq5210: Add random number
 generator node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-12-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-12-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:47:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: undocumented qcom,ipq5210-trng compatible in
  ipq5210.dtsi
--

commit 9a247d145e34047576717a4db12c6fea60862a5e
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Add random number generator node

This commit adds the rng@4c3000 device node to the Qualcomm IPQ5210 SoC
devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index 4561a790ff848..b7d117547caf9 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -403,6 +403,13 @@ tsens: thermal-sensor@4a9000 {
>  			#qcom,sensors =3D <5>;
>  		};
> =20
> +		rng: rng@4c3000 {
> +			compatible =3D "qcom,ipq5210-trng", "qcom,trng";

[Severity: Low]
Is a companion binding update missing for qcom,ipq5210-trng?

Documentation/devicetree/bindings/crypto/qcom,prng.yaml does not list
qcom,ipq5210-trng in its compatible enum, so make dtbs_check fails
validation on IPQ5210 DTBs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D12
