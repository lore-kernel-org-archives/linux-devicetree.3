Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415156;
	b=yeDQxzR6Q4KcCc0eT/fWz8re6TJzLsOF1KHZjpteO9TqzX2nG+e1RozFvW8Yjd+SkmN1
	 Lf0Qu8PMWljx8hnfJJ8mzZWOHQ1RVjhFz2+90PZ5tkyQloiCsUw/BaiMUV99pfYjb/9Hm
	 tEYS0zr0lAXwBwh3n7DmRtHKttTEJS5wah1LY16mbUcdMCOKT9Did97KonJ6pVtTSXDea
	 M+OsU97AU2kG8hrJ4DpblfG8tr2izfoi/uMsY3hsb6Op+AOEvqwLMRsNJG0qZr2Cn7gDi
	 wPwpDweErEqccrWCIgAj7ujZOg0ZKsnlrS/npA7XixBdke96/EiSdUgqlC5/+/YTATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=Aoihg1/fqhwsc79UUPjVZwEQsIunwmwApbpbAviPhbQhUBLbTVQTaz0LsiVkWDNjMFSe
	 vSM6NIII45IryF07flsCPIFbz6aDrDC6OKKpxVfXqd6XdlkL2jMDlGi0ngbezdfOhSzO9
	 odCqR9Ibg6aRS8PJ7JEc+/JlfSUpW9zm1Fzev9iLr00phszYbsNCSG5J1f5QXDjr8IZKm
	 SBJNOMqmT/OCTvzbZwvuZoJkoLWZxWRWWgrCbRq24dncHB/oLa3ZrORg2FXY5My2PlEYL
	 nAGRD4CAiG/ACB9vmdjY/HtCyhybOXT2PWSYpJxTjuba71r2ros1wfa0bSj7puweLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09183606A32A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09183606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083113f8f.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=GuiqDoR+mPGWfGPqFEWvw2HnRR+ZMsm8IiFVzAbVFUuI1LcBMaLOb+g125z7s+zw4X
         ylcYLnZwmlq2tC95jEeslS3MQMlIuhgJwI/YOdbnsybfDc7b1sthMwYgeFxJKdrflcdN
         jW0bAKhxm+W7Bk3D3/1tWH576hZN1j/8e4ygqy5vdL0/0SlEExOoODsewxxjnm3oPqjp
         h+5vvCxq34MZFI5tqmBGHdpW9UKKqH0jEIFXWFrzpwPpaDRM5fn0RMqAcFHth33UMQ3Q
         MwypIiNqlrMieb2jyGtTO25vtCM4EOn9I/tF1ZKt8BcXmkjbKqLYgjlKLN/ZtYbnUCkM
         FanQ==
X-Forwarded-Encrypted: i=1; AL+hErEiPO5dj4Epjz9iToszerGYyNdA46Dr/v5Kw4H/R0CGdMzXgFesIn/VHh942SQZiLbRkXuUdOZ0thb9@vger.kernel.org
X-Gm-Message-State: AB4q+uH2+kWWRC/Og+FQHZ/4ODByp8CQi+kilKgt01pUfIJqNyt3y0tZ
	1JEAWToPnQ6gVP58Ftl2eXABLNoWFxJavTiqLabU1kcfzvu4SAU8d3Fe2aiF1lARPLw=
X-Gm-Gg: AZFdTZeIheTi8deoSVRC5u7OoPEDm/+yweYBeidm6hnHUU6oBwGvIII0y5GjvMiP4Kw
	eeta4/syVa6nfmZEF3tAWZDqhy2Vz+kBaGfmJ81oOp0k5iaz35ZHzAzNRjFwyYv9bNd1GN0Fu17
	+A86Y0GTadXBRZLzi5yL9aiUub0S6U+triG7EJN1n1eoCObVLe3zaua65QptFTStxjbBL/z+4LS
	EtkWS3/2z3Cf/zAty/vHEeN/fgZLsn40TmNSOA6+6mnzeEWXXHMtx4waz5+GYmBej/pK6eYlT5W
	z4XYOLobiBwYCirmhg9/j0HLzIlAPsRQqwLcovtShTO0UP69nWw+unayvgJ1ucYbOHwACOQAiPl
	aLkWEFunS6UZpJ59DjFy+wfMJNQ33fQbXi8hb5et28XtmTngFT2yW6hnLF1hRXDpApMaN8BxAls
	/VmwAGcosz8fLcmjJLdTEGrhMHjMSGeTJHtTv/fh6OHGlxiG6obWsvzcYuN2njvqr5/qn4tKvNr
	6wQMae1yOZHfnMhBfyY+/iSYpTrBjgAb2yH9dAiXwwgfcgbXAO29oCrIXGMvsnoNmFgcMCmUYA1
	2hwavVww0+s8yzgWLRuY/Vs3c/cc7GhKb2hi/K0/MKsKLJb+FOXeYBxOEvR3DA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
