Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796286;
	b=AZ1bKOeHD6+VjB8w0qpb78Qgo3+wJClWq+pLiBv2VNjBWdQ9nG9ZTDUiSHva67Aj2hmY
	 3ccsJmdiyV/Q7/3/9iFsNmT+ROXGTUrFUB0EU3oo7Bs6go5fQN1FOuRtrhlGE0m4s2J3i
	 xhF5k/aOiMTR2F/WQSSUBVHqHlsPLBEdMZv6PpR1bmUWTC7OlwDNfZHmqsJguqj77HZsg
	 nGLNpj+Sd54yY6t3/If1PGTPq9KgkJHpeKB5T6ya6ej1pBadE3w4Tvdwa94/xMszaX6Bl
	 niKtSf/3fkYBlxthrQGvg1kRSXrHer1Q3N8Zi6RzAr980AA0y9oKVar8WupTFf/82+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F7JbHb9Q3dfTTpUyqgVADfouP9Ef3ua5owCyTeT3fe0=;
	b=VXC3pZbobXTir/KF8dRnmbuI8Sj8zrxjaPMyZu5vibB2fx3uW0bXvdrTaPpF5rMHX31Q
	 VhKMxEXZwNbw79RkwwauwRf1esQ66RQ3Egt+5FX+2XPrKaqn0wXSzvFV5HrYDtJ/vG8YL
	 T6QTLtb2u+YfxKmSEUttonVwPp6xTB1wjc9xEMIUsdYpgrho25qxZTR4R44Tl5+VvOCeF
	 Hrp7yX0N52R+3X/XupQvI4D1zdxN6DDlNHKo4ihmLJZNf0XYzm8MpuTFH6NJCHK2LKrQ1
	 Z8qr4yqMkjIzmu5wDIi/QaVpvonlbDDyXsbiRnxmeh6Ft6uEAjs43iX/fTQsShZDm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6wdNL3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B87606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6wdNL3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95D651F0092B;
	Wed,  9 Dec 2026 06:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796285;
	bh=F7JbHb9Q3dfTTpUyqgVADfouP9Ef3ua5owCyTeT3fe0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6wdNL3h6JXWlqgNg+muCRrjuWZ9nsXELJjAxUlREdVLT4W1SpSfF0K+DvVg74Ud6
	 K1kj9kqH8I/Gzw/IHc1W0IyZ5haXD9HDZe6VS2o44ApLWQIQauhHQl26JSnnxMQm1d
	 daZD4I+uo1R1LL7unSnCys2viP37JtS3Yiw5y8jEyowVXVm/fDwrMEmZ9drMo6SXJC
	 eI+u/3UM7YaFfAuuFQz+6xojgXtqdvROsS1w6DAFhe2OBsV/pMvlwD0PX+Rj3GJ/GN
	 k2SQEtlaU11IRTxVpI3w+s2OJcKh8YEA2yeZurgeEF6oAgL8g4vYcR+SB7HYzYBRAP
	 7nDsru5UPiSTw==
Message-ID: <sashiko-outbox-258090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 06:04:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: kaanapali-mtp: wrong CAM_CC_TITAN_TOP_GDSC
  domain on i2c9
- [Medium] arm64: dts: qcom: kaanapali-mtp: overlay endpoint collision
  breaks apply
- [Low] arm64: dts: qcom: kaanapali-mtp: stale non-bidirectional
  endpoint on i2c9
--

commit 8e49089ed5d21689840d8b84e426c9d71cbae53d
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera enablement to base dts

This commit adds the S5KJN5 camera sensor, CAMSS, and CSIPHY2 nodes to
kaanapali-mtp.dts using QUPv3 i2c9, and disables i2c9 in the existing
kaanapali-mtp-camera-s5kjn5.dtso CCI overlay.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/=
arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> index d0e39855e0e62..6daad8df5b5f3 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>  		remote-endpoint =3D <&camss_csiphy2_inep>;
>  	};
>  };
> +
> +&i2c9 {
> +	status =3D "disabled";
> +};

[Severity: Low]
Does disabling &i2c9 leave i2c9/camera@10/port/endpoint with a stale
one-way remote-endpoint in the merged DTB?

When this overlay redirects csiphy2_in_ep to cci0_i2c1/camera@10,
i2c9/camera@10/port/endpoint still points to csiphy2_in_ep, which breaks
the bidirectional OF graph check in dtc's check_graph_endpoint() because
it inspects endpoints regardless of parent node status.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot=
/dts/qcom/kaanapali-mtp.dts
> index c70cd39bcb75d..b57ef0fce31d5 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts

[ ... ]

> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>  	};
>  };
> =20
> +&camss {
> +	status =3D "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_inep: endpoint {
> +		data-lanes =3D <1 2 3 4>;
> +		remote-endpoint =3D <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&csiphy2 {
> +	vdda-0p9-supply =3D <&vreg_l3d_0p8>;
> +	vdda-1p2-supply =3D <&vreg_l1d_1p2>;
> +
> +	status =3D "okay";
> +};
> +
> +&csiphy2_in_port {
> +	csiphy2_in_ep: endpoint {
> +		bus-type =3D <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		clock-lanes =3D <0>;
> +		data-lanes =3D <1 2 3 4>;
> +		remote-endpoint =3D <&s5kjn5_out_ep>;
> +	};
> +};
> +
> +&csiphy2_out_port {
> +	csiphy2_out_ep: endpoint {
> +		remote-endpoint =3D <&camss_csiphy2_inep>;
> +	};
> +};

[Severity: Medium]
Will duplicating these endpoint nodes in kaanapali-mtp.dts break runtime
application of kaanapali-mtp-camera-s5kjn5.dtbo?

Because kaanapali-mtp-camera-s5kjn5.dtso still defines camss_csiphy2_inep,
csiphy2_in_ep, and csiphy2_out_ep with local remote-endpoint references,
both the base DTB and the overlay assign non-zero phandles to them.

At runtime, of_overlay_fdt_apply() fails with -EINVAL in
add_changeset_node() on the phandle collision, and
add_changeset_property() also rejects duplicate /__symbols__ entries if
the overlay is built with -@.

Dropping the duplicated camss and csiphy2 fragments from the overlay,
targeting &csiphy2_in_ep directly, and using a distinct label for the CCI
sensor endpoint would avoid the collision.

[ ... ]

> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>  	firmware-name =3D "qcom/kaanapali/gen80200_zap.mbn";
>  };
> =20
> +&i2c9 {
> +	clock-frequency =3D <100000>;
> +	power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +	status =3D "okay";

[Severity: Medium]
Should CAM_CC_TITAN_TOP_GDSC be attached to &i2c9 here?

In kaanapali.dtsi, i2c9 is a standard GCC-clocked QUPv3 serial engine
outside the Titan camera subsystem, so attaching CAM_CC_TITAN_TOP_GDSC in
the board DTS couples i2c9 probe to camcc and causes indefinite probe
deferral if camcc is disabled or unavailable.

Because geni_i2c_probe() uses 250 ms runtime autosuspend, this also
toggles CAM_CC_TITAN_TOP_GDSC and its parent RPMHPD domains on every I2C
transfer.  It cannot keep the GDSC on across sensor power-on or streaming
either, as s5kjn5_probe() powers on the sensor before any I2C transfer.

If this property is removed, the qcom,kaanapali-camcc.h include added
earlier in this file is also no longer needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-knp-camss-=
v1-1-7b7eef66e77f@oss.qualcomm.com?part=3D1
