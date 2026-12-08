Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721505;
	b=AtmrS8a7ueINR8VyPUph7Py8Gv5RX7lNbrt57Eqe2iSnAGUIHxeB5exkITdviVRVZENL
	 Cl19IOPohQcgLLzydUQNv9brpHjatO/Dqz7p1gotX89YEF9N0I0jJxDZeBd7Rbgubc9iZ
	 zXjNrDGZ/Kv8SEYlSXWOPCutkYIXAHbamfxXnUeEmqXkMDsqGdcQBKATWfutpaPd8Ww0v
	 bGz234/nPeF6q/mfoOJ/zE9hvvTA176xPBZsqE9qnl6ADSYEIUBBWnT78nPd+OcsTfMp4
	 1v0o/tSGtye24KzSrWnUvf0GoBDod7xDJ/rDJQDn+/w/tR1j3P9JEW2iHFj0Bbhq1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k78U9zLYyYgncs8VJCn9ewnCSgMO9kwk6tk8Tnncdp0=;
	b=uYhHsZEuaKFgS+kaFIHH6vfzK3Az5K9K7bdhKpVBZk4JXpXsXN6l/e9B/8Ue3gsqjAsI
	 Z0WoFB05xUdzhLqXOCvJ1aSZPCI3AQ07Lb2jxi54thAmr6GAxgnxKQpK/PYUr6+G2T8/1
	 2ht2TZqw2emXQhUg1f1B0/6+iOKv1QSo9ZASD0h4QNMVjj7CUJ98YGttCfX3+E7s+Oq4f
	 HoEYxTieg7ccEkyj5MdFoHzFHxpC+iHhfow1G96OuGJLU66R+3j72ccLYUYLdssYADAra
	 Fi4eBo2B4m72Bz+wS+S22ZAx9TX1gxrUUTr82+BWDIk+feCsH2D0ipTurd/qeCJnc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjzQlEN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4F8606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjzQlEN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B141F0092B;
	Tue,  8 Dec 2026 09:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721504;
	bh=k78U9zLYyYgncs8VJCn9ewnCSgMO9kwk6tk8Tnncdp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AjzQlEN9ne6mWNwSX6EHhtD8gNtuy1aF0DXBLcvmMiEAFnyf2zstDLfht16QhrLmb
	 W4xGEmb0XCWF1LFk018C+visx9f1Dndk8DaDwEpuNBwlIgXL1Akkpwadcs0f1lGxJP
	 5TRrC3BhGG5hOdEDFrognIwsy1N9xQcmvGMo915EdCtvT+P2/bhEn+TOKfS5IXsBkW
	 fa3afCb6ZLO4yr569y+cmw4FIytXGHlgPrJ+lj0S04NI3cg3ceWCHbb7HCjcDi1Xzf
	 ZDaX7UFcZji63Xk0FEhgqmwMOoP5P1T17seepOLDLQiSDZaubZYCG9A8aPejU5m8A7
	 akx2UeA5PxxGQ==
Message-ID: <sashiko-outbox-256065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] arm64: dts: qcom: glymur: Add CAMSS and CSIPHY
 nodes for Glymur
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-glymur_camss_dts-v3-1-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-1-29cfeb218683@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 09:18:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: glymur: root opp-table nodes not
  alphabetically sorted
--

commit ebe7e97c038767b31341920fb0f2444deee78e0a
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add CAMSS and CSIPHY nodes for Glymur

This commit adds the CAMSS, CSIPHY (csiphy0, csiphy1, csiphy4), and
associated CSIPHY OPP table nodes to glymur.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..47c3edce4b813 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -772,6 +772,50 @@ soccp_smp2p_in: slave-kernel {
>  		};
>  	};
> =20
> +	csiphy_mxa_opp_table: opp-table-mxa {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz =3D /bits/ 64 <300000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz =3D /bits/ 64 <400000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz =3D /bits/ 64 <480000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +	};
> +
> +	csiphy_mxc_opp_table: opp-table-mxc {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz =3D /bits/ 64 <300000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz =3D /bits/ 64 <400000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz =3D /bits/ 64 <480000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +	};
> +
>  	soc: soc@0 {
>  		compatible =3D "simple-bus";
>  		#address-cells =3D <2>;

[Severity: Low]
As reported by Konrad Dybcio on v1 [1], should opp-table-mxa and
opp-table-mxc be sorted alphabetically among the root nodes?

Per Documentation/devicetree/bindings/dts-coding-style.rst, nodes without
unit addresses are ordered alpha-numerically by node name, which places
these two nodes between interconnect-1 and pmu rather than after
smp2p-soccp.

[1] https://lore.kernel.org/r/1e303381-9f3f-481d-bd4b-9424942b5932@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-glymur_cam=
ss_dts-v3-0-29cfeb218683@oss.qualcomm.com?part=3D1
