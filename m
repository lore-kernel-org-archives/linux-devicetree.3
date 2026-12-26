Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798253071;
	b=GLc2xkIhE3IkW153luKwJnfoaILHvw0iJ8Oxtm+dKtXEJjpYJtwSYY2mcO/bzGPMHFUc
	 ADHXsHnwfcFl8jBTdACILtuuPgzPUX2JzKidBj4zsxX27McLCgwHaF6LTg7pyfCSuNUz7
	 eEkIKm5defPC+o6OZDLmy/IXPwqqzqK1mxVQKzYW0r03Si78gF0yGmEN9VgKzZtl9RO/p
	 IksMkmaI6bBK32sl0iA49es5BfW1TBHwcRs4CbNgfip93Hcc+gLDnlD1ifBzepyx+V+zM
	 wzDClD8RoA41hMy45vmWhPqYEnozM6EyhlVu6kbPpwoZQclmYCDpOcTLlFXExwaQB3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
	b=eSlqAQZZzGUYFPEjZmMT3FS9m/4nmbu/XqcAzonJOsB6FuahqyQ8kVoykgssmr+mE/0m
	 G5B08JeerHVaSUL5+tRdZ2jWSjhk+PlzmICfmRkzkOUNrhLy7tSf1Wht+jJ/VkHK6drXG
	 Mbr6dJhifVnuBUWI+HrzikDZ/w1Jz8kn7uTiISHvLg9c+ceQan2fYlD4yeJq0ZssZL0H0
	 RL5qvJC11eNlt3MzQ7AvgFuuitNTvOAX3ncehr4ZzKDKvjPvjcev7tUGgUKHXWVf3pu2Z
	 zVBavHKmiIjEjuge/WB/lDWIbnPjGIMzb2x/aF2eogToUdIVUcNroMj5SNoFv6l3xIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24518606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24518606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5a77c202aso2642800e87.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:44:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798253069; cv=none;
        d=google.com; s=arc-20260327;
        b=GHzCkrzyYzHCoqLyy2+J+qdl+KwLIzeyD9w6cSSiWQwj+Y8B8LSfogiUzO3Wur+8Sz
         tEPEj2SetNaDLsC+mFgIKsfkPoEBlbD+GXF47JHYsqYJTo4x3mzzyTpqm4UUER5u/VfK
         ZQ3jm0zhxEIPyTeljMLP/+b57hpQ19vHT5rjYCkkFNZzrjH2t4yIwSRlFTEKAAcMBsW1
         l6TLjlS6z2SCOQo+eV6J4UMO0d5kFcRA4r4oRUh6YxIt7ACNP0ZIDCm3IJnwhNA2PHQv
         AbBnvgH4yFHDw964Zz/oJJX6pBBTBylGpm56GbVPpMSJC5yVnu/1gNXlSuHKNfJgIKLn
         aNIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        fh=FmX7Yz/30IOxl3/GQDWjL1DiwIBTM2skPaQooOprhYk=;
        b=GiwLry5IG/pT1flw4zVoMxfFExmiJpXeN24Yd12n9TDUdajZOK4hoS8/SuWZyxGgrW
         DSv/gBdMZpPtQryWr8tLNRNvAsZh8hkGbH4a17xcGmce2GrJMdRANNn1T+bTLUS5AbXD
         yF1J3c2bZL1DVi3hdj5Mpp/50S27UPHDi+x88erURUg0gi/BTb3x7JVrfkw66SLlfpf7
         govmuHP2k9h9XR1Lgxvx2+qXhmA9kLyvN71GYxRkCII7uLeu9YcKP+rD0hWt8WRKGGLY
         dl2WRo/srLuWvgECZhk2Qlvu667Xc7SCk0enKQP1LREkgJQdFQlXydbcQQ2GSH9T+W9E
         wbJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253069; x=1798857869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=i5rgnBul13X4gJnNMyhVZJtJhG5eG2Ne74KqrvNCk7tmQ1rKo/kPPuBMeshz3+OD8Z
         ZGueORuZywmDTC8sMP8BOTeOLYlTg3f/AbyZ/yKF+ASl0QT63k2cn1o71NqrcGuE2AHN
         9UVtFnBXKtJE6Pd72REmOO6sCH9meND2Y/z+q9tSZYQ4hokfARhyCLI7v9qYc4eb3OnN
         HwfQQAgBpwXl3UtysMqZKORSO1j+kJJZT7uNWiSRXMJcdLUjVq4AwY1/jGPKmo4pSNP8
         fMa6/4Zo9rMvCB8T2Toew6zl+9oktYDwUhoYYs1TQjDf3EzvPc5m+9XEoqvFmIHakMrF
         1lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253069; x=1798857869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=G5vpPjsTm4ANM0nTI31sxL51zagcsKCJ9yj3MZdhZPZLy7DXyYY4MhX8UMhYWH+/bQ
         xYywgyoTeeCCiJjr5MQHaW9NABrsxLuUFEAxTZR1uomCgn71y6aS0FxjRQOL5mrqOegq
         xtrMxZIFcs8Q7opwdJTLKdZOjAaWlSqkUThzzWT30jPoT99kCQVJwAsvv40uspFXKmMu
         +0HyyoQzKvwkW6XPas6a0Y/np4i7qT633hF+0vBhzgUr1wPV3gYU7mVvrJC9ItYIuidV
         EIYCuQdZ30FPwVZxK4Z57FS4JxLMw79NN4hGK6duL2XQEslkt821xI9OUpfEq6jgK+zW
         3pDg==
X-Forwarded-Encrypted: i=1; AL+hErETQP7RW7lKAr06aI9MLvQS9AHZrJqW7tVzJzONoP/THzGD9ycjhqJdUYbBB2t2H2dm09PAfPsOoA2x@vger.kernel.org
X-Gm-Message-State: AB4q+uFR71yaMEv9LDFBOerq4AGO8Xh5KpHAL5/09h5oe9fn8+Aqmspb
	oAfNVbGTf0nC3e/lKpaX8hrNbAELzyr5RK2MXwm5Zv+7zdy3HeTzxBSq5XCnaERk8/14T9yPAh0
	tybIVaBCx9CSK21DI16DMxfbHyIGvcDA=
X-Gm-Gg: AZFdTZchTE3TA61z8oBKXuMi2eXRtOaWa/EpyOTMzK35ZY1KH2B8MXQZmfPGq67k4lE
	plOWD3Hybgp6LdCcL64Nn0eIZTIzyG3bpCZZY+v9Y/jkUmrq+90xD887zhrrPf1Ca54Puy6D6C1
	+xo0v8/nFOj92qnHcGceDdFRtasO4jFONxE4n1og1JoCOfa+YsqTjx4lWppFu3ngwPwup/ovUYp
	uQ0tEJjtVEjTPTJuVN5g+PfF6lJ0GVL4fau130rrMJM8a/D3atrg9y5wHuPvG5IaleCAV1cWfCm
	K5Tz52VaV8hRBq7MqQMlFy36lVBTGktT7xz6PqXjwwgE0zXvDC2/I3DGl0EbZFsMU2EejNeJiT8
	wlf8vR2iH9OM/45UfKPqJ3lYa6jzPeCnvmL5sCsBhEVdVTy0vfByN+/aTRImbim5cyntVlOPTyf
	Xaurb5GE7BtqswjGuDOktes6Q/YoBzdMo1FMmg40dLGHmA
X-Received: by 2002:ac2:5687:0:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c5a3cf87c6mr2646449e87.22.1798253068828; Fri, 25 Dec 2026
 18:44:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
In-Reply-To: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Fri, 25 Dec 2026 20:44:17 -0600
X-Gm-Features: Aa3M54q3TadCa5BrAmYaUx7XNcEY1S5vDKTXZm0ugh7cKCh4A59h1vyeOO_FJO0
Message-ID: <CALHNRZ_hCwY8NghvQPmmfau+jHMVbL82Hqu5Gej9jdT+qcNOXw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayntec-odin2portal: Drop
 touchscreen pre-rotation
To: Perry Dale <techluddite@outlook.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 7:07=E2=80=AFPM Perry Dale <techluddite@outlook.com=
> wrote:
>
> The panel node describes the display in its native 1080x1920 portrait
> mode with rotation =3D <270>, so userspace rotates the output. The
> touchscreen node also sets touchscreen-swapped-x-y and
> touchscreen-inverted-y, so touch coordinates arrive already rotated
> while the display does not. A compositor that applies the output
> transform to the touch device, the usual configuration, then rotates
> touch a second time and places touches wrongly.

This device tree was developed against aosp. The rotations were set up
to align with natural without extra configuration in the aosp
userspace, and this works as expected. drm_hwcomposer reads the panel
rotation property and rotates the panel, while inputflinger has no
interface with the panel configuration and only uses what the input
uapi reports. I guess I don't know what the expected kernel standard
is. Should the kernel expect userspace touch handling to read panel
config or should it expect touch to be fully standalone?

> Other Qualcomm boards with a rotated panel report touch in panel-native
> coordinates. Drop the two properties so the Portal does the same.

If the maintainers determine a change like this needs to happen, it
needs to be consistent across all of the QCS8550 AYN and Retroid
Pocket devices I've submitted. Desyncing only this one would be
confusing.

Aaron

> Tested on an AYN Odin 2 Portal with Hyprland. Before the change, touches
> landed rotated against the display with the touch device set to the
> output's transform. After it, they land correctly with the same
> configuration.
>
> Tool use: originally drafted with Claude Opus 5.5 and revised with Claude
> Fable 5.2 (Anthropic), run in Claude Code, from a prompt asking why touch
> was misplaced on the first mainline boot of the Portal, and rebased onto
> v7.4 with DTB compilation checks using Gemini 4 Neon (Antigravity CLI).
> The tools compared the device tree with the touchscreen helper and the
> compositor transform, wrote the change and this changelog, and ran the
> DTB build and checkpatch checks.
>
> Fixes: 0398b1a6d1fa ("arm64: dts: qcom: Add AYN Odin 2 Portal")
> Cc: stable@vger.kernel.org
> Cc: Teguh Sobirin <teguh@sobir.in>
> Cc: Aaron Kling <webgeek1234@gmail.com>
> Signed-off-by: Perry Dale <techluddite@outlook.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts b/ar=
ch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> index 2c6e63f47cce..e628043f4e43 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> @@ -77,8 +77,6 @@ touchscreen@38 {
>
>                 touchscreen-size-x =3D <1080>;
>                 touchscreen-size-y =3D <1920>;
> -               touchscreen-swapped-x-y;
> -               touchscreen-inverted-y;
>         };
>  };
>
> --
> 2.56.1
>
