Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515532;
	b=PNDKk+pN2xtzDv3GGKRctjo8AimwGW/rv5p/OTgtUf4yiaw5eaewYlx0DSedw5jpUdKZ
	 h/saDUTIJCKfOCwEsfM9MT6QhaTr4V3zc48AG64YnD0B1j6PfhR5rmhhNoABpJr14tUbX
	 1s5Y6OTk3mPwrm3OgIYJGcXCsd6wO8Gf6mx8PGvcBp93aztEU9sA+N+iHQlYavQmt96uJ
	 hM/iuZtFDAxmcj1gxJaGs2lDawwovcgktSGRJay8ysDv4b94qK8UNdz/3E5et6CwUu3jI
	 4efeaTwJl1J+Pwm5VV886Z20wzcZvvKcX/grAvCY0ueJR59vZwOxrbAJHmHlOGgDRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pq2MUbtol68jreqaDkB4k7EwsDVClp00GBS0TW9z2pk=;
	b=lI8TRCs9PO53TAyfDbxX/yWht5XQp7ixhWnphkoQ1G5hUnQMJ6YSva5cEpIzHTQoNeu3
	 WfivCQkOvrchGCVmEPoHV2lby91v+ZGX/1eHpxDYu0XwJExMoTYHp+4Qe+gXIqBdB/JuF
	 uJxRdG1e7GojvB7qjRI5T3HGtSKE+QPO9rM83f+jVOlv9Td67wGjzu07Mkz4f9LTpqAFh
	 YvjwvD4GCGhbl5IpQbvz8M1dObR6fV5WNFs/irYmFj4pRI1GHTCEPm1w6kannKcmd+isq
	 O7xUkMrOcop2WzO8U/kmf9+ynSjsiUn0KZ+sI96E+htKGV1bmD56QPPGHaBJqTVqDDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXpw3piv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF47606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXpw3piv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B941F01566;
	Thu, 17 Dec 2026 13:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515531;
	bh=pq2MUbtol68jreqaDkB4k7EwsDVClp00GBS0TW9z2pk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UXpw3piv97TYEKjCk3hA/FhCBsFxH3ibbxoWr5GhwgsLkvUrswgZIl+FkfLjcACrc
	 h0CIDIhWSnuxMl/xC2X692VIrIBnseT6YlMkMlqgsBXqjFwJ4djtG+BgDprm1FR6iU
	 tsVfK+oPil7uJN68fh8+eRk8beqa1fkKmBIgMMmEEfpwH928nKG/KjAMjJiTL5qBw8
	 f1iuEeqzp6/pmilzq0dptbT0hg7xTu2iGk7ESZXnSZ5bco2Fx9zcLwLDF0jtORoOT1
	 wTud7bDFuOklB3ohlA8AAQLnPhXP1SuyeQ57zhZfna+eVDM58mgtotWn5sejk+2svO
	 aNgeu/cXyPd8w==
Message-ID: <sashiko-outbox-275419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] riscv: dts: andes: qilai: add I2C controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217134125.370158-5-cl634@andestech.com>
References: <20261217134125.370158-1-cl634@andestech.com>
 <20261217134125.370158-5-cl634@andestech.com>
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
Date: Thu, 17 Dec 2026 13:52:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] riscv: dts: andes: qilai: omit #address-cells and #size-cells on
  i2c node
- [Low] riscv: dts: andes: qilai: omit status =3D "disabled" on i2c
  controller node
--

commit b4030f5d49c480893fc1548c579264907897f027
Author: Ben Zong-You Xie <ben717@andestech.com>

riscv: dts: andes: qilai: add I2C controller

This commit adds a 100 MHz fixed APB clock and the I2C controller node to t=
he
QiLai SoC device tree.

> diff --git a/arch/riscv/boot/dts/andes/qilai.dtsi b/arch/riscv/boot/dts/a=
ndes/qilai.dtsi
> index de3de32f8c399..52a26b7f16d10 100644
> --- a/arch/riscv/boot/dts/andes/qilai.dtsi
> +++ b/arch/riscv/boot/dts/andes/qilai.dtsi

[ ... ]

> @@ -182,5 +188,13 @@ uart0: serial@30300000 {
>  			reg-io-width =3D <4>;
>  			no-loopback-test;
>  		};
> +
> +		i2c: i2c@30800000 {
> +			compatible =3D "andestech,qilai-i2c",
> +				     "andestech,ae350-i2c";
> +			reg =3D <0x0 0x30800000 0x0 0x100000>;
> +			interrupts =3D <6 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&apb_clk>;
> +		};
>  	};
>  };

[Severity: Low]
Should i2c@30800000 define #address-cells =3D <1> and #size-cells =3D <0>?
Without them, any board DTS or overlay adding an I2C child device under &i2c
triggers dtc i2c_bus_bridge and avoid_default_addr_size warnings and fails
i2c-controller schema validation.

[Severity: Low]
Does i2c@30800000 need status =3D "disabled" in qilai.dtsi?  Omitting status
leaves the controller enabled on every board that includes qilai.dtsi, so
atciic_probe() resets the controller, claims IRQ 6, and registers an
I2C_CLASS_HWMON adapter even on boards where I2C is not wired.

Board DTS files such as qilai-voyager.dts (which already opts in to &uart0)
can then enable &i2c with status =3D "okay" where connected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217134125.3701=
58-1-cl634@andestech.com?part=3D4
