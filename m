Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120434;
	b=lhKIt2l/HHzNXpynFpRfsnFU0vdKzaIPstrKSa48HzztSpRD5XdHO1JhNNSdguxjgRP0
	 yK1Vv3GPIQvzkxhFmxlll5oed9ffgsC2KHDuHp0Nr2VB6ocFlyGDUnO+LsTbVsOZaoH/1
	 zwC6F1ureD1WY8zOkOiEr62ivfoLvFndvPZsBJExd5MaukwzuQNvjMd6K8wwquEOr+tGZ
	 gkowLwXUS7K+t6JE5pPQX0U1uBY9ggGOKPazsWgMlBb1VhpZqh6SUw518YAMz+CRUynEA
	 VC9llpobtg2iQ/8zUtQ/WMcgyNLiV2eDht1STQkBhz1DSe2kNtKn4ExOTcC0VamYryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=soFrzgko1gB69T0bKR9WS/u8YvkN8sorKSk7u4RqXqo=;
	b=c+MVGZRG7Se/FlA1VkKryPSy6aTHnRovdEmIchjPJf/cuvQRCZT3Jh3eCS//3Nr4SYvV
	 Oy44Gg/+F588S3IrZwpXaR2QYnAZrDsnKTCRXvnrnSPZL49KY2PSi6gyB3k6t4Vc+fGeT
	 IRn3BVqS/cezgwn4mFvYGZpq19kSg0PYrp4HgMb8ry9DEU2iGGxLGV8hKpRzxGvN7ZhoL
	 uLirZQe2fa2UrVrsfQCQXuMIwLBZr+AAhXW15ljv8V1vLdqXy/QISPhwoIdzJQF71b0w0
	 foKRib15G2xJxrDeUGBiB664vqpwDbJQ14OO+6/olTGweXEkmy+lqpoWJ9paTRgWJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUvVuZep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDDE606A31A;
	Thu, 24 Dec 2026 13:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUvVuZep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548CD1F000D9;
	Thu, 24 Dec 2026 13:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120433;
	bh=soFrzgko1gB69T0bKR9WS/u8YvkN8sorKSk7u4RqXqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUvVuZepT03hZ7wQAqcrZozN2k4LdfTYfZRObgU4RsVnVioDOQhnvGr7osbupn7nX
	 +qWBufGLYh1//BpL39mHBT4CKn8nRDwY/TlraThYJurabjLPxd/PE2IaQ6NdjzZ/kR
	 VwDb5PwX5oZjlaoDrBpo75mEfSiRKT+fOMlz4jfbWyulO5Y3Z9pRSULNwTMgEwCrmb
	 d/T0tDdYNUqoDrK7JXSmuiJQexrQtR8hU3+IfJrQnw3w44my8i5ImGvlrcZuGfGorc
	 88PxyWX2y/zpmF2cz/JiJiasEd0YtUg1OXC022eSXXvGWbmhs5fkGoXszbaGxIcIs9
	 WSVxxSXX7xn8w==
Message-ID: <sashiko-outbox-287403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add support for Dell Inspiron
 14 Plus 5441
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adam Szyma" <adamszyma@wp.pl>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224134354.37472-3-adamszyma@wp.pl>
References: <20261224134354.37472-1-adamszyma@wp.pl>
 <20261224134354.37472-3-adamszyma@wp.pl>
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
Date: Thu, 24 Dec 2026 13:53:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: unused i2c8 bus left enabled on Inspiron 14
  Plus 5441
--

commit 4aee7d7cc0fad6f93cb53915769c84030fbee0eb
Author: Adam Szyma <adamszyma@wp.pl>

arm64: dts: qcom: Add support for Dell Inspiron 14 Plus 5441

This commit adds the device tree and Makefile entries for the Dell
Inspiron 14 Plus 5441, based on the Qualcomm X1P64100 and the shared
"Thena" platform DTSI.

> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441=
.dts b/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts
> new file mode 100644
> index 0000000000000..5c37618efcee5
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts
> @@ -0,0 +1,138 @@
[ ... ]
> +#include "hamoa.dtsi"
> +#include "x1-dell-thena.dtsi"
[ ... ]
> +&swr3 {
> +	status =3D "disabled";
> +};

[Severity: Low]
Should i2c8 also be disabled here?

x1-dell-thena.dtsi sets status =3D "okay" on i2c8 with no child nodes for
the touchscreen on the 7441 and Latitude 7455, so including it leaves
i2c8 enabled on the non-touchscreen 5441.

On boot, i2c-qcom-geni will mux gpio32 and gpio33 for qup_i2c8_data_clk
and run geni_i2c_init() on the unused QUP1 SE0 controller, registering
an empty I2C adapter or failing probe if firmware does not configure
that serial engine for I2C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224134354.3747=
2-1-adamszyma@wp.pl?part=3D2
