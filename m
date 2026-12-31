Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700401;
	b=vUgHhjIKz5o/+n5cJHoGiJm/HuduC/tZHw3XzeGNLq1JH4mpzCMKEFDR7ndSdmQ6UWoT
	 QiGS6ZWDJy3C2vaRn8sZn9JJVUc8+3EelPA9eIoFnI1FHnMteuPGSz9iRSJWsVo7nXYL9
	 OqDosRm83HNOgjGpa9egqZoqVz3DtYidXc/1lwcyhyitQGz0ecZDq8cDLZavoUqLz8cSx
	 6yHUr2vRpFgHDyoiU0EpAzROiw9+VdwR1nrda2PJ11fB5Fp0Q0UljxBg5kH3G/gwDt8Fo
	 UQMkW3/eKuxj08oGSrU3NdNuY0MRKth59CGVfeYoKb/H/cl9Llw4Ixv/2iZI3iTPAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pbnI1MJ/NweYoOB7K4I/z/kAfJ2RFfEu67urxt1INmY=;
	b=V6z5ocHYeYWIN5HIAhw5hhQr0KKOZF9YguvXpUNlfv+6jVWZyPu24rWMFOke0qBY44la
	 X4XdETxacTR+e3ZWEw8E1Jc1gAoD77252c+IFziGTEVfcLCvmZCQFTgBHTPvLdFyrRd9c
	 vuD2Btjoe3S61ZXzPW4iENoBWj+r0wljT7G3EhcAqeVjjPMtWEag4KSxp7AkgVmnK+7o2
	 tNeFH4jRG3TwHVmOTIdxYx9V4SEYO1WKz5nKXN0sH4pS1p9luZH0zK/OmrjbNPrO3IGMd
	 UGeLcZ/76WHJfSK3pOB5/ouNs2Gh22Ejk00aluaFf3S5UxBePUn84Ex9tThF6fORkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb2Wrhmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D01606A683;
	Thu, 31 Dec 2026 07:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb2Wrhmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550361F000DA;
	Thu, 31 Dec 2026 07:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798700400;
	bh=pbnI1MJ/NweYoOB7K4I/z/kAfJ2RFfEu67urxt1INmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sb2Wrhmbr4I2QapnXXddSyrYtbEgMUhNMhTtIZ8zX1D/E8yIu3lwIkIVfRP6DG0qq
	 xW+jIjHtpJdvXyzU3e0Ffyvt41V60GEsSWcyY7ly9BSUDUkqktpg84TmuLE+yEZ6jM
	 XvPZ7XNGo1f5NVDKW47Urae2SdiT6IO6h7JcIkCYcPWr+ZlSH0hYJGxDOd6pC5dKco
	 XORVLfkcICAQV5PG006C39HH4OVbqDyTidzK0IW0msXwxzXIgVk8wzDnFzDLyb/cmJ
	 W6hFkU38ItG/W5Rb2NoYIKAleC+ZfeWMQoByXss2gCqjAoqiH39hujCrKLluvTmfWf
	 VaJZfrt7zYnjw==
Message-ID: <sashiko-outbox-293654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: add Radxa DragonStation 6
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-ps786-dts-v2-4-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-4-c78590cc480e@radxa.com>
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
Date: Thu, 31 Dec 2026 06:59:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: unreferenced fixed regulators vdd12 and
  vcc_12v
- [Low] arm64: dts: qcom: pcie3b_default perst-n-pins uses
  bias-pull-down
--

commit 12bbde8c0dfb482c456fbae46c80b8fb3d25ed9f
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add Radxa DragonStation 6

This commit adds the devicetree for the Radxa DragonStation 6 board based on
the sc8280xp rCore-Q8280 module, and adds its DTB targets to the qcom
Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts =
b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> new file mode 100644
> index 0000000000000..494886c721624
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> @@ -0,0 +1,1502 @@

[ ... ]

> +	vcc_12v: regulator-vcc-12v {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vcc_12v";
> +		regulator-min-microvolt =3D <12000000>;
> +		regulator-max-microvolt =3D <12000000>;
> +		regulator-always-on;
> +		vin-supply =3D <&dc_in_19v>;
> +	};

[ ... ]

> +	/* Enabled whenever its input is, the enable GPIO is not fitted */
> +	vdd12: regulator-vdd12 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vdd12";
> +		regulator-min-microvolt =3D <1200000>;
> +		regulator-max-microvolt =3D <1200000>;
> +		vin-supply =3D <&vcc_5v_s>;
> +	};

[Severity: Low]
Are vcc_12v and vdd12 supposed to have consumers in the devicetree?

Neither regulator is referenced anywhere in the board or module DTS, so both
register unused regulator devices, and vdd12 has no GPIO, always-on, or
boot-on constraint that would enable it.  If they are not wired to any DT
consumer, they can be dropped.

[ ... ]

> +	pcie3b_default: pcie3b-default-state {
> +		clkreq-n-pins {
> +			pins =3D "gpio152";
> +			function =3D "pcie3b_clkreq";
> +			drive-strength =3D <2>;
> +			bias-pull-up;
> +		};
> +
> +		perst-n-pins {
> +			pins =3D "gpio153";
> +			function =3D "gpio";
> +			drive-strength =3D <2>;
> +			bias-pull-down;
> +		};

[Severity: Low]
Should perst-n-pins in pcie3b_default use bias-disable instead of
bias-pull-down?

pcie3b_port0 uses gpio153 as an active-low reset-gpios output, so PERST# is
driven high during normal operation and the internal pull-down fights the
output driver, causing static leakage current.  All the other PCIe ports on
this board (pcie2a, pcie2b, pcie3a, and pcie4) use bias-disable for their
perst-n-pins.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ps786-d=
ts-v2-0-c78590cc480e@radxa.com?part=3D4
