Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470334;
	b=T8jyuZG/lMFpOfTc7wwS3cFKcVtunwLvpTQb/ftgVH0aG8+dHyi1qkXa0lP8rK38X2V6
	 DMzH5Uc7K7dAt0DphuN84mqJCnqv54yOrBRgjzfLVyHEkEM4uU628v4ibKKvSQq/VZwKd
	 qI/Zew4L0sdQHEsHA8It4v1+/QznJvVq8rj6RUSsNdKtxfMeQcgxV1dyuGLGsXDtYVLJ9
	 XIf1Y/Tjl8FguM5MICmtbpz91RzRX/H4GJ4cb48oDwr+60AqYlYm0g+DR6T/MVrplG7F2
	 fdCeN3H/NTfb5rfr47//QYeVWEh36RK25fnNnn314x0Li+dmVq6ITGpfY/c/gfgvSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V1jE5IVm057qv1rgI7cWikf2wEsmcLVMY8n8roMvm2k=;
	b=U4LZa8kRq7OQJsdT0KZU5VIvxyKtSOon5GdevWk2rj9TXu8VyOIpA9zuDRO76k6N/3cj
	 yT0H2lP1mUaKbznFsdPrYE/R/AAM5jyefAlzUrVlYtn3VAhlEvQYBk/g2mZfMUphFjYhS
	 qpn2A1IWXH+04IA6nwy2U57Pua/Trvpyo7jBTVivouwlyMyPs76nRAsvQP7pRTK4SiRrp
	 MZm3nX/6CnEvLyJvmtmZ7piXK+p5QuNFDg7kT6KbrahpFDZEm/2yACAdwyJMJarHqsu1J
	 0yxXemqvQL7YnA7+v47ipYvKnRGhgecHLbz1PO1N2o5jTCCZt0Dva3+ct9I8jgIJ4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lroUIl3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3382C606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 15:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lroUIl3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B261F000D9;
	Mon, 28 Dec 2026 15:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470333;
	bh=V1jE5IVm057qv1rgI7cWikf2wEsmcLVMY8n8roMvm2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lroUIl3g/0qu+zHWrbDTa/hpyB8E+xGeEj4Aqry+Y/2ZjdR9Z2AS3fv5pnfqGQ25g
	 D7sPkF474RoN4WQGesQP49dolr/iuZ++7NSTfw1pznU39YbxXZvhdXRN+35s1kS0Ig
	 RRllzSWYnG0qh4+pvtsOoK72hzEqNOh9qJCxrpaOG8d/1C57UGO83Zx7j8UckBksn+
	 E/KiTqo4yeGlrnG+bBEqfVH0DhUY5S0uyMwHcgyzpyIZ9COyjAcDWRDXhaMhjtcfKT
	 Sp2pWzPdRAegqHHuKPxAdCmuk3hQD4a07lcMGQUW4Yg7qiR7eaS0Dq600GqpQAs7cB
	 8Il616/LwhhXA==
Message-ID: <sashiko-outbox-290569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayu Du" <duge1256@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228145434.47765-4-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
 <20261228145434.47765-4-duge1256@gmail.com>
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
Date: Mon, 28 Dec 2026 15:05:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dts: spacemit: use generic temperature-sensor node name in
  k3.dtsi
--

commit ceada4a2d984cfec1508ad4491fcba33830dce28
Author: Jiayu Du <duge1256@gmail.com>

riscv: dts: spacemit: Describe K3 temperature monitoring

This commit adds the K3 temperature sensor controller node and seven polling
thermal zones for the SoC, VPU, GPU, and four CPU clusters in k3.dtsi.

> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index af1a758788ff2..630f92e95adc0 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi

[ ... ]

> @@ -894,6 +931,19 @@ uart9: serial@d4017800 {
>  			status =3D "disabled";
>  		};
> =20
> +		thermal: thermal@d4018000 {
> +			compatible =3D "spacemit,k3-tsensor";

[Severity: Low]
Should this node use the generic name temperature-sensor@d4018000 instead
of thermal@d4018000?

The Devicetree specification and DTS conventions expect generic device
node names such as temperature-sensor for temperature sensors.  Keeping
the thermal label preserves the &thermal phandle references in
thermal-zones without affecting driver matching or binding validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228145434.4776=
5-1-duge1256@gmail.com?part=3D3
