Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967620;
	b=Pv+czrW9CsGQe43fhObLkipC1TdAucFHErK4WEd0WiRJUN3wQTCIRZqYUf4SIi055F4U
	 hbupbWm5CN/+NHgYJZ10iyiiSptW5JdLrU58sMgilMYCCNdNqxHTsEFNVMDkBGER0Vgus
	 ANO0nD01B5RIvYslwdT+SigPZb2zqVG9k1hJVYwdUwgF59cgSbzqaCMY8S//ET4U70VcU
	 rT0sWpx8n8NJuPzMClNn8/9DUuDL3Rl4++stW5y/wnqtfxaPA8ev7F0OnUD8clOFjOtYd
	 x4znZIyAo3x2o0yBIYZJ2d9voSmlvru9BESjjtm+zXI8HE8bgMTJOg0fzyGgmDGylkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9dVnAD1+rdavNTlOT/Hc+z4S7Q48TsWOIKHKjBgk2+8=;
	b=ZYaGuCfIdC3lcmfzxO52avk1RrXUEzZxftxCrz3S/Y/HgAPowACIUckNvdbGUfRt7uvR
	 UyWSfZepJSy0gMXs8Rzsshz/+Q/ReSAkFHnr/s7clGBrAo5CTN+Gl6rcGCRnj8uZqXnJH
	 9V/rKv0P0eYQ0qc5nadIydPOGnVQGS9Wus0BNvV+GG78jcLaLoUDYWZgjNA/BE24IusWx
	 guIfjViSuYQgwXItrxqmEd2ufW/IwHvNv64T7k+SFmt7G5drXJQIbskwpX05L8nlhmzkv
	 SdNm7yt5Wx6MZ4g/y/2RhYQbpjk0nCAin4x7IYXdX2PYntaIOi0mixvgF+pcIRni5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDrFSomO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3829606A31A;
	Tue, 22 Dec 2026 19:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDrFSomO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF571F000DA;
	Tue, 22 Dec 2026 19:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967620;
	bh=9dVnAD1+rdavNTlOT/Hc+z4S7Q48TsWOIKHKjBgk2+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MDrFSomOq6sbUWETrVUm1BmdJuDQ1setdp8/zn0aKRpbtIfPwgJdErLqpeQCYKEOB
	 nP/mi+RKHQVVTc2WierzSGqOoHXsAB5a96nwRrwN1/Gz3UActXOr0gu1r9s5wy8M+Z
	 wh+K1uNO4KiMP+mWhkXTSzcqvkkdbaLqICn+SEHzQAnbdBDIhKoe1nuI47uwqFUqeY
	 oA1qDchaQ3XbrLO3Bxacr9I/wlOupGv7M8gGV24NWdlV+T3wGk/jQOJYgyjnf90svI
	 W3wyHb26hzQ0sy2WMTRThAwLO1oUAJ6CAOIgeYtITZri5OAQOlpytda1lLdseRyeLF
	 HBo8GI//u+27w==
Message-ID: <sashiko-outbox-284880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] arm64: dts: qcom: ipq8074: describe APSS CPRv4
 fuses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222191825.1086039-5-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-5-robimarko@gmail.com>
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
Date: Tue, 22 Dec 2026 19:26:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: ipq8074: over-declared reg size on
  cpr_efuse_ro_sel2
- [Low] arm64: dts: qcom: ipq8074: duplicate qfprom unit-addresses fail
  W=3D1 dtc
--

commit fe2d599317a43a604410fe0ebd15d8d6dc154c3b
Author: Robert Marko <robimarko@gmail.com>

arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses

This commit adds QFPROM nvmem cells for the CPU speed bin and APSS CPRv4
calibration parameters to the IPQ8074 devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/=
qcom/ipq8074.dtsi
> index b1093fbbc15a7..d3ac8a6e34935 100644
> --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> @@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
>  			reg =3D <0x000a4000 0x2000>;
>  			#address-cells =3D <1>;
>  			#size-cells =3D <1>;

[ ... ]

> +			cpr_efuse_ro_sel0: rosel0@249 {
> +				reg =3D <0x249 0x1>;
> +				bits =3D <0 4>;
> +			};
> +
> +			cpr_efuse_ro_sel1: rosel1@248 {
> +				reg =3D <0x248 0x1>;
> +				bits =3D <4 4>;
> +			};
> +
> +			cpr_efuse_ro_sel2: rosel2@248 {
> +				reg =3D <0x248 0x2>;
> +				bits =3D <0 4>;
> +			};

[Severity: Low]
Should cpr_efuse_ro_sel2 use reg =3D <0x248 0x1> instead of <0x248 0x2>?

With bits =3D <0 4>, this field fits entirely within byte 0x248, so length
0x2 overlaps byte 0x249 used by rosel0@249 and rosel3@249.  The nvmem
core recomputes the byte length from bits so runtime is unaffected, but
the other single-byte cells here all use length 0x1.

> +
> +			cpr_efuse_ro_sel3: rosel3@249 {
> +				reg =3D <0x249 0x1>;
> +				bits =3D <4 4>;
> +			};

[ ... ]

> +			cpr_efuse_init_voltage2: ivoltage2@238 {
> +				reg =3D <0x238 0x2>;
> +				bits =3D <6 6>;
> +			};
> +
> +			cpr_efuse_init_voltage3: ivoltage3@238 {
> +				reg =3D <0x238 0x1>;
> +				bits =3D <0 6>;
> +			};

[ ... ]

> +			cpr_efuse_quot2_offset: quot2-offset@23c {
> +				reg =3D <0x23c 0x2>;
> +				bits =3D <7 7>;
> +			};
> +
> +			cpr_efuse_quot3_offset: quot3-offset@23c {
> +				reg =3D <0x23c 0x1>;
> +				bits =3D <0 7>;
> +			};

[Severity: Low]
Do these duplicate unit-addresses trigger W=3D1 dtc warnings?

Four sibling pairs under qfprom share a unit-address (@249, @248, @238,
and @23c), causing W=3D1 dtc (-Wunique_unit_address_if_enabled) to warn on
each pair.  The nvmem cell bindings allow appending the bit offset (such
as @249,0 and @249,4) to keep them unique.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191825.1086=
039-1-robimarko@gmail.com?part=3D4
