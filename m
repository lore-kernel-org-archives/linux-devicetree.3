Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198317;
	b=kH/vtQ4K24iqefneXsL0CgahHZ/jYkGf5rCb64hUZENGZCFDcm51eYHR/raWSMOW+k5x
	 UfJvCsiC5enZRxuzuaCJ+fScccYxgtlzLfzNwgZhXXXg1ZwnmfgE3ihw5vV4bxXmSyqk9
	 ejgYXQ0+7mNbk7/4cchx0v5rWhjX7W4nRcm1Njy0cm+UraFPm/Sosod+kouEWz2BGrzhD
	 PzMpvbDWKDGRjP1DfnzPc0ZBcE3EvWtbUzRDf4kFxbQYh7ozPaTqp/rfTy80xkfAEOSWi
	 cpz2PgZKforKFtZp4ZPVLQjnH/QwFqKVL2FKwGNoQFReHaBULfwO6nbCwHpKaf6HRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QKelCYOasrI+9vHmJpDtsdUaIcTmumqKmHkG/MIq6lo=;
	b=pPZbxJe6aFA6Yo4Xbg3JuA8cWTLPsbQtTiN0P3vOL+NiQ+kmmZLDZGDfM2XCypsnmbRH
	 JRD7n8eHOedsFirX/HXMhE59M9JTu36XqhVsoTIFugYCzwaUOUPsrte95ERBs1O7p81eL
	 7EBwvqFVnxA3c8iLfZYlJ5cTSCbX+GW7nuEYsyv2WI5bvyH1a1rB9zgHQFSwIsbHBqFHH
	 y7vyiW8r+RPJ83ZGjTUIkRUOMeVLo070zOfwM8DbFva/Kgs+iNWtFVl6vF3QlsihQh5z3
	 28jwbUoSZiTQJNGxc8y+JLmbhr5/5M+K9Yu/Tb+yhOP5lrG1A2vEEkOkvra9V8GxylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eajsynqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BA0606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eajsynqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2821F01562;
	Sun, 13 Dec 2026 21:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198316;
	bh=QKelCYOasrI+9vHmJpDtsdUaIcTmumqKmHkG/MIq6lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eajsynqMYe1SEyRU8a7hxr9836pmu0IeR7FyH+PdyqYEW1nIxsIa4cuYZnJX/sww5
	 L19m8SYGmRODXEUQhsr48ttDKNxfs/3W07qCYj4F9mHMLE3K2zMxZYk1m1ixE3/Vb3
	 XEdkCFtuvb7G3LKIQD7TEjTsBO1orW/0VS6s4gyAPjqdMVy/zxJHLkc1FwRRRslkSD
	 7DzNC27Te19tD4Z1RJrFrf4li5dL7dLZ/ebQ1RKQNxwYXLXKE94lkuqqqyKIxeRwhm
	 gfsLE0GcKfszw17RysMX8ObWKt1FBQUfjUDEA0oUTd4uvqWb1pruO8EcpLIConV6rx
	 i7ixjXzUOEL3w==
Message-ID: <sashiko-outbox-267317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm6125-xiaomi-laurel-sprout:
 Enable Bluetooth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Majid Hajiheidari" <majidhhdri@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213213422.81366-3-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
 <20261213213422.81366-3-majidhhdri@gmail.com>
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
Date: Sun, 13 Dec 2026 21:45:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: bluetooth uses direct LDOs instead of
  wcn3950-pmu node
- [Medium] arm64: dts: qcom: missing regulator-allow-set-load on WCN3950
  BT supplies
--

commit 764b774136eb0d68426d3c923509ede1e50f94c9
Author: Majid Hajiheidari <majidhhdri@gmail.com>

arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth

This commit enables QUPv3 wrapper 1 and UART9 with a serial1 alias on the
Xiaomi Mi A3, and adds a WCN3950 Bluetooth node wired to PM6125 LDOs.

> diff --git a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts b/a=
rch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
> index 139f2b401af50..766bf9f0beec8 100644
> --- a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
> +++ b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts

[ ... ]

> @@ -556,6 +564,21 @@ panel_vci_3p0_en: panel-vci-default-state {
>  	};
>  };
> =20
> +&uart9 {
> +	interrupts-extended =3D <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
> +			      <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
> +	status =3D "okay";
> +
> +	bluetooth {
> +		compatible =3D "qcom,wcn3950-bt";
> +		vddio-supply =3D <&vreg_l9a>;
> +		vddxo-supply =3D <&vreg_l16a>;
> +		vddrf-supply =3D <&vreg_l17a>;
> +		vddch0-supply =3D <&vreg_l23a>;
> +		max-speed =3D <3200000>;
> +	};
> +};

[Severity: Medium]
Should the WCN3950 supplies be routed through a qcom,wcn3950-pmu node
instead of wiring the PM6125 LDOs directly to bluetooth?

Without a qcom,wcn3950-pmu node, qca_serdev_probe() fails devm_pwrseq_get()
and falls back to the legacy direct-regulator path.  That skips vddio-first
sequencing in pwrseq-qcom-wcn.c and shared WLAN/Bluetooth power coordinatio=
n,
and causes DT churn once WiFi is enabled.

It also breaks power-off on this chip: qca_power_off() omits QCA_WCN3950 fr=
om
its legacy non-pwrseq switch, so the four LDOs are never disabled when
Bluetooth powers down, whereas qcom,wcn3950-pmu takes the pwrseq_disable()
path.  See qrb2210-rb1.dts for the expected qcom,wcn3950-pmu layout.

[Severity: Medium]
Do vreg_l9a, vreg_l16a, vreg_l17a, and vreg_l23a need
regulator-allow-set-load?

qca_init_regulators() requests 15 mA (vddio), 60 mA (vddxo), 155 mA (vddrf),
and 585 mA (vddch0) via regulator_set_load().  Because none of those four L=
DO
nodes set regulator-allow-set-load, drms_uA_update() silently drops all four
votes instead of sending RPM_KEY_MA via rpm_reg_set_load().

Without an active high-power-mode current vote to the RPM, the PM6125 LDOs
risk voltage droop or brownouts under active RF/TX load.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213213422.8136=
6-1-majidhhdri@gmail.com?part=3D2
