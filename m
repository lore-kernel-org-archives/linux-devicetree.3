Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650654;
	b=oAM+N0pkHte8mE5VZskOqt0R1pkz++veOztq6xxZgJEvraOk+w5QirEXbFmk4nsg+VoB
	 mc/zeWg7PrIyi+l6TLarcYJVh6eioSXWDo788veNx7Os9WqsA+2luHlDKU5hbn6+0NHE7
	 Ne9ajSQDtUUt9oUvWYL0+kgfIjprsRGc/tdDsDwnqtmDjfZPN5fSB3fJ7OjrRR87aNgy9
	 f4Q1pMBQMzNH08Tpocmwe5UYju5Pz+Ni/amg+5r24jhpdYgozdpGN2p1JCacjvPhbZy5c
	 cI/WIv05rpdEyab44vdhLZvA4Ka2fkqGOkfg8JO/Y4pUIdS1N/4FuyLCyCLp559FcBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
	b=aTgh/slca+tTM1Qna8NddbR0pwMeEriETwbqa/u2G+mB/XAERDLFohYIZaxKhSzcxUZI
	 hOfIG2Xo+M9if18dxui808zV+h7Zw3V11U6urwHksdgg//0yTRp08y7pQvGY8vRgUFRdq
	 aPQA8a3cozCM1UCpwOYpjOzN2eXAEH1yB6eg9eY/wgsFnNiUC4XZjBiEgaKQiLmCr6aLP
	 FC+e5qqgvgw8JKa+Dhrzc6rQWrDKC+K6z71u7Up/QBg2eTAgFE1p9h+rxkskuUUEL3rE5
	 Cn/5Fe1wrXB43AlT1VpXAWkmDIf3EjT0XumOuK3Bg+KGW4BWUnoBQE2Asjcc7w0HdKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkHKnxfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA002606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA002606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkHKnxfV
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so3078438a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650653; cv=none;
        d=google.com; s=arc-20260327;
        b=e66Cfv29ZSgWLwx8iVZf+/i3dMmJSKy8Gwc9XLrxAwLhZMFG9HI93jhMqQa4gEb3E9
         BfFQoCtfBoSLSqHLJL8KK5bkegy3caIymDbheLt7VAgtQgPEQoRxbHE2TXa9+GfB4Mgu
         dTciqQ0EmIfNH+7AsVpQiYsUWzOVgu2LLaU5Tg+riOdASY9/c7jGSHnToOMXSzLbEQYt
         XIE3qPToN0Rc1oS8IUol2vSPL05Y940nxfCNuTNA3duBuFkYcCTavyPPdZFutY459lft
         d54IYs+tNop/kry87DXoqG70AaiQdzqyR4kcDeH39MQKbROaH1gc0Mf8RebRJ1RgfzuD
         kQvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        fh=w8eTEkTKAoEurC0KBsUbn1OO1ftIuqbLTZcqDa7Kku8=;
        b=jWVvFspfRvGVM2Uay6OW8vhH9U93jabC7IDo9KD3oFlUFhGUyu/xvZkpbJizbgxOFJ
         iqBTgmRS+0P8lLooJrPXf/8KanVBA8VEc+RE8iqeAr6LCeJLAMfs69byFJ/Jj5HxzNPP
         YtHSukE6qiq6FLgPlKA3Pvc2M9lskM/+Wj3A9xjCbQbqe/pII2EdOASqO4j+k4/hgoXJ
         PDvCMYl32GQSZhs57sGDd3WH3aZ+bLslWEVrNmaYHMRwCJqBLaTnpXxUQJ/1I3/J634k
         luGegEhlZt6xUxDLdpY5esJW+Uhr4wOxNC7zPRj+mzRvqsMjTx1ZiabIpXoHC9twt0pD
         3X1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650653; x=1799255453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        b=UkHKnxfV3L//w/wYTABGhkA9m+XHRAXU6u3mlzwMftrr7LTeae132sFR+y9LLC8AC/
         /u5h+H5QOmb81N5H933DmBPSgkkllpQrqEllPAj2aadNlVUHWMPMFbcghMjO3FQxxWMk
         6nn5GkdyWpJ4WREjQf0L0BddVJzzz7Y/dDPuWvQv00Teft5W7jwezcHXoPr1BbASpSnc
         2RZivPRYLmN+NKRqgD5c54P1y01h3wdTd2ZuJw0V4bviEgr9NQIojEg3awYfc4AGgtPW
         MDkz1aPj8FtomUQJTd7AzKNjlCoQ5RSkHbZk5DyKT2SBpHtJuqa0hpl+eqE+2umAnkra
         DU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650653; x=1799255453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        b=hYTLe0ruAVyamfqKmQMrkLEO5CmIy7kKhs4naSpLxGQA6Dh/Gbc7qNlJkmYMfYNqmW
         1741cAsDbNbe4LA6dSMG+4lnW/m3VvGTAyntjtAoGnD0uX8o1tgzOgTv+IcGwAggbj0N
         yKilcdYfWuzB/mMJT9z1Yyc3ue2G2DGTubsDKYINBSyv96WWzYvMn9h+vci2A4tP35Ca
         NGnvVKN6lR4GyQxZoVuCWxLOTqSWuGyAUXiT7ZNrQl4NEkO02p+AWHAZ0GBiWfqsb3SM
         ZEmD9mT+vELhK+wRc7+7jxF7AQ0juYSMP1MQ88YyqYiXxtwqfpArnQElHhoUXwt5Qc6g
         ezQg==
X-Forwarded-Encrypted: i=1; AL+hErGxm8b2G2qr2Brx6aw29KASoFuDgGHKQeHYQ33vdUTkJJZMOlGckoVN665sWqE0FGpBUjx4YFT4AdDQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHCkfFQ3qFADgwa2bJEXS3PeJ/XtAb7E7b2WUQMiBltVUqfET+V
	a/P+qnbaRmX7MypyHLH9PiLgPty0eIeHaIjuy0jWp5OFdK2t4WEOPXrZqBGkQnp0+dm/vpnp3le
	sDLu/rbDkcvSOOknXBa9LfuqV6ms2+u8=
X-Gm-Gg: AZFdTZcsj4+CD+0kcIGwDgZpB3+ynuj7wu614zdCME0OwwIVT5RuyoNzvZl9vRj2Sxm
	GiYeNW9LCegCD2u0dvdVfttG9+2t4U/yfTgr/MfIwPEmZh7bt48HZWfdbAdMruoR5wFwr5VAKzR
	9iftzyhSK9B2BgZoU5Bh0aCOJlAruNX9ZI/0H8P1ZXzDA3EiLyx/4NUXdlHQQTMXEtwJHYL9xRo
	bRnN3tjVFO73XsQDUuhXD4AUTFGvKn3pcdI+cir6/dzoy+10NJmfDEU0Ug/SttFm89GHpFhoMD+
	kLl6TKOHYPEyi16WJ3F1r6gIiHmIz+x+DgxHMjSt8QCBRTDchYaqRtY6VfmpMKOAzdeckAUQVfq
	0Kle4GrsLI+EVrT6iqC/LSe7OVBhUlYZsWo68qLu9ll/RqYNo0CkRM8QYAf6Srs0HOfNY+vuB2U
	sz812JebHcHrr+Sip8Gp04vEsGuNif7emx+XjPNApXTi1weyiJXunK2+JFZrlVmw3V1HP8URWU+
	x56E9Afzx7tWO7VI9U8ZfEN2qE16evCFR/G
X-Received: by 2002:a05:6300:210b:b0:423:16f:7548 with SMTP id
 adf61e73a8af0-430dd51dcbfmr24092070637.53.1798650653120; Wed, 30 Dec 2026
 09:10:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-4-surajsonawane0215@gmail.com> <20261230-delightful-roadrunner-from-valhalla-a03ba4@quoll>
In-Reply-To: <20261230-delightful-roadrunner-from-valhalla-a03ba4@quoll>
From: Suraj Sonawane <surajsonawane0215@gmail.com>
Date: Wed, 30 Dec 2026 22:40:15 +0530
X-Gm-Features: Aa3M54r_gxUzGNwhO4fDAujvoxQjxkqKcM2V1zx6T1voaevDUKm8OrWcSmqoubA
Message-ID: <CAHiZj8gvaEOH0a0Yid7uagp6R_a3Ff-zp_SmyRxfKrWeFL3j1w@mail.gmail.com>
Subject: Re: [PATCH 3/3] media: i2c: Add SmartSens SC2336 image sensor driver
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 4:05=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Tue, Dec 29, 2026 at 12:40:01AM +0530, Suraj Sonawane wrote:
> > Add a V4L2 subdevice driver for the SmartSens SC2336, a 2 megapixel
> > CMOS image sensor with a 2-lane MIPI CSI-2 interface.
> >
> > The driver supports:
> >  - 1920x1080 at 30 fps, 10-bit RAW Bayer (SBGGR10)
> >  - 2 data lanes at 405 Mbps per lane, from a 24 MHz input clock
> >  - exposure, analogue gain, digital gain and vertical blanking controls
> >  - horizontal and vertical flip
> >  - test pattern
> >  - runtime PM with optional reset and powerdown GPIOs
> >
> > The driver is based on the Rockchip BSP sc2336 driver. Starting from a
> > version of that driver ported to and tested on an i.MX8MM board, rework
> > it for current mainline APIs, using the CCI register helpers, the subde=
v
> > active state and the enable_streams and disable_streams operations. The
> > register settings are unchanged from the Rockchip driver.
> >
>
> Feedback from Sashiko looks reasonable, please address it.
>
> Best regards,
> Krzysztof
>
Hi Krzysztof,

Thank you both for the reviews. I will fix all the issues,
test the changes and send a v2.

Best regards,
Suraj Sonawane
