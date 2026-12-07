Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670352;
	b=FTJtnOhOo3mpHIu5SGVDKvxxSsa36g11/AqyLpLVavZ25FjX3n5dxKz1AHy8pB+nxwkX
	 rU8DkTwcha/Y+Szpw4Y36MQ3bvEKwTXFgngDXlVHiZKN/XIZ0MoyAdOyRNwwUGrVxOOs/
	 AHbhtjbDGQk+Cl1TOM6D2gNweL8Age7qzZWWox6OmNB+8lzUa6QG//+gnhUDOxho7N90z
	 2Ss3d5B80O8oGZHMVcDwEYWOKQ30JQfpHmM/55vxYzRIKYe/eeD0o+vUU4UPl3uKJvwIJ
	 UuDoMcUmrFW918/ByCF6+G6iUJZXPa9yb5dwEf0eIeFYU4h3UB5L7qnO+kLvZziW+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
	b=SIFGBzYuRXy+obE3Qu7MKIroINZQ/1QY212bT0jmk7M4FZTeMv6K1FbxQASCjTCWYXUf
	 a1Mo0VDoXdSISFG8cbj/DhBuC6WBdw8MoNa+xCLybe60LdFLv3xUlRmaiojq70T9eHEHE
	 ULNFBQ8dHOBignDYgYdRNbAYx387kvTxp4c9UwfIPoFMxo9MTM+DkRMnGvLVhwSDlnblS
	 MGMoeBesQfsu/f6ZcxInj0YCRzLcrkoVw0M84Kr2s0wMcfDeBzkeaC8dF3Ni/axGB9Tgf
	 EOOq0TowU72lU4MqxJm36mw9aCH2RqTnKvAluz7XpZ0Qm6bLvrfQYvSecGtnqVbVJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADA9606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3075195f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796670350; x=1797275150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=rvyvYzjum4l6wFPrz+Zbr9wPThzvp1bCdNJnL5Ljmi0j/fJlG3bhDGbCNs6/RJcfss
         gXl1HTYOYyQu+RI+eBKKBVejMF7XWaOiua233lQqlswK400s68n3SUygECr6j4Z1sAg4
         oU4cvDEgFVKs6RK8TPinFxcVwVrkNZZiIrqOXm95W57tMM/7xRH4BgBk8k4gTMbPeiSe
         wCT09Y8J2sOintKl6zjazsrF9T3Cg0TB8Kv437Tue+8zQyeSs4mFD2XrR0iTD9pVIPJJ
         XxY0fBp9Q2KO88PboEqD3XTSDCMcX+0SptGmK53qN6j+KXboM23T6OSOLNZYpSm78vGy
         Eq/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670350; x=1797275150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=w/Y0uy9bg2oYXLSbNRZtbOSdlLD7FtHh3uKaQGSHbg25dhm35HDomQzhkjsSz1BkNi
         moFu0IPKYp/smAwojhf+R1e332eB3bx67HxC/xax++TlUpPArVjDNSkNQk3cL9XXOnpP
         PEIMpbn3mRhatwNcGlURWNH0qy56rsGpik0uwBo1Wi8bbvoxagMPNLOwjhLvCkvNIHlw
         88zRFen1wzuyT6ihJhnQ/ifJJAvuLAKdefeqNj26MFBmpnzLqBUuzkJr0xJ3UqSrgAex
         P6l5shDZ10gZUsMMDs5iGOC0WkcU5rMsra8uyXRjEo7F3uWbiGo8q9uTtBCQoqY6EHsU
         CyNw==
X-Forwarded-Encrypted: i=1; AL+hErGZhCS2meYc+wH+emG8PV2jCTp3g23GKhBU5ep1oooNGzEkCeu0RBxmZPaji2ANTlU4Jx0V/Uw5mRr5@vger.kernel.org
X-Gm-Message-State: AB4q+uF4VotUja1louDX/onKzEP4BDnPLUmYRgF5fY5K07OnlPi2XBjF
	kfe/AWU1elbDxYU6xd90s367zBUZ0d8hM+yMISxjEp5F2ZgsQ5b2NIGRvo6QEj13edQ=
X-Gm-Gg: AZFdTZcSHfAYjy4YLdVoPq8x8ffiWgHyERofRzXdaKnfMwGmnxHziSS501E8wh+ZDSk
	Zt6DNsHw0+wgrB7hU8/fQ1wBicC9SthyxPwUxsiFjvu4vR4V4NLdebMcoiJjsZMd41x8oV37LiM
	bL2cgi4P8djHVcMEZ+pIrvXa/HqKTldiZooAdjQX1gm/HNR0lwDj/T/b2R0PBDt/+dCmvz4FgNt
	u7Y0w18tzNhWfQU9btOynFplRBGNUZtOKK9KlL/B7edaP64CEwW7XMLZOy+H7KYl3mFVE1XquWP
	zsvt1O5CxtrrqYt6BaHmkHbEM7HEfP/dAYXusbOha/EGBIUUostM5OgJ6OQYtdiPU+PrqIfx7Rk
	uRHrukNYJCmXyn4MzG67TfvT8JBgO96cbr5LL23b9K9DxRZ3Xu/tsAdy0LJBioZ5dxjB2IPclXy
	PpRkqRvwpuJ9wJ43z9uHlPHLrfk11qsJaPSolZrMT9GYqjho9AMdH5LTm4YtQGo/NqEt9fEjFBd
	VmtuCr4dXvuwklcDNKB4/kl32+nhxLHNJsCY3eTpPLT/H3Dd/wY9F5xFiBMqY7hTDrNtLQkCX+K
	VS99GMViTTIuXbvk7Z8hb69n9jD5e3XZDo3++uR5bsXawr3ZImeD/wdWSjtTCVB5mR0TpslrJx9
	GSUYoTDjksHEV5K7jzMb3sx+6XcvHrMqsQ8fIUBfAZ6WS4DFkvBK0ogBYBdNfklCv30AvdrSLEW
	S2LKxHUA==
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr19977482f8f.57.1796670349505;
        Mon, 07 Dec 2026 11:05:49 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm612437f8f.32.2026.12.07.11.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:05:48 -0800 (PST)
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
Date: Mon, 07 Dec 2026 19:05:47 +0000
Message-Id: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> The driver raises a continuous stream of interrupts whenever a thermal
> zone is inside its [low, high] trip window or at or above its hot trip.
> On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
> cause up to 2650 TMU interrupts, each of which makes the thermal core
> evaluate the zone again.
>
> Three properties of the hardware and the firmware cause this:
>
> 1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
>    (BIT(i + 16)) comparator of each slot i in the mask, with
>    FALL[i] =3D threshold[i] - hysteresis[i] and a default hysteresis of
>    5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
>    and FALL[1] (at high - 5 K) sit inside the window and fire
>    repeatedly while the zone operates there.
> 2. All three GS101 CPU sensor groups consist of several probes (5, 2
>    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,

>    the firmware always returned the maximum across the group's probes,

How did you find this information? Is it from ACPM spec?
Just wondering.


>    while each
>    probe has its own INTPEND register on the shared IRQ line and
>    ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
>    can therefore fire a falling interrupt at low while the reported
>    zone temperature remains above low: even in a single-slot test
>    (RISE[0] =3D high, FALL[0] =3D low), the zone read 2-10 K above low
>    (81-101 =C2=B0C) right after 32 of 35 sampled FALL[0] interrupts.
> 3. The firmware always sets BIT(8) in the interrupt enable register,
>    whatever mask is requested. BIT(8) was only seen pending around the
>    slot 7 threshold (zone readings of 98-105 =C2=B0C with the threshold a=
t
>    100 =C2=B0C), where it fires repeatedly. thermal_zone_device_update()
>    runs for any pending bit.
>
> Use slot 0 alone for the window: program RISE[0] =3D high (rounded up wit=
h
> DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
> at the truncated degree) and set hysteresis[0] =3D high via
> set_hysteresis(). The firmware then parks FALL[0] at its lowest code
> (0x0a4, roughly 10 =C2=B0C extrapolated from 30-100 =C2=B0C; behaviour wi=
th
> probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. Notify the thermal core only if RISE[0]
> (BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
> it.
>
> Consequently, .set_trips() ignores low and relies on polling to detect
> cooling below low. Zones with polling-delay =3D <0> therefore need a
> passive lowest trip with non-zero polling-delay-passive (satisfied by
> gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
> does not learn that it cooled below low.
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
> that.
>
> This does not stop the BIT(8) interrupts themselves: while a zone sits
> at its hot trip, every probe still raises BIT(8) each time it rises
> above the slot 7 threshold. With the hot trip lowered to 85 =C2=B0C and b=
oth
> Cortex-X1 cores loaded, that is about 100 interrupts per second. The
> handler clears BIT(8) and notifies the thermal core only if RISE[0] is
> pending as well.
>
> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell. Columns are TMU interrupts, peak temperature of the big cluster
> zone and the throughput of a busy loop on the two Cortex-X1 cores in
> million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.51-0=
.69
>   after   85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.50-0=
.51

This is confusing. The first column should show number of IRQs and commit
title says "fix IRQ storm". The "after" line shows higher number of IRQs,
so does it make situation worse than "IRQ storm"?

Apart from that, it seems that "after" line has higher or the same
temperatures and worse throughput. The 0.87 vs 1.18 and for
the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
throughput.
Therefore, the patch more bad things rather that "good" things?
At least all of that is confusing, please clarify. Maybe there is some
unclear trade-off somewhere.


> All eight cores loaded for 60 s under step_wise,
> after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.

And "before"?

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------=
------
>  1 file changed, 61 insertions(+), 30 deletions(-)

[..]

Best regards,
Alexey
