Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937024;
	b=Lmf3LQRs/QmBDaX/IHjfQ0x8+UfPzyvoUrPIAIuZIVroP9wnIKZbDxg3NS8gVumX0FKn
	 3taq/VmzUW2OoSfMtjugGmZVmJ6YgQTWy8IWqj2sPjDAuw/SpIAnDZufL8GzkB6YkZ3pL
	 moMfnLToOwl8RgMXmMRp/ifC7LGvUimBCXRA7fp4nMswFFhDXhLBb6m26pGeZbS/AzQvq
	 eBfZJuSoCQOPUr/m/VlS83nbwHOAs7Og3gE/cTUMp7OPvdBDkebYa2ghhQFrkukDv3E7a
	 eUC8NtR58zcJ+uLSK5pEN203vRud7ygfF6aOxzbFLzMFyN+BMeCOrJO7q9IcSTDbTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=doqDxMS216UWoogFUNku7Gbg7GiBWOPleNyj8afq/ho=;
	b=yjm7oAYNwC4ITkqCxxtk4vEdAso00TFv8aZA8nz4CWQjrvEsoiPESibcfNTWgu5PBO9/
	 M2Et6i+iuLq4LESDWwNzi045L6I87skYAIjKTb7aLjsqzHJkgWVVmfEgmcx4EMlAwUk0B
	 Bvh32+EW8SKuIt+sKZis+QWB4p/YN/3EkeKnYxeUcv1MNT81tUR4ZOCC4pIe3rCQr5kYJ
	 bkX2rEjWy8exxOi6tSMmGDxA6WHM84YXHcpBqrENheBPgwhStmBnY2vC1Arv4BJJL9kNw
	 t8s0pbihQ/yiNzsmmkP07Cknu9ojpZe/MLYfzyAozGVwtT/hCC+WqltgSTC4Z9vc+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCdD+Vyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AA8606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCdD+Vyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557941F00936;
	Thu, 10 Dec 2026 21:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937024;
	bh=doqDxMS216UWoogFUNku7Gbg7GiBWOPleNyj8afq/ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UCdD+VynEQIq5CTsSxaEPAb7T+EiVCRZtGtySnMMDVzU8LgAweTmdzLu9EmEbZKb2
	 iqz23oh2SNEf5NgAXai3aDdZ2q2LVGU781nmcfxu8CCqX9Pm+8n0UG7sOnH8trw0ez
	 fORw6xsD29YAV2IVugZQB4foVzBPQoPDJbYV717sxRZLqdVhWL4DBuRT6gCHSxRhjZ
	 BJn0ZifYyuIZS64L6/br1DM0XE+4HBIjBDZCUrsL+zF1Y2CSZSBYXhjNicpEvhWDz/
	 d36LK2wV2Q7Oqnq/nYZm30Bc8pMrj43+C6AEaRK8zdJzEYY6OnM1xMfrCfGzXcpolm
	 C4fqst2oYH/IQ==
Message-ID: <sashiko-outbox-262071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-dw-hdmi-qp-bridge_attach-v4-1-f68ba87b630a@gmail.com>
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
 <20261210-dw-hdmi-qp-bridge_attach-v4-1-f68ba87b630a@gmail.com>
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
Date: Thu, 10 Dec 2026 21:10:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: hdmim0_tx0_scl override does not clear
  Schmitt trigger
- [Low] arm64: dts: rockchip: wrong Fixes commit in rk3588-h96-max-v58
  HDMI DDC fix
--

commit 6ea6c9275c752aa2f2fd3a53f23ed22924da73cb
Author: Joachim Eastwood <joachim.eastwood@gmail.com>

> arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
>
> Fix HDMI EDID reading by removing Schmitt trigger input on DDC SCL pin.
> With Schmitt trigger removed reading EDID works fine on two tested TVs.
> Exactly why this is necessary for this board is not known. But there
> must be some kinda design flaw and/or signal integrity issue.
>
> Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based =
on RK3588 SoC")
> Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>

[Severity: Low]
Should the Fixes tag cite af9feb0b85f9 ("arm64: dts: rockchip: Adjust the
HDMI DDC IO driver strength for rk3588") instead?

At b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on
RK3588 SoC"), hdmim0_tx0_scl still used pcfg_pull_none.  The later commit
added input-schmitt-enable and drive-strength 5, so citing the initial
board commit can trigger backports to kernels without that change.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index e869f7ecf93ce..94fda3bbfbc69 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -229,6 +229,11 @@ hdmi0_out_con: endpoint {
>  	};
>  };
> =20
> +/* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl=
 */
> +&hdmim0_tx0_scl {
> +	rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_none_drv_level_5>;
> +};
> +

[Severity: Medium]
Does switching to pcfg_pull_none_drv_level_5 actually clear the Schmitt
trigger if it was already enabled?

pcfg_pull_none_drv_level_5 in rockchip-pinconf.dtsi only sets bias-disable
and drive-strength =3D <5>.  In drivers/pinctrl/pinctrl-rockchip.c,
rockchip_pinconf_set() only calls rockchip_set_schmitt() when
PIN_CONFIG_INPUT_SCHMITT_ENABLE is present, leaving the hardware bit alone.

If a bootloader or kexec from an unpatched kernel leaves the Schmitt trigger
enabled on GPIO4_B7, HDMI EDID reading will still fail.

pinconf-generic.c and rockchip_set_schmitt() already handle
input-schmitt-disable, so adding input-schmitt-disable: true to
Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml and using a
pinconf node with input-schmitt-disable would clear the bit explicitly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-dw-hdmi-qp=
-bridge_attach-v4-0-f68ba87b630a@gmail.com?part=3D1
