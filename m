Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887522;
	b=xH2MwV7tmLhE9TF2USKtGLamhbPqu0Vl5o1Mp9QFuud9ZtRC9+uYMcLvLjhy17yM9OSr
	 2jaFOs6YYPOnTP56WZacWsRjwoJcUz08QITdjSS7PD9f3xUvV/4Jcv8XprWU2Zqz7MZhP
	 MmgQvMgH76cf1SvY5fQ7c4o75ecSRnbntCtLdts9bnDOEJg1h8MJXKa7XCRDmu8wdnDLk
	 JIIJ1a0notRcfDdVXZWqHkHdKu5mBAzApqsyUkbOPiPvvsaG6Mpi498EV7gIjUPpLVHn4
	 fnSsAqG6OvOqMmKARePXJbhp4pO8ALpvMIMPf5ZsKXeaB+xJ94S5pkq2f6Yjr57d3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887522;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=X0GVUfB/8nK9EUOaNu+UfJM4LuDqZQ3aQNb58vE04Q4=;
	b=M/DFCLjHTP5PUyS+H3ckIVUYR3wIKoR2wdiqbYS/l8qIHGLOZHEUMOs+OjY1ydYHRJio
	 w42aUwWNLNnvWfJgX+HhQSu40ZratzMvvvF5UiI/ODqxgYOsJgKViulFrIxyMPUyBEdjI
	 M2Lrso4QG/eWmSx+67MZHufBCBh+D18f3SAFRM/BPki34NrUVnF9rgi2AvFOtMDmC/rS8
	 S9vsK1hI3RK8jNhrZpOXG8lpYNl9opkuFmfy3PIprQiJL1ne9CqWrNr1ojrcDDdlwsd+T
	 MfQTRKlQVV205xBOmh4SpmCB3cdCF6Bj2Kcxej7JEzIc7Yl36tWIahrCq/g7CstPddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xf4K34yQ;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15017606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15017606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xf4K34yQ
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TTYs/FG7Ek0cKF/xOo+p8YZhL2HgLLzcHtUBR7blVCQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887520; v=1; x=1797492320;
 b=Xf4K34yQFH0cHJ/QTN3WM7eBTNae2JO2Xs6ARYELRxfqwlHhPFRL/ypV5D+348gXv6RlQDE3
 djqaoSpw4KuBqKwEL+2DFEXwobG8/fLz0Xm7lhPHMM5A7Ryy2vXzhXaagrvGG/Q1CkqbblVpVHj
 F1jb6BuqKNCUtrJEjKNDSG6g=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5fadfc8bab7ea928;
	Thu, 10 Dec 2026 07:25:19 +0000
X-Mizu-Trace-ID: 5fadfc8bab7ea928
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:25:15 +0800
Message-Id: <DNGVGOVVPYPY.FME10EOYLJX2@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <sashiko-outbox-257329@kernel.org>
In-Reply-To: <sashiko-outbox-257329@kernel.org>

On Wed Dec 9, 2026 at 3:29 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv: dts: canaan: gpio db clock uses upstream gate instead
>   of leaf rate
> - [Medium] riscv: dts: canaan: gpio0 and gpio1 omit debounce reset
>   RST_GPIO_DB
> --
>
> commit cfaa5265e08bbc9d20fe1dc44e675d9394442e30
> Author: Ze Huang <huang.ze@linux.dev>
>
> riscv: dts: canaan: add GPIO controllers for K230
>
> This commit adds the gpio0 and gpio1 Synopsys DesignWare APB GPIO control=
ler
> nodes to k230.dtsi, each with 32 lines, interrupt mappings, and gpio-rang=
es
> referencing pinctrl.
>
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b0..d797f3a90921b 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "snps,dw-apb-gpio";
>> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
>> +			#address-cells =3D <1>;
>> +			#size-cells =3D <0>;
>> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
>> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
>> +			clock-names =3D "bus", "db";
>
> [Severity: Medium]
> Should the db clock on gpio0 (and gpio1 below) reference
> K230_LS_GPIO_DEBOUNCE_RATE instead of K230_LS_GPIO_DEBOUNCE_GATE?
>
> In drivers/clk/clk-k230.c, ls_gpio_debounce_gate is the upstream gate fee=
ding
> the ls_gpio_debounce_rate divider.  Binding to the gate causes clk_get_ra=
te()
> to report the undivided 24 MHz osc24m clock and prevents clk_set_rate() o=
r
> assigned-clock-rates from configuring the debounce divider.
>
> Using K230_LS_GPIO_DEBOUNCE_RATE still enables its parent gate through th=
e
> clock framework while matching how the sibling UART nodes reference their
> leaf _RATE clocks.

I will switch db clock to K230_LS_GPIO_DEBOUNCE_RATE in next version.

>
>> +			resets =3D <&rst RST_GPIO_APB>;
>
> [Severity: Medium]
> Should gpio0 (and gpio1 below) also describe the RST_GPIO_DB reset line?
>
> drivers/reset/reset-k230.c defines a separate RST_GPIO_DB reset for the G=
PIO
> debounce domain alongside RST_GPIO_APB, and nothing else in the tree
> deasserts it.  If firmware or reset defaults leave RST_GPIO_DB asserted,
> hardware debounce configured through dwapb_gpio_set_debounce() will not w=
ork.
>
> Note that wiring both resets will also require relaxing resets maxItems i=
n
> Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and switchin=
g
> dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared reset array.

I would prefer to leave RST_GPIO_DB out of this series.

According to the K230 TRM, gpio_db_resetn (LOSYS_RST_CTL bit 18) has a
reset value of 1. The debounce domain is already deasserted by the
hardware reset default and does not rely on firmware to deassert it
during boot. The downstream K230 SDK does not manage this reset from the
GPIO driver either.

Explicitly managing RST_GPIO_DB would require extending the generic
DW APB GPIO binding and converting gpio-dwapb to use a shared reset
array. If runtime management of this reset is later found to be
necessary, it can be added in a separate follow-up.
