Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714659;
	b=hkOraF47j5+eeBW4a026s5IaW0//bJuPAJeF+PA2uiDB6KSy+CRf1zTGt2HBfBd4FLaz
	 IKk9eLwhyeJ3U2lJYk8f/amJsOnf0esscjbV8JnGim6/TpYF+l8Vrhnyw1EAio/thE6mo
	 msMwsLFrIx7OjC23fkEIDjhKT5NEjKbn71rj4wZdFRJ7tB07WRz4p03evJbG+wsu1Kk9b
	 /t16pdIuD88OgDqT5jAFd0lJGvneDHPrpn9Bk0dHzsSPZA5eKAhDpqcviX2dgogBTL8sN
	 PNhTDUDD+cY8J4bsa203SZg14YSd0dHzCNoigE3C3JyBKf10fYEX5gOe4mWeWXvtC/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
	b=aWVtGjNqmnTvBdh3okreY4hQ4TlxWx5a0BoGIcHgKZ1yuM19nbEa8O/+jtBtZuH0Kama
	 jckwvTGm9fS4N8/jY4nJVpNYWxRnvIHl64FxrNEjUz51vYe125HYZhguQ0sYwbRIF1y7F
	 3DPEP4IMCyUbdJxvWqta9m1MhbYExu23VaJ4uRxR68cVfQKXVBmFu88HXY4BOdlWXAYYD
	 Tr0ay56IQFuROboASUBfVKsLAlI/atXjQackSEP/1YI0mKA8Lg7WNjKVuS+BHTIISCViF
	 Y5ItdppXsYCmxz8soCzRYBeUMoYJzz2slzR0/vzKwISt+/pOcm55JF4Vs7qk2Ojwzqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58712606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58712606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso33825167b3.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714658; cv=none;
        d=google.com; s=arc-20260327;
        b=gSyk5/3bB4tuw2Z8K6aSYRX3XbQqzD0tOiGVo2+L032aSGrLo6lUmX0j+5XDrlrW4r
         CTmTT9tKcL2CD1417qKqIKHasiGHNkHU84YrkOwMTwB+u5uMscicR4dn76CEIYLwGIao
         8nkNmwAV3mOD2x2OQYyLmIJ3eOLJt9Ao5iO+JuSDndohJD8Th5E0Ajf6GQGqcY9V2zoX
         eZBHHjDA/E32HbHDybBsA8+NaUlk2u2F/mm1MrAq5hjOhcqzCMFksJArBaoKSA+SRsg4
         QNK7uOGe7ecUR3qDSV+NPYosbxiHhCEog9rbrukefn3POyg9yD2i31ztIomvzqze8JY4
         Zv2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        fh=SfM/BTCnV5SfxP1eLAqNPPxBnSdyiQYIIQR0o9m87mI=;
        b=Y1u0B1ORwEpgjYzCPki04B9mqRuKYFOevCkK6TquaMhn1hDgrJ+M6jsylkbuZP4F0x
         XYbw89XrEZVIUz4MGsVIuyxapd/EohIItqb+yXUuJFnzF5apmnUw2Ccz5IqWi6WC/1EE
         4FvtPc6Ts/Bne7xyk0kBT1GXPM2xMF/VC24CZ/h8T8OuvjpPd/h+cgacc6pimGtWzyHv
         BQm5gcDhrpLwLR/2OOZl++tuVWGb1u354SAF4m40gEZbhb3jmenA1eF3TWeh+tVLkC9l
         2YUAbr8sWBJw+syemaoHEpjxot/n0wfsxPzENVIN5PR5SjLz/gpB/L8syL5AeF+a2O+W
         1kBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714658; x=1797319458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=aFpsmkos2Q7t6QgLKIF7SfMMGO9kH1U42er6MLHRR1XAr1C0zB5iv3+zytE/TuIH4o
         ntiuScZEQ0uppVsX/SnsukcQue6Wy5y+Z8xh2grLAbJa7KxAVP8vaag5eAm95izdV0qC
         Zu9LcICUxKN8daE8hkuc4O5HYHz+io4e0daG9emSc+Xp/pm7y0STX9EWmW3rXzNn8G5J
         gdcTgoNqkQW2KI46TdxEtXXJQLz+xwR62c61YPw68LGtH3B9lHYAO13VduOt1LSHQyY0
         QHqSOhoUMBzj6iWX+Qy/zQRmVQS7qOvHoNzl1eZ16EqJ9B7Yv6bZ6AP2X6qu76r1meYS
         ArFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714658; x=1797319458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=ni0qptZ/JomtLgGXpSpTXSIB9YEVsWGGp8FG0EqDR5g50xYFTUdHEm3OIr3yUTILnP
         XAlqWS1ODr6Qoz5+zkb5cdI/JjDjO/yV+NjjOZ3mYrh9SPDfq7Zq85M0XaflAm/oJMhI
         qtwUQlQXIsv2oEnl5akrh2tkSLI8fxBi26uWluUHteOJjM9/iuX8FokAyMFT/QnbZOk/
         wFF7dNKVNdFlZai9o3zidpDpnCQf6LKNQYdhWshs+ym3jGy6V0c5ZtZmMpC+c9+sXR+c
         RL8mKmjk8YMJwxxxSJ0eS5xLYFVjEP1XZvr3k8MlVrhbeTi5TFCSyF/bkORIOFoA17+N
         zpMA==
X-Forwarded-Encrypted: i=1; AL+hErEssL9pSQdKBZEteecsaVcFlthqNNYMjEj1jV6w/WG4bhAoVW9OQA3BrnCHLOeUciSlN6/OQKpCXyxm@vger.kernel.org
X-Gm-Message-State: AB4q+uE4uwkikL4rkPu98tp314ZU3yyGf5rBaqku9h9hb/3bJDh/M+A1
	FIQMixRugPf2FVgoAVQbr3kBZjZu2Qs7nt/p+njcYKcDFG9jWmfuV81mP04d5R9ywamVx33NQAo
	RyS+DkptShFOCD5gShgzRJFGHTgvw794=
X-Gm-Gg: AZFdTZdGXbFm68tFsAj97BKf8WdxalEqdl/ns6OkHVg0XDgqCFHWFiYK2XJyPdpmwVZ
	ipqg33IEmnbYpMv+E1tcjByGNM/26mJ6UtyejNoSYsfg2IZ+7KkF19yi5SRIqija6BNfZhjcXl5
	rfNxvqTHBxRMRU9AFfEZSpwte/aZ/+RZOgPr5UyCaJ664J4Pv6pRECqgfKOGH0fWZtGu3NYfKAf
	F4a39woxhV55h1kSkotWEuIJ/UumxpJETxScG0NjxgVTSirDjusbEJUg4+/bLTqeefoarmDWPtW
	19m+oP8r24NCS0hdIofZda2lhQhQy4VxFgu2T+1VpwCYoidkG4X7E2LKXHaa6GLGL9ZX2rWrdMn
	mVVU5wGlPXNnDlPi697JgOxWGWl8EEOoNtuDpo4kJSGUN//yuu5J8NYPYMUgEfV4ZevFDeMgKY6
	86fmYBw31V9mpczUTW2LI4kkFnv49EQS/rSWY31H+S+Mm7+Xs=
X-Received: by 2002:a05:690c:79c:b0:8b4:e2dc:3f18 with SMTP id
 00721157ae682-8b659db80c2mr67438557b3.3.1796714658190; Mon, 07 Dec 2026
 23:24:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com> <20261207-haven-arrive-8f07b1223590@spud>
In-Reply-To: <20261207-haven-arrive-8f07b1223590@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:24:07 +1100
X-Gm-Features: Aa3M54rR0n5lgsnfDyARISqrTQN3UdKFnIgfo7JCxX3TwBw6WLy0WJdeoLNV5Jg
Message-ID: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> What does "non-localised" mean? That whatever the device reports is
> accurate, and the populating this means the device does not report
> accurately?

No, the device here does not report anything at all. This property is
filled by the bootloader.

0 is the default value to mean that the HID device has no specific
localization ("Not Supported" in the spec [1]), i.e. that the specific
localization is either unknown or irrelevant.

In the specific case of Apple hardware, it means that the bootloader
hasn't been able to determine the localization of the specified
device, or that the device is not localized.

> I dunno enough about USB HID to know why this is needed, but it is odd
> to me that something like this has only become required now.

This isn't for USB HID (which can report it at runtime). It is just
the HID country code according to the USB mapping table [1], which non
USB HID transports (here Apple DockChannel) use but can't necessarily
query from the hardware.

It is needed now, because for Apple DockChannel HID devices, there's
no way to find out the localization at runtime, and it must be filled
in the DT by the bootloader (which Apple does for macOS, too).

It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
feedback on earlier versions. [2] [3] (in [3], Rob is referring to
[4]).

[1] Section 6.2.1 of
https://www.usb.org/sites/default/files/documents/hid1_11.pdf
[2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kernel=
.org/
[3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
[4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.org=
/

Thanks,
Michael
