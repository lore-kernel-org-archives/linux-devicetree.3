Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955100;
	b=zZKZCb99DGEgx2zZ0WBQJRsTd9WuZcgOUGbseVwLD3nlzpn8d+m/heEzBy/dzsZI8LQI
	 QMOhqxXSywbQRecDeSNBDal/hjVA7aLXtuO5J41abnWs8SR+f+rMw7wuZyar+AgTVBeSZ
	 5gprz4wVqiduZ2UYllEB9Vyidk3vDNOpU8zctbbEdVPp8xW65Oq4UXBTblQS2r0+paUzP
	 Q8h0aXANaacig96AKslbff/HBPrBSzJwbdPWMk0cGJvJGFHiTLFaeR+pNnUQudwZf7zn0
	 tjC+dee7cQKNFjHMcd/QpeAb7ChH7Pq2OoTA9N1YS2fKgV2CR/bmJ6Pnd+S0cDWsUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pUzsbXShHQj86Mdbk0iQuD1XgRyWrvIwtuigvlOlRLA=;
	b=oqwOPyobpgSoRGgwe9/kZNUFMtaCcxynModKlYRIE6lufMJyHL2Vev24McUpZ9zneepx
	 X0pCdmbiLJUOAduzDD1zidfyp2wP1WAuAEo/XB6t/+GLv76yyaCREp4qudeFxs+6xdnI+
	 JFsArqMVFaHn9/r0uZpaq5i3Wz4ZvIc9bprqmT0PyuT5Gm4TIKunfX4ycwpWu/b+K7oxt
	 YRcaE6YG7pJFDvWSVGml8MxrGdFeaxZ3N6z04aheMiSdt1qTFHlC+dfIV0XCbJal8F5Y2
	 ZLVIQyJed/2tGP3FfpKGAbmGtuZL1Z5MaSrpsh8Domih2UNwO07tm3CEJGgwPb6pEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSTNdSCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F5C606A31A;
	Tue, 22 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSTNdSCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A93A1F000D9;
	Tue, 22 Dec 2026 15:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955099;
	bh=pUzsbXShHQj86Mdbk0iQuD1XgRyWrvIwtuigvlOlRLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSTNdSCSfu/VhVf3E+K2gZxOWIlDbmrpd6eF8wSM1UyDVpipJpCWLpYY5d9hVG2L/
	 f0IJdJufCGy39RkOPLJPJ2JENbQyyqHXp3VKk9TVRysF1lEQPib59vooddgCRzzzgh
	 MKF0K9xw62JFBxqinsbcIDDACbu166iJSjEWDzytXm0wy1J+pr5gxd8PVCu7J7mv1j
	 oUV7XYRK3Qmmen+6U/51OBAm/pJEKyQq7+wjOEngc/geBgTx06ZlFqPywsAuedDLWQ
	 jcOT8y20kUaQIbXD++4jbBtoHxRTvnLezp6+cZkMKsLWppRLJVzP8RcC/LsFPG9dMU
	 qwsIKaNoELIgw==
Message-ID: <sashiko-outbox-284565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 6/8] arm64: dts: qcom: agatti: Add OPE node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
 <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 15:58:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: agatti: duplicate OPE SMMU stream IDs in
  camss and isp_ope
--

commit c076f44ba50bb6fdc7038bb505ca37a8a8d02153
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

arm64: dts: qcom: agatti: Add OPE node

This commit adds the Offline Processing Engine (OPE) device tree node to
agatti.dtsi, leaving it enabled by default for all Agatti boards.

> diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/q=
com/agatti.dtsi
> index 5c45a644b2709..35301002ab30e 100644
> --- a/arch/arm64/boot/dts/qcom/agatti.dtsi
> +++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
> @@ -2061,6 +2061,82 @@ port@1 {
>  			};
>  		};
> =20
> +		isp_ope: isp@5c42000 {
> +			compatible =3D "qcom,qcm2290-camss-ope";

[ ... ]

> +			iommus =3D <&apps_smmu 0x820 0x0>,
> +				 <&apps_smmu 0x840 0x0>;

[Severity: Medium]
Should the sibling camss node in agatti.dtsi drop apps_smmu stream IDs 0x820
and 0x840 now that isp_ope claims them?

Right above isp_ope, camss still lists 0x820 and 0x840 alongside 0x400 and
0x800.  On boards that enable camss alongside the default-enabled isp_ope
(such as QRB2210 RB1 with qrb2210-rb1-vision-mezzanine.dtso), both nodes
share those stream IDs.

Because of the overlap, arm_smmu_device_group() merges camss and isp_ope in=
to
one iommu_group and IOVA domain, breaking DMA isolation between them.  If
isp_ope probes first, arm_smmu_device_group() also returns early without
setting smmu->s2crs[idx].group for camss's 0x400 and 0x800 stream IDs.

The qcom,qcm2290-camss binding already allows reducing camss to the VFE-only
stream ID (<&apps_smmu 0x400 0x0>), as done in shikra.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camss-isp-=
ope-v15-0-ad8c9aa52cef@oss.qualcomm.com?part=3D6
