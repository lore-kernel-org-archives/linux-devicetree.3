Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017076;
	b=hNYVDSMckGnYBYpTpaGi00EMylnaDgTaYOurE3lw/iSPG5VA/9L7Xv6uHN0ChXkW8kBg
	 3J5Mp0eSoG/UQ8AcyG5ZU/Gaz9sHScufjb3GwBlGVogQlxkrWbFXi6QHDDhy3Dc0LjDfK
	 ic/ppXSkb+iI+QWb2O305IidZ4wu4cUcg0iqj1naJq3b3JNf5a+KUcAgpgte2lxNILiE1
	 wIHj5xDqR7/sg/Q+DKZxr3QNbpYJ4XdZqE2ZS0z8EdFb4nXuJIHiuLv9lU/fFy0hz5C3I
	 3GwGX0vRxiFE15m1UBcraSxyu/JxKdIylWy5NquTV1g6paJqDeg2ZWJ4nWu/Sk2YriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
	b=q306fgCMPMpHZ+RSL80oQFIqQihR/PDqbljBp7oNsRfoaYKKazyYGmteHGYrLLvIiW58
	 kW1BkeBFuAJAx9XdS9TPH6UxWanAGd0AIHI2Vx/wvNWnF3+V6lOzfKZ1mM38cvLTh/slT
	 g9gpUmsZcfulT11p6HLZCAn0MKHIXHwV2XuBnKi/Ik2k30xTvFDZeycJ1Sbn0qv6uZni9
	 uVbVfcZlU8Rhel/xAKlPE+5B5VNdso8kBUVfPtLuDmyconB/sriFMBoSKMHS0Scpk0U2t
	 uCAMkWoQ95S0GI3JIsTr3ATsODJ4enheQl+1JdeGkNUpfV7LcznfrrzrFbisY9EDTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ywopja/4";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88E8606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ywopja/4
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso561718f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=Ywopja/4DNnEpEu7OjPeHKk7A3/H//Nr+Ws3Sx+3doq40cP+sfa5HznxmMLwMr6+Ia
         GbwZHWYhIVdOzV/NVANmp3Qca1qEX/a8A7q0YxvfI88LeP+mNWTkufcvF/kB2o5MLSG9
         omJnul9r8i9KRiav7ntP0IiC8rYC8RmT66p6aPK6jpA3p95k3n+DaMX9/Jef5K7qarGJ
         pJTrtWrSs/3/znDmaakjWYB9brBmch+NdzMrh0XcWatWJmntJzVfdp3v/Cqyolwj+He0
         v+OvH8zWCodI9C3Mlwyt9Kr8zBR/EpdikBVevTXlTva6hHPW3qYkRuip/duyPIe3Z3A7
         8t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=vA2OWHT67Onb3WYt4PsS62JlP3sIBRhBlw243NhnjbQKQ+pG+fpJ7eNy9kQpZNz36M
         D+KzHQhkenHON0DLTRBxhjiBcgfaxTulF1OWpDpCPwTUAswgE8desCSQG1bpqryHFnpf
         VxlbWIDBZbJwPCFUFzEjZhIad1UaznHuhYkjcEu0OBEvc2gHbQCglv3dJ0JJAgQBcf9g
         jw4O4KGCi1Fk4FZyicirWops7bZL4+SMEbbc24Z1j1DyjvWEo+lkUwtQfORvOi17jah+
         Z86Iqso0iwO3hyRO9FO52ZVEKBi4Oc0joey/HdvZ/vGqJxOz908xp8RI6sLVc9G8CQom
         E4hw==
X-Forwarded-Encrypted: i=1; AL+hErEH1PDupwHjtrF5vbBvNwIpcFgHYxUkMyKnwqdAK0NcDKYTPMZOVvmSznzRZ7e+aNx8nNBrjD+LZdWx@vger.kernel.org
X-Gm-Message-State: AB4q+uHOuE9E9Vl6/hvDf0fWwGS/js9ngZzB8mPayOMNyb+h/0TLjgh0
	7QchTRXvdqYKTq9kpdUFFHDG8UqrHaZ+nkdEjHv17MeTUYQ85sWEPy4dTxSwyHRP4x8=
X-Gm-Gg: AZFdTZc6ruqPUKV2l0G5BkuMIOGN9a6XFtq5Af0YXHilePZrhLHyaeEc4YiJxxkixLw
	OpZK5w7Jr1GX5t7nKXYeQjZ2WbJDmPKA9jMt3cM56hamvprDb3MlUm6XCRA4RcQvX7WdnbLmQ2S
	4HtBhY/fPbDAr/zoGT2ITddP95rMkHXyZwiNfUWIt+EH9WFEVE4eVVGpSSQCOunZvAGiLcpw0OQ
	psBAU+ZJs5FX2mHF1LXl0D8lF7VupBhPEWxtyuOxDYyUC7qTGJ9/xKXll7xO0M72b+n6ROcz1qY
	om/VKPiUEY2Y2plzQrv577UOKpBeDm41dLwRfvsd0lbTWX+3Y/QQnFXZg1YWg/Q7ZbZPiBLsT0z
	PsVrxT+soWpsoCKaAODUxgTBLKEIJkPVc5mNlqNhkNgtc6EzrWR51z3bHXsG3YqaLXEEE+pTIMI
	SFnckxwfFDbhn45nZqAr8siPkN/V9u7KQaxSbfGtN67P8WCXxa1aXQX6r5gl7/ZAp9MKR+OLOSg
	JRoEYa9wqkyPYkut/gOmJzxKw628kn7wEaZapQ1VZyzxp6p9ZnYyT79KJVJMSt1ySVImLotYzSk
	rg+S3rPsaWZJI++W76rtPJQyc397sXqyXeiYCG5qZZTxlnFtgUJKLPQ=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'
