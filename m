Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531549;
	b=HsjQYCT7WcDvb2pL4xoY6sYacZ84zb6MiFCdki7We9Uo5uIiOM9WO7X3MFPLF9VoKYaV
	 sldDAZYMYChogUCURyZkrTlrGWmNs/Mo1AZedqFp5uzMJv3yxnkhLMvqkIwafZoDEbk4g
	 epE1eWor6g2CE95VwVL8p2wtid+Zfyz3+c0YWFx4pxyFRCdaHpDcSLP1R2F8ukZtUAh6n
	 WM4mTR4gIzbsjo9qSdWIkRXH3xvtrEIM6a2wsazMIkbxbOYlTcX4gd9OPr8gBxJ7YIUzX
	 QgKwvWoZ1+yhcelBs6Y9gg3gSPm/yaniow074Z7OoeJYgC+lGyDbepxXIFhmIXhbikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
	b=ZuzpUCfqfDs3jIkcm4sB3NIasZYHtxmpr+A/KwHv0LNv0wm7nnXCmFyfu6apiY9Z+pBf
	 HRRTYMjS88k9+NroUxlwfZd8OrCBrkh0+qbm147vbmn3mSOj91v4+dKMjKtdCuqjLdaJm
	 BVYwJicyIJ1UQL9QTJoGnH9QAN1sfnGOu228whXfyEK4QtnjQsle19xXqKzYX5geeBy9P
	 elllkMKSXc1q3icvDdnPJ8qKC95J/w2TSV4wKMjm+QUL0BIzKLqOQNNGmROK6Q8RBDtfK
	 HhbJiaye6hmJQdvGPqwqKzhlGzjcds+v+8vtqozRvMUNbF4jkB64K7oenkbTfSN56fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35805606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35805606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so12539225e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531547; x=1798136347; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=b91rqalsPnYj5zgBG3e42eQocaGfLna/CR/m3NUBa5JWgLgusso3fH36Odwn7M+OL6
         S52NBCxSMms065dWsI5Rk5ILL0E9PeCDscKhm800yIsK5LX4O9OxsCjpF6l1IAUK8KYt
         JpynMtGbMqDFt0DzhjrH6t+s47Ngx5CMJH/m/IqmLbYqVrakyR8Ra99A4PFc01knTsjB
         +oOv8r2KopJwuWgidw6XdRwZqm891cUfZxk1pnlW8Rvw2wBcCbBq32uPwtOuKnouCf1Y
         lYb42CbTRAEk4DW2u0MM0vbB8Ed5BTUCadJeyknc9k859ZcuJ1xsAQYNff0CvbcjpKkM
         7n0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531547; x=1798136347;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=lUzFq7m/GorvJkC7SqeNGco99/0PKmVRiUTp6adFSwvvoWzRYX/Ty0sUpWa4992z9Y
         ystzBMuWhXqsLuKUUepW8bWKQ5CUArEcrrMcve5/Vg/Op/UE/JGMPnTrM00k/jEtjLYk
         A5Pr2IMrU/VlL9eoRwnYTrTyuPgv2KNnhjo1SQp1LkDzDGOobCpN/zG4W+02EVtYWmuX
         xrbqrSH0i5f1oczRUrJCsAqp+aaPqnQVF0wUeNtDg7p+zEWPWgW1P7vYuzYfiRbtYSeI
         5D6o0jtVIVEGh6nEZkdNATpbe9f1YE6pOwFfeS5dbuKFP9FSIlodlOPtrOq98/ivRfJw
         t51Q==
X-Forwarded-Encrypted: i=1; AL+hErFWwXrD/bI/cXWi6YuoPy33DtpIMgqI83vVb1GybkOaXK06wExOVri+XYuZV34dYh4NfY2HvKZUszms@vger.kernel.org
X-Gm-Message-State: AB4q+uFApoFQ5KJ11YaVKcnFQe7ru3HE9+c/iFmyHADCChdKPgx5OCe5
	cKYFTGpvO4UtJSWEwzg5FULHWruchI2d2oKzn9O2WgOTBSDC0obz/kxBm0KNpxLPmsw=
X-Gm-Gg: AZFdTZeL46CUBCrZMM+kvpzyq/Mg+Gl4meMbMrfPowapVoWz3fyRy3eOmEFlVgiy7nk
	r4KeVGSvqrvJiKkM8zZCA1OMJdrJ+12WchqGyPySMqbXi1Dur4KBajjFUavWJxopsN5HiknhIUP
	axG76x8MHYBvnLi7okvsmLH1Kvua5o+4ZcpY81dUj4Tgu9wmBuBku3U3AjfUFONoNaX6UPkXVd3
	ihwQP9bsPsIWPP1tmm+5iyIxnwk1TBvCMbxDiyACSMs818nIeRrS4l4KHYCZpmYWYuu6/Wv2Wcl
	rf8roXiTtYDgoYQ2SiQ2+tL+N/jecGFiIhZN3JAFWxgT4bYh9EE0Pol2uDzlLs/ApkJlnpAfOG7
	qaqOkKHRDbKzY2QWs7AWt8kMg40hqrmhsgXo/B0LXhrzImzxYP1WUmguULQaEH6B+HgUzrR8NJu
	kIjyQLn24iZDEPcNC9z/eZRFLPDbg83F7LfQgHe2D33ipr2IdPS97Dos9uW8XpMGI2pb/YkGzDd
	YJJIbvYDN55BXLbKUGTQY98KvNuDoYPQvY/VAC9uKwm9HRfDbWVqqGLF5wgYbf7PLZIuDlyfNUG
	l4vr+sAhJafbKmGgxcf8fQiTwDq8RBIbuR/ptlFzOhNxWX1zIHoKOLr0xx6V0qL5Rk3KNRHliSJ
	N
X-Received: by 2002:a05:600c:19c6:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd9e10c927mr44490875e9.10.1797531547644;
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8881945f8f.34.2026.12.17.10.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Message-ID: <f86acd36859ffc7d5c7d1fa4464eaf8b08713986.camel@linaro.org>
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Thu, 17 Dec 2026 18:19:46 +0000
In-Reply-To: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
	 <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:16 +0200, Tudor Ambarus wrote:
> > +    bool enabled;
>
> nit: unrelated change

Since this patch adds 'temp' and updates the comment to
"Protected by the thermal zone lock", leaving 'enabled' below it
would make it look as if it was also protected by the thermal zone
lock rather than 'sensor->lock' (which is what actually protects it,
e.g. during suspend/resume in acpm_tmu_control()). That's why I moved
it up here.

> > +    if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> > +        return -EINVAL;
>
> nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
> runs after a successful .get_temp() in the same tz->lock section. Fine
> to keep as a guard.

True. I'll keep it in case another caller or ordering ever invokes
.get_trend() before a successful .get_temp().

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thank you,
Andre'

