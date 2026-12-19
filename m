Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655681;
	b=AVpfJvTemHP1hXcQdBGWR0kX4G0YjurVS1TuINaWtPnTxTv1oMkCfQP4Kskri/liPnzv
	 SaB2UAsO8/JslClCoIoDrfLQevq7vKHeUAxSaYWbAPk5jAGjekvpxYj3N+p9Kox/GeqB7
	 lOrkdlZIvaBluIlZ8ZiB5QA78lY02bTaZ/nEyYYKPQ9Lkiz3yOVV0rcsQJTJ20K5z+O/L
	 bgNA9ewQsRiAx3J+F6QSVrpR5usBN1UUCnA6ptg21Ckfk5iHqiJUVmRezq2GFdixzJEAb
	 gxLyonqJqYstG772rsrwajx2T9FiI6e/pZCNgUT4e8xRICrs3wE3/KPrx9tGkA6CY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZJz5UcvFwLQq6TjobU02huQQiCX/jRa/HNe+0Q96K3E=;
	b=NrofSu2FNk+JRqgdBO48lPR7PBJJd0fKYjMlDsXXpt9XDsjIr1Xqbr9cvZxEIa7yPS2p
	 f42bk7ECCcouVRgBWI595DA8TD3TDcc4bsREgs2it5IvG6xzVurMlRs6Osb42LzRcoreo
	 RB5j7UtHbPKU8wH/s2O3GWM9bVJ/+pcIQQOeUdpYgf2wENu4pN89jn0aIiRcbWbKfRRt4
	 RNw4zyRYZPU23+4YoMxqZw4vTWDey7cyDFB3xuyl3XuGdsEQYfw3Ei0eZPkXgpxZ9jS+J
	 NHT7hvIK+hbU4fVQiXdIudI5Ye3i2jfSCLRZRFXylN+/tktI68qepd6JyESSCzwLKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGMj2Sfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0087606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGMj2Sfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811201F000D9;
	Sat, 19 Dec 2026 04:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655681;
	bh=ZJz5UcvFwLQq6TjobU02huQQiCX/jRa/HNe+0Q96K3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jGMj2Sfyz/2RzLSOJWtY6r9WL0LZCvlkvOYj1T5FKdDVt5iSC/ZowGyUOAIYMpwTX
	 Qf8BsluTzCcM3RO94Mk175jnyAfBmSyodEOXZTz/9vz0YSPNi8+V+1AQYQwndTA+Y/
	 zsUJdMuIRYzrq1Z33/DW8HTrm6lO82X6zWywZ5BXsX7R1s3UzWzjeVVbho1fhe91bO
	 DkiknE9NgezmMXmXEj7ixldMXSp8TfPkAF9Lhqk8giz/oKC/0do/LEUN1bI0r8YXAD
	 9dEVraliPW6ZPMAPbLnJxyJtf3AZfnBerxdzates0ErhbHTvMWkzOZ4vsaY/nKn0aP
	 k2G7QLgsOdWBQ==
Message-ID: <sashiko-outbox-279006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/12] arm64: dts: qcom: ipq5210: Enable the PWM
 block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-9-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-9-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:48:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ipq5210: pwm@1941010 missing status disabled
  in SoC dtsi
--

commit d890dd2235cae07459d375fcc4f2b7de0369f724
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Enable the PWM block

This commit adds the PWM controller node and pinctrl state to the IPQ5210
SoC devicetree and enables PWM on the RDP504 common board file.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index 4763c192ba5c1..68803abb4fafc 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi

[ ... ]

> @@ -422,6 +429,15 @@ tcsr: syscon@1937000 {
>  			reg =3D <0x0 0x01937000 0x0 0x2b000>;
>  		};
> =20
> +		pwm: pwm@1941010 {
> +			compatible =3D "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
> +			reg =3D <0x0 0x01941010 0x0 0x20>;
> +			clocks =3D <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clocks =3D <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clock-rates =3D <100000000>;
> +			#pwm-cells =3D <3>;
> +		};

[Severity: Low]
As reported by Konrad Dybcio on v9 [1], should pwm@1941010 have
status =3D "disabled" here in the SoC dtsi?

Without a status property, the node is enabled by default on every board
including ipq5210.dtsi, which causes ipq_pwm_probe() to enable and
exclusively rate-lock GCC_ADSS_PWM_CLK at 100 MHz even on boards that do
not use PWM.  This also makes status =3D "okay" in ipq5210-rdp504-common.dt=
si
a no-op and differs from the other IPQ SoC dtsi files.

[1] https://lore.kernel.org/r/b037ab92-0446-40ff-872f-ab73e82232c1@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D9
