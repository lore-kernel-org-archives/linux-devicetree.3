Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621556;
	b=W+I2JK9cEX2sLbhNgS00hthHsggGo+zoKFHCMfPJiwLe2/zwisNFENBrM3VYyETe2s9g
	 NaYzDU5m0NMqVfW6UvhkYJlywv9tkdQ7BFDUFXLqy+8VygwVIS9VuMIl0kMkjEnbS/UG5
	 JHwU37bgR5Vw1opZmwxr1e6yn3KptomyT9jIvaj/qRTpH3VgkwBEfBgNoQ3FJ+PkVo1oz
	 5dhgdbLUMrmceeZH2tyf+/9VU5YGfy/1kbd1WyZ1nh1kDw6vfphxnpO6nI4NXd0YNLiFa
	 rnvPkJaOj7ovT9hxv1yxu/0Z/dPGlYLotua1bTWHsr4lSAPySFwVrIVYYKIFSXbkpOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Oj4qngPxMA7ywLGPieuXBYgmPwToIpXLR0bUehSzkHs=;
	b=D3meKzF13KBnB0TbBHwSfgJylkfyBSX69nOsfPi8rTtIOGRnWOkkvW516vRf11s5bJ4F
	 Z4H0ToDxoA7FwqY403StZIYQ+Jw4MKIlbnF/onRehQrJbf6eClh0VmPtrdldQ84oZMFXv
	 8zHjDbM8Twn2g2hzVSUFslV9hFuKeo7pr7pnq1mehs36dfkWvhC83yrNIeXpp6vjzTBD1
	 vUHL//HMjNuzTZomftWO1lXI3jQjLKasIq0fy7LuMuBNKwDZfPbC3efanwl+Jx23EwO3v
	 IvAVzCJQ4CWGFAX6Y+FLC6g7sq7hb4O60W3b4jWqlFofFeJ3smdle9Dt363620o4pqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RFITb/wv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFB5606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFITb/wv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C86E1F00936;
	Mon,  7 Dec 2026 05:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621555;
	bh=Oj4qngPxMA7ywLGPieuXBYgmPwToIpXLR0bUehSzkHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RFITb/wvJbY753wy4Sp7/d8S8MBO9kN57o2tNLpUGwH/9NulivUd35ujOUGT8Bl1u
	 x2NTCOEMge8rW6kNrWgyoxK1i9MQXSNhxefuQ3/RfrtmZ6zZroXM9tMuxyyW9H04Vt
	 M6dwdQXWVwWPG3dcxYu1jljN8pwfKIhQEy1/A+ylEl7FawzG5r7xrMfe5Hqhk2ykla
	 N0Bed8gwuDsHvYUNnMGC8xFh3bWT/Bh4nwogX4ojGliU3k38O1fxFpFCmSsuUQpYEu
	 owfqtwg3mplXs1ZSqxAOM9s9T8Uq4nMe48ofH/6JPRqkcQ8MR4Zes5E7dBNelU7bYA
	 EHbdPrG0pm+Qw==
Message-ID: <sashiko-outbox-253366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:32:33 +0000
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
- [Medium] arm64: dts: qcom: eliza: mdss_hdmi_opp_table caps HDMI modes
  at 300 MHz
- [Low] arm64: dts: qcom: eliza: misnamed dpu_intf4_out label for
  INTF_11 HDMI
--

commit 2018c36248afd5c5402a7884f9c72af46e52ccb1
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY

This commit adds the HDMI controller and HDMI PHY device nodes to
eliza.dtsi, connects the DPU output endpoint to the HDMI input, and
wires the HDMI PHY clock to dispcc.

> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qc=
om/eliza.dtsi
> index 4a125ef386c02..289212c01c017 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
>  							remote-endpoint =3D <&mdss_dp0_in>;
>  						};
>  					};
> -					/* TODO: HDMI */
> +
> +					port@3 {
> +						reg =3D <3>;
> +
> +						dpu_intf4_out: endpoint {
> +							remote-endpoint =3D <&mdss_hdmi_in>;
> +						};
> +					};

[Severity: Low]
Should this label be dpu_intf11_out instead of dpu_intf4_out?

In drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h, eliza_intf[]
has no INTF_4 and maps INTF_HDMI to INTF_11, while the sibling mdss_mdp
output endpoints (dpu_intf1_out, dpu_intf2_out, dpu_intf0_out) follow
the hardware INTF_<N> numbering.

This does not affect runtime binding, since the driver matches by
phandle and INTF_HDMI, but it misidentifies the hardware interface
block.

[ ... ]

> +				mdss_hdmi_opp_table: opp-table {
> +					compatible =3D "operating-points-v2";
> +
> +					opp-150000000 {
> +						opp-hz =3D /bits/ 64 <150000000>;
> +						required-opps =3D <&rpmhpd_opp_low_svs_d1>;
> +					};
> +
> +					opp-300000000 {
> +						opp-hz =3D /bits/ 64 <300000000>;
> +						required-opps =3D <&rpmhpd_opp_svs>;
> +					};
> +				};

[Severity: Medium]
Does capping mdss_hdmi_opp_table at 300 MHz block all HDMI modes above
300 MHz, including 4K@60Hz at 594 MHz?

msm_hdmi_dev_probe() binds this OPP table to the extp clock
(DISP_CC_MDSS_HDMI_PCLK_CLK).  msm_hdmi_bridge_tmds_char_rate_valid()
validates the full TMDS rate up to 600 MHz with
dev_pm_opp_find_freq_ceil() and returns MODE_CLOCK_RANGE on -ERANGE.

msm_hdmi_clk_prepare() also passes the full pixclock to
dev_pm_opp_set_rate() while dividing phy_iface by 2.  In
drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c, HDMI_PLL_MAX_FREQ is 600 MHz
and mpll_lut[] goes up to 594 MHz, making those modes unreachable.

Since 150 MHz and 300 MHz match the divided phy_iface rates
(pixclock / 2), should this table list the full extp rates up to
600 MHz instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D7
