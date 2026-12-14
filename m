Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218982;
	b=UYTE6Hb/ThRIJDh5QNAsT4THwIrPdCx/DpUqIon4+NvBSfPnhAyRUiGosnKVJzaX899/
	 r4b08rAeWW13vWGm/ZpZ2bj3wIarq2+ZMAK926hivPeAKo1+8mYi8y4keKC1ewCbB9Cc+
	 UIdDoyCJlNP0xG2lmlzxcskMOBbQAuN7pCaKmd6OxENAdY2AH25LqXJegc1GMZfI1mWvC
	 O+HAUVZ8k/7tuwzdAdGu12Ho0C3A4reZBl4EyWlwEVbM8VgabymwWex8LxRIUtNJqrOFs
	 wozwK1YHug6sPxrA5ZxO5GDi6LrN0l5c66RCGcrAmlmoZ/eRy5P8h061jGnAbEFeuMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
	b=Tl72Nnr+YUPaxhEk3A655cAWaDep9WnN2MhJeRaUbwlBhX5GqvIwoU36PQvYgKrksbB8
	 i6Oo6Vr+tSTrIWspsaWJHVYmBED/NKWS94bs1Zq0jS32eLl2P86N40TEjf9yC/1y1rtAu
	 kH5HgqKOXOuOlqH7uWMBSj6dxsUm5GaFJ46LCcbakNOFxKo0HZU7e8JBuYyqQGLLsOj+Y
	 1Y2V4ZvPmzew83s34U1wozpZ63YDfpUlsGP1K7a8DhGhd15Z+x3cT2wf+8Gkvkx0ZNwIH
	 Xgf0VjXz2mMmXy0MZfWHB+sXnUaVgA9OyUez/aw6x7kLwj9hYhXzTS7+yfhzUuvFHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="adUpz4r/";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5CC606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5CC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adUpz4r/
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso5294400eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218981; x=1797823781; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=adUpz4r/FgaGFdzPu+8CYpJXN+tkuUHJUZ9dBKxkcomceJ7P9lvPT0OICABuXnzepJ
         W0BjerABskYt7HHTEhLbF1FWibAsSxwwtJEHWRpw9uJXKrjjcth1CYgLeL40wUwbUXvs
         Zl7mA/HGq9MjTlbGCP7ysMXXSrsE2hdH+FACVpUg+y4QM+qvjSplBwvwvhJK93ZCISxK
         nlpttc6Cm2TrADyYT4qZ9kC9mGlrIkyQYXXK/flhjaaFbXNL8/zBT11uSL+hXXh7lSNI
         wjsG+JiL29mCM5CV6Zn1UkEeHWAdI8Dt379ghXzviDxIaehTr9+dtu6u/RfEJ1sC09yk
         85/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218981; x=1797823781;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=ihau1aj8ML6Y+Vbgk16LPh3bcxETHfBpFSXKeA0PZsoKL8nKha8rh+XEpm4LwV2XYh
         AKbtVhrwUcywTzPo4fnHIlDFkpcBmKgjv5v2S13i9h2xLOpWnHlABKvS/C8tbq8QR3Vm
         /ZVN6I0Y3zE9nmHHujDi/jpCWt5S0tOX7R40ZzWMIvK98v/1hzcBAepDRVphxZLlxmRN
         OL5ts2yzYPrSLwmii25xiRVCVKRp/BgUYWnw7lk1jfU5xnWGYBBimFjtx6zg/7tyKouV
         m0uWXmsxLaFPdojlw7FkBGKyK9WIaV9iq7k4SgozlZQmvaMQ6Msj47Hl2VDxyMrhWQ80
         fTAw==
X-Forwarded-Encrypted: i=1; AL+hErE1wlt+XMOKc5Xcgqqq4VMW/cfesloxcY9T9rPC3UZ1EtHrPawkyjMfSRIQF4Il6CRh08lNAoMNZBg6@vger.kernel.org
X-Gm-Message-State: AB4q+uEeibjhe3Diiv7k8AKmMwSUCE3741f2JnvfFNQaX+QSddFJ6k6d
	jIDfioECsiq3FYdAHqUj/vOyY+A8wYe4NU0zMiX1em/qE+3UgsLPF60E
X-Gm-Gg: AZFdTZcZr/lrtIDmEozNI/uUpV7OXA05RwsSRww7eva4XojJy/V2tTwuPu2ljgvqAI0
	t6WhdfLQv1vtNSst2TD9gRaWOzQp5sPqD3nwr/MQ40mNvkInMsmmaAgZbtmly+E1xb0W3t/M7Lm
	UucxqJubsjmdNcQQ/CKR9r1cj/tGYFfB8XYTuyz+VYIIpMbBAJPuvyxtR842D9nAUaKaqc+efB6
	VmPYlAnPhc5fLeL1oXZDYBrJHaWmysjw3ivorkxl0yF+wqoDyJMMmbRRftAp+0wD3ddRFeDuMm6
	/9d8ZbdzN7v6duk0YruZyzubqUHaUP4l9QKloyNs0dthls/Vh/Zyy9whalqfSpsBUjPnJiEgC6y
	r34geIMF0k9zgJwK1NiLrUOESePWSdpdpBIDCgyfgKav6ZjA2cGSgd35QbVWlcmqBOHKxI6bW7Y
	w2+4F2wNqM+NoeyDUhNSsMQRqGY/MRrPr1ND3scezRS7gOsmqpXnZ0/mQ4xwTMKok714EvVu/tp
	/sirFWUnd5A4oeqh6En+6JM5yOPbNPDWNX+dwLRM4TaOd57oH0u3MiTLjvLdiD1Kf7TKo1CiESU
	pxpGJgJqf0m+euPwL68rRskFIrc8TvLW/VhF9sE7+8qwPVzPZWjSeSi2cWAFVjztVgou
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr7600831eec.38.1797218981314;
        Sun, 13 Dec 2026 19:29:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm26598971eec.7.2026.12.13.19.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:29:39 -0800 (PST)
Date: Sun, 13 Dec 2026 19:29:39 -0800
Message-ID: <5e37b9c6194e0ad82890e401e72f5e85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Job Noorman <job@noorman.info>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: himax_hx83112b - Add HX83112A support
In-Reply-To: <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
References: <20260821-fp4-hx83112a-v1-0-474941bd8860@fairphone.com> <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Luca,

On Fri, Aug 21, 2026 at 09:12:19AM +0200, Luca Weiss wrote:
> The HX83112A touch controller works nearly identical to other supported
> chips, we just need a small dance before we can start using the
> touchscreen.
>
> For that a new 'init' callback is introduced to facilitate that.
>
> Assisted-by: Gemini:gemini-3.1-pro
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
...
> +static int hx83112a_init(struct himax_ts_data *ts)
> +{
> +	int error;
> +	u32 buf[2];
> +
> +	/*
> +	 * By default, the chip boots into safe mode. We clear the FW ISR
> +	 * register and perform a second hardware reset to boot normally.
> +	 */
> +	buf[0] = 0x9000005c;
> +	buf[1] = 0x00000000;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	himax_reset(ts);
> +
> +	/* Give the MCU time to reload firmware */
> +	msleep(100);
> +
> +	/* Enable the touch algorithm */
> +	buf[0] = 0x1000748c;
> +	buf[1] = 0xa55aa55a;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

Could you please add a small himax_bus_write() helper alongside
himax_bus_read() and define symbolic names for these register addresses
and the magic value?

Also, does the controller stay powered across system suspend, or does it
need this init sequence again on resume?

Thanks.

-- 
Dmitry
