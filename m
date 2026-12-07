Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635101;
	b=jKZFySwoVg92i0ohaeIT0FVfqZtkKFHO5nMplLR/zHO3RQ0DhHLt/4fiFEf0rQiqYeTF
	 avFHz5XXeSC0sqq55JfI0F6/lsvmdLbGyWZ0A+GpAaQlioYQPH4TX8y/342AfHG0oky5X
	 n6xmP1Jd6xLRKicTRu+q90JtC8RcIkGqod5t7nEdKXjJa2xcPHK+mOrntDlzsEFXPn/hY
	 KjHmodgAV+X9AEbCB2xkjOyHQaVkFIT4cuOHdo1Zs8cMgG5jlD9njL869LtvcVA39bkkn
	 y7d4qUesbWVG9k73NDnyRGZxOKInhIgIvDJq0V4l7mFH96BUU/cCpcdwSsmomxGPCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z52N3OlVBk2MVAVLuc/u7HJJQJ8PK2aO8ySgALO3wsQ=;
	b=GqaIQ0mPusgLjvvnMtLjfr6MGQMsYIFVZs8zezu3RdV2MTH3gWzPKKumq8IprQ2IpOZp
	 v/yqIleG9ZLs+sNJjx5zIvBiYgtuYR90kSF0nzxXIIMlCyKTHKBKBINoxS+pR23033CV4
	 +h3nUfJ1PAaH9VOoQRd6b3+9cpN3mPyClBEyA7ewqmuJ6neE9tX2BrXogFSpZsJKYPSCD
	 eNcvwSNfWGP1MJAeJynJwsXoJaQF6PPdZYo63JzZ0r8TjDIfVd+6fGjkoaGW2McKlJqfT
	 8GYIofnLSOxCEPY1VizB/FNiOyRA0vALj5RfxCwnRwMOvs2auCb5wON3uaoQdhGa9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuSP+VkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFBD606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuSP+VkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A741F0093B;
	Mon,  7 Dec 2026 09:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635101;
	bh=z52N3OlVBk2MVAVLuc/u7HJJQJ8PK2aO8ySgALO3wsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WuSP+VkYbIR4GWE6AOXfrFoLUeP4IdGMiqph5zxlY6+H+zLDStz47cs9qOJv1Jwwl
	 PnCf+lV5zS15qT/cBslowlCb1dJ+gXMzYed6sZ/wbBeVASt4avS4ktTDUikjUx/oPU
	 H1lMFKiKz8UN1FTfv/cBtnEAxL1SeLoPaAIsDwOZu12BQQ5SY9np3GcCQoz+Y4emOS
	 Di6DcKfR9+03gPZd+kgjKDZBcsgW1KIqNA31SNfK2NqEeLz8Sdasnb0JUNbA6yK6yF
	 5wvU3t/OiZNU1a/9E69KrKDDPBbsUNE7mNyb5/ya15FNJWNS8sKeYEDFprLz/Udzd5
	 85MkFSSFszxpg==
Message-ID: <sashiko-outbox-253678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Val Packett" <val@packett.cool>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207090656.158494-3-val@packett.cool>
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-3-val@packett.cool>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:18:20 +0000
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
- [Low] arm64: dts: qcom: sm8150: BWMON nodes placed out of unit-address
  order
--

commit fc1b58fd233b1075f455fd223004ac5435525995
Author: Val Packett <val@packett.cool>

arm64: dts: qcom: sm8150: Add BWMON nodes

This commit adds the CPU and LLCC bandwidth monitor nodes and their OPP
tables to sm8150.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/q=
com/sm8150.dtsi
> index cef84fc3da3e1..78f428ce74ff1 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
>  			qcom,bcm-voters =3D <&apps_bcm_voter>;
>  		};
> =20
> +		pmu@90b6400 {
> +			compatible =3D "qcom,sm8150-cpu-bwmon", "qcom,sdm845-bwmon";
> +			reg =3D <0 0x090b6400 0 0x600>;

[ ... ]

> +		pmu@90cd000 {
> +			compatible =3D "qcom,sm8150-llcc-bwmon", "qcom,sc7280-llcc-bwmon";
> +			reg =3D <0 0x090cd000 0 0x1000>;

[Severity: Low]
Should pmu@90b6400 and pmu@90cd000 be placed in ascending unit-address order
before dc_noc: interconnect@9160000?

Documentation/devicetree/bindings/dts-coding-style.rst specifies ordering
child nodes by ascending unit address.  Although
system-cache-controller@9200000 is already out of order here, moving the new
nodes after sdhc_2: mmc@8804000 keeps them in the 0x09xxxxxx region of soc@=
0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207090656.1584=
94-1-val@packett.cool?part=3D2
