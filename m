Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398214;
	b=ESGoNLDj0SkuQ8CZaraYGDcM147z+osip3V1FPwSJzWWARGrfCSopeM4Q3FyTOIj6NTA
	 A1j+iw/2NjZocq84dVU1JEd/xDzoipiQ2o9uHxke6UClX6MtQyV11kDtmdMq3p8ocbkd8
	 uIYXlQ1nP7mzmOHTP1WOpl3lw8+s5cD8QfEngWtydfg+oSY1Zpkez7K723DHh4Z0tVrDg
	 3P+zPKS75mUR/yXne8sMEOwPBv2418TclHxYv/L0V7OLrM/TvnqYmDwJQvpydDZY8vxrH
	 +ltwreLGXTIOtcCzATvbtUefWVsuj30Q40q9Sncwb/sX2HHyBNWxWsbI/+vHInBOgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+D4pEpsqBPY1Omo4WxsACm7lwFOcXdac6Twf/8FB7ng=;
	b=YnUVQh0ZU0elTVlWPnyXvDS3bvqFPk9/IvzLJmayDM69NVxk52s2AB1LuLyubhAFNDne
	 gel650Hs5ksC6/EyQywZy0TlpjS8ub4OjDzr58su28vsYrjIv1t7upu4MbPn196pf+GoE
	 T1yLKKOB5a3Z3dKgiDkbeMmG7TRQUWHGaTX//mrY1KSJwtWq9zUo6pUd9m4sW9vQU+jVM
	 1Xz4v3Oias//wgDHbj9gpfcYlKjxjFSnJghF53HuVI8JdAXIC/s/tl39+LaM3wjCmTu9z
	 E/E7Bgsh9yFYbKifpziNFFt5xnGczUmEG5019duTcO+UhZeVpAVdQq+M5wIbK/Wq6qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2WCEgFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E01F606A31A;
	Sun, 27 Dec 2026 19:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2WCEgFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185431F000D9;
	Sun, 27 Dec 2026 19:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398214;
	bh=+D4pEpsqBPY1Omo4WxsACm7lwFOcXdac6Twf/8FB7ng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C2WCEgFoQzfloDjmsPSk/GPALHGzRpj6EhX85AS0KKPdOe3FXM9VYQ6srB26OhOWN
	 cH1x2m1bd9N4s6A4OiWjiraeyKFnyjffslL2rXdvQTPnvgIk2SocNnJG+PFFvb54TF
	 h/D3xgIP+8KpzM+7ojlCG2i6u3EOzfusEuli8OXB8sFh6tVwLAfzw2KZ+w5IUqcEXx
	 gImAaHQOWKlfwWobApr4EgFDMbHhwTtS64iJHm8aYuxB5zu/ugpy9DmF3v1/iRjYoh
	 tTEjbAdRufGwXgZspEN8ptwFsSgnuF0euFfO+UTGOh6FBP6OqSwjoTR7Dc3DvStkQ1
	 Zmb4ognKzmnQQ==
Message-ID: <sashiko-outbox-289762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm8350-hdk: describe WiFi/BT
 chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sm8350-wifi-v3-5-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
 <20261227-sm8350-wifi-v3-5-855d557c8922@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 19:03:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sm8350-hdk: wrong bias and drive-strength on
  swctrl pin
--

commit e8017806db1a8aa3f6ab3b69df0d192273220845
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip

This commit describes the onboard WCN6851 WiFi/BT SoC on the SM8350 HDK,
including its PMU regulators, PCIe WiFi node, Bluetooth UART node, and
associated TLMM pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts b/arch/arm64/boot/dt=
s/qcom/sm8350-hdk.dts
> index 47519654640a1..bef47eb2dfc70 100644
> --- a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8350-hdk.dts

[ ... ]

> @@ -821,12 +923,36 @@ sdc2_card_det_n: sd-card-det-n-state {
>  		drive-strength =3D <2>;
>  		bias-pull-up;
>  	};
> +
> +	swctrl: swctrl-state {
> +		pins =3D "gpio153";
> +		function =3D "gpio";
> +		drive-strength =3D <16>;
> +		bias-disable;
> +	};
>  };

[Severity: Low]
Should swctrl use bias-pull-down without drive-strength instead of
bias-disable and drive-strength =3D <16>?

swctrl-gpios is an input driven by the WCN chip, unlike the host-driven
wlan_en and bt_en outputs.  Configuring bias-disable leaves gpio153 floating
when the WCN6851 is powered off, risking input-buffer leakage or
indeterminate levels if sampled; other Qualcomm boards use bias-pull-down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sm8350-wif=
i-v3-0-855d557c8922@oss.qualcomm.com?part=3D5
