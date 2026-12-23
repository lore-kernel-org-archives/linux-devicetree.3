Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798031565;
	b=ADAiR/UvVmBQkI4TPp0Us45ximDCa0FrEqaB6n3xSFId2Dio3Tz9cy6OXTMUBGmNIjsZ
	 F/l4zDPj3LRyAnLTkIr1+UfLNH6YCQCC3B4Kx3RPa0zYWZFPbB60iw56h3qBQfhcdYx/h
	 xPVcOfBGPdmdwlB0C/WzgEXb8H/zideHZAWLW089chI0jpbHR9LOntpeOBVdBV0Ii0Geo
	 NpR0L+wOVYkPPczbqA4HjTc4W25wE+21MMWppsliRSe8AzHIl5D/L6u4QsHE/09g0E0IO
	 iLWgxHPE+Wx1Qlnt6oB8PdKK8BAXvD8xqG0gfdrjo6/vwkhGJ7SA761Nw2nFKN/xYBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
	b=K1o9ZslX11K67KQwnJKwYkgSBBSwUEi5zB5WKFmY1vBVU4ZSSham491HPpAsacj+ueH3
	 Td6JkbIYNkx3Vr7RHPRJTDJInb7TIoBZ7b4aVyiz/rKwl3SimYNemIQAw2vl9vei16kvY
	 9e4oFNR37iObAJkh9P8arEiebdlVIlUYey9s5Hd2zebqTEdWzbgZaCHY9PZrEKMhJPS3X
	 S5uSmoSPgRgLyDe5TQkb+vHQD6Pd5WVEQSP/JglS0ngaOUGD/QbHvyfLMBiodNehWwcT5
	 wAkzftZQ/8MsUbf0koXEIqJgdTyhmptexWkeg0A6bOVYsknQnG5kRe2m+UAmaObzB7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2;
	arc=fail smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B31606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B31606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86656924352so432767a34.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031564; cv=none;
        d=google.com; s=arc-20260327;
        b=NL6twIuHD8REezfs7T5dJ41ahFMH8CqUfvqW62FdzGp+l0kDMnkNSuqx9ZkAWs940G
         t+3Ei5Gl4OptmY+8LO/557AGWThXGWAkd5xKFAvp9MIrLNU2HN43oCUj7TZHy/3vIlk0
         /LONRRHps+F8jEgEwGWt6sryi1LXVzmfLAQu9jRHUM4HANSAbu/d47MRcMTODwxWfA7i
         kj/hFY0W7F9eEdymYPrTmbDyHm6QqEyWjG2TOOxTpKRB49Hf+HwwPn5VZAMAzegiKXBS
         QfNNGurGXgpz27OOTKlcnp+F0ne6HS2dfsqb/0Wv4Okfa7EMcviHviX3DAQIHXNhqL9E
         viUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        fh=zggJNE5vwKR9QaI5fi5sQ2JprPs8LOIjy9pB5VRQe6s=;
        b=ip/qzoQqd+zD7wx9idckTzdiYZ0ytwOuR3eCdggOJrxqa5bT+vkLWdgqDV8RmjxhCR
         Z3+o/upajza3U9sqjhkg2pQL0LOo0WtOPGTER3Iyy73PKLGmlJVGSDRu/+f2gmSqz4uc
         KJ8zcMQDaKFdAVLOmqKd2L4lg/HIAVZYJl9zg3yqRsYHkJurqtPt5rehQtiAeKMrax2B
         +6zqb8LtEG5jn1MrnGyLaqO00Z4IRjiXxzPy197mTw6O6q4j0nJCuwC9j1wRs1rZS3x6
         MdERMT6MLGr+45Vcnn5NPHDm8q5r0r5FkmDc9HbVnFwAWiI0vGkVVBjx8idmuxS+AXc8
         gpaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031564; x=1798636364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=Nqcakzj2/1i3cGG+ShCdL/Uw0rc2U7mcV2xRGHeKcY2Db53mrD+JZPDm5QkEFkZLvs
         hVimrCaMk4kgQ6t0uhiyd1SfIYHqcWEX29IAOr/w7n70PK1lVa4DHNCef7ytv2cfOBp7
         x4M4TT4ZEiggTQihcutFWw6vn5a/i0L1OfoHUJbG2iG3aNJ8utdBKBG46Go8feEM/UqE
         TOAHuon+WhDmt6qFcpohbrok7TBSoEicF4biSoAkXYd6ufcIjftqVLuWySmVl4GEZtKO
         1NEYG0yVZLZBTFI/CG7tZ4JzEAzqncv4NtgunGx4cMhYeHVMbiYCfpMsJ392k6YnW3sj
         wmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031564; x=1798636364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=FvSq+fa6uqX700b0ZJ6YZ2db8Wb36fDVVr4hm8zyLx+aLUrC0M3GR6iUgW8Zj8QxNZ
         /FhKPeD6DRONKU5TORINP2SMCWjXq6hPyJUmySUeN1d1e+NdTwd4bvrnzcrOuYk9hHo4
         1uyC4HoGQ1avri1br9UK/PXR3ZaSuyB5Xt0R1XeNk0+YGnWD6yI3GXjj7DkddGtswSK2
         Fmp99nRs/ja06/iESgFTZ4V4Drd9tx9SqG2LtZXEuu86Rn/mXuTHLNI4lDYtzob9HKj8
         xUsNG0STE6t+dJ57xxQ7mXUqZC0xiFQVXPW5WvAKb7z11uJIVZOrErfnNIjDTLOhpMkU
         fPNw==
X-Forwarded-Encrypted: i=1; AL+hErEtd3Y8adEr/LMMHCaoNj1BW0R/bortwgxqFpFqkA06c54o5Bzpi2knP/fYaEkIHAJr1fSkW1ruC0Bz@vger.kernel.org
X-Gm-Message-State: AB4q+uGRq1FEqRLY7UormBWbdvu+H9gJArC5BN7KDYJrV30AKZjP8olu
	8j1JrI1/Wb3Y7CjbEVv6L41qOFQcOIw9/QS7NW40fnoMDzngWmH/CBCTc6/G5dHTPKAXa2LCbAa
	nRnGLtGbwodMSGVR2my1bsK8aNkEfScU=
X-Gm-Gg: AZFdTZerdiUIgQRNktEC1DIQ3MsaoUKcw2mus+58Z7d4i8EyGmgsAZxwthKR3TkBFbo
	ju0PdSr3VgFdm3hBl8r3Kwfqs7n7StJSaKbkaoIc57p+1yPv2pySVJERPw4t5/FgV9Ugkc2q1eX
	bMHHK9T4CHxE9YL26XHgVB5zBNkTau5OcK2ULMVnfnd+RlrwuDUSH3/LmlS0XFgRukq0k1C86jk
	rVVe1sTU/NirsDepyiUNWEF78Lo4D9UzABdHLHGNxo+ie4REl+uRTnm8yz3wvE+ki84Qbi8mHJz
	1unhnyBwJ65scQYfKgKp5Ou450OLR456sVGWovh7IDPyJcTve/UqRNXEyB4n0xvt/9c9RO6LprY
	I1bXo5amWUBe9v0I86YP46O61i6hLLtFvsUjbwQ57+0zu1iYU82Yofo09
X-Received: by 2002:a05:6820:341c:20b0:717:da:ba2f with SMTP id
 006d021491bc7-73ac62a34abmr3321929eaf.49.1798031564482; Wed, 23 Dec 2026
 05:12:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 05:12:44 -0800
In-Reply-To: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com> <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Wed, 23 Dec 2026 05:12:44 -0800
X-Gm-Features: Aa3M54qQmCWQkQ1wxMvOFkOQiGb6Ckl4vwVd20NrOVN49HubTZcekJv9-ImBV5s
Message-ID: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, 2026-12-22 at 17:12 +0000, Andr=C3=A9 Draszik wrote:
> I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
> the other Samsung PMICs rather than special-casing it together with
> S2DOS05 (which has no interrupt support at all).
>
> Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
> PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
> without an active consumer. That way:
>
> - With 'interrupts' in DT: regmap_add_irq_chip() masks the
>   interrupts in INT1M at probe and avoids potential spurious
>   interrupts.
>   For the remaining undocumented bits in INT1/INT1M, you can add an
>   _UNUSED entry covering the rest of the register (similar to
>   S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
>   bits get masked.
> - Without 'interrupts' in DT: sec_irq_init() already returns NULL
>   without requesting an IRQ (and with your patch 1, suspend/resume
>   won't touch it).
> - Future child drivers (like the flash LED) get the IRQ domain
>   without needing another MFD change.
>
> Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
> as non-volatile if cached) does make sense.

That makes sense, and I have updated my local v5 draft accordingly:
adding s2mpb02_irq_chip in sec-irq.c with S2MPB02_IRQ_IRLED_END
(BIT(5)) and S2MPB02_IRQ_UNUSED (GENMASK(7, 6) | GENMASK(4, 0)),
marking INT1 (0x01) precious, and keeping INT1M (0x02) non-volatile
under REGCACHE_FLAT_S.

I also checked INT1M on an SM-G9209 (Exynos7420) board: its boot
value is 0xdf (bit 5 unmasked, matching the remaining 7 bits), and
masking it to 0xff works cleanly without affecting the regulator rails.

One small detail: since INT1 is clear-on-read in Samsung's vendor
driver (so ack_base is omitted), would you prefer setting
.init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
performs one initial read of INT1 to clear any bootloader-latched
status, or keeping it omitted to match s2mpg10/s2mpg11?

I'll hold v5 until the rest of the review comments settle so we don't
reroll too quickly.

Best regards,
Jiang Tianyou
