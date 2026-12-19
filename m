Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655896;
	b=rfPNGJHuLa6/hS5qGYCZ2O7oKpzYW7irz7LRMGMiz1zAG8cS+LIGrdu7dDHd/elzc1Lk
	 e69s9Y8xkR8j9SeNOCE/2ThKs2iLj3NPRGgdHU2Dt7JaXm9S1wx/o76wU7rf1UznyIY9c
	 qwDdlhUkiDHare9md/UKFGG8VE1lVa/jV1uhoakQN5UX/34x8bPlHM86Ae+f/bw/3/cgP
	 xkKxoVnK1u/Qks6CAD1skc4fRPI+RnAr+HMeuOQvPi7WvUY7DXziz5fDTnVZL0sO+TivN
	 EHOGCLJa95eWWF9DreGLoQCkh419m4dXyxkGoacb3k1GRoVuSiSXXWgvDWbsNXpJJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PUQ9Vfe1pwYFQSpudLTiLIjFjRQDpk4OXQscSFI0uoA=;
	b=J3UiSOi3wfmgdazDonvCE/8Uq5YH/fkOdVNzZC58oOndYChE7S1mffI7lfzRNCXMc01S
	 6lzmeq7l5mdSrMPdu7pI2uDHLNNjqV+sxOedV8REi9kMqYFzmV4I2wyVWiDfZ/jxWgrN/
	 g1Q3UN6AteH4QweGpF1GlXCU0YwqMCdV7RZRimeaJCFzH5DyfVzvoQdcrdNQ5tm0VyC8+
	 EYc2v1I/s79/e35o6EloyLajENg09Utr6sIzkpQTxB7FEzSNum3b7X7nrb0HKuvA35akp
	 k+vbfWCXaqPvc79r2jfRl0Z5rkW4BylymuEVCyYJqTeJZ6/dfkrfOLEPcNd6NNlWbkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdSSrUJt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F26606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdSSrUJt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6AC1F000D9;
	Sat, 19 Dec 2026 04:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655895;
	bh=PUQ9Vfe1pwYFQSpudLTiLIjFjRQDpk4OXQscSFI0uoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KdSSrUJtltrIlulR3tT1fviXQDcBdjFejPPPK74s5hU4qTMN3E6BrxOEuh3ZYIJsj
	 R1sXgq9eswxT60PLwvdxKK0du5cNDUFpHTxHESuWpJZoT3CPP+TRQshHVV2pLgclpU
	 YBBuZdd+ItX6aA1u0N6IbYcCRmpEJJtQDhNwPfwJU1DoUpaMzBGwQQ/2IuHV7ynQla
	 kIDVpnq7VKjuG8Gmqok/m2jm/ti9r7MZppVDz/xiygRxSPRKj7fX6O6oNsFccERThV
	 ktrkOOMtVUUInmxhgCLLvoG0MfOTLQPrFNWDnieP0u7NK5kBvrtd2fqgKf5M2hzGIe
	 bX1oL5queRucA==
Message-ID: <sashiko-outbox-279012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/12] arm64: dts: qcom: ipq5210: Add I2C nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-10-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-10-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:51:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: ipq5210: unconfigured 32 MHz SE clock breaks
  geni_i2c_probe()
- [Low] arm64: dts: qcom: ipq5210: duplicate clock-frequency in SoC and
  disabled nodes
--

commit fc9e6467d1fd6620f44ed73e7826e4a10e0e71bf
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Add I2C nodes

This commit adds the QUPv3 I2C controller nodes (i2c0, i2c1, and i2c2)
and a 32 MHz OPP table to ipq5210.dtsi, and enables i2c0 on RDP504.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/a=
rm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> index 3d2bf6eda1586..9d6e36e84e4ba 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -65,6 +65,20 @@ vreg_misc_3p3: regulator-usb-3p3 {
>  	};
>  };
> =20
> +&i2c0 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";
> +};
> +
> +&i2c1 {
> +	clock-frequency =3D <400000>;
> +};
> +
> +&i2c2 {
> +	clock-frequency =3D <400000>;
> +};

[Severity: Low]
As reported by Konrad Dybcio on v9 [1], should clock-frequency =3D <400000>
be dropped from i2c0, i2c1, and i2c2 in ipq5210.dtsi and left to each
board?

Setting it in the SoC dtsi overrides the 100 kHz binding default for all
IPQ5210 boards and duplicates the overrides here.  The &i2c1 and &i2c2
blocks here are also no-ops since both nodes stay disabled on RDP504.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index 68803abb4fafc..e58b7854e8754 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -165,6 +165,14 @@ opp-1416000000 {
>  		};
>  	};
> =20
> +	i2c_opp_table_32mhz: opp-table-qup32mhz {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-32000000 {
> +			opp-hz =3D /bits/ 64 <32000000>;
> +		};
> +	};

[ ... ]

> @@ -457,6 +472,50 @@ uart1: serial@1a84000 {
> =20
>  				status =3D "disabled";
>  			};
> +
> +			i2c0: i2c@1a88000 {
> +				compatible =3D "qcom,geni-i2c";
> +				reg =3D <0x0 0x01a88000 0x0 0x4000>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +				clocks =3D <&gcc GCC_QUPV3_WRAP_SE2_CLK>;
> +				clock-names =3D "se";
> +				clock-frequency =3D <400000>;
> +				interrupts =3D <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>;
> +				operating-points-v2 =3D <&i2c_opp_table_32mhz>;
> +				pinctrl-0 =3D <&qup_i2c0_default>;
> +				pinctrl-names =3D "default";
> +
> +				status =3D "disabled";
> +			};

[Severity: High]
Will geni_i2c_probe() fail with -EINVAL on i2c0, i2c1, and i2c2 unless
firmware has already configured their SE clocks to 32 MHz?

geni_se_resources_init() only registers the OPP table and never sets the
SE clock rate.  geni_i2c_clk_map_idx() then uses the 32 MHz table only if
clk_get_rate(gi2c->se.clk) is already GENI_SE_CLK_32MHZ, and otherwise
requires an exact match for 19.2 MHz.

In drivers/clk/qcom/gcc-ipq5210.c, ftbl_gcc_qupv3_wrap_se0_clk_src has no
19.2 MHz entry or exact multiple of it, so geni_se_clk_freq_match()
returns -EINVAL and probe fails.

Should these nodes set assigned-clocks and assigned-clock-rates =3D <320000=
00>
instead (and drop i2c_opp_table_32mhz if unused)?

[1] https://lore.kernel.org/r/5fade12c-0ee2-4ba4-bd97-95c0e75a5311@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D10
