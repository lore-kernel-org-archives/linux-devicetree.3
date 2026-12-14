Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269014;
	b=G1DNEfm5+4WcOImUnPFKQyx3W5WPR5N2XAq4SXtcdV4Mni9K1k043KAS0dLMRm11AVtQ
	 BLEsGYcdFlHer3/75OEhvsRnHP6uWlQrw+8DYTjmWFhkDejldj592hoBiNeGHCYg6wYPN
	 kMUdjg8jiXz1eghLfCsfg6Mssi2bsMBtBStsrRz9QeZ2gVCXtPXSjtZJ53RBu66SAEXfu
	 p6e2qV0ZW2l/cRGltGi5iVYYjyrBJbGgHkMnEOgo8MtbOl8EUaXNJe1RfNiVyWz1q8Pcj
	 emolVkHHnMIFkrvUEbjPI3cimehy1KCFjKEYrtnSaO9zAFUR3vLF6VxyiM/SX497+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
	b=dt/H//seet7ySevsrvF1CpbNRdywJdde1rezaBjoSa5PEwBi1u6dLuJxn+97+68DSHot
	 Zy5thLzmkG92bvtvHqYSGTsiOUJr2I1nimAqTENm27dl5WEE+jxLNf8NrVga7gJL64tJX
	 B8qC5EcRv/o4RTAZ5vJgSSzjY1BkARypVCjGwRA/Cv2te4iMJGLTVuzFEa+fhlBAiPao2
	 N/QDU/kJ7cig1thetsLraFd6o8bg3mUOS+IVmgC5NTqj8VSEdFgvqLimKtZYqjVYx7c18
	 OnZzx6XIHZ3iN4lRFS9eUswIXjBUfvApOFeRXEW6al7/GXAdnfiPx/tv53dl7ntQ3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Ix/lb6MX";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BD7606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BD7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ix/lb6MX
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5273da69b9so654709966b.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797269012; x=1797873812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=Ix/lb6MXIBEeRVzn1FZu++iWvp+T8CgpGmYapSO7JeFcpc/6HaZrRDRMAtfwauQZyo
         IkjQdO4XJu9otEeo6odwUQPiSDlh92WktY5wIOvN8unzCl11JP5/mOScg06mbdQP/Coj
         mAGOOKkmgxOgnPuL1KoQ6W/Ys+DPWF8u37IaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269012; x=1797873812;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=En+fyzlYdMKk/JoT0WPbgv9f2ZV+xj5uTpMDc3hREU9mhfAX+2TgrBBi4Z03PR+CZQ
         M7tAvgQKmGC+MWRX+LyHyb3IGbYKZOn8hdCIg4O9lLckVKgz3whxoso5aJHQX03LKXfn
         I81T0o2HIVPsJFV8sfPjivpMgwb3uD7fI7WPy8nF7NZjEXR8/6b/w8gGnsmDN479EgOJ
         8NsAlvPwYE0VZNrcRUES8e1XrrXSI5wI8JY6ZIbjigAyzeI2WLgGKlvIKN4HYzp1IwAf
         3B7Onk+jr1CJzbC3LzSOXa4AVL42W7D6IySXP6omFtsoE9k/hnbkkqrdQ6SQzZ2kVWOd
         9oWg==
X-Forwarded-Encrypted: i=1; AL+hErHK2aHRqNrnK+MNOjfCpgUPyNqs6RcEq3Ym77ozZp8zNGP+Ai5W69h1X64Tg0/mucKbOkr+USi6FYqs@vger.kernel.org
X-Gm-Message-State: AB4q+uH6OcevpCmki9lFqOJc0Fe4g4FTp0CNOnYmtOvC9pTabMKoBya1
	x6cSxyqxwZynpBm1+B6SqU8/pMJcqy3kS/eJPXs2zfw8osNGZvMuHjTkA1EH2ugiecv7vyg/uUX
	cXWeq5Q==
X-Gm-Gg: AZFdTZfB6I53tV7I4dU+1+Dcb8dsm+kvh+PekRyDGaN9G2nJqGC0eHHIx2Gl+VJ8qxr
	iAg4iB6OffZlvvWthNYBD8desIqgtDGZxNBvhF5kr+eCAqLgtw9YfwGMV8iIGd9QWAUNygD+zZu
	K2In6agMXSUHqlLki/Qs3Ntc5Wremi8/7QPBnb1HVFpgmYj4Fh69d/IwnOtnahr6/0qrHKt8Wpv
	mNbL5hZqzoY4nLHdbXvQnHTTs8/S7ummSIMBayNxft3kWiwyG583NgHamuoJBqNWOisCOZrzFT6
	//W7thH7/CSM3dO+WYElrf4/1bG5jmVyS7mxfjHmF2ZsO9HXu7TaWqovQRfAqjZAx5EOPXDoXxF
	sqd8LKkc70GuPYWTStm85pbSbr4i+OFsDOPBAvGBTjqJTqlTRsRT6NaSD/Wu315bTw5szg+UfYv
	Jhogp41zCkhV9EPgoYCQxDcDboHLHT23uV41rJ8EYtCaBm5SkLayw4bI9Dcy/npyJPkGiyfQU05
	vAPGO6S5D09Xx9TrQlGMJsZ+yZVWZSw7pehfKVYatkcvh/ezh9OSGqsTRqAIA1KRb7q6Sr8+eBZ
	WHWLr7YNXleaxbuB3M1zCBDKh+D2cSH+up3buRL/YAADF3HqPPxqBJ0cPddNs+BpM2vPQjo3j9e
	M4ljdo4jrTjRWBg==
X-Received: by 2002:a17:906:c156:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c55f39b66a5mr474640466b.29.1797269012396;
        Mon, 14 Dec 2026 09:23:32 -0800 (PST)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com. [209.85.128.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181b47dsm200084866b.86.2026.12.14.09.23.29
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:23:31 -0800 (PST)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so26124585e9.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:23:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH/kmBVngP6cogTDf5Oa8NGyZIPtkk1/bu/R4wCwgLm7p7hFWUWqN1OAR1oFvMQpNWXNopnIGZduHHc@vger.kernel.org
X-Received: by 2002:a05:600c:4e89:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc368bea5amr122368905e9.23.1797269008796; Mon, 14 Dec 2026
 09:23:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com> <sashiko-outbox-267975@kernel.org>
In-Reply-To: <sashiko-outbox-267975@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 09:23:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Gm-Features: Aa3M54pvuksFZa3eibH7ofyQuYIvKWTBBDD2C2kJ0ucK200QX6Z1zuJOmePF4Nc
Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm <linux-arm-msm@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	tingwei.zhang@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 11:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
>   hardcoded short delays
> --
>
> commit bf94fb289dd351d9e94c40399230f806b7c71166
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
>
> drm/panel-edp: Add Chrontel CH7513
>
> This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> delay_200_500_e50 timing profile.
>
> > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/=
panel-edp.c
> > index 66bef06f2c5e3..26c288af9ee9b 100644
> > --- a/drivers/gpu/drm/panel/panel-edp.c
> > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140=
FHM-T0A"),
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116=
WH2-M32"),
> >
> > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH751=
3"),
>
> [Severity: Medium]
> Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> with hardcoded short delays?
>
> find_edp_panel() falls back to matching panel_id alone, so every CH7513
> reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> desc->delay struct, wiping out DT HPD delay properties as well.
>
> Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> require longer sequencing delays (for example 200 ms enable, 110 ms
> disable, and 1000 ms unprepare), forcing these short timings can cause
> visual glitches, power-off display flash, or failed power-cycle recovery.
>
> The commit message also calls delay_200_500_e50 "the generic delays",
> but it is one of the shortest panel-specific presets rather than the
> driver's generic fallback in panel_edp_set_conservative_timings().
>
> Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> and panel each enforce their own power-sequencing constraints.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_co=
me_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1

While I haven't dug into all the details of your bridge chip,
Sashiko's review here seems sensible. If you believe Sashiko is
incorrect, please let us know.

-Doug
