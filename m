Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287735;
	b=R7ejmTdFbkHpRcfpMBcJVHPX/T24K+pEFuxn6vLpc3BKAgG/cZ45acc1RpYAZCqpXRzL
	 1rTRPA+ML39zQLCD4mBuVXtH/mBO5JAHvFkb1xBlSyKA8GCk84RAV2mz0ans6O/hYueLC
	 ado+77nWSrusD020z3VuKhQ6070gh0o8glJuJZrdU4sIMAAUbKePt8D+iWIinj4H7Qu3L
	 4+TPMzJXKhdzrm20nMzREjgv878gfqAPGm7YGtnwFlehDkP0xqBZHQktcxmNpRuTxt3nF
	 sTHk421Us2sU94bSGNfso1THkZKVqnICipTyhYFyGETceV7+Wb3WRumTf3X/Y7Y+JxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RF+o6Kz8VxVgUHJPfzBRWZ+fn+7LYUuLmgxCrkJQj/s=;
	b=BfVzDyLAU/DIONSAfdc8hrB0t1KEevFfJ9Og1t3vU4cpcwmJPIRJj+CgaXjc4qoPsfi1
	 woqTKRnDR0EAs9118egNwS7z5pgL9ylqVMheUbWoRcFdPhXue0+93/5xIspuTSTyoVWQt
	 nFlUgOvIoLGoXcoTV0nG+C6xJe1EsbwE8kAcdUUXBQuMpOXd/OGu8/IIfer7V/or7l+a/
	 6XcWIMxiK4h+id4vOWC0g0Valn0xPepUc5+fQNSGcBN+RLmvzt1G/YpXQ9AQmpgqCAL/9
	 MgErxJ7Z8kQ6MeiRlDJFeBDe6lj0JcgWTXD8t9btIW0EbnneaZ4JutVvDZQpX/W+AoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVQP8YGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291AA606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVQP8YGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE0C1F01568;
	Mon, 14 Dec 2026 22:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287734;
	bh=RF+o6Kz8VxVgUHJPfzBRWZ+fn+7LYUuLmgxCrkJQj/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SVQP8YGXNlPCjtVsIj+194uUKBV/TJGL2df1tL47LlrYH8wAGGArOU0yMBsaEzWEr
	 bbKthYSUI5Q3ku8tyPLSupWDAiLfR/V+nVVzfZJx27w8LRuNucXfrGziiYK46lDymQ
	 FolSr9nrwRSXaOoYuW9T1aUNO8roibHOCgV7zuydrfgzEiUkT/BRePGcPIqHbm9oEd
	 VUnOF+dsb3pXfJkruDeqWF4kNKgcJBohoBc5cMX5FRllXoFVGccC5DwK7BRdNbfmHs
	 MOk5TkQ97CI1cmo5yMCS4REp8a/b8w2QLBmMH3vQbuLoJMHAkVdCx+8hAKwarrZ8x3
	 EDOmS+frHQVpg==
Message-ID: <sashiko-outbox-269549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: maili: add LPASS audio
 subsystem nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214222601.1920473-4-prasad.kumpatla@oss.qualcomm.com>
References: <20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com>
 <20261214222601.1920473-4-prasad.kumpatla@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 22:35:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: wrong swr2 port 3 sinterval-low value in
  maili.dtsi
- [Low] arm64: dts: qcom: missing maili compatibles on lpass_va_csr and
  lpass_tlmm
- [Low] arm64: dts: qcom: non-generic node name va-csr@7ee0000 in
  maili.dtsi
- [Low] arm64: dts: qcom: out-of-order LPASS unit addresses in
  maili.dtsi
- [Low] arm64: dts: qcom: deprecated din/dout-ports properties in
  maili.dtsi
--

commit 355524d1365f6a028658901b11f31b84bacafc8b
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: maili: add LPASS audio subsystem nodes

This commit adds the Maili LPASS audio subsystem device tree nodes,
including the ADSP GPR services (q6apm and q6prm), the RX, TX and VA
macro codecs, the RX and TX SoundWire controllers, the VA CSR clock
provider, and the LPASS LPI TLMM pinctrl node.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..c41b74082834a 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi

[ ... ]

> +		swr1: soundwire@72d0000 {

[ ... ]

> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[Severity: Low]
Can qcom,din-ports and qcom,dout-ports be omitted from swr1 and swr2?
Both properties are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml, and
qcom_swrm_get_port_config() already reads the port counts from the
hardware SWRM_COMP_PARAMS register.

[ ... ]

> +		swr2: soundwire@7e90000 {

[Severity: Low]
Should swr2 (0x7e90000) through lpass_tlmm (0x7f60000) be placed after
llclpi_noc (interconnect@7cd0000) instead of before lpass_lpiaon_noc
(interconnect@7c00000)?  Child nodes with unit addresses are expected to
be sorted in ascending unit-address order.

[ ... ]

> +			qcom,ports-sinterval-low =3D /bits/ 8 <0x01 0x01 0x01 0x03>;

[Severity: High]
Should the third entry (master port 3) in qcom,ports-sinterval-low be
0x03 instead of 0x01?

hawi.dtsi sets swr2 qcom,ports-sinterval-low to <0x01 0x01 0x03 0x03>,
matching other Qualcomm SoC TX SoundWire nodes.

With 0x01, qcom_swrm_transport_params() and qcom_swrm_compute_params()
program port 3 to a sample interval of 2 instead of 4.  That collides
with master port 1's slot schedule (si=3D0x01, offset1=3D0x00, offset2=3D0x=
00,
lane=3D0x01) and breaks TX capture on codecs mapped to port 3.

[ ... ]

> +		lpass_va_csr: va-csr@7ee0000 {

[Severity: Low]
Should this node use the generic name clock-controller@7ee0000 instead
of va-csr@7ee0000?  It is a clock provider (#clock-cells =3D <0>), and
Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml uses
clock-controller@7ee0000.

> +			compatible =3D "qcom,hawi-lpass-va-csr";

[ ... ]

> +		lpass_tlmm: pinctrl@7f60000 {
> +			compatible =3D "qcom,hawi-lpass-lpi-pinctrl";

[Severity: Low]
Should lpass_va_csr and lpass_tlmm include SoC-specific compatibles
("qcom,maili-lpass-va-csr" and "qcom,maili-lpass-lpi-pinctrl") before
the Hawi fallbacks?  Without them, Maili DTBs cannot distinguish future
Maili-specific quirks from Hawi without changing the DTB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222601.1920=
473-1-prasad.kumpatla@oss.qualcomm.com?part=3D3
