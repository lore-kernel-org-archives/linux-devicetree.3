Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796573042;
	b=mZcK35TZwpddXZ3EL6dv1vN3aiN4+/wpFpEuf/ZnmRL7bZ1fqloN3gbq6vZ15SivrAvd
	 o26u4BuYPan76b5Q/gJ9tV7IP+Q3gVoAthB0hIuWyzslO88zoJORHf2ODxJ8RQ4s9nV7R
	 bK/iFVw623zrEWPDqeItgLS8bxsCJINoovm2xp7BC+gzht2tDa+DfFZf16MhQvHKw7Trg
	 CfVCi32sbyf1fP/5W4TcXP3X9G2Q6p+zH213fja8gccUawSBzKnnqhKL7DpD2ycCWCiLw
	 rnxEi92bzF3KVqsqjHdUcADOEzDGFtYIduXrqlGMgA9f2WmimX4mC8RRdv/LIuf0dRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
	b=PrNkkL8uGIh74nTn+n+W+DF2hp8q9AxKa+2QWfuEoN4lKhpmCh1o5I01lFwQyoS3hmPg
	 4ydZjG5LdLCk46SR6X3WRZ41f1STCwiEcltowuxi9h3F7KiPhsj9sy3EINBorm33Lt0lo
	 x9Ytnz2Z+hQEp/PVXhSv4l1QyQOT8qmp5f3qNkzRVX7/ju+yphtKdh2Bwma6twsZcG/3I
	 e0tEa2pg5WifbkS3dksk2DK9bIZN6G4hPSSr2MMcL8Jy6h4ae013I3kCIwBmi8GvPQ2OW
	 IHRWYzISZhI/rWELAh1JeE6pJOcr0Ur0XUEm+crOuMfK/R+J3/5NErhVqW5lCcHm3fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJereiHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
Received: from mail-ej2-f2.google.com (mail-ej2-f2.google.com [74.125.228.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2562E606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2562E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJereiHk
Received: by mail-ej2-f2.google.com with SMTP id a640c23a62f3a-c5418246031so82038966b.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796573040; cv=none;
        d=google.com; s=arc-20260327;
        b=dyamjP43FxONn0pKpsQZXI+IgMXrcueMRNkppAv5t3aRNIKz9kKeNq13A2M9xtkKdf
         0yphSPfSLaCdmUQmYSFAv2af+M8VcZS1TJaM+XSxgRAUMasAgFBi5uGgJG55jHat1/Cb
         d607PV/wuVZx5XaM43G1MwqnDT8KDURaN55zSqFi/qOq3sTDZGx498pLP1COj6tmk9KO
         Wcnl5kPDP7zfaubPglsh4rlNKJf9WLRCC512E5NRF16WuaW1JrFWnH9HH2S9UC9HULHu
         irDJzl8aZDbMstY0c6gy+53lzv1MRLxrf0u0beVOi3nYrS9hQh0lNYgf4ZfM9h2+tMS6
         2uRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        fh=KRGmfNjPj3mR7tZWjX3obLTFUvegP3f9czSeo6S/e/U=;
        b=EaGkBqrfdBSfpbbW/nMkq+DGdlkAJqR/TzW3c8lGENGKFgvs4D8LKxjUDaO+NZ1/wV
         N8nj51YIWke6WWVyGUY2O+DrPCk4xN65ql4zuuQ3mtw3Qw+l3BfJ0MtO3a8pPcbr2aRc
         EexYqEagkHuVP88vyc0oGMDD92JyxGFYVfxp65opCAls2xe6DmJj/o+oH2OkZLzk4gDM
         V6X8Q1kW35o6a7hDcK6dhmiXg7KmvDD7yACcQf5UzoT/LPaB2c32rpF1kEroWF/WGofC
         s6FWoU8QGqUvwEQTU4UvHFO+3GpQyjEPk5KXCLtb83DNJDCXwNsqdzTWIFJq0mLHriIN
         tOoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573040; x=1797177840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=KJereiHk4nHXHGXx5c1TQVNwo9JUIVFbUhYQTc0PV8aK8rtEEw/sSj/OyVqHunL4Ka
         eesqnixNZJWbM97NRazp21lkZ9wY956NIvKhDDA8t1Mjy/1i/4Q2ggogMalA+29tAbl/
         Ffw1fVM4Ht0g7+aiuNsUO2mDDlSmAXFcnIk9n5eEdlvfuWN3O3YihEoXLjK6HIoDvbmI
         NdTCPltIJSRpAXZgvwfH45xayJcBNnqWvOYMtRl2JQ0Mq6+dSwE5iXzu1pLHcy5bT2pr
         OSmGUnAkaZ33oxokFzk70+KCplwJHxrJiEpem+Mhdk3WNrnoWtCdWZZgkdVELlRvDGh0
         1niA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573040; x=1797177840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=ksO+VA0I5zQA9p9XCpRe+ROOb/zkUeLnmpd+KIUI/zsWnz4BpG8rZsRNCHYlgdfPki
         oke6ETpa8kwKDp5Alv1qKiEq7AKnM/A10Qxh+66t8Scbwlh+gNeLL88jyB5YT49Z9UUM
         6TZ6xe4IelW8Kp/Q9e/F7YYkwx7qtY3AL2700jTjiDO2gV2wwd7rmc09JOEF0WhIqcyB
         kCazpDO7EVR0smAS/ImmGnZDO9UNgmAjCFpkmLX7GO9vFpWoUwR0WPY9JhKr+Y+Nqlc8
         csEvHzVis3eX6LnSk0iGYeO0GsiWctggVQk6OewtCm28PwVlw+T+skM2N51NA6WU18F2
         ewtg==
X-Forwarded-Encrypted: i=1; AL+hErEAJPmE5hnzYZcCKDVnik6NnWAiePBPLfsaiekuLwkmewgqtw7aJyEworPM4TN9/x8ryjWm0cqgX0ya@vger.kernel.org
X-Gm-Message-State: APuU4Z90USYATZUjPrhKofJ2+o6OdUih5T0rnHBIKH1amHWNCMs3q+H9
	kpfEqRMUD8O+/vvn3sGw1Aj7F0vv2UYnnOoJblZCxodsNLhMZhK16NRfAolZMO44J70hm8r562K
	o0JYFw28GPMjaGWB0xUsQaErtqm2qtbw=
X-Gm-Gg: AZFdTZdruKDHRkPmNpaQS0pxnupck/tGr1OltA9+MRUgXZ9O3U44SoDC6Ivn50hj0xu
	Ly8rIOWqjiPMLD+ft1tqUeg7tt8vrBQrEffGla7bPxYeO/xEJUbyoCoqL1bZl2yVdorUWjUiUp9
	EiqthJC1ZuUGnDoB96a5EzFCM3HSEcK5M+XUaXtfZOpEJfOXX0c/HB+UrDL014SFshzTryWYRDI
	LMlwmWUtDs50qx3Lrt+Ds/Aktc9fSemik8a+8wlUdzD7ZiUUUofcQObczz6pTlVCQKMdBuuHwPz
	VgrvgrpC0VsNysUPDoSiIzeYpsDlW9+0V5NzmC8fGXAJ4xr4+CwOp9V8bQ7fxh58c10Jg74+vrQ
	D0MKPVBrSmCQIb+5J4ccAb8msdGr/+NJlVMdSGCqjd3I75lv4lX+DqrEnto9hKaoNdEbO5jw=
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id
 a640c23a62f3a-c5262571017mr450922666b.25.1796573038590; Sun, 06 Dec 2026
 08:03:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123165703.667564-1-coiaprant@gmail.com>
In-Reply-To: <20261123165703.667564-1-coiaprant@gmail.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Mon, 7 Dec 2026 00:03:48 +0800
X-Gm-Features: Aa3M54rBFdKmw1MXBnbAvcuNgJNfAmBnQ2sJY-i794hs1O84RzxW0lLMbsKbuOM
Message-ID: <CALj3r0gAdahEMX6XWPoNDT2OAyAMO+cSFnqg0vAydUWtV8MM6Q@mail.gmail.com>
Subject: Re: [PATCH v13 0/3] arm64: dts: rockchip: add RK3568 XPCS nodes and
 enable SGMII on Photonicat
To: heiko@sntech.de
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Coia Prant <coiaprant@gmail.com> =E4=BA=8E2026=E5=B9=B411=E6=9C=8824=E6=97=
=A5=E5=91=A8=E4=BA=8C 00:57=E5=86=99=E9=81=93=EF=BC=9A
>
> This series adds the RK3568 XPCS node, describes the RGMII PHY LEDs on
> the Ariaboard Photonicat, and enables the SGMII LAN port on the same
> board.
>
> Changes since v12:
>
> - Move the XPCS reference clock from the SoC dtsi to the Photonicat
>   board dts (Heiko).
> - Set rockchip,sgmii-mac-sel =3D <0> now that the PHY binding has landed
>   in linux-next.
>   https://patchwork.kernel.org/series/1180426/
>
> Previous version:
> - https://lore.kernel.org/all/20261023053548.1595033-1-coiaprant@gmail.co=
m/
>
> The XPCS node is disabled by default and is only enabled on boards that
> use SGMII.
>
> dtbs_check passes with the current linux-next.
> ---
> Coia Prant (3):
>   arm64: dts: rockchip: rk3568: add XPCS node
>   arm64: dts: rockchip: rk3568-photonicat: add RGMII PHY LEDs
>   arm64: dts: rockchip: rk3568-photonicat: enable SGMII LAN port
>
>  .../boot/dts/rockchip/rk3568-photonicat.dts   | 75 ++++++++++++++++++-
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi      |  9 +++
>  2 files changed, 82 insertions(+), 2 deletions(-)
>
> --
> 2.47.3

Ping :)

- Coia
