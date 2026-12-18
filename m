Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591952;
	b=3GrtsoJf5X551rHUP7yXdE/oaA/DqbJvKmCOR1UsDyAPMiNs/4YN2yO9ivG/4nbT6Md+
	 GsvO3byF73HTlLPMytIg8ySM0K7sTObISacswwuZxO9fxNQerdLQoX6/1mVcTZ9X2hyAI
	 buBSQNWVTmCYcyCxMF4NZNhu8rz41KLZ8KEA4OHfAvdEWB6zmqGIwmUaHOkUES0s+Kr/T
	 RYEjKw1X7MRRuen04SsWdb9N/uRTAe99uUnfhX7dOyniw6r5g8wj0DNutB9UXyquxbWxh
	 2DLHn7XCSFlyzLFXkwu7a9itaAD+gbmPdvFlZilrpb58ZKuJU8l0DJW+LQql9n0zc3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
	b=P9WM1MYOvKVuUOIzO2VqdO08GZsLIG3ck/P4tah+zEgKSqk7RfxkP5u02bJ8OM0zRncb
	 J1T5U3QN8zKVIPvAlwnC/b6cAxPvkErtD3zyuniAaoyvfN8pKoOaB6zuLqdNDXPkJdfBm
	 Rdhle9kfl+PTQ7Ne4xm2E5CMhV0w59FI6mcFb3W7HTZhM0kVNUBrdeWQjvDMsa0zjsP7W
	 7ixQAWaj+EwsT34V/YBGYj81RjDqK9GgQAoIgfwgOngBzLHNyzLu56fwD7sCFmhT03OaE
	 6R9ZGEEPVle10xLqU8DGG2nhW/qINNdlIeCUcBquGpFCa6XsRtr4BcedCewyo2Yp0nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D66B606A697
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D66B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso9771145ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=CPrlCqrhK76vSuNG+nz43vtqJyq5SmcOsrB8ZNWDWK51enBWqC/8uRtdHSt+Q3M2NX
         jHnVeDWg52O2A2z2+qj+EM1ddDkTRrZ9tOfQH7eS696RL2VWxX9ZMncTv1yQ2ZLGpjbE
         9KqynGEd1Oq2Rctx5RDBvX7O1/JQI4DjmEhzY7VIvq26oX5Rl+/GN5xKCfUhac3MZSR5
         FeClG5ZCxVZFynDfjFSyNysVhf6ZUAzNZyVpIsj4UiAIf8yI7EtHDB+X8mxFG4RcUbD9
         MKXSxIlN+fWXqht6vadwrVM6Ldq2r9rx5SpKlSgbVLtlXdcxooQjm8r/k+wiRTOLZGXW
         ng8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=AzGyXn/jTskwasrc6NXEI7Q4BUsk7fTsdbm8NRjGgV4=;
        b=jLJC1fJCXlWTQzRQxcedxlANfXs8AmDju8TI4myFmh0Jcx08YUEo7JFcm83A0U0x0J
         eWDIHFC+Rqwz+zztolzued0S4SRz0nlyDfO/I5vu/3ncVif76MBo7y/2bovmDR+y1U3a
         35AIOPy72r8FkP0pJAzonWDWKv2TqCs7oZ9XMpGEUfw0RKEIQTrgdBReodRMwSdsNjmT
         VZX3Vk5fCZVLzTJGGB6i2fuNmnoUMoemq79oJh9t7FscgbE2RrfZzCQZPkdEaPmR/+uA
         2zSoP+kULuLGpCQHvC++XD0EE64FheO98PAchpV0hmDSwI3NU0RFqei8/SYD5jKBkvDi
         yszQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=U8VO7jKiSvGMdndP5wmPbo4YXev9AdJFKkjFmsLThMa4fvDOGkARvCh0gtzKnpC9CB
         CV9wibZEVJlZIdn7WvoGvEvss48L6cMgyW69Qq997dsUosYInGSzl7Kjk/ZDnSP6LM4Z
         lhdnrVTgPW087shx7tBnxPlGzfK8yKL7GPD0Yb6g00TM2Mt9SQdIN1os1niPuBMwkD0e
         Ks6r1nhFSVshC0jg1j14gYFcUsU+odtNGfl+NxJERqNP1ia/eGVyztA0XIcx/dlEj/Uo
         2GEG+R063ivQl+7/N9+v+S+HHXM0T6i/TV447k7wcKHk1rMceyBXBEDK2VJu+6GvWlvD
         jOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=UAKCw9Z6lqt8uXX0/qSfi5j6yUPhKT6LUmQuyOr4D1aR97B6X0Y4yvX1UeLOkaS6Xb
         snews/AWV0KlWqtJIaVALY/o6YCIkIO7BqqycFefcqeRbmpwbCgZfEGNYC5NxrlaFf3V
         WzLz3NFzyriUrzyVauyklvy+1qvWJzm/EOV8s/sqqaMLEGafEn9YXWcn495no5S3Ydzz
         E8Lh6ClK2Os6X0uytP6eCb44oRJ/VCps3vr+FGIpSG8+XVIrHPajAohq4ifhiQbefoWl
         QbmrASsQ69cgmM2Q6SO9w2a/Jq+riF4F6pntfqcXe07ITBsuG9iQ1j71bFY6RMyYImLF
         q19A==
X-Forwarded-Encrypted: i=1; AL+hErEGUwVybLk5RE/vwPATxe1ra0pTHQKYQOBJ28g2cq3/8PuFWAsEU9N23Yfloc1VDHgWCkc8Rgqk0n74@vger.kernel.org
X-Gm-Message-State: AB4q+uGJuGkBdRQftrIa7AUPmxjEaHJS89+SE3SmE5wYyWYZNd1tiYPm
	CTtuYDiGVws/RKG0xgaIKpGeY5YnYU9YifTVST8HTFHCfbZGlMVV5UIjSQsKTL8Auip6NGzCVLz
	6t+GLz0rTzwBcuJNU1YTjq8fTskfAdsI=
X-Gm-Gg: AZFdTZcj13w7oNCQjDDxsILUsTnZlDKJD+Dt9vOg4asJT15HSsTxyvnGXovDFIiY77D
	ccH1DgrOJqt+Q5LsMOt280ib6BX5Kbb1Zj0a5nEf8TcTuR4kXsm0/q1L+slBfmqJYIJWMifTc+j
	y+ZlOzu7gnR3wkNOeh4g4Q/Fo63dvPckR8vUFcRgcv0C4rXNYqc7M0fprlSVbLBjswJANNBKbhF
	jHDPfK2Gf17CEgxw2kfJZqaiuO5P/tnl/ZrYE8BKGJsrt0/9CIMvsCN5rFZ2iHz331AGp7mu26B
	sHEZvPrgtWHEm820yLea09MOmMX71hCFyGqVlQGkbChUINNfNgHRNd38ncWPfrPD8bK7eWCboRl
	0l6zCUjVzKaCIYJlE8n1dwlMoZe9arz9Vbj4w3JomP1reSPrVJa5TEHJvDbjAR2HME7YoHSwH2Z
	EV3diglqhN/ddCVufydB6ooUzttu4LeKAhGBuOE9LzmTgxEdrBYV1qcw5iPbkXHSzyeQ8scw==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc
