Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337032;
	b=hWsArrqqG2QPcCza4uocCxLOUagcQH3mCxZWhE+5EhAenOtSarRyNoec6IB/0ezv2ngH
	 axWtUMgNjwOPmE+GeJcSdQwuzzfTGQ4snPwLl8Nnz+6JYWZKpB602xF9WvpMzhKGrHmk9
	 02tEFnDPe0uzD3tpzeLkIBhFUldGgdHfXcjvCCrARuETPdonXkMJZ4rSL10Vlhkt6Xo2n
	 mQmojWahgEAMiGoYGEO1K+LJOod4dk5OP48KrRUGnrO/dCBS7cAQK6KaQSitq2l5GD+Yp
	 oD61c7WNdlILVLlT9U/Y6uDzit0euH6BgD86VTAyRec62XIZeLPJAli7Sayx2j0WCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0cARmMm7/x2y3Vbo+88Kc3soEyWR5naMyWiMm4AgBGw=;
	b=TOyGvb/jIsNwByPfhLVn3YSfV1G93Q4PNGLArAayMqKNkCHEgm9Hk/Js7gJezfGYgMYS
	 SeC3bvQWwUH919M2Xi2Jn4t6l93kO1FmxOjr1UyV38x6GKB4FJULkjnZBNsOxfn1hcgTC
	 yUoC+zzT8OldxwAUWFMduTLhXfPI/O/gqXSLisRkSKlDUs7I/326i+sLiJCTbYQ4QSDax
	 m8pBlINZdPbtElWYo/d1QrHdJo6waZWzfsUV7mvbEImtURnNuMYRcVJeszPKgzmEt9dky
	 Ake0ju1tFMTXBig4GKpiYU5z6vcYObVVt2OZXGH1lX8ftXemNlwICpmExbY89UAOX7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs3ypNmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs3ypNmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C6E1F00936;
	Tue, 15 Dec 2026 12:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337032;
	bh=0cARmMm7/x2y3Vbo+88Kc3soEyWR5naMyWiMm4AgBGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zs3ypNmFmdSFDTMVG35ZUC6WB26axCp7JjuOhQt9LVUzfEtQKU748U8QFCTKNMuZE
	 xLnj2BPGB8zWC4mb6I4fFYTo/LXju0LH9EKPIwCWFU8qJhrH3bH7HIeNe+Lrr+Xn1L
	 T5ZRA9AkkrVhswnmxvZqmuxQZHzN3C8xhANWzhwOFORob2N+0gQJ4v8QOJx3QpdQbz
	 1ILUBua3tlBH0mNFNTiaWaGnqJAeWsonRVLDreY/NEpXM7hOGQyUdEm51HTda3kjP2
	 ++VP82h1pwbVNneFHolEieDMFguVVK2qe+nFC3KXFPlBmBBwXGVqtl1n9pXWiIOxsk
	 iobvC42pBsMtg==
Message-ID: <sashiko-outbox-270570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for
 Hawi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 12:17:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: hawi: undocumented qcom,hawi-cci compatible in
  CCI nodes
--

commit 94e80909334d959430f4629b19a5c1a0f63a1b1e
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add CCI definitions for Hawi

This commit adds the three Camera Control Interface (CCI) controller nodes
and their corresponding pin control states to the Qualcomm Hawi SoC
devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 7f7b9dd513ba7..e5ab183316a5c 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
> @@ -4051,6 +4051,116 @@ camss_csiphy5_in_port: port@5 {
>  			};
>  		};
> =20
> +		cci0: cci@941b000 {
> +			compatible =3D "qcom,hawi-cci", "qcom,msm8996-cci";
> +			reg =3D <0x0 0x0941b000 0x0 0x1000>;
> +
> +			interrupts =3D <GIC_ESPI 490 IRQ_TYPE_EDGE_RISING>;
> +
> +			clocks =3D <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
> +				 <&camcc CAM_CC_CCI_0_CLK>;
> +			clock-names =3D "ahb",
> +				      "cci";

[Severity: Low]
Is qcom,hawi-cci missing from
Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml?

qcom,hawi-cci is absent from both the compatible enum and the allOf rule for
the two-clock ahb/cci configuration, causing make dtbs_check to fail on cci=
0,
cci1, and cci2.  A dt-bindings patch adding qcom,hawi-cci to both schema
enums is needed before introducing these nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-maili=
-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com?part=3D2
