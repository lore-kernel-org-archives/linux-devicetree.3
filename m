Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524339;
	b=g8fgVWjX06E0gDodd7kzVTTobEVusHAzvo2lb5a6l2G4uZ5mXfnKGQkFiIuv29pitYX+
	 5ShB//OF5DWEq7LNDqHiiWpm/ojKI4pc6tX/y34sPLdFpNeZXatLCE6qqeqhql05ZmQEz
	 34wqqxIYLpfbsTL8LlYfF6qlMlpYxA/ED5QqVTjML/0lsdXbGseqnNxLseMizHlT+HiUP
	 5OemdA58JbQbfO/I1ZGGPKb85UpioyNsx/ZfYQSKVVsuIZiJdDDfoQ9xmU2NO64+FK9sA
	 37J+smYKF95JUx6wAjqJcejZhnES0XusbCrHMdFayXn8qdW5BMUkDJ5APvagvm5oWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ddfOI71yw4x2seHQItgrU5ZVKEJs4euC263lH0Fygg=;
	b=ffvO62aoGaewHm0RI6Gjd0/TN8dpCyDCwKGzIR2UdeYqUr9tukbh9rfC5ll0CZI3SfIF
	 BKS7fwJUiqsJOacd9QW8Z0+vgs7fMW5778/VXeXIxmMlK+I6qNODB0DdPMiHcwEk9Qsb/
	 SgX3s4jEZnFWjZkjvFRPMQpPgkTUYBmMU5DYDt3H+q674vJibOG09imnk84QO2RPpscqq
	 Yv1wIRJxaY65fwhR+i13Wgo6ycq1tWWrLFL77yN8b1s4iOYlYNNyjbJN0Z5LSvGLFHtdG
	 dMPKbCjrwJzMPUcFq2Lu0NR+K2ssNcYmQIOMcXxE+NiKXh6gC6o29xeQ7uzuyS7BDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gmgdp3zQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1484606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gmgdp3zQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872DB1F000D9;
	Thu, 17 Dec 2026 16:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524338;
	bh=3ddfOI71yw4x2seHQItgrU5ZVKEJs4euC263lH0Fygg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gmgdp3zQx0xrU5YTMglDgCjNaW/8NOxqZa4lkj7ZpNTNOJXPLCxFPF6Qppe1Vwe9U
	 L62M+C9pK0bHLqQrINWAEhl85cUqOHEaUJEhksrzYYhstjkfSZglhZBtyXqe7rwV6c
	 khBxv87s0qR0y0Ydq0QteHKwn5XR+FGu0ReAs6WtbVIWLqgXxa7uZpUDYbDjf4Jxzj
	 7ydbKhkjg5XMcc8d31HJW8TtIMLynWuGHfKBXOUFLAvk/NylWLezJDsDZxhXzjWb/g
	 +SKIDFnEeA/YUlaLSW0GY5Ai//WjOApHNj1/59+Rhx2N3DxtdSXvdWMgD3R2B8Cb0n
	 7bHdSl/PXi8FQ==
Message-ID: <sashiko-outbox-275635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set
 chassis-type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
 <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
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
Date: Thu, 17 Dec 2026 16:18:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: chassis-type placed before compatible in root
  node
--

commit 863cf9584475c2bc1c305ff3db377eb02667aaa3
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set chassis-type

This commit sets the chassis-type property to "handset" in the root node
of the qcs8550-ayaneo-pocket-ds devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch=
/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 72c81667c085a..044c25ef27531 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -30,6 +30,7 @@
> =20
>  / {
>  	model =3D "AYANEO Pocket DS";
> +	chassis-type =3D "handset";
>  	compatible =3D "ayaneo,pocket-ds", "qcom,qcs8550", "qcom,sm8550";

[Severity: Low]
Should chassis-type be placed after compatible here?  Per
Documentation/devicetree/bindings/dts-coding-style.rst, compatible
precedes standard properties like chassis-type, and sibling boards such
as arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts keep model and
compatible together with chassis-type below them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-pocketds-a=
dditions-v1-0-f7bb09360b0a@gmail.com?part=3D1
