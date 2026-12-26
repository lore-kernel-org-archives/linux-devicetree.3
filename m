Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798293778;
	b=L37LiRIas968nI9oDjazMCaZiW12+hg0t+Udhn1FrxnDEzXY2Gi2u6/CZnUn+JAo2dwE
	 YYInfg2RephYFW05TO1j0aM+48XOUEnF0dp5Co2jx2tWPz1T3xrm7ZJW7gvMLxaKWbsXZ
	 /pPs8oe2xjrvn+G3sfXTvAi4VfmqljyvKoXxsiTwxkPBjQL2Vdgd78Ak0xCEnrQhTwAG1
	 xxVjYTu9OChViWXbGjEKw0DFWxFae8VqoMcVtMq4dXnRh9Cu+y/Qci7mCMOhlmWF0QoJa
	 LmB4BNrQju4sDxQaV+xuUEoBgZhxzYM5HIBJ7LjGyydolfxhM0nUDVHvji4W9huS4hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
	b=fzi2cSHERt7P0siYKL/dNVLdnHa4NYGhdGdbdAiTiphXHxeut0HAmQwqHnF7hWN1T5WT
	 VVthxnvX+3h8rUYXeMdwqpt8AFrrXd0H+c42M8vFyp29xR+/KFSuDbq2fVlFq9lsSpbsw
	 gI26GGwL2BIY4Nb8cJeeusl9QNNJoeIUbbXNCOke9XasSRR4cJ5+OrnxvPYNBfEtKo3s9
	 NYxxAgrOLEKRRWvhneVFDyteVAFzoipwqTf/45cRgl2Hn1hB/8xtMa46qIaWlRVvW6miG
	 PtSRSCs3sYypPkDjQvpdiK9IMs14VlpCsKcSYGpM2NfEuWZZGFsNenClLaoas83N33g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071AB606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 14:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eba406428so47839101cf.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=mJ2t9B5HSrTe3FpwEGGbqztzxF1bSeb+jFL2AzOu+IMyHAyrWHOWAWpVngREIqQ7sL
         GM4gtvxazIIy6/BDl6fHUETmwAcBk/0rBo+CvbR3Tq9gd7w3zGHG0Wgl7RE39vhvabET
         XK3MbCyDBUiw6HEjeKzRwnJ0V55YNNQu53Ps2Dzgt+3K+ug7r5e9lxOt15JbC5nWV1X6
         4DKT31Qz9dVXNYkWcFMPwQh7P1AknjzsRAlzjpUVN6N4Oevt0ehASyQiY+Wkjf3R21xN
         lTKr76GEPWryLaziXyd1ii3Lbyi6vCs/uI2yH72JRmeGtb3tQ2bJgkVOWuJL+piWDmdS
         Z3qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=Wc2UFaeXa7nqoH74usDnH6GvXYjp80wMU1CgwndLmk4=;
        b=oHau8PlxCqnvamY/0vO3U5kSd1Wm7vZjWQiDapGBR3N4Qp90gfGwHxw+6DPPaxLwZS
         ldmEwtPSZ8ajT9m2Oo6u5tlnqdhZ+QA5qVazsIiMZ6KJHYl7IHbTWCK/oHfGa6fW9FEM
         EnzN77TDAuRLVrOut0IEkIQYFaW3AsncVEP4jSV/tUMMfPWH4xif8zWx3ApFq7EEgB8A
         cq6jSsPc6pspk7xpHn7zoXEkR9HF2xgiSgGBMTXB4s8lwM2llJlTzYROqU8YGazmC28C
         FcL2JULt5Ss/oEZ3D4edTkvkBTLQbZdv+dkv/OdzceT6kREVW2DIU75B5zFYxU2q2GEn
         sZaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=Bjm4sUkER30oZzOPC1XdbeHOiwcJ8xM6T1KLMWSHbaqGOXGkWXGMf3jtC9embhOWVc
         MzkrBuPoyCThPoSsdabo93wishXhqC/gnCkkuGuLq/mrndDOGPBh3qFhwLEba10Q3a/T
         foA5O35091Nt7moivG7neWhZZBjP+4WymSRmcu4V0B7+xNOOicTolXNYLR5NMzvWlelP
         UcJ3s56BvtJNrrkrvJVP5Phn3ORRmztRB6uzf1d2nw51W/6Vp7Rc0bBpqzWjmwuS3L/K
         6tMXvzY5FtbDIjNOlrMo7OVLM+XuN89kaY69oRUEhGs9xDmv5iA808IV62A+pbggRWZk
         /JsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=n6ofgUS7p1wCiy84yaN+SpQ4UEsisfZ+ejNNQoHh4M6dZBqrUMVuA08MvVcHjE06Rc
         lELWxpYvmmgOom0O/AWxuTzNkKF8kTM01c4S8p4cOg3wiai7KWR7cfP/3rfAr+mviklj
         UDCVROhaE2Tp8Tyb6/2P+OtbN9mJSzbI3DjM/7x5sLJSd34qZJKO3RuPk5OOxojOsWb1
         /d/TnKDeNHmpA8XqZWGAEIyZ8e61ikYa23RGc7P6JzsN41THjQFM5HHdBDXopWZ3Ko8R
         4d3QyJJqXEesXS4vas0mLIDxTYnV8eySooHWfBa/0suUzdDMB6qPsL6xkXmn0KzoS4zG
         lO2A==
X-Forwarded-Encrypted: i=1; AL+hErEQqeJNY+gze0cqqqskUkAxACADRjJ7ULyBJC0cshF5P5B8Jxju3SnknVNy9WuP9KIyQwXvYXW4KsKu@vger.kernel.org
X-Gm-Message-State: AB4q+uFC5vmktI9cWmKuMRTZgy12VDdSZNmZFqB3/6L5IDyoQXzNtW86
	e1NplH5antdN/+FY54dggzjX4okS2AwaRI7R/r5RuQRxyj++qDgu3C/A8TN7nfVTC256RC5dHiG
	uCf8fgTAnHBq5n5nBwy/KRlaxxsS1UBg=
X-Gm-Gg: AZFdTZf+mgYa1TMlvYKCd0Hnii1bj2hYfCd5JTwuWy0hkwP/hSdBTK+2D8Gz3LJr33Q
	GWd4ch1gtU9eCA9ghCvFKN3gTRvbD3+tjK9DrjId88IseZ6pNMuS4V70gxvDX8A9oSonu/mByJU
	vRTHdhAj5Lj9uUu4GYNfFZdtmMAUQyhNkwfFJug/4YQ0p57FdhXE/JWTRrXNgMd2qE584mSaL5G
	cCZEA59L/i2D6VAtqzFy6WfZDA4KDW1QfXfcpsG1QDuq52PZB0XSeW5fL2F9EXJ61ZC3HyPE9SY
	5zU8tOZ4L9pUPZcUSAbeoq2Gas3xc5S9flhWT6m24BXs2yyXUTe1zwj7ZVF856c9Pw3cKAcJqca
	YMnYFV2KbAYIcC9DF/JmKzxKpognSxvwwgBn/9s/aTGGK6rwpyMbaojyO1a82V2Az4/JN9Yr6Yr
	c=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari
