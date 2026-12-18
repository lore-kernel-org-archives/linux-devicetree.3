Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617671;
	b=BSFGZFZwYTt4BVBBdVee7iA/Ri9mLHzEvV7d90LCJdEw5WkUT1DimdhpbaW3as2mCCIz
	 5f+G6z1g0DB+VCeel6xT35beNF8UsaW0s0zt1YodZBuCbtzlyylKe4s4iJ+nzywYeUZFR
	 CuqDEXD7krJ85PEbaStpYc7h6+aiboxDlbDhsri5OCzAVWVtDvXFZM0mNaKnnlqAIIEyq
	 Pk9b7f0NDYNfC8PRJlOYqpxL8GogP1nicLTbmGkuNFI3KIfkF+R90vSmcBRcVr4G5EyhL
	 1eiRVBar+sW87jEi6ln3RBzrbP7A2zH3Yx7SEGik011BVZwExdgNb+gPVFJV3DDpj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617671;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=2sPfX3tAmvOArdmHM8qWeGCVXbAWM/XF+6zHecRYs9M=;
	b=JBBs8CWG34bkwaRBzIfIm43o+NHQR+za4WpdMx29e7rhT1ZJEe7vXtuUTjOF+6u9nuVY
	 ANHhbIeNdrn5tFJrkHMMPmouI+jhnjTwYjFZZKgg4VMF/A2DEDRlbYLfQ+xH/By2oAdm8
	 P2r7odtyO74lhheNBNRGM5ooYS5jh1b7Po3AwVNzlljI8eVGh3T46uL6XLeLMPvdzAg2N
	 QA39TLkUFK2WMEm71pFe4dwNg2Noyl9gGw1iXUxE38n9vMmCCO5EWIVYXaQh+d2+29EAM
	 3hcTT0yaqcovqzFnNRlQoAzj/BGSkwVYyd/WGl9Q26qIo/EJQVgcFum8T5la/uBPmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=awENZ9b5;
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0297B606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 18:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0297B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=awENZ9b5
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vOPuLohR0mIj8B8D7clFFbxL23Jmre+5iiVzU367ZsY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617669; v=1; x=1798222469;
 b=awENZ9b5BX+Nzh4fqk8z1Uwqur36Hp+Zgckq5JRnEOpZtxdI1EHjMLrcI2Gu0vlA4dARGITh
 CDF9VFWvB/i1tj0/WfTJHL95vy0u0mHBGyYW/85rQhF9mrNbN0rsKrAxv9qL7gMPJAmhlCWQ9yv
 8RtZed/wL8QI69e2XbGRwxOc=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af068ef499e9212a;
	Fri, 18 Dec 2026 18:14:29 +0000
X-Mizu-Trace-ID: af068ef499e9212a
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
Date: Sat, 19 Dec 2026 02:13:48 +0800
Message-Id: <DNO29M6EGXJD.2MGAUWBNB9459@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 4/4] riscv: dts: canaan: Enable gpio for CanMV-K230
 board
From: "Ze Huang" <huang.ze@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-4-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273573@kernel.org>
In-Reply-To: <sashiko-outbox-273573@kernel.org>

On Thu Dec 17, 2026 at 1:11 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv: dts: canaan: GPIO debounce reset RST_GPIO_DB omitted
>   and unmanaged
> - [Medium] riscv: dts: canaan: uart0 omits uart0_pins, allowing gpio1
>   console remux
> --
>
> commit 064dee991a5ca1c31ab52b437d955cf9bea7a011
> Author: Ze Huang <huang.ze@linux.dev>
>
> riscv: dts: canaan: Enable gpio for CanMV-K230 board
>
> This commit enables the gpio0 and gpio1 controllers in the CanMV-K230
> board device tree.
>
>> diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot=
/dts/canaan/k230-canmv.dts
>> index 2ba555f6de131..8b9c30ca2846b 100644
>> --- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
>> +++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
>> @@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
>>  	};
>>  };
>> =20
>> +&gpio0 {
>> +	status =3D "okay";
>> +};
>> +
>> +&gpio1 {
>> +	status =3D "okay";
>> +};
>
> [Severity: Medium]
> Can hardware input debounce on gpio0 and gpio1 fail silently because
> RST_GPIO_DB is never deasserted?
>
> drivers/reset/reset-k230.c defines a separate active-low debounce reset
> (RST_GPIO_DB) alongside RST_GPIO_APB, and k230.dtsi supplies the "db"
> clock so gpio-dwapb exposes debounce via dwapb_gpio_set_debounce().
>
> However, k230.dtsi only specifies RST_GPIO_APB and dwapb_get_reset() only
> acquires a single unnamed shared reset.  If cold reset or firmware leaves
> RST_GPIO_DB asserted, hardware debounce will not work.

I replied question on patch 3

>
>> +
>>  &uart0 {
>>  	status =3D "okay";
>>  };
>
> [Severity: Medium]
> Does enabling gpio1 allow requesting gpio1 offsets 6 or 7 to remux IO38
> or IO39 away from the active UART0 console?
>
> uart0_pins (IO38 and IO39) is defined under &pinctrl in k230-canmv.dts,
> but &uart0 omits pinctrl-names and pinctrl-0.  With gpio1 enabled,
> gpio-ranges in k230.dtsi maps IO38 and IO39 to gpio1 lines 6 and 7.
>
> Because uart0 never claimed those pins, pin_request() sees mux_usecount
> as 0 and does not enforce k230_pmxops.strict.  Requesting either line
> runs k230_gpio_request_enable() and switches the pin to GPIO mode,
> breaking the serial console.
>
> Adding pinctrl-names =3D "default" and pinctrl-0 =3D <&uart0_pins> to &ua=
rt0
> would let strict pinmux reject conflicting GPIO requests.

I'll add uart0_pins as UART0's default pinctrl state so that UART0
claims those pins.

Thanks,
Ze
