Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567106;
	b=HPb+UyhfUYE3En3NaaZoUJVHTx9GrUXVOuZ91yc9z0XfJO0Vkffl/7jeD2XTQL3dJ8uk
	 n3y56XrNC7sd7UFq2iWfkPYDw1mjpZgePFsGqfyY3tmdmg+wTE4BLQCjE2OytlzlZDSfh
	 QsL9dlDWqD3ukyg27V4i6+Srw3ta6dHrZh1j7xdS9RwbTXay46EdkYq+JRYqy6h3gQLNa
	 mGScJaF8O2Lart1g+fmDTxsJ6MS1+GdbJr7WceJdEl9PX+Ksk4SwK9HOq/uVqzNoWrOAj
	 Ywb4kF8/TI3RzMVOjFgG5jpwRUUUDJSc1KXt90qWWDJg1iT8rWJgehPd4F/0A2lY27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fwqqMVzZLUqXErHtDmYDvpc3cJxOVuiLAF1FxLyguVI=;
	b=k9j2LahfnnlR7lZ+jmjsSXmUQUhXu9H54q0AgEgLzZgezyewvE7IsI3rxt9ExqHgthwT
	 shtYqN7RAaC4OKzHhYff2t3nmRwy0kOHWU+I8vD1wfwTgwb4HCo+oclVE2b3Z2iiCzz/A
	 VjzcDnIu1nOVb0Q3vsmZrZVNPFGmSdgMa10WaVynoJ8PLg5uwkprHjB6ti6OoT3oYYwIV
	 whCIbJFK52T7o+/2e36MOMK5B5IdE+t4f03SqWsBY+AQ80RXbPmUFcE52kcmcps4MtmFg
	 LISVgr9kJlFm5aehALuO1eotWwSAuleD5RwVvm+Golp5ngLQygx3II90UTOMaxtXXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SajAT/AZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA5B606A31F;
	Tue, 29 Dec 2026 17:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SajAT/AZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7371F000DA;
	Tue, 29 Dec 2026 17:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567106;
	bh=fwqqMVzZLUqXErHtDmYDvpc3cJxOVuiLAF1FxLyguVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SajAT/AZjHrYc/vSqp19mlkNnR9mq5ZQkFbUamm5uS7bOAK5YncxrDNSkGwNCA7Ae
	 HK34aXs3GXXqTmHFeDHUNgYYLcagLxt/vYIfRtjulm7YEfrDqbjaLXCEGsmcLm09QJ
	 +Sfz4CjPlUbzgTJfXB8Zye4cGo3tLO7K8WxS/Ne9G1kqQx/m/Mfe3DkjLMeLnqosyL
	 +K40aF2CTp+c7lcvlEYM5VeHWS4JkrDs4ofvIyvWxJ8vTSOgwJDt/kL/eITHebg2oe
	 cl2OdSmmpJZZ/enPP3Od9xVI1Jwb1Mb+X5hoJsCEiTAXPN+XKfk8i8kH5ilkj1w7ba
	 TmO6cc/Umdk7Q==
Message-ID: <sashiko-outbox-291930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] arm64: dts: qcom: msm8998: add the CPU BWMON
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-msm8998-icc-v3-6-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
 <20261229-msm8998-icc-v3-6-2a9e88f2cf4c@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 17:58:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: msm8998: venus video-mem lacks bw tables in
  load_scale_bw()
- [Medium] arm64: dts: qcom: msm8998: A540 disable_clk() pins bimc_clk
  at 412 MHz
--

commit 3010ca08448a802206e3fbd98a30b1d7da581f3b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8998: add the CPU BWMON

This commit adds the CPU bandwidth monitor node (pmu@1008000) and its
OPP table to the MSM8998 devicetree so the CPUs can vote on DDR
bandwidth via the GNOC to BIMC interconnect path.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index bf9dcecd89814..627447437634d 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
> @@ -861,6 +861,69 @@ qusb2_hstx_trim: hstx-trim@23a {
>  			};
>  		};
> =20
> +		pmu@1008000 {
> +			compatible =3D "qcom,msm8998-bwmon";
> +			reg =3D <0x01008000 0x300>, <0x01001000 0x200>;
> +			reg-names =3D "monitor", "global";
> +			interrupts =3D <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>;
> +			interconnects =3D <&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
> +					 &bimc SLAVE_EBI RPM_ACTIVE_TAG>;

[Severity: High]
Does commit "arm64: dts: qcom: msm8998: add interconnects" leave Venus
hardware video streams starved of MNOC and BIMC bandwidth once
icc_sync_state() drops boot votes?

That commit wires video-mem on the venus node, so venus_probe() acquires
core->video_path, but msm8998_res in drivers/media/platform/qcom/venus/core=
.c
leaves bw_tbl_enc and bw_tbl_dec unset.  In load_scale_bw(), mbs_to_bw()
then returns 0 and falls back to voting 1000 kBps average and 0 peak.

Since neither msm8998_mnoc nor msm8998_bimc sets keep_alive and this CPU
BWMON does not vote on MNOC, active Venus decode and encode streams will
be starved of memory bandwidth and drop frames unless the MSM8998 Venus
bandwidth tables are added before wiring video-mem.

> +
> +			operating-points-v2 =3D <&cpu_bwmon_opp_table>;
> +
> +			cpu_bwmon_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-0 {
> +					opp-peak-kBps =3D <800000>;
> +				};
> +
> +				opp-1 {
> +					opp-peak-kBps =3D <1200000>;
> +				};
> +
> +				opp-2 {
> +					opp-peak-kBps =3D <1600000>;
> +				};
> +
> +				opp-3 {
> +					opp-peak-kBps =3D <2400000>;
> +				};
> +
> +				opp-4 {
> +					opp-peak-kBps =3D <3296000>;
> +				};

[Severity: Medium]
Can the Adreno A540 suspend path pin bimc_clk at 412 MHz and defeat opp-0
through opp-3 here?

Commit "arm64: dts: qcom: msm8998: add interconnects" wired gfx-mem on
adreno_gpu with RPM_ALWAYS_TAG and opp-peak-kBps =3D <3296000> on its lowest
OPP (opp-257000000).  On suspend, disable_clk() in msm_gpu.c calls
dev_pm_opp_set_rate(&gpu->pdev->dev, 27000000) instead of rate 0.

Because target_freq is non-zero, dev_pm_opp_set_rate() skips
_disable_opp_table(), selects opp-257000000, and keeps the 3296000 kBps
vote.  Once the GPU resumes once, bimc_clk stays pinned at 412 MHz in both
RPM active and sleep sets during idle and suspend, increasing power draw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-msm8998-ic=
c-v3-0-2a9e88f2cf4c@oss.qualcomm.com?part=3D6
