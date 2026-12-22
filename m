Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928133;
	b=SE7AkF1G6fPOSHSitL0EA6CFp1yo/7fhIca7vDGpVe2SEFY+sC0ImUh+iYCdAX2BOiK3
	 6P8cx0dUsm4S3KhAQDTJUEVzjBMRt2tYC4CBgbHlETeQI0eO0ZdnJNsNUwp3QwcO919db
	 EGFM/Z4I5cx57tq6RccwKzx4kSE6oxRoXyxypv6uuu3lhPNiiy7Mo/q8iswACULXAns8H
	 XljGJJra2P6mynTIhI+iZHo9Jj5rxAjr9UDFNsAFw+0EVP7QoBgOyvuAUik2qkdx2xsQ7
	 pIjtXdOMG+xs2UUs4qTIMEgIOQnH54WsoTddbM9n5/P1Tnl78jb2D7AP6X3X6bWJj3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
	b=0dW2DxbVZgZFXk2/Ox8rI5Ky62gVY5dDKjnxb5ZWzwpGKMbB7EvW7fdt+o3M2RZydbc7
	 r1aRMMy0JEHwNd9ta/+u9p1E9oM8GozXqdmyg2CndspCAUTRnlA3q33q3zeSSphBm4fR6
	 1eGy52N2EQUs/PpW5ZfNQpQtSAllMPbnGTAS2uC4jp4H4uB2DF5ijl0wDyA34ijXaczsZ
	 Z3aNzdj5xeBVJPx7ITZlcS0DzJimSv0y6T2KLJlcVHyEzoIBFUd2YfnL3Wp/vxpF46fFF
	 RQ9Uv4DU0cDW7+DPb8UJH3C1ChX46gRE5sEOY8TYrq6WeNyx3YAydQV4sTFKln4WWqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BE9606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BE9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab5b0184aso1495127eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928132; cv=none;
        d=google.com; s=arc-20260327;
        b=l5tZ3/GqbnUIO8DM44P0FfnfcJ9BQY/FVu5Glo1Zjr3KnFAKoLKiJBgLpytFvbsczZ
         H5zTPNWZpWXepDjBiTLYwp2EGQdgXUIyR4PCtMKBvZRXLv+Jt4lSgE6pzjxGKbC3mNnQ
         MqNSHuzr3xQIdXOPusxtCXdfVJG4kWtvNzpokHdryL5ttL6Kriu8G4gTpQZmz8GnN/VM
         ikShOEazaUb9axvjsY7oK7Z1BjdKQe4kfUZS6rIJUvUC1mB7PQJOor5Kqw3Ak7k1Lowu
         I0h3hWx9G5SLEYNZ1Lm0SD5ptFFlpFUxGM5kFZMAFybrSBX4VL5JGZAJjouTjxPyTjXK
         roxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        fh=kbae3SSKfEJ7lBJd2PIxWUP5G6WtW8h89zqG5cpbkFc=;
        b=EYCXJghSFFPk5qwXPhQsSS88byr2R5P4X7A1j1WRCUU1Qn4DCNyEtRsn540WjeZ8UO
         u/rvj8/v8X2mT/aC8u8IPqu4aZEb2rE0IuWPiiDcxX8fVX6gYvOHioNHY8LjYvDrWK5A
         +V/Pc3c3epWTz1MCW/QCz+g/GKCH5M+JD7lrKlf94Oe7y3CuLt3Y/PSOSaebXK8FXJQB
         X0Evm3/ZV0by0wEmPdZZh0gWC5Pj329ejtL8I47GvbBK1s4e6mqheFNpfgybw5HaVb8E
         LnLp3nNrSQyLCB8xGmED/+XhUhcCzkX4U2HVNlE9ep4M/yWheNNyvHavJ4OUvCOd49Kp
         d4Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928132; x=1798532932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=qq2WTSot1m/58zm995qRPo+JSJnpTx9TK4jP7SjFsI1MtRzadybWJo1cqoAL0b/0Ib
         /2KWtLCvdV3DoZpgxEb77vZLrCxQXZRWoLmt2n/aYMQOwp7eAPAZ2oMBDv6ejh5HgLDA
         JItRLqbdLfO+3pk8DyHus4XNvSE8T9A9FI8b/OFL+bF/YlVdYXY3jPoppwAhRwx9HheX
         cT8Nl+hQwxlJb7gMmyJa05tOL1qsyj79rlurxI3asnjYUW/OnWVFPJoDoIW58Os24XFX
         aVCsPuNeYqv5odvZn1F6JntwkRv1JS5nvocSOttDxI70Y3BR7+YQfHxjpV+bNs6nuf07
         wYgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928132; x=1798532932;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=APsn/hTdmNbCPCtX6d/5UhQBrbLv2maHnaU3sOF1XtNxln6HebBG4bJs1Y7rx8vj3A
         834gEfJVakWFL0Knm82rOPiSxWeKsxN42rrcVkuG1hh5ZCNP6qFng9mTn7S5H7xUkZaO
         YrB3on4HMvr73doTEFIww8/Aj4w8ZsnuZwZt64sacWmcLi69m47k1jxhtCE8eQ9uxWgw
         rLeA1HzI6m0o/In+IulSAEFkS/5/h0ah8vDrRah4rko5hkYfWxnO2MebdtLZndj/4USo
         Rvo6lESP8rKu5U3DV0izH5ocPsSFP9J4ZsZdGrRx6PeRp49JwJc0haoIIiZ1ihC0VKVf
         lpMw==
X-Forwarded-Encrypted: i=1; AL+hErGpp5T7gb8sbXfxK8KjIaaf56ZxSSPjJzNfoif8KHFv1ocBm9fGdenQRxSXzqyQ9slX/n+oJVZwxi2q@vger.kernel.org
X-Gm-Message-State: AB4q+uFsruVsC/PjsmdHH+TP8s/vY+EBW4KgmTD4eKx+v97OEfD9La3Y
	GKJFMKLSnHHSqR2ExbOXPEuWW0gEKcSjCUgGU9kkLhJB20vnsVykNrELhlta1G4vLkAQn7/KBrm
	NG2t64N/3XRiXEqQimOFqDpMnwzCkOpE=
X-Gm-Gg: AZFdTZf6DJqJbIikBWN45VBbkGF43oyP1kgfOZ9puYgcOxHJKfQSpokmM5VRsyNRTmM
	77sdlj3hoNGzJLm2B1GDpxoNxRVWtVaNfOzqZ3jGD9GlXFz0+eXZliDMXLR2QrWmooVkLc2dWjH
	5h8GsqA7H29X91arqHuYZgXXLc1dbAEji9pV2mWTNKpra3zZjYYxZEuWVbSjVXvyMyvjiwLfq6f
	FGmYmIvjd81gCR2bW2gEw0diMhojvDL6CTMa4KirX3XQb83MC0cxxQxJg7c2H9QYxj7atWP29qd
	29njaZ49rauQ4SxkUwbPGo3ZaeGIRDkWBLsgDnMiZ49Qj9EYflJkktPkbypIvsqjNGrxzsYYxxW
	F0z86NUjRD2shzI7Af4YtISjqdtsjYOnElxwF92ozxXDFsaTiXr4nLvG2rJoyydJnLUSYfrn8gO
	TZVshtZ210iKXUSF5y0DeWcsSHXNAVYrRrjfHwkjlNhicUm1MuMKY=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38b182d3a6dmr1843736eec.17.1797928131208; Tue, 22 Dec 2026
 00:28:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:28:40 +0200
X-Gm-Features: Aa3M54rOQoWyV1HVUq48zgXEhfzzhedwz6XeC3IvGa81-l7iD0T2D8WZJTiTr2Q
Message-ID: <CAPVz0n3hJnDo62HhtyZ6qnvUuG5mAFV72MiaiJY3=tqpwvqkfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
> Portable. panel-simple only powers it up and relies on the bootloader
> setup, so the picture is smeared after a reset or power cycle.
>
> Add a dedicated MIPI-DSI driver with the init sequence from the NVIDIA
> downstream kernel, both supplies, and the reset line (requested as
> GPIOD_OUT_LOW in probe and pulsed in prepare).
>
> Remove the panel-simple entry, as the SHIELD Portable is its only user.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  drivers/gpu/drm/panel/Kconfig                  |  12 ++
>  drivers/gpu/drm/panel/Makefile                 |   1 +
>  drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 223 +++++++++++++++++++=
++++++
>  drivers/gpu/drm/panel/panel-simple.c           |  31 ----
>  4 files changed, 236 insertions(+), 31 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
