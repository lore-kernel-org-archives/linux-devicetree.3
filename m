Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528689;
	b=3GjMU8ryRIuZoWiVw/qXu2tQEvgm3m3i0vsXhqcYyepRxbUcu4BNnaSPcL6LKkNwfuDR
	 10KGn/bfsbj+2ntT1XrJ3AcscWT5lxbJyQLypHHOXlVw8RGQLsMdsCzpP1LdlCQHCsY8F
	 QiTzoCJMok0HnBoBD0Cw/uRvSjQTU6rwPnaPBxyfodcZnMigxsg80KAy2RKQ7X2lL2G5B
	 03JHXshzLr11PO8p1P4H+Ve5uEiP+bCF8CaSMyHHRD8BFtDF5rx6qnygASKznfZGeFIBp
	 8HRMeCqeNiz1+QX7gLmzkzx049XiJbvO15+Alv+2RVptqxFJx0PQ5u9Vrgf6pooWTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ypZuknzPcPyiVw7srn8ukYyBimzf9dtN50oPAv7Xv4w=;
	b=hJqVpy9MhNVd5X2NciRwol6HKGskn5AhjsRBCx+PEj0069pcMCRj0gYF7BSYg3SkDen5
	 9W4mgzLYy2Nxl7fV5BsZOH9KzOI25gzeI4GNGZ1ZMhNLTeg1MUwE+aePd3P+GHevJF1dd
	 AOWU/+Qpz9Z/XDOr4offlkMXFmSbBtdyrnBNyG9x8DFtPzveL4i0ju0jWzyllWLWeI+cC
	 BzcU0nq/6flZigqAhHa16hblsZ08pw7BHvzLcX//JzzF7dzideynfDoYJJdh7fVBelFoE
	 AvF/7gbeEj23j4Vo1+s2OX8IwUkerHA57ccYFGpzho0cxDQ6+YRH2UlWdOCyJA+WtFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDedn4Zo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5604C606A31F;
	Tue, 29 Dec 2026 07:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDedn4Zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB271F000D9;
	Tue, 29 Dec 2026 07:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528689;
	bh=ypZuknzPcPyiVw7srn8ukYyBimzf9dtN50oPAv7Xv4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QDedn4ZoTUmTznGT9LIzWU5E3EJU0iDd4c/7ta92nMbFCnDGHRkJg67N0oGu1cPrL
	 WtrEeuD4heyJ+95Z6BOjqv+TEyeUWhi5FmqaQGf3A6AGoXGceujPw7pd+/LTtqN5P6
	 SyZPj+T2TKcAQZVy2ta3P6yQNeXlyoGQkMfdkjV96LRFMhLg2vKDKLmINAXuS0fLeL
	 Fo1nrc/Uv8QMixhcjfYDQCqSUjwSqqUzFxSifaO+IQK74H/hZomUlTUze0rP1eIupO
	 a9NXl9nPfGsvf4+ktfFM35OKJzCibKxekmS5Gy5th060jz4Lqq1zq2Z4IqEL6ol0XH
	 CdePweAQ/68iQ==
Message-ID: <sashiko-outbox-291241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/6] arm64: dts: qcom: kaanapali: Add TrustZone
 diagnostic log
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-2-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
 <20261229-qcom_secure_log_rfc-v2-2-e04302779d2d@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 07:18:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: undisclosed simple-mfd on mmio-sram node
  sram@14680000
- [Low] arm64: dts: qcom: commit message scopes kaanapali.dtsi edit to
  Kaanapali-mtp
--

commit f2ce3651c2d015dabd7b79493b964637cb3e76e5
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Add TrustZone diagnostic log

This commit adds the TrustZone diagnostic log node at IMEM offset 0x720 in
kaanapali.dtsi and appends simple-mfd to the parent sram@14680000 node.

> Describe the IMEM location containing the TrustZone diagnostic buffer
> address on Kaanapali-mtp.

[Severity: Low]
Should this say Kaanapali instead of Kaanapali-mtp, or does tz-log@720
belong in kaanapali-mtp.dts?

The diff modifies the shared kaanapali.dtsi, which is also included by
kaanapali-qrd.dts and kaanapali-xiaomi-nezha-common.dtsi.  If the 0x720
offset or 12 KiB size is MTP-specific, non-MTP boards inherit the wrong
values; otherwise the commit message should refer to Kaanapali.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index cf17ccd20d3a1..7e7f337d67d9a 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -6800,7 +6800,7 @@ tpdm_ipa_out: endpoint {
>  		};
> =20
>  		sram@14680000 {
> -			compatible =3D "qcom,kaanapali-imem", "mmio-sram";
> +			compatible =3D "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
>  			reg =3D <0x0 0x14680000 0x0 0x1000>;
>  			ranges =3D <0x0 0x0 0x14680000 0x1000>;

[Severity: Low]
Is simple-mfd valid on this mmio-sram node?

The commit message does not mention this change, and sram.yaml does not
document simple-mfd.  As noted in 33cd898a0f06 ("dt-bindings: sram:
describe the IPQ5424 IMEM as mmio-sram"), Qualcomm IMEM modeled as
mmio-sram is on-chip SRAM rather than a multi-function device.

Because sram_probe() exclusively claims 0x14680000..0x14680fff via
devm_ioremap_resource(), any child platform driver calling
devm_platform_ioremap_resource() will fail with -EBUSY.

Matching simple-mfd also causes of_platform_default_populate() to create
an unused platform_device for pil-sram@94c, which qcom_pil_info_init()
already looks up directly via of_find_compatible_node().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom_secur=
e_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com?part=3D2
