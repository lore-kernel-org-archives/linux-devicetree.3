Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025278;
	b=oBIciKtE157a8HlxVXo12u75NGhmmpWQ29RUcbLjGdMEzV7IKbsK/wDvppu029HAdf1d
	 82+CAImk6jJtGLJswfX1QHnK9BYYLtrU3JYRVDX/VSuaDaQZPc6DM1XiK8xXstnR4OfuQ
	 z4Ei22yEujqL1Cct+2jNfhh4ZIBauyhMqCl1ErBuBIaB5O7JeOC+quEyVfU1QTNKDSj6g
	 hqjvur99tWC1oZ/sbVn49l5TYXx1dzst5LEGXXH9/CTu9/P0GdDP+EChTHNSS/xJ6NIv4
	 7TjViluc3Wou8lTKxL6U+cVpAmb3f+vEIvwnvQBZx9zeNU1zym+QWeeoj8BB1Ckx2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aFlOr+XA06bbgD/vbMpczz+ruQ71SRt0OqcDniyrv7o=;
	b=mYNWGqnrP97FKJ/V8HLFN6Cm4FIqsqL2pPvLN7lvu/dsHunzjlJ7y32b2w0wWrJJJafY
	 G1UnLHTtI8GEqRLu6cQclvLJURMGaNCBAHINxEvilQCl+3cQJulImkDiu8VBuLP7vdf3a
	 dr6cKhazAYLITAJPc5kLKHrfA/NUfPzRKXHy5+9BUQlrJMR2XnR3/KlhIyTL4WjLIkAmg
	 cz6kJw19KIQEaYKGcPFlAToWZnDPb3h1LWJqw6lIbOtVxVVujX8cFcrrM2OMZRHaYEoej
	 opO6I3C084IootDGHCI0UsEP0Qk22CGJ1v/SU8tHF452b6ZriljdgqLuoarNa6WC7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiWPmnwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66838606A31A;
	Wed, 23 Dec 2026 11:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiWPmnwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1291F000D9;
	Wed, 23 Dec 2026 11:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025278;
	bh=aFlOr+XA06bbgD/vbMpczz+ruQ71SRt0OqcDniyrv7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiWPmnwc1FPsFw++GTUaLERTLxk6pAsZceNQ2Ep1oM8rAr5iVh1hjAHjs6xdJZG+J
	 mfiU8J/TM2fGSa1ulJjb1lDvfSxPv7oQi9cru+I08zE5pp6qrRDek/hoGtusfJ1Nig
	 Vj5jiY7ISCMWpEKNyIQ9zxEPQCMBDDRjYsPnBqaTaSzBfYPfMYd/8XK5sWZQGSvRki
	 A0fO1Bqz7AwOOOZ2l/XMhUOw6CQJKcAWr5bbzgqtlYKUoeU1677/RNlXONWGxdgRve
	 vgl3My1pRDB867gG+YJ+pKOlEDllL+RjWU10Jy7wRjXaLhAUySjFinuH9OXcoFO/8C
	 KaRrHLNxz//bA==
Message-ID: <sashiko-outbox-285982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: msm8937: add Venus video codec
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-b4-msm8937-venus-v2-4-f29e4eb6e7ec@proton.me>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <20261223-b4-msm8937-venus-v2-4-f29e4eb6e7ec@proton.me>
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
Date: Wed, 23 Dec 2026 11:27:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: venus: core_power_v1() drops VDDCX vote early, skips on
  resume
--

commit c4fa46faa6b96a74fe37e68cef33cdf62b10e61e
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add Venus video codec node

This commit adds the Venus video codec node and its OPP table to
msm8937.dtsi and switches the Venus IOMMU context bank from
qcom,msm-iommu-v1-ns to qcom,msm-iommu-v1-sec.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..02dbc2d00358b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -1363,6 +1363,54 @@ adreno_smmu: iommu@1c40000 {
>  			power-domains =3D <&gcc MSM8937_OXILI_CX_GDSC>;
>  		};
> =20
> +		venus: video-codec@1d00000 {
> +			compatible =3D "qcom,msm8937-venus";
> +			reg =3D <0x01d00000 0xff000>;
> +			clocks =3D <&gcc GCC_VENUS0_VCODEC0_CLK>,
> +				 <&gcc GCC_VENUS0_AHB_CLK>,
> +				 <&gcc GCC_VENUS0_AXI_CLK>,
> +				 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
> +			clock-names =3D "core", "iface", "bus", "vcodec0_core";
> +			interrupts =3D <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
> +			power-domains =3D <&gcc VENUS_GDSC>,
> +					<&gcc VENUS_CORE0_GDSC>,
> +					<&rpmpd RPMPD_VDDCX>;
> +			power-domain-names =3D "venus", "vcodec0", "cx";
> +			iommus =3D <&apps_iommu 0x16>;
> +			memory-region =3D <&venus_mem>;
> +			operating-points-v2 =3D <&venus_opp_table>;

[Severity: High]
Can wiring RPMPD_VDDCX and venus_opp_table here leave Venus undervolted
across runtime suspend and resume?

MSM8937 uses HFI v3 and core_power_v1(), which drops the OPP vote before
disabling clocks on power-off (added in commit "media: venus: pm_helpers:
support OPP pmdomain on v1/v3 and guard v3 power control"):

drivers/media/platform/qcom/venus/pm_helpers.c:core_power_v1() {
    ...
	} else {
		/* Drop the performance state vote */
		if (core->opp_pmdomain)
			dev_pm_opp_set_rate(core->dev, 0);

		if (core->res->vcodec_pmdomains) {
			vcodec_domains_set_hw(core, false);
			vcodec_clks_disable(core, core->vcodec_clks);
		}
		core_clks_disable(core);
		vcodec_domains_disable(core);
	}
}

Calling dev_pm_opp_set_rate(core->dev, 0) clears the RPMPD_VDDCX vote
while the Venus clocks are still running at up to 360 MHz.  On resume,
core_power_v1() re-enables the domains and clocks without restoring an
OPP vote, and core_clks_enable() leaves the HFI v3 clock rate unchanged.

venus_runtime_resume() then calls hfi_core_resume() with a zero
RPMPD_VDDCX vote until load_scale_v1() runs at stream start, risking
hardware hangs or firmware crashes once rpmpd sync_state completes.

Dropping the OPP vote after disabling clocks and restoring an OPP rate
before enabling them would keep the rail voltage in sync with the clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-msm8937=
-venus-v2-0-f29e4eb6e7ec@proton.me?part=3D4
