Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355804;
	b=vqz0M53RzyliUkjv1GjSAnWXZQQSVjQkO443xuWVM+cvOA8P8B674PJbsJzVizMjq3yU
	 jJHfDEo48cmgjLncQRkxhA2k2A3Y3Cw/TYgn1yFODL6+PcWs3nB0VnLKQkOnMdyUr1tHF
	 jNn0f5JVKqSLZLkFcFTwpDNXC8cLvdAnbQAbBOYpuEt3BNpxe/ItGcoh6UZXYIqy0pWiT
	 LSmj2oRF/mwsEUioywFQzZLMO5F3EinTM8csrgRDzRFhC8DdFZbVhNT97UmcUy7mtSF7O
	 kb8qhu+eFdSZcywLhkARY39a/tIQ714sSgMiCnaOebKJrkzndP0DSXqwt/4leOP8/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VwL54Yc5XPZWLKjHtp4wv811HRmiWGxeyQv8BHCMuTY=;
	b=kiDBqWgc3XjwjeStpB/Ddu8cgoWinx1AMWw3sJTTEDcBGEPr0y3TzDcMOou4hfpsnMwf
	 jLTpnIXFiXt6l9pm1UfMV7NOOIBf+NOTnsnUrokIuT63GMgvMD4Gs9blHRt3zayghMuuo
	 JZIA6ALCmF5nTbog1bOi12C3rfVF6VwZVkW6ezteazPXze8KyGqpzsNRfysWhxLivgNBG
	 xACGfy9+/2IfaSnqGLgn+Np6cZX+sCg2QjTlRv7u2Q7BwVmgeLQHMzKLo7LFbB4ntxKLt
	 n+J9WutxhZawVklZRCqCLJn/uv8dz19ym00/W7IyTSbsJt5UwRLMr7hac9OoEbJ40gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC44yMAX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DED606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC44yMAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA321F0156A;
	Tue, 15 Dec 2026 17:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355803;
	bh=VwL54Yc5XPZWLKjHtp4wv811HRmiWGxeyQv8BHCMuTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AC44yMAXARHeHy+chhOQvVYkI33MS4nrnPFkHybEAjbPsFWSW8YGKabfjaIOT/t4u
	 buMlcu+MwV+YpMRg/QmMsO+Wnks+w7cauceNfWKRx5xTVxRuqS6ndtdAhnr60VWOcD
	 Z8eiERDIc7HxBC9dRHlDMdw6KyIUDbRYIUd2QVyf40vG9omOTeqiEiF98hUFv/pvhW
	 Ijgas963Hc6JIooEFXyPXb3grTt3PotDtQTDv5AskjgTltWAqvIN/NtgPaANX7IS6T
	 W1k3yf00pZnj6St++vl8fXOBiTNDzWxj+P+Id2Vz/3Wvzo+srmyGGrLVpNoV5iE/c/
	 CbwfV1OBlw03Q==
Message-ID: <sashiko-outbox-271162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/14] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 17:30:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: omit resets for MSM8974 GCC_USB3_PHY_BCR
--

commit 1dbded577f9a9b1dc703061534c6519cd82184e7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY

This commit adds the qcom,msm8974-usb-phy-ss compatible string to the
IPQ806x USB SuperSpeed PHY devicetree binding.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-s=
s.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
> index 6cf5c6c06072c..67f86521c5806 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
> @@ -16,7 +16,9 @@ description:
> =20
>  properties:
>    compatible:
> -    const: qcom,ipq806x-usb-phy-ss
> +    enum:
> +      - qcom,ipq806x-usb-phy-ss
> +      - qcom,msm8974-usb-phy-ss

[Severity: Low]
Should this binding also define a resets property for qcom,msm8974-usb-phy-=
ss?

MSM8974 GCC provides a dedicated GCC_USB3_PHY_BCR reset alongside
GCC_USB_30_BCR (in gcc_msm8974_resets and
include/dt-bindings/reset/qcom,gcc-msm8974.h).  The DWC3 controller binding
(Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml) only allows a
single reset, which is used for GCC_USB_30_BCR.

Because this schema enforces additionalProperties: false, MSM8974 devicetre=
es
cannot describe GCC_USB3_PHY_BCR on the SS PHY node without failing
dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b3-v2-0-355309fd8af2@oss.qualcomm.com?part=3D2
