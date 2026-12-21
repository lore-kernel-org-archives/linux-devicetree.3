Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821095;
	b=dn77IQtbC56/rjVcKMyr2abVXZ3CO/1GDVjp/f/qH5uS0upTS9VI1ekRtl6NHgQvD9F2
	 BDmjrVxr8OfSmbrTzmRh1IH0Px+JDs8E271EnkE7zQB23c1Wr3PXY5CZNIA0sqzQq1p88
	 XUt6xSlHuZEDvbXC/ikO6+Yn/CZk9S7C/8ZXXeEGKBIiyK4ju4x/WvypXAQbJHhFO6dRc
	 6p3xWYnx09/zRJrIVH1Iq0+FqXPSkQdb+xjxFDQu+T8EVEB8cIl4FZvYFlqHSZQxfqupk
	 /J+LkVzZZqJ77bywbPsTwAJdtEpwbFwmRdn2N7lWno7RAMgS7WoNda9AElJKPXJKXrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
	b=tUsg6DHDx7Ri/nOpU69xRGianSawYHI07/j6d1oCoQ0a5QaCxMU0i05zycvdH7QFaKu6
	 gBAYvGwjsmOfd8IFcpV4C+d3d/NcGYzvdaIXuFqhKTjepb2kPMklrCmbdejDiJw6jem3P
	 PlWPfRgcb4CFdrwxsOkx3vE5u5ICbMqryXDbDSHqUBNh6O1LKYGGUlQHFUZcxPUtjBXWn
	 Xgx2fU5GRcSWU7GcNCnDq0H/ojZNfbNVryB91EDBTRZ0iCbX7C1PKljY3uoLTxbQP2Hpy
	 KAReuQPrbmEKQWrGchlZin4uMhdX8bK3nuSotMk8NiVynf8zwUFKi6zfP+RiXetVWzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU28qhhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2BC606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2BC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU28qhhJ
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1993067e87.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:44:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797821093; cv=none;
        d=google.com; s=arc-20260327;
        b=minHn2okmC3NfT9+7ugy4oAIL6JbfYyvKl1AdRsMjy6BAi/HWOgg6PJ6Mz6NiCEcpo
         Vkj+zv3+ztPkBiR2DMBew8fnLrOyZHvbrbCVzFz1ZVseEcdHtwDm2aAI/24coJ1nmrtT
         QPjtRJwQtA62yyz4/BZH4gseMw7o3Tw26EZ+dVb4R3BpJvR36wTdfe0q7d0RikGeUro+
         b1Iu8QPycwMxMXP5O1ryEYuSju/D+TJVsXU6FuytbqN8Q5UunmZY5xbPT9L4w18vOi1S
         l4dQhSB3eQk7LqELzvPaCCqx91jEUGA8KmpTOoOUw+OmFMNqOZ9nE9u3cFV/NE043E8m
         kuxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        fh=FgxgmBRoNGeawlSpAY5A7bQky6BZaKnZocwzoQ+Qc5Q=;
        b=DepEr35eXSh+jn6QFQoJFivqdL6QJ0cVAE+piJmSpRhm8K4cw/K18zQgP8nO1qoynP
         t9CtE8IDBZGtvzj835iY94ltw1pgVbT3QE1ZnBHbrYsjPcH9r7Dlmgj1+/1rL80Ym8uf
         +IfgIY9upIMIr44iKHaXLSVkI2SknocWrfzp5shYf5bmg212pUoPYR4tYUIpFeJU0Wxl
         +Is3QqQap0YKUM1u6Hs8AoB9owpTQCkhoAN5wMilCKEk0fvht+3jxaILtOADK4kdb26/
         oOXXI8c9VS9AUvdDqMM/SH44ZlYtlxx7TDaNmQlDedI4Js7p5ClcuDjdJY9u6kxEvORF
         A1UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821093; x=1798425893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        b=PU28qhhJS5++QYw0iZPlU0Q4QKjZSUBY3Xldc4/4N94RqTmgLAXPS3BzXm8qLjgmOo
         RZ3wQOAJBUYq1w3WfdtynHnSZMVsYwLtxL/Mi5kdM/BgDDpY4p1PEwmVu5pWgZucAmRv
         C/x/KY7e87/QQRpJLJ0ovWckCW13NK/i5GIs/RWuGtQdPpK3VzzB20xYrCx1AKklr3K3
         0liq7v4Fu8Vz0UudCInN1EKOmpQqIZ5f1gYCu/+9NL9jhQyZ/WosX0V3a3HfK+9CzmOH
         N8ifD9SRykq4y74nQ0V6PvE3+V3ArTaOqY0qsEKpcR4MvbEdya8nosBQDueLSljSbjL7
         KiUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821093; x=1798425893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        b=kPacQV+x4pxNXKe9qf/pky0vgQ+yz+pk72rjyjXYk95tFNLHDhMGmTleSYpg4eSLbd
         jjRUKqkGXGohIZpW4kDfsfgpJ/RpbOcYgkhyU/bIAr21RAsIWny6MZEDVaAf50/Lo8YO
         nWRjIlkIB+8A+/m3ww0bePIHwrLgwhyNHW78N4hxrGRf4MQNERoAcTaFqXrzO4z6vIrm
         /XYIf6Lxu3D6ZfkdvBu0o/U1fZq7qejr1nHjYbTALwcrsyDYObPd92jHm7IlrabDlyJe
         1idsnaRXZT0+ju7kkW+1W9AdQAD6I2okBJ8r9UdhKMar/4jgMzvoE1pTCfGue/r+ifz5
         /wug==
X-Forwarded-Encrypted: i=1; AL+hErEho5WAzs+mWEta51CvsX2bRG1TQAQGVPA1SGgcFO2u41eEUuzR24DZb/bqTBpT/bkp09uJHS37ZMt8@vger.kernel.org
X-Gm-Message-State: AB4q+uE4cEhEyckUSiZpOEQMm/XDKYRzm0lSKNm6aBsfMFbl2Ln2Es9g
	lxS+fZM5ctmxcCQET4BJK3q/u9EFpuwLGMB7e9WZ2DRtwzeI3bzEFkRS9RXT0TGlg4g6459nhs1
	XO36aSWSRnikev7FQ+U/AmTA93b3VlSM=
X-Gm-Gg: AZFdTZebH7vIraPfKEYrGX/UYYEqUb/K01gEyNNfRy9728CtmGU2DOFAOy6mSKxxK1X
	0su4aSsaDiOvy22V4wPbBF5F1VHaliw01IQOrHN6tCj0iJ8dvAkTGhISAvYdcYNILGsVp3sKjec
	cJzJKW6qwADW9V4k1OBkstYZdKoOa9X2AjHTY8ejMyYYBl8RUUWk4pTrHcaixBbN1KUE9zoxYqr
	Bz4JmE0nnZvlV1+LLKUUxuRj+7ktP5JmGsOy+P++vI7HrCEAYroDb1uxTlXgyV8Zlx8zZa7pXNB
	RQkmLdAKqqLdEwLVHkCG0OfBb2jnYuQf0cDyv5pjemv0/Fjq18oM5hHWoK5pBaURLTjK9zL3P5Z
	f6MgDoQ4SAu/y5BTYGSs2TKxhB49sOB1EP5Mr9SqnrQn0PPp66HfGv/HeKQ==
X-Received: by 2002:a05:6512:6193:b0:5c3:7faf:fb14 with SMTP id
 2adb3069b0e04-5c580a36d64mr1030442e87.40.1797821093219; Sun, 20 Dec 2026
 18:44:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-4-dc_redstone@outlook.com> <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
In-Reply-To: <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
From: Stone Red <redstone.dcity@gmail.com>
Date: Mon, 21 Dec 2026 10:44:42 +0800
X-Gm-Features: Aa3M54ojrcXpwS_CWZsoz4GtWWwQkWmgrBsPs797eJI6GehiR6SBA6aVnTehnMw
Message-ID: <CALkEBsy4Mk5VF1JKXGD1id3GNzPb=Ea0JCS6ZRZSRD37sXvNLQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480
 USB-C protocol chip
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	ShiTou Hong <dc_redstone@outlook.com>, KancyJoe <kancy2333@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>  This property should be set in the SoC DTSI

I think so, but currently this property is written in those
sm8250 board dts files that use this USB controller as dual-role.

Am I supposed to remove all of them and add it into the SoC dtsi?

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 17:39=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/14/26 11:02 AM, ShiTou Hong wrote:
> > The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
> > This is implemented with the FSA4480 chip,
> > which hasn't been added in the dts file.
> >
> > Change the USB controller mode to OTG.
> > Enable the i2c controller for the chip and the dp controller.
> > Configure the PM8150b type-c module and vbus regulator.
> >
> > Co-developed-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> > ---
>
> [...]
>
> > +&pm8150b_typec {
> > +     status =3D "okay";
> > +
> > +     vdd-pdphy-supply =3D <&vreg_l2a_3p1>;
>
> Please keep 'status' as the last property, with a \n
> preceding it across the file
>
> [...]
>
>
> > -&usb_2_hsphy {
> > +&usb_1_dwc3 {
> > +     dr_mode =3D "otg";
>
> This is the default value, so you can drop it
>
> > +     usb-role-switch;
>
> This property should be set in the SoC DTSI
>
> Konrad
