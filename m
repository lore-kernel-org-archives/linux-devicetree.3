Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395674;
	b=FE9/D0jdt/JRZCjIDttm4XV0ajp1nAXfHkObw/2qy/8XbKQ8EXuSmaSPzhmCtsdN/9T/
	 +PDl8qEKIh8Gnrf2XAStwSJuslJBm7C+G6tjouKmFphXv8px8Bbzpj95t84Mwy7RFVGyZ
	 KNCbnv2pz1+s+GgTrxK1V5wFinBPWae8PeoJIELuInHxGEBuFPinP2DOTFlnVYt8zFSyI
	 bZU9ZBr/qdMyWPxIzoXzK5MuuE5sEU4JuhiAsOJIL0LUryaM1xU0GktOOUKBls4V53unT
	 6EUU/CyMqObojPX2eIyYUBsgwT7A//AOY+B4JPxTzym33cJbaFS2u9SZM88ukcaZzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PRFsNozMdpHqN4Ucu2HjOo6QMpR65R9eoIbkO9xdrXs=;
	b=umbKFZ1ujF4Hx7mXSJVeGId1CG0CWZyPSfkY0lEQznqmmwF4pq0IGfzogkliT9zzoeo0
	 BATSlXD7+mxKpW9TfIt73x4qjxoPxJgiaQKY7m9tINuobKn/GGgMKhQRQL+VnzfMr51pt
	 knUjLA8NdFk5VM1z+u+RssrlhZ0zkI3+mHZJnM/F1FbgHm6CvDe/wzftNcVsiqj9GRbqo
	 h1G2FnISBDK+9ix9L+XR+FsKPfROT3wEK54xFfD02Q2ojVZJnXLkJHuhf108sxQLte9Rx
	 XKAy2ccAax99tFY55vDjBeGQe7AHk7gGg3+uI4kIuHf0lOkAG1K1ecT8KVE2EkB4axQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9Rvzi5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67528606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9Rvzi5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A9B1F000D9;
	Sun, 27 Dec 2026 18:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798395673;
	bh=PRFsNozMdpHqN4Ucu2HjOo6QMpR65R9eoIbkO9xdrXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9Rvzi5z/hECvy4b6y9+FtWQgGHTNeo1VAAdD8yCRIQmKoQo93a1XJK5YLg3VYJP0
	 lvV/QFGsMGJfJyzkQsGyRslC1zuiI3g1JQUzqoYJ/r19YBRPAkMejpNOyOsNmbFH+I
	 qZv2r8kzARkb2lmHchs04TasPRRgELB4oNVuJOT+Kb8ye9F+0bTUscqxOjAQ2jniI3
	 y6i1Lv8p/HMqJfuUFKvFb9/eQm6VTbBOjvRQtmPUoXvhvI0z3rOwMcOlskIxLTZEhF
	 YVkq98YVbWCBEQl6t4WWRpQAEKh+fuTgX6be0pMaoC4/N1X78aTtqA/BNF+xJIpt6Z
	 8vGvFcZU10Kyg==
Message-ID: <sashiko-outbox-289737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] MIPS: dts: bcm6362: add the integrated WLAN
 backplane
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Ferri" <alessio.ferri@mythread.it>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bcm6362-wlan-v5-5-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
 <20261227-bcm6362-wlan-v5-5-4c40ce5a2666@mythread.it>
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
Date: Sun, 27 Dec 2026 18:21:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: dts: bcm6362: wlan interrupt-map triggers dtc W=3D1 warning
  on periph_intc
--

commit 5ea0d7854ea8c0a36f9eea582c491d9d5e5a5258
Author: Alessio Ferri <alessio.ferri@mythread.it>

MIPS: dts: bcm6362: add the integrated WLAN backplane

This commit adds the disabled bcma WLAN backplane node to the BCM6362
devicetree, including its register ranges, clock, power domain, resets,
and interrupt-map entry.

> diff --git a/arch/mips/boot/dts/brcm/bcm6362.dtsi b/arch/mips/boot/dts/br=
cm/bcm6362.dtsi
> index d74021925c53b..c6de39588840d 100644
> --- a/arch/mips/boot/dts/brcm/bcm6362.dtsi
> +++ b/arch/mips/boot/dts/brcm/bcm6362.dtsi
> @@ -261,5 +261,25 @@ usbh: usb-phy@10002700 {
> =20
>  			status =3D "disabled";
>  		};
> +
> +		wlan: bus@10004000 {
> +			compatible =3D "brcm,bcm6362-wlan-bus-axi";
> +			reg =3D <0x10004000 0x1000>,
> +			      <0x10007000 0x100>;
> +			reg-names =3D "chipcommon", "wlan-ctrl";
> +
> +			#address-cells =3D <1>;
> +			clocks =3D <&periph_clk BCM6362_CLK_WLAN_OCP>;
> +			#interrupt-cells =3D <1>;
> +			interrupt-map =3D <0x00005000 0 &periph_intc 7>;

[Severity: Low]
Does this interrupt-map entry introduce a dtc W=3D1 warning on periph_intc?

The periph_intc node defines #interrupt-cells =3D <1> but omits
#address-cells =3D <0>, so building DTBs with W=3D1 warns about the missing
#address-cells property on /ubus/interrupt-controller@10000020.

Adding #address-cells =3D <0> to periph_intc also requires allowing it in
brcm,bcm6345-l1-intc.yaml, which sets additionalProperties: false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bcm6362-wl=
an-v5-0-4c40ce5a2666@mythread.it?part=3D5
