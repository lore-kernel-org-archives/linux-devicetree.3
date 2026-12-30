Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670313;
	b=TrfgX8tTjXHWwYEfOVoCQvrWP+9v/mEUEdEGKbLr3rL31OeS7Qr8bQGeGilJkRojOdSG
	 LzZ4SVciDgI3FIq8XgYlRYUkF+ju9AO27JL3SUfZ5gIF2fqyaxYCv8P7YJLXKjJ8XWaki
	 TArahebcPqbFw3Fv71hMX/ZECKWW6HB/W9pYTJpW9Pmk/cSSQ9oyxVOfsSVwAsxPBvsCQ
	 uPUlTXN5ZyCERecJCgRZDMqO86fTlY5S365a63HGLqvm9ZLXPpZWrNNNlgi/kOf0SYivh
	 vXyd3GYZX1ZCsFgZ5nMP5ZLKBmW/+DH85LO7jYyIiA6JR5r8uvOOOVxlqrz1MqOEJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=krq5m/+3PkEMZk05S6O5lmXeBaQsWWDWt+nNr2aXvQM=;
	b=WDaI4StLGKaUUuMqrobdesItbES8uioy7/ITM3toK8vs9GOWfBLZH4VHCCpAViyReEh+
	 4cQuc1J1ILtuEe5SKNxPOZ+zrC1I9JPVqwZC3gfoNlkLLCMurp/p4vU26zqIjiSYTVLPD
	 XdhaB2jWuRQOHp2CUdSCfPeNYYny+AwlLIjgHGAT8zeWW/ExiuQanxage8STVdqMyWH64
	 ANiVhB3Q/d992jTFiFnBaWn5hr3U3TYrQ4hYIUAcE7Q8UOXoK8Fho8shbsxVVPHvEUUtX
	 W10qs5uY1d3L8DhNbtZE0J7IJ9NxnyDVGWP4GdrLHopVIZz2U9YInocSbqzsFuSyMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2sXAuuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA11606A31F;
	Wed, 30 Dec 2026 22:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2sXAuuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A071F000DB;
	Wed, 30 Dec 2026 22:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670312;
	bh=krq5m/+3PkEMZk05S6O5lmXeBaQsWWDWt+nNr2aXvQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M2sXAuuFSM51ySrZKUaZMfu6cq/b0bg49i1JWxlLi8TGB2LJDKWdFD0GhEmskNP+R
	 zOGcDRWBEEKcLoA9WkKSMJNwJP+izUOAHkNJIrhcPc6qWUoufOAaKnJnw1bHUIw+A0
	 T+ht8n87gFnDwLCCFY+UuHS/eP2Nj/UTaUO/FlCD/Y7s+5tkyetalzYjZ2bRrgr2xD
	 BzrvbylXkLplEmZiDTE3zcXfVD2dJM2WusPih2lIXZkz9CQ6T14eLyrRA6p58KY55o
	 n8uA+9ayB4D+AtC4DjXc3VwWJpaRi/bMG9CcZ0KkF21wt0apSsB2OO8lPmpB4rhkrD
	 kEWfRTDXhYn7g==
Message-ID: <sashiko-outbox-293371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: maili: add LPASS audio
 subsystem nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230222450.4076164-4-prasad.kumpatla@oss.qualcomm.com>
References: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
 <20261230222450.4076164-4-prasad.kumpatla@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 22:38:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: wrong swr2 port 3 sinterval-low value in
  maili.dtsi
- [Medium] arm64: dts: qcom: missing maili compatibles on lpass_va_csr
  and lpass_tlmm
- [Medium] arm64: dts: qcom: swr2 wakeup uses PDC pin 8 instead of pin
  40 in maili.dtsi
- [Low] arm64: dts: qcom: deprecated din/dout-ports properties on swr1
  and swr2
--

commit 5379005b80599349864533538cb8c938127a554d
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: maili: add LPASS audio subsystem nodes

This commit adds the LPASS audio subsystem nodes to maili.dtsi, including
the ADSP GPR services, Bolero macro codecs, RX and TX SoundWire
controllers, VA CSR clock controller, and LPASS LPI TLMM pinctrl.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..87d63c9a513ad 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi
> @@ -3986,9 +3988,125 @@ compute-cb@8 {
[ ... ]
> +		swr1: soundwire@72d0000 {
> +			compatible =3D "qcom,soundwire-v3.1.0";
[ ... ]
> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[Severity: Low]
Should qcom,din-ports and qcom,dout-ports be omitted on swr1 (and swr2
below)?  Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml
marks both properties as deprecated, and qcom_swrm_get_port_config() in
drivers/soundwire/qcom.c already reads the port counts from the
SWRM_COMP_PARAMS hardware register.

[ ... ]

> @@ -4010,6 +4128,200 @@ llclpi_noc: interconnect@7cd0000 {
>  			qcom,bcm-voters =3D <&apps_bcm_voter>;
>  		};
> =20
> +		swr2: soundwire@7e90000 {
> +			compatible =3D "qcom,soundwire-v3.1.0";
> +			reg =3D <0x0 0x7e90000 0x0 0x10000>;
> +			interrupts-extended =3D <&intc GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>,
> +					      <&pdc 8 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "core", "wakeup";

[Severity: Medium]
Is PDC pin 8 the right wakeup interrupt for swr2 on Maili?

In hawi.dtsi and kaanapali.dtsi, swr2 uses <&pdc 40 IRQ_TYPE_LEVEL_HIGH>.
Maili's qcom,pdc-ranges =3D <0 288 202> shifts parent_base by +32 over
Hawi's <0 256 196>, so <&pdc 8> yields the same GIC SPI 296, but
qcom-pdc.c uses the DT cell as the physical PDC pin index for IRQ_CFG.

Other PDC users in maili.dtsi (spmi_bus0, spmi_bus1, remoteproc_adsp,
usb) kept their Hawi pin indices, and maili_pdc_map[] shifted upward by
+6.  If swr2 wakeup is not wired to PDC pin 8, qcom_swrm_probe() will
program IRQ_CFG for another source and miss TX SoundWire wakeups.

[ ... ]

> +			qcom,ports-sinterval-low =3D /bits/ 8 <0x01 0x01 0x01 0x03>;

[Severity: High]
Should the third entry in qcom,ports-sinterval-low (master port 3) be
0x03 instead of 0x01?

All other swr2 port arrays match hawi.dtsi, where qcom,ports-sinterval-low
is <0x01 0x01 0x03 0x03>.  qcom_swrm_port_params() programs this value
into SWRM_DPn_PORT_CTRL_BANK and qcom_swrm_compute_params() sets the
mapped slave port sample_interval to pcfg->si + 1.

With 0x01, master port 3 gets sample_interval 2 instead of 4, doubling
its transport rate and colliding with master port 1 (which shares
offset1 0x00, offset2 0x00, and lane 0x01) during multi-channel TX
capture.

[ ... ]

> +		lpass_va_csr: clock-controller@7ee0000 {
> +			compatible =3D "qcom,hawi-lpass-va-csr";
[ ... ]
> +		lpass_tlmm: pinctrl@7f60000 {
> +			compatible =3D "qcom,hawi-lpass-lpi-pinctrl";

[Severity: Medium]
Should lpass_va_csr and lpass_tlmm include Maili-specific compatibles
ahead of the Hawi fallbacks?

The commit message states that this patch adds Maili-specific LPASS VA
CSR and LPASS LPI TLMM compatibles as fallbacks to the Hawi programming
model and uses them in maili.dtsi, but neither node lists a Maili
compatible here and neither binding schema was updated:

- Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml
- Documentation/devicetree/bindings/pinctrl/qcom,hawi-lpass-lpi-pinctrl.yaml

Omitting qcom,maili-lpass-va-csr and qcom,maili-lpass-lpi-pinctrl locks
shipped Maili DTBs to bare Hawi compatibles, preventing future kernels
from distinguishing Maili from Hawi if SoC-specific quirks are needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230222450.4076=
164-1-prasad.kumpatla@oss.qualcomm.com?part=3D3
