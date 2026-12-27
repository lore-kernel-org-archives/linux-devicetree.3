Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351219;
	b=bk1inyCFo6we8o6hdZfvLVlvLNtSqUZkEmak2aTKFQ9iUDpnorrZzTyAmur5hKDu4CYP
	 L/YmxG8PqSmRq/blO7gv1s2fL17guAXpRO2bhaQ4SyMnfwRlRDF7ArMksN+R0x83/6Pt7
	 16wK7SQqq/d78TzeyTUwkAiNgiZYM2hUUVZEcoADoTkdlHfsKYPfWNT+rEE6OwyPHxELc
	 UEJzA/JHtqxLjMpgoYH6u201sGNiqRzIwvVifb1AmmLyo9CXTy6w+CJwW7cSq58lNXY/v
	 DvyrZFT70rFxB/XRvdE94hqKihacye7xqpnt8VxCBt0AQWjWM2dkvPXKK/JcxsxOveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=m3q6sTtq4YCPhrnmAmX9/Hl2rea0zr2yeQXxUI9O6M7GEvdFOjLecfynMw8wzyVwdVZQ
	 O/TmsEt+7EzjYXnsNRAyL9bEc3B6tgUPOk4oap/VykQTgFVF5XU8MVYhNzZs9QoglMK0i
	 PvunJ6W/p7SXW82BFgcjoaeTrfEqMZWNwx3eFJwyIbj9Zvbi1f+M3Lq+B1bgFYnCBnTxZ
	 li89r5WPoM4N9mgvUFCY4tkzcRr0VSSrl1HjAEriDAq9chJ4mkS1Gk43mjPqylDmewXda
	 M02ApyLBg9XPuF/BVTnBBXJbzcAYO0ePxLpBI6bBBrgtVBXRzP6lwejoCtmaB3VrNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F24F1606A327
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1d6231bbce7so1792802c88.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351218; x=1798956018; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HqsSRINXxXc/iRPCA+mvZK49nTuStnaF4vD0Jeh51ApP9D6rbyDO7HdVNNIFhjL4wj
         RW4ijztTIHt1Izu+kQNu9+D1DH4ljkKPR14OzuPwZBKYgQcgir4oGBwQAfyVs5k6bPkf
         4PPg9MqAomNT5ZQufQomtoN9AIvd9+FBLKMSfEOOe+Tyu8xqqi35ZcmcsfSpD29/16Zi
         vAT0Y2n+JB/INzCET0GrIksbm+KSuzcL1+/y7qm3cn9+1SMYGAFlLpKNw1H14easenEO
         AYMpiC2kzGASBL1mS6/57vf6T9M7dCk98kquudRcbwP0L35klRb7s+KCio0TYEMemDM/
         aeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351218; x=1798956018;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=0D1ZJqQldgLnM6X9GDLL4lAHEXSIoWZxvi22k7ngjwiS0tQszRlJCYXmbtaOzE6IpQ
         W3w3Fd1iw65q2u2prB2Pov3p+abBtVCCBj8ZkWt6DQvBE3PGlyNewTAzHSoEDpqVIVbc
         fG0CMMYwGA/3Ltjh661TMRXZ9wUD+mbv3mJ4HPArgmJjExzmAzrT4ANmIIU5ApnURXYO
         us1g6RCTuCOEjajXErM4iV1YwOihiWSJU5HGlSqkX23dHErc6kVVmnbdGf+hE9FjxrFK
         ri/gvhhT57iIOI1vQC3szKmqm0MHleHXCUndmruFQCMBl2TKNMSlo2QuB9tanFv9ayMP
         0S2g==
X-Forwarded-Encrypted: i=1; AL+hErFbSn9kK+48F387FBsspSBwYjRmfqWTXkZQD/pSfaEw3d+BKSMqZgjpIj0R9yGSSBVCp3kOw+aoO04x@vger.kernel.org
X-Gm-Message-State: AB4q+uElITi5og2eSPsQY6P76ZWmUY4eXMleyioS0AX6Xdm4hVTCs+SL
	kgCZQG1UXo0qgE20ZexlTfOGLWUKVhdRIssEbRqudOk0/xJ/c+cuqi701EsVcqUg
X-Gm-Gg: AZFdTZeGC4jfXD4qmJhPEsF3b99pj+cyE7B5j0/mcow50xmdA40XWLxNNGNr8Xk24j1
	KAzcWTYQW3aUlA3NjW3PTN0N47njZqTREx1DGMH+Ru/P/kTGJQaO3jcoDPvfW523QjRQVcISYW1
	BcXy0hr40iiX3zX91qWYJsU7hXNiLYvJ1OHq/wH1GQqXvEi1hEWJ+ZsP30hGKCayfCAET/4s8uw
	tlovjBNF7I+YvKR6KmdM2zSkdQX22WAZ+G0HZyo3T/uqjzEkkveq4o/IXecLXa7gW0ht9ZeFK9I
	ouSRdZMgblLxTVodtKt5OYiAXizLkqnTFbgNBJ8Ow7dIR6aaWR2WPR2WqI2kWK9FOaS22bv880u
	6Gfew/zMBh8ER5iYA+8KB0TAWDSa0XAfGUnWKGM6VH0hiCp3YZlw6ozQLXnmjB/u6BWZnrX82hE
	ThodV4F0btPeoTdNyvpMoYQIDvaDZNDH+ZRgeqzJlCc6QirHGn4oPKqCit7c4JWhPOsDDslJe/h
	BhIIs8XgQ2ep4pBp9TcWdqEmkHcUSDzumtOQjnIthZn8GpIVKAEsnhorjkVw+QKqlQ7+Rx5DVkA
	QxzJrMLBiBov8PaTNQPK+Zn2aO1x0lDre79i2XDtVzg+ChDthpGL7wLjVFB2co4wMDDgerSskNO
	OhLK1U0JmerMqdvk=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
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
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
