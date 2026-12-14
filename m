Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230781;
	b=ytbS/F+wWSyys6ZmwN0Vl60HDnH+IC/mi4bhPjQnwm4F6UoyYYWkj6ftXqG3Pp5aCOsM
	 +b5Sl6ptQ6Ekes+V1JHol0m3wYh9ubDbv4TOPSNfChhxfhHWOJNQUYcv/BkmmmjSB/akL
	 fBobanLK7Mdh2Rbwa1XMA0/c1tmaF/XixgGpMOQ/HqC9fKsC4qTAdEZVld9U9u4m5ZSRQ
	 +lWTJlzZPGLtbHFkLUJ+unRrrD1AYtute0EYDL2PhBCjEfpQOKZU4X/gcHaHv7AaoDxgb
	 zCRkmUMAicXm6cChDKueg3WPoGrwJIDKHUFsrBPlbu/m1OvRE7AHN2Cy7apSXZMHBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y31dR+aMtUu3jfNoTjgZYQNm3XuvpSCHXnOueiwHh6Q=;
	b=t9g+xXKQLeudwDRjovWlBZPfCfzFfvDrhEUAus4O8Ki7fjHSL2wfcunPvtBavdTBs6F1
	 /TiL9HtQFqkamn2J5luOwoGDrOFueKOBXcrtzqivCUv4uj6d9XSOpLsxfgMxV6oIZyv7g
	 UlEFtE14Aht4TLyTC12Z55tdQAJH6d5Y0xOBKEfveucdxIb54dhY5kRiowCbBbkg6DOhZ
	 YGMpDOtVKb2+8AvAuz7wXuQUoyR6VOEsm4HwrnOiyu2SZXo/F/H95jQ9c8tY0JD3LchUf
	 hNDWBxtEgmfp7Cjk7ounCrhk+Jm9MtaBcy86++J/onkWViEV2WSkhNi0pM0zzzGfv3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF9FZK92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632B0606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF9FZK92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C7B1F00936;
	Mon, 14 Dec 2026 06:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230781;
	bh=Y31dR+aMtUu3jfNoTjgZYQNm3XuvpSCHXnOueiwHh6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lF9FZK92e2MixWP46+DL5hEo2bvK4h3zGrAP44FKNUdZvTtn0e7a5DKlWUa+MpdUi
	 V80rcvHrs8wCOQpnbRX9KC0BjzjbIBwxrX5Nqx0c54KEqfnmy7JYz0KfRgki9FyRui
	 uKTivWOCN8e9qLf7mfrQis9JX4UGk7ccnl+nm02qPHisNr/gDdrsTc2o+naOH8hyOD
	 kPB4b+oOPbaV+lez237bQPxyqtv0SkPyHAMU/jok1FxDya0RM6UN+ACmzqBMNKwzZA
	 g6JInoePcUzxo4WrOzB4Pc4VO/Xs3CXboSZStbhyQEYVny/87+VNKIBsARQT3h6HTz
	 gSob2JD48weig==
Message-ID: <sashiko-outbox-267930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] riscv: dts: thead: th1520: adapt new mailbox
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-12-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-12-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:46:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: dts: th1520: changing mbox_910t #mbox-cells to 2
  breaks DT ABI
--

commit db91a96c45c5b3dcf5a9204a57e1ecfa2aff83ed
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

riscv: dts: thead: th1520: adapt new mailbox binding

This commit updates the TH1520 mailbox node to use two mailbox cells and
passes TH1520_MBOX_REMOTE_POLL_ACK for the AON mailbox channel.

> diff --git a/arch/riscv/boot/dts/thead/th1520.dtsi b/arch/riscv/boot/dts/=
thead/th1520.dtsi
> index b01a94785d870..1b93bb7e89bfc 100644
> --- a/arch/riscv/boot/dts/thead/th1520.dtsi
> +++ b/arch/riscv/boot/dts/thead/th1520.dtsi
> @@ -6,6 +6,7 @@
> =20
>  #include <dt-bindings/interrupt-controller/irq.h>
>  #include <dt-bindings/clock/thead,th1520-clk-ap.h>
> +#include <dt-bindings/mailbox/thead,th1520-mbox.h>
>  #include <dt-bindings/power/thead,th1520-power.h>
>  #include <dt-bindings/reset/thead,th1520-reset.h>
> =20
> @@ -252,7 +253,7 @@ stmmac_axi_config: stmmac-axi-config {
> =20
>  	aon: aon {
>  		compatible =3D "thead,th1520-aon";
> -		mboxes =3D <&mbox_910t 1>;
> +		mboxes =3D <&mbox_910t 1 TH1520_MBOX_REMOTE_POLL_ACK>;
>  		mbox-names =3D "aon";
>  		resets =3D <&rst TH1520_RESET_ID_GPU_CLKGEN>;
>  		reset-names =3D "gpu-clkgen";
> @@ -834,7 +835,7 @@ mbox_910t: mailbox@ffffc38000 {
>  				      "clk-remote-icu2";
>  			interrupt-parent =3D <&plic>;
>  			interrupts =3D <28 IRQ_TYPE_LEVEL_HIGH>;
> -			#mbox-cells =3D <1>;
> +			#mbox-cells =3D <2>;
>  		};

[Severity: Medium]
Does changing #mbox-cells from 1 to 2 on mbox_910t break DT ABI backwards
compatibility?

Kernels before commit "mailbox: th1520: acquiring remote ACK polling info
from flags" reject 2-cell specifiers in th1520_mbox_xlate() with -EINVAL.
Booting an older kernel with this DTB fails th1520_aon_init(), breaking
TH1520 power domains and AON reboot/poweroff.

Changing #mbox-cells also invalidates existing 1-cell overlays referencing
mbox_910t.  Since th1520_mbox_xlate() already defaults 1-cell channel 1
specifiers to remote_polls_ack =3D true on TH1520, keeping #mbox-cells =3D =
<1>
gives the same behavior on new kernels without breaking compatibility.

Including dt-bindings/mailbox/thead,th1520-mbox.h and switching to 2 cells
also creates a cross-tree build and runtime dependency on the dt-bindings
and mailbox commits if arch/riscv/boot/dts/ is merged separately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D12
