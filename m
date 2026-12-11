Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976123;
	b=BK3FtuFRxRonz1tfexmkHWHRNs/g2FUN/2fAdKj2PJGSjxwuJCJz+jfXbgiQb8wIpgTR
	 yruzhILVGisXKEJyAYciUJ2gIbuib7oqMCPjRjwN9gn29qb5MgIcsVApiYzAfAnJZOsu2
	 0ettiUFHKja8o9/YmLTpCaUc7h7RTGYOWVa8Ciw+0v076TQ9NM3V7ahJInIk92a7DZNMF
	 Wno1MBIrbC4fkF7WYaIVAwvZfdNVpu3+meVCEUqvDnTajxX/eqmQrGCvGRtXydNUlPiqN
	 p7KRskQixDsPJqTuZ1Mfo29Uw6AOz9yval7DjKvrFZp/E7bWESKlXQhICinA/wnikLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
	b=u4yeKrcPmQU+dyCktgz7jzLxDTOaOtOCw/Z9HkO9mk8Sf/0GdE+Sh7BvHMvxVTnG+vWf
	 kDYaHiHG9nFtSveIqg6M1vnLUKu6FONluQVbhh1IR8Wxo8IjT56Wgn5CSJ2Fsf+qCO1X2
	 XHOxAA+wnrGVZLZbYvDeArYbWIni8EQ/AWxJCsZENxPDbib3vyTOzX5t8y9sb1SwlXkxq
	 sU7B5XPxTQtl6fwF8mMAyVyQPGDF9OwjvPHuEFEun9W0zY2ms/Vh//g0gf/9Q9+xr+Pkt
	 zlei87wr5Fsbn8C3peaxJBYR4+KVIuRjrI671qqZy6EzDjgGk/Pi1IEMv3F0eBTCWBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC59606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so485739e87.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976121; cv=none;
        d=google.com; s=arc-20260327;
        b=TltuiI2gQ7TqqAjStstGpuPzAkBvnsQoKXlgthGoVNxhq4vJXk6O7AxYYFjzthIFJL
         azilqD1jkb/alGRYd0mHHlFEgliu225V5K9jCWVhNwVpBIl9aWEn8hWFMlrAlq4gft0z
         Fcihnwx2iS4qlgj3USC1KASLsoJusORCuCnDhA2ghXTx7ZzICY5ujKtvJSscko78hdbM
         c6R2VmAcnjo/xVSdpikKS7ro8lzyu2qhwARQsQPa11WFF1Ceetf016qhEmMWm7MbbbMl
         NgoefgrG4/7XzjVdj4uJU/aU2/SlvqzLTN/IbsBsaxBa4Sb6XqKcCEI3Gs80gJdsH5Ty
         QILA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        fh=FYXI9HblTAXwHH/ScWjC9yzZrEXLhMi/T/I9kjUx+VA=;
        b=P9ynvItNvKGIoMDKE3Bel91NesFFVyPpXx+GO6QGmCGRqkvVvl6jVksXCzCEcrGyAw
         e8D4AqU9iTTwKYZ1qxPjyQr/lpb6WQZVYjYsNJhPhT1eKOpRSoy+y+BqgVsqmWHUDN6r
         I7vrsYMUBTi/RAHxXfGLJn2W5EGPMPao8YQZOf6obyQv3uzCsynhtUIQwQMNJ6EfgX0C
         /QPK49wb44uB3uanQzYcHGLDWqVSTYZm+8Q+ownzrvYoSqUaAzI6vEp6x1vnxN7ooq1E
         YRG7nMa92oS4Gr+oVYYElUOrw2x18Zx5fo5h7OMTFwuV8u6r48fPVt2AjiVmBSgAc1ej
         mWsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796976121; x=1797580921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=Cuif6kQLslr9uS3VPLl/MoNgeci037tYhzv1RF3+x8mrHbmsqLEJD393A0Cc/CF51h
         Qzv75Gnu4aVAvO/zCQ/z4wnXscKe8L6ERw5V9PEJB0xolXjicgOAvceLQ+1fUieyH51S
         5qrBxtisP+pa8gTCXp5Xn/ZqhJp63abJkkNuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976121; x=1797580921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=StL6o/XK9PkkP1aidVZvjDfSjHqYLKCAVFHW2B5xBLKuYDc4HxqE5UhULyDMScXxeL
         WTG1I7JI+AiDzZp939YBQZOo5HzfOY56TdCYnsv+bbn06buvxENqYmKGFTExWzktvLXS
         NKN0pF1Oih+fNgAiIUxmk8WNgUG66qorxQIXxcnqtgR8nT6d6GxCv5hcWDP71K4ZN0gr
         zdJEKVtRtq9M699zASrdC4eKU89yDhIkDO0cb4l2mgDdKFfDKRF+a7LUrm4UKnr+J2fy
         Ftq+M3qU1g+jCGWz7HunYvL6Y7r+oaPMjMTMWnVQlhGbv0Q3aMmBysQpdAGE7zeff2M0
         WXzw==
X-Forwarded-Encrypted: i=1; AL+hErGIp9onmjt1Tk9MKxX5iE8jgebr4JTbf+EmcJ1ZMAWMwO8I2YVG9lJw+6dPcOqbGAhjp5CNULBm2/TK@vger.kernel.org
X-Gm-Message-State: AB4q+uEED6TsUN+bBpvIyGY7GEsC9uUxQmgfJB9HxiBIGCNiS5S9Ohm6
	6gD3ovCKOxp5DjUQDMWljxUPd57FsX958WraQqqmc/4kuA2oddESyuhC5qskUBghas0+azTDx2/
	9y7BfgdXq5OtyFA50I3HMNaBaItRpYqy/SMW6K9r+BXRmOO7O5p/oRdL9ug==
X-Gm-Gg: AZFdTZcFdNDaQztJCX2Ce84XlSB9GHJJvPBAqEnBrauvg1r+4n7YY54rn8dQPqAgb4I
	ZrRFuM47/B0lYCxtOseJP9HkdFgy5v52b1+1tFhSk5Yl39A7wpZAHGj9ji2Cwp8DUgbGysNaIvw
	9rO9rhbAdO1L/+cnG7sfGlUIIfi9z0pIgblUztWya1ojNtGGseiLFkLts2NVr9A3t2e11zesEe+
	po3deBUx9TluexuB8bsx4md0mUmnDG0e7B6an3HaLjq9u8+XVPcbvrW1FkeqqL8UNsoYer9aR86
	TL3gvz2xbzVY6X4M3byNe3gNaP/igPjO11xCwZKC01aZIODJNcTPTTwN3vDNHnbmTMsDKDRzVB2
	/msjpMHJ5dPXziWH6P1fIzZUL9NhNfJYpUxkP
X-Received: by 2002:a05:6512:131d:b0:5c3:3614:c404 with SMTP id
 2adb3069b0e04-5c50556bf08mr426264e87.60.1796976121017; Fri, 11 Dec 2026
 00:02:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
 <20261210164033.645863-1-r.mereu.kernel@arduino.cc> <20261210183801.247a46d1@bootlin.com>
 <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
In-Reply-To: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
From: Riccardo Mereu Linux Kernel <r.mereu.kernel@arduino.cc>
Date: Fri, 11 Dec 2026 09:01:49 +0100
X-Gm-Features: Aa3M54rcO84gxf-PjC_wnKnAwwQDX2U2XYwKn9YBgnxvGf_hkZ_wcqCZdV2fw6c
Message-ID: <CAKA1JhbeyJ=fV4jEFQ+vBvmhLFpYgSUdQRkN4X7MeK79rOpr_w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Herve Codina <herve.codina@bootlin.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>, 
	Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Hui Pu <hui.pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org, 
	devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
>
> Well - I guess I should share what I have worked on too.
>
>  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
>
> I got stuck for a while with things not compiling, but that pr now has a
> compiling dt-addon for the imx708, but I haven't got as far as testing
> on hardware or applying yet.
>
> I was going to try to integrate more module examples and try out on a
> combination of boards.
>
> Looks like Riccardo has beaten me to doing the UnoQ ones!
>
> But that's very interesting. I have an UnoQ in my board farm so I can
> test and support on there too.
>
> Riccardo, I'd love to see your work in progress and build with you
> instead of in parallel!
>
> Is it public ?

HI Kieran!
Warning! It's still a work in progress.
Here my repos
https://github.com/arduino/arduino-device-tree-overlays/tree/addons
https://github.com/SuMere/dtc/commits/overlay-exports-gh

feel free to send PRs.

> Kieran

[...]
