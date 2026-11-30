Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015886;
	b=yVeND/Jed2wyeEAPuIwURJlQOhXuD6LVtfJTki4S8EMBw11yWCie39rzLLfPDPGaNlph
	 63AxVO7TJxWgbna/TIyhc6SejLiHc4von53wCA9ylfgLoSg72WFWDxoSsGGxD6yswIfua
	 w5RX5EDpJzEZqLxdS4mIv+Q7JOIua5L4jhdk2Oe7aDDUfgDycLq0q6Vx2+MAFnIFgLNCo
	 hemYOTQSWc2wL9jODz+DFklq42NlkikW4WOTCcXz7ojRecRFpd9NbX+bwKaOR8Mv3mAr9
	 bhlucpTJVlbFm2TltfrY+pdSGEOGODdC3A7DdJE0F34bmR7GYuuiWzVD1qW/sfYJnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uiCAnjKNpen65xKAx2AS1BDHjxoQVNwC3LUC4KmH2lU=;
	b=XdWd4TH3jaQQmlPkkYuwSApgHrJbtEwtEq2+Ob5ZZhwMhxXeisAyURCKIEugxpL8kRwl
	 5B9oWS5TxOmti8n6yF1L2UvojTYVo+C4qfoJg3B3C7SdSPZVxyEjPFlc2AI1Eown21zGD
	 g/0RzaylnBZWbCUnW/MS4GrbVv5G6BWZrOO5T8y7JQAe0gSQG42ZPPAQ1O1MWcqxcKcmM
	 so+62atjOgxxEgRlm8OBSw16daO9Ak3RicDkv7IHf2TxtgHA8uICi7edAtzh3GLmbL8+x
	 ttIUf0u+RwBfmIKOkGljr35LT1Si9K1IFS9NAuLKRharTJr/6WKvnpB3b0coVzaxEEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmT9cYAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9A2606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmT9cYAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0741F0089F;
	Mon, 30 Nov 2026 05:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796015886;
	bh=uiCAnjKNpen65xKAx2AS1BDHjxoQVNwC3LUC4KmH2lU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PmT9cYAH60uLG0u6ohHO5WxC7N3ZGB9Yq3pH/KKWG+H0mNc3UN8Sj4oqYhPjiZmwm
	 hg8+b6T3rTaNlzXCrJkc5dLPHrbLvONRIGmebJ1dZ7r5josvEdXanz98WDMR3f2w8Y
	 9WZCk7Pvsym9kJhRJusf0p2l2XhqQsg5MeuKHsuHbfjj/8ub60NIpQVWDpCR6UDwJk
	 JtotK+4wtKV3LAQ6IyAHhZpsayH0qDLdQ4SQnr1pv3RNYrkjeJaEBvwAa8RPZGAwcm
	 Ppu/VHIAGri8f8wE0ClsLySIQHQnRFSYDhYGdKWJ3K//W0sBaaGcg9E24z/7c+W2vY
	 TMTU6fdv5rDdg==
Message-ID: <sashiko-outbox-240394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Navya Malempati" <navya.malempati@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
References: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 05:18:05 +0000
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
- [Low] arm64: dts: qcom: nord: sram@c30f000 placed out of unit-address
  order
--

commit 731b319aba38983f3fb5b96d25cc8acaa875ea1f
Author: Navya Malempati <navya.malempati@oss.qualcomm.com>

arm64: dts: qcom: nord: Add RPMh sleep stats

This commit adds the qcom,rpmh-stats sram node to nord.dtsi to expose RPMh
low power sleep statistics.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index 56778dd444e4e..c4100208bde64 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2386,6 +2386,11 @@ pdc: interrupt-controller@b220000 {
>  			interrupt-controller;
>  		};
> =20
> +		sram@c30f000 {
> +			compatible =3D "qcom,rpmh-stats";
> +			reg =3D <0x0 0x0c30f000 0x0 0x400>;
> +		};
> +
>  		tsens0: thermal-sensor@c22c000 {
>  			compatible =3D "qcom,nord-tsens",
>  				     "qcom,tsens-v2";

[Severity: Low]
Should sram@c30f000 be placed after aoss_qmp: power-management@c300000 and
before spmi_bus: spmi@c400000 to keep the /soc child nodes sorted in
ascending unit-address order?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-nord_stats=
_node-v2-1-2ed355718ad7@oss.qualcomm.com?part=3D1
