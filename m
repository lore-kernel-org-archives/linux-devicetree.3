Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120662;
	b=YVgJBEQA+a3cpic/6X3midTJZokvs9Y6zgHsmNET3eyqplRdauAdrlPi3w2SwipiSFyu
	 ssBsEEIwW19rnEezsGLmupfbOOW4hmSwUr9PMtkC2HzaM++lah9zq16s4d9myhbPlmJXr
	 I6gOVvDFbhVazc+j+x5TBWmzlIrMlGSqkh0gmYZbxzQWARucZB1Bd8JYNiE14+s2txLd7
	 /Zh0SJTGgUBaeFYbEF6y19RUmwvSHONL1J4ohY/ruasCu2inajNr8VLu0rr64X2A071Ba
	 2Jfu8n8gg6S2xMpMGXBHi+EDT26rd/GUPeyqM37GUWVHD27cjE6f7rWAIq/8cztArRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
	b=eQdNskuLe81tTCbG/GIoRcP3tAiBRpNcNd9+rMYkyPdvB6h45Z8qtoXNxsxvEsZall1j
	 xXX00bG6Cox8qK9RvBT524B3G1z2mPQSFriYz69VTplHDVOSLaOXjWMvEaPfI5pyfO9Rj
	 08sNKLBpRzWSZ+i/mji5WSdHjt64+WJ5I84F/tdeLwgmxEpMb7IStirQqfv3iLdsKtHiT
	 W9RqcM4ltO83ZgSxrNj6ZTwUqCHXV0ABVBdNGK+naRQLuqOfMSkGB7gu2wHFQFBxtPf1k
	 xRu+kuSn4WMWUUjED0eEFkBLwgtu8GlOt9kjbsgfF+codIRmCjVT4pUQsnEuWUkekaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A98606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0dba37a7fso17492857b3.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=N5hbsDuxf5KSu1HxUQ3WhlwAR2EfSbBtUzlLHzMOVzIHW/HFTIJ8vAMfo4TuCCmL8M
         YHw00ABy47ALQIGbuThBia0rTtUlLvlvHNmKA5NzYJ4FMAyO77FSrkN17SL0ElPmEPhI
         bsqscDedqiu9gnRrWpjxf7cq7o9zO96M151OFuNCxlipwnExdIz3YWGMIwPAKm3NPeMz
         EMFIdJlW+idxMpzPEhEUq+PnG8njuN+AqYE43fKkNszIbfYGXuIeZFrti+rQyE76tZiy
         gTJvgKX3u3nHd76rbG4M9PzK/urBw51C0ZqKhk+ZwMWHWarbW0/bCGvTxg308Ncsr4aV
         8bWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=M+4RaHZeyaXb6VdZ55uzwwgo21Q+llbnD6qFtVvDiqw=;
        b=PF66VoJmWxNvboGm7l6Wmq9btBRlW+rYrZ81m5aUBa79TVo8aYuqAkuhtRvyv4F7yu
         LLmA8qogYEEuoC4TsHOZznpBfludr2tLHlY1n4ehg+cxQtwzw0h9Jif2K06b3TOPOUQ7
         cpteGHreqmC810uVlIhdQLLD+dsQjSbTg3LIe2ShJ6o7AN1X30ASoDrNZEsS3mjWzh+b
         W4HyT+a/ZvtGlKNjbZJACq+WRnAt2CU7JJG8MLNqvg962HVn+wcuydXYpEg0kna+ig50
         t8TZi1xyDLWooedZeThaLVQV7a5lL8I6Y2Uzfit8y2fkb+oEwvrXYAPCEoo94TP77FQg
         JxFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=CmHzteGuRel7FlcJ1aFSzECxPAZTzusePTp+1PoMGd6eyeJJO6DwI6ZrksLDDjFgs6
         HvMpcbQSmo79A2c3/Lj1ebt3iuNet+U1Ity5BDJSBGm0wZEC367jD5f0iIKg89pLH59j
         onr4xi1/UQYErvEcWqNCCogWaZwjh0R/sar6AHsh1KGP3WKNMl42SIrAsbWIrJcP1NFp
         ed45q98M5Iki7leqDXWAcFcgsCDHN6EpEimI1B7JQbicVd4gSXKSBLbq+qenVCiO+O2z
         P0zVXHUd/2WY6oBWBIaJ6bQGZtmqTJqPkXJqk0H63JzOSXrfi+/EVqL6EXzcPYTUGy0g
         U10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=1pHavJ/AXFI+ro1XUxXlcq5fDaDa4bhwAZZ5rk6B/LY/CVFWkv1xQOLsFHxVNyVmf1
         gOQArr5LqLPGoa58YflcPAK/3LLz7kM5CgoXmpITiGkSBznN19UfN7mT7hc3Mv9iRJsx
         neuxSitJ35hx/OFoqkg/aBZq2MgxEer37if9N/xYYF+sVaXMWjUOX4Yi9gkAl8YPYclR
         LaGT6fhTK+tbW5yUUeUuqM/AjQrQiu9RkHGPPjKZTT5DLxbcObxxKTr7YouzsWPM82Ry
         20296skw25PXhKZT0Q69pCMMw9w1U8iOUdZXt07vC6fjj3vd8IUUV4+sKyBJSOeOHNSY
         Z6rA==
X-Forwarded-Encrypted: i=1; AL+hErEPAmkng4Q2Ya9ymTnIICj0MAc8CaKIEzzBKKcVXEH48Tjp8A16zj3ARHwOVG9OxdSXT74MlJHeAfLC@vger.kernel.org
X-Gm-Message-State: AB4q+uEvrCzlQYMKqVSI4PegQZHGxsdd3tJoDDXGb226GCUJJIpFoMei
	ZWO4VpZjTAVrZG9+JJoN+z+d+UXlyfWLs6nfOmKHYEgXhG/R0hMlrm/bBsYzS4TZ0o6gjnUpp43
	xwbOpp7nvWw74JHDMAPJy+vIewAel2X8=
X-Gm-Gg: AZFdTZfBPxTooX11Hhij1ktpc62J4yt67gUnrDhCgVQKaDn6SNSJX7v+wpV8fKKMtDA
	wEv5GtbU7jOu8dfGzNEmEzCUlm2qiO6vU7TxxZ4E3vradxT2NhpqO32VsI44+TuxPmHJM5ZaKM/
	zafWA+lfnsiJaEtnduTS9kPF31mzsqSIQbCtYR7q0MIZ9+yU7rRVINtPlN0yG6mddoJlP0VUAX/
	gizZM+QYW1Y4WkiYJOoCePgC4UTP0vddh1HkAJvv6f93EiNpaNXvrxkZag9a0GC5IOl5//v/utA
	6NxUviuHMFpjB0JS4DVWEnMZvtF+6qdAd6nN/6zy3jd4nqUcun+7YHaVHxDvYcbvQc9r1UR0cM5
	H2xQdPaVddlaIyJssK4wAnN/RSqNgXq9QVnKBjWqjw7NnKL/1uqMYXCxwKyACJBhIQ8CHEA==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

thanks for your great work!

On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
> but differs in the analog settings, in the CNTL1 enable bits
> (FIFO enable and FIFO write enable on GXBB and newer) and in the
> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
> HHI syscon, so the regmap is still obtained from the parent syscon.
> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
> created by the meson-gx-hhi-sysctrl driver.
>
> To support this, move the Meson8 hardcoded values into per-SoC match
> data (register init values, rate table and maximum TMDS character
> rate). The TMDS clock is now only requested on Meson8, the only SoC
> where it is needed.
A while back Neil has shared a diagram with me which explains the
whole video clock hierarchy. I'm not sure if I can share it, but in my
words:
- HDMI PLL is the root of all clocks relevant for video signals
- the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
VCLK, ...)
- ENCP HDMI feeds video data to the HDMI controller
- HDMI controller creates TMDS packets
- at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PHY
- HDMI PHY receives the TMDS packets from the HDMI controller and
sends it out over the wire

So my understanding is that HDMI PHY's TMDS input is still present on
the newer SoCs.
That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
we can omit requesting/enabling it since it's implicitly requested and
enabled through the HDMI pixel clock tree.


Best regards,
Martin
