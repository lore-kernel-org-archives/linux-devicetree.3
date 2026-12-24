Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105460;
	b=wKPExbzfqJwJTIi4x5LWhPcm6/Wcod2AbVrscW+G5J5rQ4XTgTXF9y8D87KLSTzOefZ9
	 d8HM3QJvmCTTGzXl0dvFTM7/NoJzOLsuZnfJu+NAHg9N6KsX1CfNsovN1R+5yscv0KfXs
	 ZuGX9lmb1DIWxHC6diCvbMMTEmB+2tH2/5zEsag2ODgcHWMePo1NIWIeQ+dPJ6KgCGBAC
	 f3q6YQxAAh9URbduoa59IIUnKy02MRPtvdbSzfTk3w0JJB6OE01fQJKVSkMd1YBE8V3Po
	 AdPEdoqyN82vVyE1LpeeAm9F3y5koQyQVUznahBDYfGAQ92/+cruh88rT4C3zVqAD2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
	b=LpYqEFHhTv64C/Fil4GFLuB+lxXvuVn+I1V4xViJ4YwtlSggf+KIGdmwisJZ5Wo+EGDD
	 xZGBqezpL0+yZWHDczttWTS8veLJsoBy6qLh/+lUY0QDcH9TYqaLTu8miWj7UlYu0PSMR
	 YXtMXytcIAO87Kn3jHiOoc+abrjnO/5QqcPq9zSnVSRkSpxjdbGKgBP+7iHwxWX0ZApDn
	 FQ3HRXoLGT7Gv2L6xFwymYbgS7t0dJL73+GQ1vlwJGgVawsNvWWTK9t7isKVwdiD77aBt
	 an41jiHBIdlUgXitHxhjj67JRlz50Gk/Li7nqnfiLuNbdRiGUphrvog56riHLnk3USg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F51606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5608a42a7c0so3641881cf.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:44:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105459; cv=none;
        d=google.com; s=arc-20260327;
        b=DNmdj2wXedHEC0HDce4zrbWjM/jqqEmUPJd5G+8DitCzcOfBt7VKsJEM3DH5qCxjYB
         CbNzXiJJ2tL6jVM1E8YyFbctXhRnPL94MfwxTM5uHixKmjeiYUREXqMgTOX+Qt2AmFw/
         zWDhb/2SX45BVcG4CZ9i9UoLADA+3XoXUm80699fePM9W4MhaTmy1h0Ij/SNZRxu8ZnL
         Ayn/ErQPnS6J1dFfrr5Gq4SHZNm8nx30+kwsOwOD2WVsrgDaKrLE/ayciLYzSdSz1b+w
         5XOVG6Bgu+njSWJjfRc7zB3XIUkDoL124KEUImug1CklXXalFIYr5B6hpH7X46VwX3Gz
         Af7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        fh=tvtNbFFJQesi/e3Vdr2Sbzd1Wh8eVkeZktQrXj2RwQs=;
        b=DJVxjeOXui61RUKNG1UWTExzqjssxBNcMjdMyJ18gkIF/uhmFFzXTsheAqKHbPSmQd
         kkS9bX8Hnb6lJIR5vug+ksHnxnXNOf+ISewhubJZh7F5EG9gi6SpmUdDLaWEYjUdrjaN
         mR/ZaAX/YhFPCI5JB0fVqjNqoI4GIXEk/tOv1PwFEI6yQoXouYjdm+I1aAnhJy72Z693
         T/eobLPa24Nt/gZIxhDF7EEaD6nZe5c6oXq8ahrK/SMuLIlRqXwywwX2unari87BRBCr
         4OlgRnURQKynepSefmKNr9FQKmeboVarQoPIO9dXimFFHwuPWNXlx0t8aTb7eK+It+9r
         RDcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105459; x=1798710259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=owM8nLkDVGX6Q3gDYRjrISmHvljB9ZckHf2JY+VTiHVyYSzNMqjCIlSuzgMdbkglo1
         hV07IhfaHXK/i6Oiq+jZJj4IMbKgdHYDCuoSVOFlwfM9So/DfLsxnJpoOL1/+TZq+mdd
         IiGZK10WarhQRwLFeDYlrVuFhKsIAQqDu1WBZ0EZTH/EUiQVFRR6N/XJqxSLNcCq3yTC
         TU1psZ8C6AkXFPhw2AVDu3GAQ3pE99LVGs+qTsT7aEh2AtPW7IsHwYJKUrhTEir6Uuoq
         Dh4XNcNI9HCKvH+IYzF5JWYDYG7MRiGsA+ev53pDeDc51Dytsf3LuUpUt53Ws50qyA5R
         OBpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105459; x=1798710259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=QqDwATUBddCx4yBELHQ9WNj7nhhvZz636WfdWnXy4xUhQq34MHa9mmXZx+Iu90mw3i
         AA7rzBTkGMnIwNJd2MOgr7TQik55s9dY5cwLFKCKQgTAG45ffgfiBehzEUXw3fv7EWeg
         aDwpWiZ6PKn1R32Wf8fGlP2949dOB3JNBoq9rjJ/9pBOwcCuV4hprf9R4AU5JtQL1iuD
         9qE2Wy35nHtkLccLeV2z2MZB3YmApcys1wl3XG/vHk1uA/Wm5KTuPDSw+TTQKjJ22H2j
         QevirFs7fviHWSVG5+HB+WFgfcWOzRx7NsxpUxDlQ0+XgqFynKwYk36ndhgLbUIX0PeN
         QePA==
X-Forwarded-Encrypted: i=1; AL+hErHSRvOyecVbRUQ1Y0DRiZ9iVsr8dx4iEIMtszcCkqmChkezZahNDnIYJ1YPoTmAbc1KR6UptZ3+63Rj@vger.kernel.org
X-Gm-Message-State: AB4q+uF3iTus/2bVA5Hn1B4lf4+yQfH3DaWoHDWlkuACtkgP2F2QfZtI
	SouAsyrmYLXweNrKIMeZXvHiRkQ8BsXBWntS5w4j/MZXqT7dSxzJ0BuJw5/kgs2wZ5GiZuKxyCf
	8xwvSs7+cjyyJSNsx6Juur0NKdTJlFSU=
X-Gm-Gg: AZFdTZfClYI1CI8F4UpRYQlQXaBq2Hq2r/bzoZEtVXvWD54m7AxzYq0ijW9cE3mpiqk
	F53BYb3BegD67YzDkICgoCTj3vNow6zASqW8zdC2UOMGeet7alH44HJZf6YFiW8DMDMew41Jeyu
	KStzBearrJt5E4pnxYOmMfG3sNus4157wm7fOF0yax1j8c7COTd9qOwSoCslVHZTwaGEUJ84HgJ
	icY/0qsy9AwQcPTL3tgIu8J0RI2LQ5kTypW3pasqDQq0agEnR9ghhv4JtAgnTEMm/VmQyTqJAu6
	o+GmAXHj1aWMzrX9VcrdfgMwvxc5QXwkn79EBrg/50L00kXsruoIDqFHDOqEsc10s1t0wmG3gl1
	PCldQiZBNebhf9l9+Cfma1riO6ANyS+ZfetIYokeF6aXVmUO275ltw8dByQ==
X-Received: by 2002:a05:6214:860e:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-9249fb1b168mr174419396d6.0.1798105458991; Thu, 24 Dec 2026
 01:44:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com> <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
In-Reply-To: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 15:14:08 +0530
X-Gm-Features: Aa3M54qzbLWvOmVdlRsC79JBEU1BfY6Rm_DBv9c2pkguVfgRhh6cP43jhdsfi0I
Message-ID: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026, Xianwei Zhao wrote:
> SC2 can reuse the existing pinctrl driver for the new architecture,
> pinctrl-amlogic-a4.c. You only need to provide the corresponding
> bindings and DTS changes to support it. There is no need to add a new
> driver. You can try it out locally.

Hi Xianwei,

Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
test it on the board and drop the new driver in v3.

One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
you rather have bank A described as 16 pins in the DTS, or a small
driver change so that a bank can start at a pin other than 0?

Mayank
