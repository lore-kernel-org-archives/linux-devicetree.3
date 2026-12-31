Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714528;
	b=MGRalwYu6FBYNbws/UJXUfA+NdI5AXTVnmynRJ6QUxt11bO8vzhXGoU4+9mWx/Plzi+l
	 IquMMSbqae5Gbc0yyv68fedaZ78GInF+ZG7jNUnDVnEClj5YLNTaG+QfjkCmbFGkJPMUa
	 d/MegBEeQAVhtWBrXHZ3EaCYnA2XGs7EasysfMzrgXc79+8BjXV0sKu1/rnHs7Gmbc0Vv
	 johpE2SK37A6Pwg2r+09Ehnuo1TCwt8qPyhF/hOP2SMBkE0O7NodL9lkHUX4QjyRFPJ/E
	 Kxa+MFOy8hVpsSTFhEgA4YrDORWm2gXXO1uS6SwxLL2xZGOWE22fnTvrVJF82uFf7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8as6k5nyF/IlMEkz8WlhZCiPOxhilMJltTv4KNS6bN0=;
	b=COdvzYEarcO/v2oZS3lPwgrQRQTQE2jWcZDvdGuRvhFjl7lH2Kfgzl9OO6DFoTOpx5Yq
	 Enlu9mUcmgSHLOIuE0ak6/TYcFBM3PMcBqZWCEy4uA5Ysk+1cEHQwoVhOlYBCM73jP6FB
	 2Bk9i65Rh053LVaQol9utkxCOKB4r5U9mY3JVgA6yI55ao9JGmgHLSlsicwQlDwmCkgwu
	 mtzbeOtvddpEH6tP6847dhTynrSl88a1rWtQ5tzhVNtCWkK71GH5hVkMsmbkLFIVJQhoq
	 huCHyb848Ftew2XH7gp6/IWk46SWGVkT6XuAEO5e1sclLf9WQER9OeEBSFSZkMIKnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIQU0sxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A058606A31F;
	Thu, 31 Dec 2026 10:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIQU0sxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044841F000DA;
	Thu, 31 Dec 2026 10:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714528;
	bh=8as6k5nyF/IlMEkz8WlhZCiPOxhilMJltTv4KNS6bN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JIQU0sxrkrKKjUCa8FnyxxLNpYxRHLLgnXeCPOaWjaP769kre4D3KN7N2PDTnkd9p
	 s/BEg4X59NL9MHgvJ/S+jmzIQDN8p21jWniZj7NrJqGPzsx0jO/W54Zjwqa+2Dqx9y
	 tTP5pa1Vx5G3O4I3VZgCosx2rsmb6VZT9guWCeSN53t57B+nbQ+YOlRsFAc2D4cLq5
	 3WGQg1DtvI3TO15U9Oya24MzTMeVJRPJ+BQPU5EOwNkJcZRWy0+LQNAjY3QjVFcRzd
	 8v8n2i7Rn1+aXXQXcyYcIGnlohPSRtrNVB/42OH2tTu0NCeIgTw4GKsG4q0jJZisPb
	 BeVoEdro7fxgQ==
Message-ID: <sashiko-outbox-293875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin
 trips
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-thermal_bin-v5-5-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-5-215c58f5d3ec@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:55:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: kodiak: matrix bracketing on 1D
  temperature-bin-millicelsius
- [Low] arm64: dts: qcom: kodiak: thermal-hw-bin conflicts with
  minItems: 2 matrix schema
--

commit 42cb3efc976764b244881f21e3b5b83907643c5e
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

arm64: dts: qcom: kodiak: use thermal hw-bin trips

This commit adds the jtag-id and feat-id qfprom nvmem cells to the kodiak
tsens nodes and adds per-bin passive trip temperatures to the CPU and GPU
thermal zones using temperature-bin-millicelsius and thermal-hw-bin.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 3c68b84ee29e8..9e0b9cb2bddcb 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi

[ ... ]

> @@ -7176,6 +7192,8 @@ cpu0_alert0: trip-point0 {
> =20
>  				cpu0_alert1: trip-point1 {
>  					temperature =3D <95000>;
> +					temperature-bin-millicelsius =3D <95000>, <105000>;

[Severity: Low]
Should temperature-bin-millicelsius use 1D array syntax <95000 105000>
here and in the other 13 updated trip nodes (cpu1_alert1..cpu11_alert1,
gpuss0_alert0, gpuss1_alert0)?

thermal-zones.yaml defines it as a 1D array rather than a uint32-matrix,
and hardware-binning.rst documents <95000 105000>.  Binary DTB flattens
both forms, but dtc -O yaml emits [[95000], [105000]] instead of
[[95000, 105000]].

> +					thermal-hw-bin =3D <0x1>, <0x2>;
>  					hysteresis =3D <2000>;
>  					type =3D "passive";
>  				};

[Severity: Low]
Does thermal-hw-bin =3D <0x1>, <0x2> fail make dtbs_check against the
thermal-zones.yaml schema added by commit "dt-bindings: thermal:
thermal-zones: add hardware-binning trip properties"?

make dtbs_check runs dt-validate on the compiled .dtb, where <> grouping
is lost and <0x1>, <0x2> becomes a flat [1, 2] array.  Because
thermal-hw-bin has variable inner width (minItems: 1, maxItems: 4),
dt-validate decodes [1, 2] as one row [[1, 2]], violating minItems: 2.

Dropping the outer minItems: 2 from thermal-hw-bin in thermal-zones.yaml
(matching opp-supported-hw in opp-v2-base.yaml) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-thermal_bi=
n-v5-0-215c58f5d3ec@oss.qualcomm.com?part=3D5
