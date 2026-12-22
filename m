Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929984;
	b=rFitdjj9NNqSvYo/dXNm2pYf1St5pM28FuTDgCGSKrXjfiZ7CuDIcC5FICT+sTyE6Wcf
	 ytehyRN1pHQSQBaXgzIn41669mq1pKLzI4gvLTHueohMCqlblIa4dEpmCeOWcL241E1j2
	 I7qCQ00abIHH0DgpCVldbdtRjF4Tk3h9C3oS9MHuO0czWI9I+b64zaSs42o6Za/Mii3g2
	 l2h5injEBh9cv2e+yIgnioSrMuazYQmHH97cSezAqpegtJ6h46JyBFxn3H+FVrWydZjDj
	 gVNZ6lu8+Pvh8QiYOa1+4He2Nqp4Up4ymXLoblzmQGXHn450JRTBOvGyeSWA0ZdWR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TKYzTd7OKBGHo1j1ZurHHs6C5K2fhxWbm9CgfrzmxKc=;
	b=Dj50T5BQ8p8eFU5z9FERCPLzaa26aBPZ8vxNfntiAexCp0vJgZ0Zf/LKzRnYuAYsdZ6o
	 upRRpsGzC5ZWs0P+U5eTc9SFlJG+atEkAqOsPAH0CHIPL2hq7JghBph1HoFzrzBSezVP4
	 yoCJ/KCRQRKO5ZcMWZlxXMyUkdFWQalqxULJjECImxgrOWPQt3+aBraSR6bn9dnKQaEFH
	 cgpmdjW/94zRnBM/LlvB4jFr0l4TgCCzT+sA4viRphsmpVMYmwF5agsxrkzSG5tOzdroD
	 UymHamCoTv76K/RxWIK/QQhaOqTVwrHe1oxZrpamNr6VT4HWygjTim8eqCKpKmsCkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW09rUa0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CD9606A31A;
	Tue, 22 Dec 2026 08:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW09rUa0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2FDC1F000DA;
	Tue, 22 Dec 2026 08:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929984;
	bh=TKYzTd7OKBGHo1j1ZurHHs6C5K2fhxWbm9CgfrzmxKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WW09rUa08QH0UdcoYBP6iIfldOEVt1cMrh0ARikEn7qkmu8W6yZXIKlZofr+L2/j0
	 OoJ4K6VCF2D69KO1v9wi//rySANsWZcue/+CO+ft10jmgy4ze6+EwSP6lh6WoxX8Kc
	 05VCAupycSLCTOynpE4oXstOvQ6ZHu8tgJOZ3h/SfdYi+Gs3KmHU8Pt9M9GJkVaBJW
	 MsCI+YoPfwEeyo9tpaAyxnY6QJVb36Jdi0JphDoWy5pOr9vE3JEgOzT7UYeXHkdlVx
	 /R8aG5PkW82xGM/Kj5U4obRwUVgxNpEF6Rh/X1TwWvB/Fm9DUU5dTdLZMd3TVuUw6G
	 RzqM/xsWN6ywQ==
Message-ID: <sashiko-outbox-284037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 08:59:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: qcom: vdda-qref-supply belongs on Nord TCSR
  binding
--

commit 6ca5966fd66c8ef86707620425519694785a87b7
Author: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy: Document vdda-qref supply

This commit documents the vdda-qref-supply property for the Qualcomm Nord
QMP PCIe PHY binding.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-=
pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16=
-pcie-phy.yaml
> index e8a779bcfe836..666f9ee0f4c42 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-ph=
y.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-ph=
y.yaml
> @@ -100,6 +100,8 @@ properties:
> =20
>    vdda-pll-d-supply: true
> =20
> +  vdda-qref-supply: true
> +
>    qcom,link-mode:
>      description:
>        Reference to the TCSR syscon register containing the PCIe link mode

[Severity: Medium]
Should vdda-qref-supply belong on the Nord TCSR clock controller binding
instead of the PCIe PHY binding?

On Nord, pcie_phy gets its reference clock from tcsrcc via
TCSR_PCIE_CLKREF_EN, and tcsrcc-nord.c owns the clkref_en gates for other
PHYs such as UX_SGMII and UFS as well.  Putting the QREF supply on the
PCIe PHY binding encodes the wrong hardware topology in the DT ABI.

It also leaves other consumers of the shared QREF block without regulator
voting when PCIe is disabled or unbound, and loses the clk_ref sequencing
guarantee that QREF regulators are enabled before clkref_en is asserted
and disabled after it is cleared.

Following the pattern in qcom,seca-tcsr.yaml and
drivers/clk/qcom/tcsrcc-seca.c, qcom,nord-tcsrcc could be split out of
qcom,sm8550-tcsr.yaml into its own binding documenting the QREF supplies,
with tcsrcc-nord.c migrated to qcom_clk_ref_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-nord-pcie-=
vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com?part=3D1
