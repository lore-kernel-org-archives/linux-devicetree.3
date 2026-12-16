Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408290;
	b=bt3132e57LI6p4gJhrbBmvSYAEWU4L9zJH3GU+PvAfjO/PF4HhdIgTeaYrIBUd0NJrSJ
	 PWVHHz1aTMLf3FCxJpdKqhjJwsnhhr2AUvdFyAZYtHEaXHTioZVd4CkuJeKeGgtXelIYa
	 bwwfYZJqklJv32hlYtEzF1OhJOEjdXpLYxkHBvlK5y9QBpSl1/wTy9zfy7WcqXl4Un3Ao
	 s2hZa8BV1JeOeoDUN4pxeHXbU88R93GluRuMem6UyWYYtsby9MQZFOd1yW3Gcp8uhla6h
	 TjbzbMuh4uHP10XBGprNBseZkv0GsRDbePLAJTwAPQp010grahMIwjnknwWIg/Nu7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IGM148ursP9d2YL8u2uJ0vjb5cLWIdSbadoICtrvtAk=;
	b=ovAwPU34G1LxCBUlGAZfkvjHrNSWVqIsajB6cmTzW/LRvGZfYcA4HjsnowFd6kbCNHSS
	 U+ZD2CB78ELjSCbp88Kxxfw01+VtYoaww43Yh5QLuPCuqjLxqsXOTVoHmmCr7OJYRguLr
	 wAKgYglaiKjRl/1S9gBL1qtDl5Qt+E++ZCgwuxWnT4QCF18IEvw/gQS/DLKJEHqz64Cdy
	 XTYDAS4ewYFQ+XB90HG4V/tPJA+3Z/G/Gba9mxeSmGotZBLYt9ycOCzIkHalX6RmxbR7a
	 TbUJJbcPCMJwzBro70pkPAV+5W6uT/7y4Bi/K18SPDAJS/AOAvgwzprpI9LSOFPwAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/oD+BB0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D44606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/oD+BB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA631F00936;
	Wed, 16 Dec 2026 08:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408290;
	bh=IGM148ursP9d2YL8u2uJ0vjb5cLWIdSbadoICtrvtAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/oD+BB0Mz92dP0ItPemjfhd2sxD9r+PGpaj3Tf+5Ba7EuYtFOjAWAQNNjwgBBau2
	 b7o2MxLz0iOMlwHhCCw8wdFgWfgQlhCca2wx7S4efLtj2Dtz3S25zQiCbapZe9o2jn
	 5Xrt5ypChMnk0PXT2g4x2xJXjnTr+l9FGLL4ZihcN9X3pBeLKCGiUB0P0UTmunC9UG
	 V0NgX+r7YVb5aCnE7t2qE3Q1+ifvnfUUPYMp1hO9cRxKn0ANF4iqz39girOtXHJ3Vs
	 73iwo3htOyLgnTPF9pgH/kJaLBDwwcpz3n2m60PcUHb3v4sPrNBoApqdJQiaDf3fw2
	 NEHseJ71wYLGA==
Message-ID: <sashiko-outbox-272445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable
 monaco-sa7255p-ride board support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ninad Naik" <ninad.naik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:04:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing polling-delay on polling-only SCMI
  thermal zones
- [Low] arm64: dts: qcom: custom ufshc1 alias in monaco-sa7255p-ride.dts
--

commit a2a95f4cc309fe0bb057732f69c064b7c74247e1
Author: Ninad Naik <ninad.naik@oss.qualcomm.com>

arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride board support

This commit adds initial device tree support for the Monaco SA7255P Ride
board, enabling UFS, serial, I2C, SPI, SCMI nodes, and PMM8654AU thermal
zones.

> diff --git a/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts b/arch/arm6=
4/boot/dts/qcom/monaco-sa7255p-ride.dts
> new file mode 100644
> index 0000000000000..b32842afa23a2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts
> @@ -0,0 +1,223 @@

[ ... ]

> +	aliases {
> +		i2c15 =3D &i2c15;
> +		serial0 =3D &uart7;
> +		serial1 =3D &uart12;
> +		serial2 =3D &uart2;
> +		spi10 =3D &spi10;
> +		ufshc1 =3D &ufs_mem_hc;
> +	};

[Severity: Low]
Should the ufshc1 alias be dropped?  Devicetree policy prohibits custom
OF aliases outside the small set of subsystem-generic ones (see
Documentation/devicetree/bindings/writing-bindings.rst), and nothing in
drivers/ufs/ looks up a ufshc or ufs alias via of_alias_get_id().

[ ... ]

> +	thermal-zones {
> +		pmm8654au_0_thermal: xo-thermal {
> +			polling-delay-passive =3D <100>;
> +			thermal-sensors =3D <&scmi23_sensor 0>;
> +
> +			trips {
> +				trip0 {
> +					temperature =3D <105000>;
> +					hysteresis =3D <0>;
> +					type =3D "passive";
> +				};
> +
> +				trip1 {
> +					temperature =3D <125000>;
> +					hysteresis =3D <0>;
> +					type =3D "critical";
> +				};
> +			};
> +		};

[Severity: Medium]
Can these seven SCMI thermal zones ever trigger their trips without a
polling-delay property?

scmi_hwmon_thermal_ops in drivers/hwmon/scmi-hwmon.c only implements
.get_temp, with no .set_trips and no interrupt or
thermal_zone_device_update() path.

When polling-delay is omitted, thermal_of_monitor_init() defaults it to
0, so on a normal boot below 105 C monitor_thermal_zone() never arms
polling and the 105 C passive and 125 C shutdown trips stay unmonitored.

Adding a non-zero polling-delay to all seven zones (xo-thermal through
sdram1-thermal) would allow the thermal core to poll them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-monaco-gea=
rvm-dts-v1-0-39a5230075c0@oss.qualcomm.com?part=3D7
