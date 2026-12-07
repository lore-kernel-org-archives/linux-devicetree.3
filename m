Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646735;
	b=uFz0hjfRlbS/Ax+77B1gaKqUZnqUDuT+CnUYOqYkHICLCcSFHCTBMtBlc/E2PwN/37js
	 A4J8wV+YhhgUUz61tGoBjTJtC84+cxpe/+n7l+TZFWPVVHx21zPmCwCvMqSCSgWM2T6Pb
	 1Jjv5lNEDFIy44m0Dn6kd9ny6No/YNTw7z6HHD0x0BNVbXOW6t8TIMFDeFYn59mGlTU9u
	 qC9295+LpizNJGYO/0/5u8vkvZCUbdgDl0bXjmgZkGTEuoMZ90SYcrxy3Lp2M5YskHMEl
	 DIao9Iet9n0fmVUyDxhPtLzkHKYt2rEj8tORrNAhTrJ6MXHPdOm0PToEUq2LzJILhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pMgYE4uvcotLLhr5qgPsYxIz9YE9EAR44BL2tdYb+sU=;
	b=nuXycQzKIjv2/HMlzNrbMBxAuldXbLOdu+pUBRPv4aJYkWLTaUj0qh+8iUzc6zfOYGtZ
	 lgcR/VGp88tS7MrSi7nG7IzlA/LGpX6Yq1wfkNUfUKcDjNjkzz2GnNBH4UR6W2M3+R5zj
	 Jp5j69m0qaB1PCP3z0cseq8af+JxaO1nGvD2fsqykowwdL3wINEwgO9xYhnUSPdNPaZK/
	 vFnt5olAinHbRjnjgXUYOnlkGdUMTFFuYJp1VZks3TIQmV+xT14zc51LqQczB2MX/IX7h
	 +McHVg2bwbzwE/MOKDxsQW5G0RpZhbij5S2axa3CtUQUKVbklp0ENHkNDjfnLqqS2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+nkYGCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70853606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+nkYGCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB49B1F00A10;
	Mon,  7 Dec 2026 12:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646735;
	bh=pMgYE4uvcotLLhr5qgPsYxIz9YE9EAR44BL2tdYb+sU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+nkYGCAFSnsIUAx72N0RKX5Qj4eT5QhgerE0rFY/A1O/wHf/I421gmK4z9SltHXF
	 DtDx6q9fgqUq5rE/0WzaofHw/DZ5kWSFXdmEPWpfkZ+I2uA8mvImggRRpPk29VRkWi
	 E+Du7L9adGBpKTEYhIY17CQf0Q+BSbcUfwlUKsDo6B8UGdUFQJ1Fb7o/u6mPptHgZQ
	 PT/7nMToSXue2URbL37A1evCmz3S0sUJtw5uEFBdvIFAXfbkRCan7IdKZ9YayZHTg7
	 MZEagUR4ou3W8nz4S1nBCVVq0M8x/RDwCb5eJSPY0NFdpB/G4tkpAXrQZxYXl18/+S
	 rXaUPZUiThbcQ==
Message-ID: <sashiko-outbox-254021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Hannenheim" <git@fhannenheim.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:32:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: qcom: use generic regulator-* node names for fixed
  regulators
- [Low] arm64: dts: qcom: fix misspelled co-developer surname in commit
  trailers
- [Low] arm64: dts: qcom: unused serial1 alias and SPI4 pinctrl
  overrides
--

commit fa94655ad6cb581ef4b08ba65dde590539e7ef91
Author: Frieder Hannenheim <git@fhannenheim.net>

arm64: dts: qcom: Add sm8250-oneplus-common.dtsi

This commit adds the common devicetree include file for OnePlus devices
based on the Qualcomm SM8250 SoC.

> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>

[Severity: Low]
Casey Connolly's surname is misspelled as "Connonly" in both trailers
(MAINTAINERS and .mailmap spell it "Connolly").

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm8250-oneplus-common.dtsi
> new file mode 100644
> index 0000000000000..5b81b7c9c354c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi
> @@ -0,0 +1,525 @@

[ ... ]

> +	aliases {
> +		serial0 =3D &uart12;
> +		serial1 =3D &uart6;
> +	};

[Severity: Low]
Is the serial1 alias needed while uart6 remains disabled across this
series?  Similarly, &qup_spi4_cs_gpio and &qup_spi4_data_clk override
pinctrl settings while spi4 stays disabled and nothing references those
states.  Both could be dropped until uart6 and spi4 are enabled.

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +		regulator-always-on;
> +	};
> +
> +	vreg_s4a_1p8: vreg-s4a-1p8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vreg_s4a_1p8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +		regulator-allow-set-load;
> +		regulator-always-on;
> +	};

[Severity: Low]
Should these fixed regulators use generic regulator-* node names such as
regulator-vph-pwr and regulator-s4a-1p8?
Documentation/devicetree/bindings/regulator/fixed-regulator.yaml prefers
names matching ^regulator(-[0-9]+v[0-9]+|-[0-9a-z-]+)?$ and marks other
node names as deprecated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kebab_dts-=
v6-0-94aecc0b5bc5@fhannenheim.net?part=3D2
