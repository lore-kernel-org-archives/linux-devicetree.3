Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590777;
	b=SKmrouFIF2DNUX+yimjNz0O+ejYgVGt59uINjHQ69WQmBUXJAHOy4LDgQE7aLwyl49WP
	 bDrt1QkkHk45zdR8WUIax9RBjVY2U5QaAW/ejSPecnzXhx8tJR7ecETBGjtCoS7qYcKB1
	 pbF3yiw8IysE+vGd8FMs22NgW0dDYr3pbswvXNObpZu+QSm3yc3CGcVC6RkWRCluPM5fX
	 MejfM/ouC3DciGLOoqC4TtK7NrAXP7TZ8jqaO/3Q1ymbzPYp1Rr6qYeJbqDsBv0NV7xli
	 Gf/HElyfxkq2JNInJWECDc8Mr2Y+zC20Oo/UHQUEoyHsfU1GgpCJSELZ4NVE8QYPHJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
	b=YLN9iciibqIsjqUIDJ8VvTtIm/d71hMHL9Sj3U4e2PEZ6948LC5URoWdbCyeAm+LBpOL
	 o11QrlKmpWVOXpk7lGATO/cUd7Xa25yi+5Pwl8GQxSIEcicj2m0sERJa1dvG+sktC7JP4
	 eyOh+XzEBJEsWqIgObELkqShPWKpcYI8xrWZb/Ma3wTzXdfbwdUBqboNtlYzkWHIvmV3z
	 2bHPFJ2NfZyCFAx6GLRrH1Sjb0SIQkyHQ47Tvh2KgAi0obxDkpAhsxci4D37pYTC04vya
	 i7G9m/chjskPFmH/ovhq6YHZq2IkzczfXgwsdhVO82epjCHMS1Mc0tUWjR9YPuudFRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226C7606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 20:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b00cf8f411so8058701fa.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 12:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590775; cv=none;
        d=google.com; s=arc-20260327;
        b=SdVm33RABbEUhJSLLXZbjhUKAaRGISy039fhY5OgnYqsw1+9JTWNNcYBJM7yAMNxhX
         Ia5izvpbZXh8AsF08xEX9tBx1JuJBYQk913zOFDj7ykjSFrFrKtjCUVp100wV14f3d/L
         FwJZgn6pfNYD4euoad+5MRECVfcGhVuOEJHOYTth1zxFLyhe4bfejexEyapQ54KG1F75
         gcPuX6Eh0nSPihwbytVDwgwT8kI45MO6JZlMrVP9ONhxdLBgVYIy8VtM6WCKSWC0sP8u
         Q3oMkb3YXZZu+DUagRECofGauAD0okPaMr03rp5j55bqOMTInnA/16guHdMWXwKFdmhC
         LWAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        fh=yQGxgUi/AqkAqU6MdYmTFxLCzVSQf1dXGJYjstIh898=;
        b=cNLU635fD1UbWe+b1sSuW+kczqEdyJUWCRvmsTHmKjSqQ82Weeurs2N+Jgaemv7poZ
         ny5xAjhNoBTcozlYxljGT4FYiia2W2Xvgh0M+7JGgutYA9wIlGFcW5Y/GsnbffWUvdAm
         anufVOIYiqHXS283xKRWoYe+8LZmVW5+WoJFXPKpE9hd4lNKPItYkq2Ptirq2WU18RBI
         4KFNS4zN8mo2ghZXYyyrncIfsB4aNHdVT60qOlO2jSgq1t+AIs8moFKdnBqLsewHWewv
         9/BqyNSogvfiD1g/tFPQKFE1Bt1AM7b7oWtVOUkwmlUSsgNyUnO8JGFbeoM+UBaYGKGX
         0zmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590775; x=1797195575; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=hafRUPJfQHsPBCHKaBCQTbF7rs0QPZ66+LiJArt5soVB+qjneI4kGI/+0/zZ1bEaR9
         ghC+EvOQuJG4JyoeTTbkqmdyRsFkWAaZlj9kJvJLeqyw32fIZpdqKI4EcDg4kYyv4oER
         /jGegAAvENeSaNeXfCThpR1wuKeH/f4Dw9SVTySjkGqJqaUtJOM5Bzn2c8Ss5atSYI7p
         wtUAx3C/sOsX7rCzYM86eUsocWiRzjiIE2S31tyCuO0tNwatj1faQ5ZUKlJ+ViF6skbm
         tu0zjuTUkyfYOmySzN6idkAtErm+wLNLeWZlWwm7xYfXESgSOh8mNUmmZSo8uKGg8T4c
         2aCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590775; x=1797195575;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=JfMINaa3XWEVOo59SKw7kVqXJv0/yQEBGn3LZduOluwTbU8ipF1ohVW8xe48qny1AY
         t7XHFPEXqCSAvNhvBBDoHXGqviO3T55r3/4B2p9fj3U5jm+z5EhPhd/BaYQ5/PUOXse5
         Bl6aiw97GFonSXh4xQTzeIV6FZWq8cLjbnzoMnWfAnjt/4bBzIMhDplSHfxUsvFa+7Fu
         HI0KGEsW/adU2PlVQ6gQ6mof2gHOu0Xy2Ryadd49EbGiyKsNV0pG0VxRsnmtLLjsuYWg
         2xCzFTU+1JZ8XHosrC/AWw7dDUJLkM9km1iSCFSAc1ZbIE9U0eU5SO5joRh345aIBWaV
         VYIQ==
X-Forwarded-Encrypted: i=1; AL+hErEkd+qq1yBb604NJpvKl484osZYPHwGLyeTSznH1ZjVXiMJySQR7gaiLOmbN01rKZ7yuOHerIMFQ1tS@vger.kernel.org
X-Gm-Message-State: AB4q+uEOZmP+VrYUD2kFUxc3aSH40Ahd/FLqi7NdydhZdh4VvwXZp4P0
	mqW3YUqZY293mYFu5L/MFmsUhZetu7m+T8iLnZH7uVMziTXpfMXoyZAUm0QbhaPhTXspsAmoJiw
	sNmCy0IPP3943YCDG80WFPfWScoUhJTI=
X-Gm-Gg: AZFdTZcvaDvV6LSE5UyuJhwVLPXido9xrNGKGp81K+7hZoWHuvFgPHSAaNvnoScjrIa
	FaMIxck0QnYEkI4SScnQGIyFOKdJG7hGvp3uF/UX6LMDfTqMh7uxtqg/ZwMWHGU0/T67/yphfp3
	9+KwuTtr5OaGuNnYY7ybqZfgWUlpYCcSusjstfdYd2+zg703pD+cogyI6kXXqOZ5UkmfVeg3YB+
	w6qzuc1BVAs/fLiiPswiu42xhw0Wh7E+QewaXgCi8Pdc7/tXh4DSO8ez0kqjvT0Shn0e2rNsb1f
	iwvEt89Smn209WQnOTq0S54Ndow5WdR5Wc1o0nZ/66Whoo+/kL+TBTgNm4rhgaivBQcxUZ+Zq5w
	DprlRbEsIJBQqqRaLdsp8/z7BFUd2/nWPfBdqmLEHtnZBDRy7JC/WbBMkWTxKniEKBv3INAjBlH
	/r+mCD1XuNBM4p1K41/w==
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id
 38308e7fff4ca-3b0043fbb1emr19550141fa.11.1796590775036; Sun, 06 Dec 2026
 12:59:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:59:24 +0100
X-Gm-Features: Aa3M54qMxi16QAtO1BAn7tZz_c9Y2TaoMc-GPziMFmGfyB68000NUTUAlbllXyY
Message-ID: <CAPcTEm9F+Cu2SQdpeYxK-_XrUt1G3xSEgeDn3RQT-tk-Bu+dkQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sc8180x: Add Microsoft Surface Pro X
To: val@packett.cool
Cc: jimmie.lin@gmail.com, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	luzmaximilian@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	alexandre.belloni@bootlin.com, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Val,

This answers your request for hwids from the cellular variants in the
Surface Pro X thread:

https://lore.kernel.org/r/4a7e0f27-60b6-46ec-956b-8897812622a2@packett.cool

That message never reached my inbox, so I can't send this as a threaded
reply, sorry about that.

Here is the cellular SQ2 (carina). fwupd isn't installed on this
machine, so I computed the IDs from the DMI fields with a small script
that reproduces all 15 of Haipeng's GUIDs from his values. The kernel
does not expose bios_release here, so BiosMajorRelease and
BiosMinorRelease are both 0xff, as on Haipeng's unit.

Surface Pro X SQ2 LTE:

BiosVendor: Microsoft Corporation
BiosVersion: 8.256.140
BiosMajorRelease: ff
BiosMinorRelease: ff
Manufacturer: Microsoft Corporation
Family: Surface
ProductName: Surface Pro X
ProductSku: Surface_Pro_X_H_1876
EnclosureKind: 9
BaseboardManufacturer: Microsoft Corporation
BaseboardProduct: Surface Pro X

Hardware IDs, same order and field sets as in Haipeng's list:

HardwareID-0: {b18eebbd-173b-57bb-8cc3-fa35af6c1763}
HardwareID-1: {fb1ca58b-d355-5eec-9fa3-405c884d5f55}
HardwareID-2: {858a14e2-a541-5074-a7ed-c0e3ca250540}
HardwareID-3: {a69f75c4-e2b4-5c7d-88a7-8f710f8deb42}
HardwareID-4: {543c4fc6-a4b0-58fa-a7bc-010641eb42a4}
HardwareID-5: {cc2bc434-a08a-59c0-85ac-2576ed611de6}
HardwareID-6: {4854a9b4-2482-54b7-9888-a9ee49902103}
HardwareID-7: {4ef0b61a-cdaa-5b5e-affa-b513f000a2e9}
HardwareID-8: {b07028e2-19c1-577d-a3c9-2eabef35c2a1}
HardwareID-9: {5d018db8-6de6-55f8-8d8b-4b773caf8450}
HardwareID-10: {db7e6e61-56bf-531d-b594-e4b1660d04aa}
HardwareID-11: {ca2e5189-1d32-509f-88a0-d4ebcc721899}
HardwareID-12: {aca387a9-183e-5da9-8f9d-f460c3f50f54}
HardwareID-13: {f199ec04-d0d9-542b-b035-209532a4d1f6}
HardwareID-14: {cc0aea32-ad2c-5013-8bed-cede6be8c9f4}

As far as I know, 1876 is also the model number of the original SQ1 LTE
(cambria), so the SKU-based IDs may not tell cambria and carina apart.
Output from a cambria unit would show whether only the BiosVersion-based
IDs differ.

A few more data points from this unit. I compared your v1 carina.dtb
(built with the smb2351 labels Haipeng mentioned) against the
devicetree this machine runs every day, which is based on linux-surface.
I have not booted v1 itself, so this is not a Tested-by:

- uart13 (Bluetooth) and uart15 (SAM) need qupv3_id_2 enabled, as
  Haipeng found; their parent is disabled in v1.
- The lid Hall sensor is missing. Here it is TLMM GPIO 121, active low,
  EV_SW/SW_LID, marked as a wakeup source, and it is in daily use.
- The gold cluster's cpufreq LUT on this SQ2 goes up to 3148800 kHz,
  with 3072000 kHz as the step below, which supports Haipeng's
  suggestion to move those two OPPs into the shared dtsi.

I'm happy to boot-test v2 on this carina.

Thanks,
Robert
