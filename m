Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353727;
	b=XTbtCkFub58MN4knFYgMA7sFUU8kRHNjUL0QUcUcEp7w2f35yqAT+U1+OjfJJ5MP5aVk
	 W7VIszXV5Cq46WJmG3MWQa9txxYKwt2MRhzam5BVk+2GFVqq7WHb391hhH6JRuswP9ZkS
	 4u9PFZD/jH55yyNA+0HpYpZoRw1IfiX4lZJHX/cTZbG6dewrPXRfziYPC6siHz4O09twl
	 bwf5ViocUJoVLhJ+HdIRhS3yzxOPnTwxfSlaZHpMNGvvmVPyMGcnUQecp3CCrQntM9OBy
	 w8Dk0My5jRInBrLVdvA1oHdXQMsulL5vlisrBOSu0CrdN25O5l+c7Aa9JzAhT96Pmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
	b=buZFDKwYyQr7lm9RbY/qQiwaEmyWVPpcLPd1/PmBNlsk6QMXotdzBUoUNKmajPl8oUiA
	 5bQJ87MDuYhK+279cHpEw5bWx4ZX0lrFmYssKeZvBhUNkP62M/+ZGiFTxwpuBCBq2Y5H9
	 BN1fNax598wgBjj6nEhAGzsgbSMxm9QEOoSS3n02Fw3orthPCltAZy/KRUmoDmXtksFbv
	 RIm7vHfJaXHX3yG9HvTQXXSGt5hL4PgP+xL0SqSqTx533hXbLUdIydzziCUdmjs32Aa7j
	 GOjucOjd/L2yGA05ESEVm6U1/hKmHZR4jxf2TYn7LgsVhmlNwEeTX+bCJwW3Y7XrMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ATbYRyTl;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16F8606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ATbYRyTl
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566eb60272so3225266b.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797353725; x=1797958525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=ATbYRyTlZiqaKpGpPIyexsdN5Y75Be1mZzg+AQQ5DQHWD/BumMFeK/fXoszYHFeOqD
         kop69g+CpFuuwXO0sJcpduz/GEruTZMPfGqBqaQO9Iymtrt2dfAalzANYqJrKihUEca1
         Z2T3zaBuEEyAwRxhE9NdqrRxTkgGov9Q5xZfE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353725; x=1797958525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=rLjeD5w2DQh3YtSIvPmrzcSaPDeOeQ4mdVng+HQDvb6w8cDUIUqZ7QoedEo5jKa9TB
         jYcwRnKzdj6+dg2GD/Wl4wOo4pZyCi4pTmZnM+aIfK33auFioKIWPbx1Mqnv+OH+t37r
         QNTfX0bZyChtUr5jkAe9SzSo3XqclfKe02wVh52D0GaEih3vRhXPkEjfykwtWWC2LQgW
         kmMQiRr9mIn6Cfb9fsvFICifYlkn07pSDGtCoXlbGuwd52Xd6elVikPvXN74Ex7sNCOC
         18eRXI4umyi60GXMI8tLJArZWKYG0CUCv99MP0jG38EL3t7Sx4tZeBL2Sj1BGgml6SLU
         WsFw==
X-Forwarded-Encrypted: i=1; AL+hErFJkv1qhGuKQv9xu7gqgC4byugaHc+E6SJFG2QmnOhs9iN4BABdbLzStQvUWYhznv7XeNxAdWRhs6Rn@vger.kernel.org
X-Gm-Message-State: AB4q+uHKZLP4dM8zA0lI+vhOFHUj6yBtZn8MEGRfjVTweHvZsfzJCuDt
	CMcrgTObsMnd3ww5OtPaobrKXd3q2Yn2E5//vn2vPhU7OSkYjZ9bl2r9sPQ2uAQ/O7x3Za/8wOx
	xMXJ1Br7p
X-Gm-Gg: AZFdTZdIwuAxDEXq1l+UwZKnerFXi0l4n+tu9ALEz/IsEAPX3mq6q1cMtoHfmRqtG29
	eMw5//8LedGrqwGWjTtjIZSkHpbiknhKLFWsVLprWxyduzVQvajVyzHSOn/JjP0jjkjcrOgC04N
	WBuqX8I6IaNALXdhgOTqDDu/v98xNTdb1BKzvI4xstmsdfR1b/LQDJbUJJJMGcBK2YlPZVNAADc
	cXrgUE3IqlUtpblWiXla0n8153eKaq/Uuf7Vs7qGauvWDmRkV/Q9q28LTCkJqVRts6iOAjHZKu0
	BsSx8O1XjA2SWYTyfsNG7eqJZjjq5s40GBf/kPjzCn9JTgMJDDWUnWzpphxIYw+YG/SI0ZJPLlj
	2zVw3pc1p0Iu79zbBo1kGtzEUO5sdwU7abJRHoCMhO3PyQIkPs33agm1PDuWDUMbE7Snz+l58+f
	dnr65mGWMHmCOVrXPyQAQKeo842NgbT9lb/jCkofjs9ZGrdp5lTdzhWqGe9jmsVJNrpLtaV6sm7
	s9o0Rxg4YFj3Ty6NE2hYJus0APWGRLO4Kzq9UwhWk0G8S4EGn7VJSD0n6NXSc5SfMQX1qcRTbKm
	7pznXLdYKXE0PXRogXcALqZtYnhJ22jXJxY0vGiEdX3UWL07HzoJt3G4ng6MPCK/aOadMU1E813
	oz/M6aUm1bDzSZAlSrLGN6Z1vSAMoL1YA7qU=
X-Received: by 2002:a17:907:e98b:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c566e20074bmr20039866b.0.1797353725059;
        Tue, 15 Dec 2026 08:55:25 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com. [209.85.208.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893dabsm81300366b.66.2026.12.15.08.55.24
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:55:24 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1217711a12.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:55:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0FpOb77V/uEJUUpu1F8yjqoXB3KzJVRADCJWA5zyN5Gh9wjyqwMasVO6oTVSnlB1nDoSjbSYGzycF@vger.kernel.org
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id
 5b1f17b1804b1-4bd8aea1633mr56184345e9.4.1797353346910; Tue, 15 Dec 2026
 08:49:06 -0800 (PST)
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
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org> <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
In-Reply-To: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 15 Dec 2026 08:48:55 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Gm-Features: Aa3M54rePuDUFnveRRTQXiQ7wybvqvfrHqFB6dsyuU89CzT06m7tLDCBOZUtDq4
Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: yuanjiey <yuanjie.yang@oss.qualcomm.com>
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

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM yuanjiey <yuanjie.yang@oss.qualcomm=
.com> wrote:
>
> Sashiko is right, and I'll drop this patch in v2.
>
> I went back and checked the board schematics:
>
> On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> not by the CH7513, so the panel-edp delays directly sequence the
> LVDS panel.
>
> The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> nothing about which panel is behind the bridge.
>
> So v2 will just be the DT patch, using the default conservative
> timings.

FWIW, this might be OK for a short term solution, but it means you'll
always be booting with a WARN_ON and with very conservative timings.
It sounded as if Sashiko was suggesting that you actually model the
bridge chip as a driver. I haven't looked at doing this, but maybe
it's right?

BTW: I sorta have to believe that the bridge chip has some type of
storage on it that holds the EDID. If it didn't have this, how could
the display resolution / display size / refresh rate / etc be correct?
If the EDID can be programmed, it seems like you could actually put a
proper panel ID here? Of course, then it would come down to how those
panel IDs are allocated...

-Doug
