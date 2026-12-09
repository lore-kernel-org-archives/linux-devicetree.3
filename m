Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846271;
	b=2bpJfw+8y2jzViv3D1j5rpxWFzwnH/tAi3sFhFAWPV/ICmWur3dWmV/NkvrJsxiHnhzX
	 GiF8JF0XOzY7tFo/09p3WdgzXWRQx5Za4iZPvTliMRvPsvNg6HiVt1Q9bsy6uO1AjVyqD
	 bIa+ZlRx7Ihzsklj9rU3voUVxPF3XKAsqbkA8dkb7skDD1nVZQqd6lctj4eMcVauC+OGH
	 FgrrESW0+iiwnoVqu2xq/UYyEsAPWMiVVJAL6BSySePJeqTvSGvyov3uvtloOG6NjuCh1
	 RpH5t0zG3u6tJRLIUuohQDriDkjULSl0BqCt15dGU3xs37gU86S6/NKiwMtCvNzTBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7EIpjgyKGAPeWpYodlpanGMcAl+B5EQ5Oy8xZtIrekA=;
	b=hyt3fJP5Mm+eVRcsOftPXbfYRbYFjlCfE91XXjB7y1jguLWaRGPgijdj3xkkXpWrSmby
	 6KEKYZnvX1FwQprxrUIaIa9G6ebQ0fSk73a+403mzIPhVLy9tNueRJFdcXuCDY3NJ/bjA
	 P+oCzEiY/zYIwM2qIDFgZQfwnkgoDr7tPckO10o2XaR7yh00pt4XHVBo3jvv2MXxReh7w
	 sMS0Q4TApQH9Fk9BttYG2uD1+xTKrrJTyE1PgX/FvrLgNQYoVLCyWeM8XEr0+KiAryJAC
	 xzXmYDF2JmC6OMtiS+t7tCExAxgFDlPTIi3WmgFdbE3QfpPyuCyF95sVlTjGDCYKZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nacnsM4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09040606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nacnsM4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742E71F0092B;
	Wed,  9 Dec 2026 19:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846270;
	bh=7EIpjgyKGAPeWpYodlpanGMcAl+B5EQ5Oy8xZtIrekA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nacnsM4AAZO2C7dp4+wvqbyt81BhpZtkRABpL6WbPD4umdlPeSAJ9VK73b+AsIwWU
	 4w+LtgpYCV157vN9YlaqA7j1mhpuequJgpMgSmyTjyr36mswrjfAdY98Eb+TtGi19I
	 ao9QS8Ar+2wj1kjs0KCuOP19c52xTsGVNCxguIUrDyoGMilLOTkSNUqhgFeV6ScvDN
	 ETuREmm6uONC/YMso5J2+1SGRjxUMULDbOubpMri4LFbPVGb9bvhhNzxWGPsAGJIOB
	 ley7IIzTZj7WrmHgzvSjJlaHTp6X5cg+XWaeWnVLrhanz0wbJBCGJMe5MKnPzQdoL4
	 vdFNPKkp6Ckow==
Message-ID: <sashiko-outbox-259574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add
 battery fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nizat Mikayilli" <nacht@dxdmail.cc>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-6-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
 <20261209-b4-gts9wifi-followups-v2-6-c40f0d970149@dxdmail.cc>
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
Date: Wed, 09 Dec 2026 19:57:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: undocumented compatible
  siliconmitus,sm5714-fuel-gauge
--

commit 5b156e6f89edd76269c7645886907a671e790ffe
Author: Nizat Mikayilli <nacht@dxdmail.cc>

arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge

This commit describes the built-in 8400 mAh battery and the Silicon Mitus
SM5714 fuel gauge on i2c_hub_8 for the Samsung Galaxy Tab S9 Wi-Fi.

> diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/=
arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
> index 8281649c44b42..4416d481eb763 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts

[ ... ]

> @@ -604,6 +612,18 @@ cirrus,gpio-ctrl2 {
>  	};
>  };
> =20
> +&i2c_hub_8 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";
> +
> +	fuel-gauge@71 {
> +		compatible =3D "siliconmitus,sm5714-fuel-gauge";
> +		reg =3D <0x71>;
> +		monitored-battery =3D <&battery>;
> +	};
> +};

[Severity: Medium]
Is "siliconmitus,sm5714-fuel-gauge" documented in a Devicetree binding
under Documentation/devicetree/bindings/?

Only the siliconmitus vendor prefix is currently present in
vendor-prefixes.yaml, with no schema for SM5714.  Using an undocumented
compatible string causes make dtbs_check to fail on this board and risks
binding incompatibility once the SM5714 binding is reviewed upstream.
Should a binding patch document this compatible before adding the node?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-gts9wif=
i-followups-v2-0-c40f0d970149@dxdmail.cc?part=3D6
