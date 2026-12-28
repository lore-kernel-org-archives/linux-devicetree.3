Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455424;
	b=q7huwYYbiFjOfo66+ezJ/msc05mbgsD1oODOGqcpNl6Yd3iXgeoI7l3TiiOsl3ku8vg4
	 2o3bJymy9siSDlFzy34v5U//9BkZDWeuACf4NPLxMvSvPyrAX1MhPKgA+ycSVVNH5MBBc
	 UkaGSU73WbQNeZtUO9OqJEo9XMDJW1rcBtvOu/gvXRnhBTxRgbwP2GTYBEQWT3whv04lk
	 vKd1xnvt5EDYXCHsPrxIgCLEyksIkCJxh2ctmeaU5kX5gO7Vt2034DbXu/aCcVIn30BbW
	 gg80oa3+l+bKqMKh8Tp6/Lq7ZHBojBj1T789OUb2CDkIyFmlx8kGR5XeHvFSteDBBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
	b=RocQRldtel8ODusIEKEJdkPcWfBtShdNpe6U6KV2J30PmOyTkxQLJkigrUXdu40eV3q6
	 8eIN+BUyXbZhCdo/1aY4o7qTYLBySZ3Jr+HIAqBVfvIsKCDvuoc/RyvFqhENR0qoJ5V9P
	 QuzKOvf44gsxeQtzYJ2rVp8c2E8ryra9Yob9PIGllxNlV4YNhF28+ojvkYMnGMbc0u+kQ
	 zQwJknFQKCPwqpncx7L22T8PqZr02ZejtQhVfR6WuSLPea7OW4JF5pDz9dnjJF2Iczg6I
	 lJqFCzj6+kW0t/5fErkv4yq2oXFcGu1x0lMDdqp5BhXwRWN/I+7eBEaIMjp9Csq/8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC90606A6B7
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC90606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so33995735e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455422; x=1799060222; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=qm0ckT1cHFZ6NdNwHcd8TNGlqNXrVL6twUST0PzRDpFstzc84wkVezgdHjTZtcotD/
         hYt7smJN8jbysH/qfYy3hRR8Nm7ASHsmIe1bplcYzF5p4FATw8kbqatnPdBBUF628Act
         jonHLy7LpOMEt/YFp6oQRQHfLXewZ0XM/mI3gPPHctKAPNAo9T0C9cloUl02P297dZ9T
         m8zDNCoFRCEdigJKq50L7MsrY+s2lNanXJ2zvZBk5rP897Y1MXkkRYglLLoNifn2EjTi
         bWELqH0b+QEadT/PgNgWQI9Yf+jh6OhS61sn3eczpDY3+AfmeP/Uinb0M/tMFSEBMU3o
         5dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455422; x=1799060222;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=a6rm3ViG/4dbFYaeLQUoOAOiBDObrtgyzQu+RNBFwpHY4/v+LInC+gZiqRrwfUVT08
         4XT8RGZ8nVCK8S060RMWEZfAPmWaCTREDYpbKLBahMB2Ki+l9cJZUcVL8M8hGDAXkwQT
         7P3uANFLYu/hZWNV7hqejCWkdTsoWac4amBr5BCIi42GdMzh8roJWVHS+8b7JMdEEedi
         n5jG6THY8BwGVvD9UCWp7NDuEO3Vixw+8ufUmhPgadCEFfGJS6LV1ExBFPSrI3WHXcsE
         UyqEQsyySBNGraXT8AAs1Kkvny3Trj+BlpixzfA4R5PIP+vaARJemYo0T5jACBVaAgVq
         x8Pg==
X-Forwarded-Encrypted: i=1; AL+hErHnZvrNGOJPPWJ9TJfdQwX/ZVyT1ibjrvlDHPcbVn3w0SBRJUaSJ+VR9GswXf9WKsfngcPdr3ndOZAV@vger.kernel.org
X-Gm-Message-State: AB4q+uF7PIUTmsKtLE31Ga/4qWqkkUvJOFTVYrP6nyrvoxsNZslmcd9m
	QJho3Sa8WEy+gzvGb0pXhB8I85mYK379KViAk/COJY+aRLR0uNoMJFmtUbL+RSPTp7w=
X-Gm-Gg: AZFdTZc6c8qmEnNB80doZJ5C0J8Ou/q4/X0gD0+m9Y1nZu2xJxSZquG7YQxy4A3c3lB
	cvI3f03Bq52itss7fXV1ehDSoobLT7aOmQr7uz3bcASRc0JPmf44DnYNubAkxqiLTK2oeOrW/B8
	erto5Kg6DHxKs72P57jjIxxxLdMDBc13D5If8mOVBtg9klttwRZz8KAM3KICFcYKmzPAFZMSrYG
	YUFxzN8gvUhgogSN7iZ06yFoLxS+hKAGxOWMgi06D23Bmy6Wsy5RczNrfN7d6+Ur7lRgK+shHNK
	pxzlATaWnkyKREfNInmEmIZ2WjDVX91IHYboZWl/hu+r6S77HsC3cDQfSPK8exw8sqrKidRaLyG
	wH7XJsFsZ9TjnyT+dFaDdOpytYCueVYFTi5NdaUcd9v0M+vQwRTtGBk5DsgmPXXwXlGFfvbFHpD
	7sJlyIYLC3IrxUg9j5ukwYGau4BKA6z+b8CyoVSiAl4uX/Oam2XjHz9NsFRnZdD3qGfcuvg5I1D
	ailb3nOTVQNZBrN/PMdRICXu+wfVJFHNpTzaUWo3hsMkmKakLd6De4IdbGdMF0SyirJyLXWrfnp
	++o6FtFWkQlzIr93g6mWwOEZVaEX+dBIOKUylK945h6atfYfTFttXlDNAQw=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr323122885e9.29.1798455422321;
        Mon, 28 Dec 2026 02:57:02 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm492887875e9.4.2026.12.28.02.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:57:01 -0800 (PST)
Date: Mon, 28 Dec 2026 11:57:00 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin
 range twice
Message-ID: <azJAfGCg-X44qDF0@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
 <sashiko-outbox-290220@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290220@kernel.org>

On Mon, Dec 28, 2026 at 10:28:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: qcom: missing Fixes trailer in pmic_mpp_probe() bug fix
> --
> 
> commit 8feb255c4b7792fbce91ebdbddafe480aecf631c
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> > pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice
> >
> > For device trees with "gpio-ranges" (required by the binding nowadays), the
> > gpio core already adds the pin range while registering the GPIO chip. The
> > driver adds the same range again, so it shows up twice.
> >
> > Only call gpiochip_add_pin_range() if the property is missing, to stay
> > compatible with older device trees. The SPMI GPIO driver does the same
> > since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
> > related boot issues").
> >
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> [Severity: Low]
> This fixes the duplicate pin range registration from the unconditional
> gpiochip_add_pin_range() call in pmic_mpp_probe().  Should this include:
> 
> Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=9

Maybe, but the change is mostly cosmetic AFAICT. Also, the original
driver was fine, it started duplicaing the pin ranges later when
"gpio-ranges" was added to the DTs. I think this is good as-is.

Thanks,
Stephan
