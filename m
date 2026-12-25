Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220607;
	b=VSJnp8rq0ngPCrp48tJcyYARyhuk+/YgxT4ZgS7FxhyH7HV7lFIgmdbkFu4NqpHu3EDt
	 AIuBQEMfL2VzN3+lQYUBS/vOt5feDiZzV9UEOLHSs+G9iTdNzZJdMPav2ET4w9HfeblgJ
	 FHkp7rZcrbcYFe9RFedjJBDI37aFg2Ydee+b5aaNoZmNHLjaJKi+ZHaBBOI1xA/678Se6
	 iHgMpQ+qepj8H2XZb/hUrhWMty/0hv6IGh/4o5xQovjiOuxm9us2BGuKYy3/VeWSMS8/Y
	 b5wEUOo3E/j644G1ssOgv1TV3sRT8IxphWf08xl4Tcca47zHorlahOTt0trVxcNKC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JEllHuUBXp0vLFxY8/QHWoY64i2azUZnoWKzP1lGYL0=;
	b=mvSGTwzfz98gw1nI0JIT7JX8iz8SoQkhMatAJZDHMsU4kfUIQxU1gxBFZ5RTaJzcj+r5
	 0cKQh7kFAguFRuj6cdJJUswqBCiSgoWmg4KkiKBTQRN7Sh19709OfpUFV0H1PdZVqjff7
	 oIItbMiVy1WcaJn1oj0q3/qWuxHq1aY3aXPb9CmCYfgUTP5GCqvIHqZo8BW727umKI1Vx
	 WKcX/2LNRvIf/vpkJa9smpzOLFBrBFkv4KsUfDNLMpdHjnPwEFWbS3Q/QDj8LnBcTS+4A
	 MtxSmpO+Kn1QHxgWx17+JvplYZRWRR7Dst5hovqTlbCLsIsfszqbBndtI8Wfp3XH/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVjKqsJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570A3606A31A;
	Fri, 25 Dec 2026 17:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVjKqsJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09261F000D9;
	Fri, 25 Dec 2026 17:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220607;
	bh=JEllHuUBXp0vLFxY8/QHWoY64i2azUZnoWKzP1lGYL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVjKqsJePjHwgmZ6OBH6GRfJh48+sXrQDHp1yfz7cwvIGXHW/F5DDIaJ6UlX2jUVw
	 LBabRXo0qoQBaMOQfVuJahmnMd22PcoQb/2fpir5FWhfWrhV67doZyRLOZWQtoXWvK
	 gmvTyF0df5Yiw8EfzYKV09rWW1CyTSYUzGVle+Fs9UQ/W4pAp9oSFC2t0llABcmvt7
	 L93zIlKzDevZJo+kKA64yW1kTTYc1AFA3Unsob/753atmbPSLwnHKLSmuMWHw+xEaM
	 kHDVaouqMlO45Zk0XMWj3ualH9If+qBOdxgXhp+rAh6YTwNwxwa7bzWMPAtrO34JNe
	 zgR1g+46ukf1g==
Message-ID: <sashiko-outbox-288370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Asdlerto Korry" <korryasdlerto@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-m52xq-dts-v3-2-5adde9c96384@gmail.com>
References: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
 <20261225-m52xq-dts-v3-2-5adde9c96384@gmail.com>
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
Date: Fri, 25 Dec 2026 17:43:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: missing dtc -@ strips arch_timer label
  required by ABL
- [Low] arm64: dts: qcom: bluetooth uses deprecated qcom,wcn6750-bt
  properties
- [Low] arm64: dts: qcom: vph_pwr uses deprecated fixed-regulator node
  name
--

commit 2430f2d3f485ab8034aa029f5bc09f7b82200de3
Author: Asdlerto Korry <korryasdlerto@gmail.com>

arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G

This commit adds the initial device tree for the Samsung Galaxy M52 5G
(samsung,m52xq) smartphone based on the Qualcomm SM7325 SoC and wires it
into the Qualcomm arm64 DTB Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts b/arch/arm=
64/boot/dts/qcom/sm7325-samsung-m52xq.dts
> new file mode 100644
> index 0000000000000..fe00bc034e75a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts
> @@ -0,0 +1,845 @@

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +	};

[Severity: Low]
Should this node be named regulator-vph-pwr instead of vph-pwr-regulator?
Documentation/devicetree/bindings/regulator/fixed-regulator.yaml prefers
the regulator-* naming pattern and marks other node names as deprecated,
matching regulator-nfc-pvdd above.

> +
> +	/*
> +	 * The arch_timer label is unused here, but is required by ABL: the
> +	 * Gunyah overlay it applies references it, the boot fails without it.
> +	 */
> +	arch_timer: timer { };

[Severity: High]
Will dtc strip the arch_timer label during a standard kernel build?

scripts/dtc/dtc.c only emits /__symbols__ when -@ is passed, and
scripts/Makefile.dtbs only adds -@ when DTC_FLAGS_<stem> sets it or the
target is in base-dtb-y.

Because arch/arm64/boot/dts/qcom/Makefile adds sm7325-samsung-m52xq.dtb
without setting DTC_FLAGS_sm7325-samsung-m52xq :=3D -@, a default make dtbs
build drops arch_timer and breaks ABL overlay application at boot.

[ ... ]

> +	bluetooth: bluetooth {
> +		compatible =3D "qcom,wcn6750-bt";
> +
> +		pinctrl-0 =3D <&bluetooth_enable_default>, <&sw_ctrl_default>;
> +		pinctrl-names =3D "default";
> +
> +		enable-gpios =3D <&tlmm 85 GPIO_ACTIVE_HIGH>;
> +		swctrl-gpios =3D <&tlmm 86 GPIO_ACTIVE_HIGH>;
> +
> +		vddio-supply =3D <&vreg_l19b_1p8>;
> +		vddaon-supply =3D <&vreg_s7b_0p972>;
> +		vddbtcxmx-supply =3D <&vreg_s7b_0p972>;
> +		vddrfacmn-supply =3D <&vreg_s7b_0p972>;
> +		vddrfa0p8-supply =3D <&vreg_s7b_0p972>;
> +		vddrfa1p7-supply =3D <&vreg_s1b_1p872>;
> +		vddrfa1p2-supply =3D <&vreg_s8b_1p272>;
> +		vddrfa2p2-supply =3D <&vreg_s1c_2p19>;
> +		vddasd-supply =3D <&vreg_l11c_2p8>;
> +
> +		max-speed =3D <3200000>;
> +	};

[Severity: Low]
Can this bluetooth node use a qcom,wcn6750-pmu power sequencer node instead
of the deprecated properties?

Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6750-bt.yaml marks
enable-gpios, swctrl-gpios, vddasd-supply, vddbtcxmx-supply, and
vddio-supply as deprecated.

In drivers/bluetooth/hci_qca.c, specifying enable-gpios bypasses
devm_pwrseq_get() and forces the legacy direct control path instead of
coordinated PMU power sequencing with Wi-Fi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-m52xq-dts-=
v3-0-5adde9c96384@gmail.com?part=3D2
