Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630544;
	b=X5IeBUZNvZpd/GWGa8YZ/k04q33bb39crmbqh0tT1vstGUYgva3DqeVItCzKjwKev/v+
	 uSTplUwhDTF7BIozmH1xYpdIq3dZZSkkr9Kh5nGUZI0TB1JQMRVuNVSEXXntdX02VZe71
	 hhOLAbsJrHoH0doVY1qqpS8JUFDh53da8cfYexW63ZK8SV2buwKglOi5ZyTadBlm3TGp4
	 dBT4WO24lYwG6qDWPt6Okpi1g+1x+WlYz6Xi/L2cw5bIeL5/PluYIgCXl/DWVgG/iYYX7
	 ijHFByLoQFXK4Nu2gr6NQWSIv+Q0ffhBPSgf/4vvALyy07Hayu2/ppw1VUzB42V3ZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+zoD8QBLeRWUhNv5OSRP+MfGqYV7bQmE0p+ESNmsVUE=;
	b=JvYwU8yCU6S3zfRBratD0Nh0h6pc0dm4szdnxjrCj2T1kSNO7VuIc/A5cfdhwA21udY4
	 cOfHeaxIBpLkkZrLfyaYcpi4VjZ4lvnG4glfZ2BKtgdoembqUsRCQgVbwyyxbkivhcUxl
	 CTI4sv22GeqmUcvGSMT31131iIpfBEilbPNVPBTK57a/rR/g336HT2ZJ+7coR5H6BBW0l
	 hqQxVUK+/XGhVt8zjNyWDwGj3sn8SyaV3V5hKl5dS9CbtXLcem2QBTcuNM9fCcmNpHaOY
	 LrY95PDQl0m43qPJmrbH4yFVym0gxkchY9e/UlslpdnRlIHvI22E08AdCagfmCHgkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5PoqAsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300F0606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5PoqAsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919631F00936;
	Mon,  7 Dec 2026 08:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630543;
	bh=+zoD8QBLeRWUhNv5OSRP+MfGqYV7bQmE0p+ESNmsVUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B5PoqAsDm2S+NRGPs+WM02cQ/WxZosq/iUo0f4X4Spmd7wwIQ2gNLeTM15qDc2rza
	 qjX/fCWTMSH/XWBYvo+u9QhrHD2Vr3AQHMsKOaqVYKvWD7h2E7IzcAh3Xg14Yrx7/8
	 f5X0bQ/Ff0T1SBmCbcuCM2Za4MX+qz12z7QJ+UgJR4Vmk9oqZv+6vo6yQW22YsZx/8
	 X1YPdC1JHEQgx6xwjUUg86NOcYEJ8hYNc2sixus+iSfsx/RRrd/sctwJ0AZNt0oUWf
	 1Ktcd4Jv9kyom8bOmAlZkOQUf42fdGEMzEqCM/BISnIFFsJ4ErOx0hI16Udh3UVP8d
	 7O67JxBtpPTxA==
Message-ID: <sashiko-outbox-253527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:02:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sc8180x commit message says two CCI
  controllers exist
--

commit 71075cb026f4339e0bd950a2799e0fc9ed0d7097
Author: Robert Ijtsma <robertijtsma@gmail.com>

arm64: dts: qcom: sc8180x: add CCI nodes

This commit adds the cci0 and cci1 I2C controller nodes and their TLMM pin
states to sc8180x.dtsi.

> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.

[Severity: Low]
Is "the two" accurate for SC8180X?

include/dt-bindings/clock/qcom,sc8180x-camcc.h and camcc-sc8180x.c define
four CCI clocks (CAM_CC_CCI_0_CLK through CAM_CC_CCI_3_CLK), and
cci_i2c_groups in drivers/pinctrl/qcom/pinctrl-sc8180x.c lists 16 GPIOs
for four CCI controllers.

Leaving out cci2 and cci3 is fine if their resources are unverified, so
the commit message could avoid implying only two exist and note why CCI2
and CCI3 are omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-sc8180x-cc=
i-v1-0-ecab520a9597@gmail.com?part=3D2
