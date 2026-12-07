Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796633429;
	b=lpmvJgonqoVhzm3dOOgMa57i2gVdpPuw4QcFON/Pe5p+ZhBufm1+x1uHmMw46yzh+zG5
	 cwnjHPgClrqwSQKVau+mRyleZ+/ORzr6doh4MOyjz8WvtILz2cegK9MZgmPFtiAi3u7Gk
	 kSXXcmWvke0rs4TroU2ca5+1lFGnqNIY4RrG9BcCQKT5bFTbjc0Pa6DBJAv/QGKiMguks
	 G2fnJ1Evr6ROkkx/lSKIoKLJcAe+L10EFrxGuKjFFFzqnO6cciUtF0FIhTQc4gkpxg2Dz
	 rgdEhSqGitOPU4mGDaxhnsaXbPm4ZIQId/E692Dq+wEa+U5C+Q9Hde/dv5zLXlYMTuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=5B3PiR2CHBu/k+kz6coSvOnzQmMjcOgo8Lg6E8Qteatf8BI5sNXaf7a+mTNnHLfsA7MR
	 bqOVE3HVDjqpDVX9xZBCxz/xrdYipWpVhwnIycUv/DyN98PuxGp8C5+ZiZqgiFdkr1qkR
	 SfT/QE8Ow9p8BM+eqf3+wdRRXHpE7G/qctD/p9NrI6s6ORBXs3OiU8WtV35wyJjXLNaXK
	 TX9vzqPSYaev0SRCqZxJYGboJFvXMRiuVvpgBUDxVFyw84Lo35RUUqrbmlLEJkbR+CQaD
	 2MP02t6ntOVr7Y2biqrjdJqiELpgw8fhpyGzJzbhPyAVn8PH+bSiIYQhPUN5n+AqmjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C0B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554563b826so214242666b.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=Hf+W65PdDNAwVM7xtCGnpqe3Z1ueN/+xeTqe9LJnLGAdzjc86iL4VbKZXOgwnGU6ad
         iRiGSd7iTlOEBIQyP/fljqO06y+o2X9LUADdDV7160VnuvXO9HmUIyojpdZVKWaPIEoF
         FM942r/HZ/30I8UqtJL6gXlwTxAPPZSOekFgLgpY4TbxY6YE6SSr6Fk7vnh404cZ1cg6
         7b9GQp2koFHKxu/XHQT3yOF0GKJdsEe6ns809RrpIkbxGd7tIGqEpNb51BJLZv2ByNjV
         FyX1+YaZWwBQyPNpSjRiqRKDjDnPUhTdLCqIw35gP3VPB5V4o9fyyU13NOZvPBjE1YZM
         X8Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=J9IQdqn0rv+S0j9h4le+EF+BRY8hRlQq3M2MQJJlg88=;
        b=oX7YAGflvYsZiX7YVtWfO4A36u8c6BEIkP1hJA6k35mlb1h53ty7C4P8JUpAitelr2
         rTZam5EAmpL1DTDTfzYmLoXwmAC84Q1YnnMkW/gI8JsUqL5Uay8jVk5vXjCtjMApfYi+
         /Ox9M+2WvQHzX1zYHg3D9cBySVff+tzBL7cMJW6baMF78qcSk9XnAvbfNojIvnSlx8jq
         kFQEWS3F08fyFe8JPUrZyrfwKxzoRCAtnNE1IZWZNQ2Z2OFby7b3ZBJ0Tu94aoQOReOS
         VUrOwX5jfHHq8hm90qPQpJ24hocuQU8b9LBLi6S4gFQ19eIuGwEzpzdFCanlde3g8QG7
         6EIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=MjxCE3qXToMJeNG69+xsQgxyTF4VFUlF747rocVHEKVlth2co6hRgnivw/Mc/XOgul
         cQFaOpP1IAhferhhdv8LQ0lgO2TVstELux9FYyNjvnMVfkYsjqiKN8hczRAFCWvVBnNi
         TdMd14dq2FZ+kSfRmVb+VBGHk4vPRNIg1PaooWW/qsKqfJiVJkRBUrqzHMot2JeJb9ge
         3A7C63sBrRwQsXrJS30zcX3xkeV4PbKmHttmLuGrbM/XsRxgWOSuRuJrtfsA9Xl9a2Io
         vSm2XOttXoMz6PEmr+5u2ICvIsDIzHQQqF0MeOSnWSRieMFx0SRHCqkiHf0HIQFQCPWD
         yKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=R7jctvEIMu1Y3jkoqXz+xcyNZUKD7Hv5MapN2U3Pxycq6prxcwWTqq4FiNXc5hZM0Y
         giki/czF+Bq58B4Jm9xKh6CIu43hvGdFGbnsmiA6WJhlGYRlO9TAbyB5QBKSQCfb7drA
         N746eXCaP3Yp/OQOmmLUd6HVNgmRMBEdXXWx/x1Y3vmfVWc3oTrS0EdYdkQAmOY0XrrF
         Nv/cqCdiW+sIKieI/izlIgjYfi5qunBg6AQhehNN0oi6Y4qwKbA3snYiz57wzDFVDNV8
         /bk4CZSsAG7gFFASdn8nsozjoNvbHknLH+GgSFOawHICDcRJ2+YiavuKle9LUElTCbO9
         cRtg==
X-Forwarded-Encrypted: i=1; AL+hErHFV7TypP4DfuETBLrRaUgEUTfTZGcwt8XoCbGDKVrFUDd0O/gd1mnhsLIuUUGki1T9KKVpENOzXytF@vger.kernel.org
X-Gm-Message-State: APuU4Z90+t6INKi/JHvr1XTvRfDM+Q5iMGLYNjkNeNy8gebQvBFERSL1
	SlL8+6AX28FPVesKvnA2X6p+swOUaY50XHXTP39/LWddJEROKa2jpnT8PGemRc2zNfpDq9HN7CV
	PdvhQT6LRxp3ZGkDDAoxLJnwHSSSFdOE=
X-Gm-Gg: AZFdTZd8emOt/jfCReGfae5GdecsgTtHrMpwRIm6hAmQhgzmA5f2pdR8JpLYtNmf2TP
	zsnrhgaTLmBTws4CKm2ZLMW+zBs1HUfN3ENgth+4hCXtFZvi2iFp4jXEGwTa3G5qsOfqEF3hvkQ
	NuUZwXBSd/9or78GH45mDrr9iWCg3pIp2e3eQvzUdJ2Ja6M3zG7e6H+AirlqzpWKzoMFDBdXY4e
	m869xCHeClqd6YDtWDtEiSyiPH+Hzs6hq3lRjP/PnzKYGq2xp0/hG/fJyWa4BPUKrvEaaoXWujr
	byotY26MvW3Oemke4/56+TsRi0Autb+2ROF9rI/lURMFbBHe3d/5apvjJ2FnZiJFfPuxORktB3q
	02hmFFz9he53WCMJ+ByMFz+zCdKgUtxBunci37dliqOZPiJpLvaSOYOa6HALhahOUjZ/3uB0D3B
	P6ModPJ3xQcQm6r+V10cFs/TTDilmRKM9yd6zQUgs3p2HYHX0CbNIV7b53bTaQztF6kPo6Szx1/
	IE=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
