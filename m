Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248132;
	b=uBwNwv8wku/c8Xhi+B4uGPaVMEKV5hqdYMBjai4oIMq8HSN1O63wW/3DriD1KjUu+sHs
	 MVRSmd32MKajgIlmWorDrzWxlLnaVcuXSN5NqFtmpPRg9XP7gLiVOSE7xspu8mdoRKXy+
	 oodZmPBOvS2QWpXrIt+lBHYfqYZZWNiIC60XDQjj57F/5kOhg1M9R/p/gGI48RetoLWGn
	 XalDT1TJ8Cfh0tzrlYRSbmxeo6JA5YuyJCY6Om4+e9wG2nnchy6HdWyG2tHZ3GzwjbRFs
	 /GAwqdWdVXCCUtY0f0zufYYmoCv9d1M6XL1gG/4Cn0LEc4bwort3hdRVgUqsvNYW9mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nHjo/NxDjRWBZ6mLjVr61x0mmK9u7tu205voPooMHWg=;
	b=YwvdIu6/va45Zhmc+uffE+dH8MvVjYXlRYnMCXJ9aE+/cUGC73t59naiOc3OlFjikzEs
	 1/ZAgohBrtuNFSHdJHTFw0R5nsV+ShGTVLOBwapJ4SPVT/3JywKRDhN3nnZ5vnu6iltcL
	 ifvyiJH9xDR8Yha4kKte8qoWJYhThIkzyI8kCBF0PvvM30RTqy0Jf/myVAHMi703lW4BE
	 eM+j0rrvk/FGoXIHZNgq2ILnDhvnSU+m2q2LwgN2F8KnqOGdBO7tHu+zd3lFXB8I6rvJ9
	 tx6HAxTSeLqf0rbYDZ9FBgbpKcEKXkirG9VHV7lQAuyHOxunht+QibccSAXhMrq8ubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHRy6oQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9563B606A68A
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHRy6oQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109371F01563;
	Mon, 14 Dec 2026 11:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248132;
	bh=nHjo/NxDjRWBZ6mLjVr61x0mmK9u7tu205voPooMHWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RHRy6oQ4phZDZZchP4e5erFljzkXqOJA1gsalXo0pZ2uQT02i4f0pQtSaInbzmlWr
	 xvhkDz+Vwi1AEL3tKX2r8iqq/z6oEQX60YahIaiEd3hnrZJAsp6l9bI1yzEmIB8ZTM
	 qZKJztRv5pUnFJdU+LZHcvRt95ZZENDE3bW9gWSneFC6ZgZ7TuyhwgBaVzoDRU6OVP
	 yQLkBMwB2i/fuszMbxbQK3Y9re9SJbIYeeY3w4vJTAMUc1BJB6q3ak0MJOEszRDUhp
	 7nTh4WeKm4XvVXgpPauF3V9yY28xzj6NycPN+FZyYKLJlrYap130ZlmWNlRPwffIDM
	 vYisV3W4bwSDQ==
Message-ID: <sashiko-outbox-268448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for
 SD Card via overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-monaco_v7-v7-2-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
 <20261214-monaco_v7-v7-2-75d69e816c73@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:35:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: monaco-evk-sd-card no-1-8-v disables UHS-I
  modes
- [Medium] arm64: dts: qcom: monaco-evk-sd-card invalid sdhc1_opp_table
  overrides
- [Low] arm64: dts: qcom: monaco-evk-sd-card vreg_sdc omits gpios-states
--

commit ab231876395922c369f5735cb3dec09a93e8d405
Author: Monish Chunara <monish.chunara@oss.qualcomm.com>

arm64: dts: qcom: monaco-evk: Enable SDHCI for SD Card via overlay

This commit removes the eMMC-specific sdhc_1 configuration from
monaco-evk.dts and adds a monaco-evk-sd-card.dtso overlay to enable
SDHCI for the SD card slot.

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualc=
omm.com/

> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso b/arch/arm6=
4/boot/dts/qcom/monaco-evk-sd-card.dtso
> new file mode 100644
> index 0000000000000..b534e2017ad13
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso

[ ... ]

> +	vreg_sdc: regulator-sdc {
> +		compatible =3D "regulator-gpio";
> +
> +		regulator-name =3D "vreg_sdc";
> +		regulator-type =3D "voltage";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <2950000>;
> +
> +		gpios =3D <&expander1 7 GPIO_ACTIVE_HIGH>;
> +		states =3D <1800000 1>, <2950000 0>;
> +
> +		startup-delay-us =3D <100>;
> +	};

[Severity: Low]
Should vreg_sdc specify gpios-states =3D <0>?

When gpios-states is omitted, of_get_gpio_regulator_config() defaults to
GPIOD_OUT_HIGH, so gpio_regulator_probe() drives expander1 GPIO 7 high on
probe.  That glitches vreg_sdc to 1.8 V while vmmc_sdc is 2.95 V and
sdhc_1 sets no-1-8-v, until sdhci-msm switches vqmmc back to 2.95 V.

[ ... ]

> +&sdhc_1 {
> +	vmmc-supply =3D <&vmmc_sdc>;
> +	vqmmc-supply =3D <&vreg_sdc>;
> +
> +	pinctrl-0 =3D <&sdc1_state_on>, <&sd_cd>;
> +	pinctrl-1 =3D <&sdc1_state_off>, <&sd_cd>;
> +	pinctrl-names =3D "default", "sleep";
> +
> +	cap-sd-highspeed;
> +	no-1-8-v;

[Severity: Medium]
Is no-1-8-v intentional here when vreg_sdc provides 1.8 V signaling?

no-1-8-v sets SDHCI_QUIRK2_NO_1_8_V, so sdhci_setup_host() strips SDR104,
SDR50, DDR50, and MMC_CAP_UHS.  That caps SD cards at 50 MHz High Speed
(25 MB/s) instead of UHS-I (up to 104 MB/s) and leaves the 1.8 V vreg_sdc
state unused.

If the board cannot support 1.8 V UHS-I signaling, the commit message
should note that restriction.

[ ... ]

> +&sdhc1_opp_table {
> +	opp-100000000 {
> +		opp-hz =3D /bits/ 64 <100000000>;
> +		required-opps =3D <&rpmhpd_opp_low_svs>;
> +	};
> +
> +	opp-202000000 {
> +		opp-hz =3D /bits/ 64 <202000000>;
> +		required-opps =3D <&rpmhpd_opp_svs_l1>;
> +	};
> +};

[Severity: Medium]
As reported by Konrad Dybcio on v5 [1], should &sdhc1_opp_table be
dropped from this overlay?

Because DT overlays merge child nodes without removing siblings, this
leaves monaco.dtsi's opp-50000000, opp-200000000, and opp-384000000
entries intact while downgrading opp-100000000 from rpmhpd_opp_svs to
rpmhpd_opp_low_svs, risking CX undervolting if 100 MHz is ever selected.

opp-202000000 is also unreachable: ftbl_gcc_sdcc1_apps_clk_src floors
rates below 384 MHz to 192 MHz, so dev_pm_opp_set_rate() always picks
the retained opp-200000000 first.  Removing &sdhc1_opp_table lets sdhc_1
use the SoC OPP table in monaco.dtsi directly.

[1] https://lore.kernel.org/r/cbca4156-a461-4d01-9576-352f719016eb@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-monaco_v7-=
v7-0-75d69e816c73@oss.qualcomm.com?part=3D2
