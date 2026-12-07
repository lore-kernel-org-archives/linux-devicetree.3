Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648042;
	b=LSyhGaRAxTjPfIfCUdF9ZZTu4GLh0J04BMGlWpbPj+0jy0SWhvjhiN2zISuJMR+Xacrc
	 G29ByPpVhmW1VuYVPVV0on/6Zc6luc0A5AyqvXMKtYorMvxAJUiU5zUZMFDBGCjhiegYf
	 jeUonpDOPZNHt1IehzawiuP4iJmaOY3DHs1FT9rB9NtBemhNOuVfxoGiGMH/w6Xcmjirf
	 VWIYjESP+s1Oz18f5fm/inO/0082Rz3AZrCMdBDe9UbPp+stE6Oa29W9G2Dx/VnyXS7FF
	 5vV5dnNR6X7qOQdAMq1zMIW5REJsxkk2HAHUSchjBIhKFNxbirh7LAJLEfcXsr52cJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
	b=LugZ75+NBCrF/ywBF+hixkO3mrx5b5iENAJwVTJ0qwf6QG++P5kGONOoSHaERMKyh03M
	 DzqKbT0JQdZXBWwimzO+hbQyOkaDWveLGDAi0qIhiV7SXxK1FA/ARdooktxHkRKPM2Dcq
	 8WuaPjMzgT5lRkGSD2+FIV2uO8KUjNnCzXdJcbIaM6xsBx1HRDvWiuuy6eHfLTzazAj1T
	 MXS5B/JBN+auab3jpcZJx9cmY4pz9dIfW7tq3YtJeir3FylA83XdPi7CZ5+S4+BhfNnDE
	 aVSunmQ2uhOlBEH9n1YboHiCEs87Ru0KnvtLIRUvH5KY0E8KzWXUCTsVaC2DHDUqaVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uySjnVv/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A9A606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uySjnVv/
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so800090e87.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:54:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648040; cv=none;
        d=google.com; s=arc-20260327;
        b=BkISzn+pvgVxEnVNZIDtMqTbEgQZS4O6j8ZeR40MchFqFFKp0JryoNWos3C8ycamKy
         bDBMHGgzclqYa7cGs+rDiOOaJxGY14tgjGwajSQA5qJFYmaYzZYZEynpWTUhat6zqujf
         pDu4DKziKeNCH/Ay3Ol3ZfO/N5FSuoCEEP4JRdl47f4EbAoP8ssG+ddoN1EsFe4xTWYO
         DTOK7Cp9FGZ+6HFem8s+9uy1eLWYZnevfqlTeBf/krXM8BgYTNRypJtnWwXLXyPTsAJ0
         XrpztATHvalYKG1HzgM9GXHV7zeeAMkFVjbiI08GFhONHSyF8S/JUhuzqp4z2rICpzv5
         k0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        fh=7SoJgE/a6JxIXM+M7syD2bWShaoHxcdd3iSBbyFQEjI=;
        b=O6b5FWcOO5kh29dxeip5NYsDEBpK6JpJI0pLL4/+fuoXlEv//bkRPX4AL8y5Dg0oZi
         3ba/JDXNwdph8Yh2yXbd6Skczh9Sdjiv1x0aYcbQ85cvzxM4rplGyCidWZr23+ZPkYqi
         6XM1UvVo6RBtQ38rQ9dz+stcSz4ZSMqNvpZ0QP3vbnmU2I3v6GnfBQXL2R4yn2nBMCrr
         8tRWsHj2b8ST/q49G2mIrsU7yh7tQ6UHpQEhwYTPnwu+r5rD6D9V2CFUoN5+usRK43dx
         tE7HUu48q5COn471lxzyTDniDAyl7lhbCTLF16scTL+xHEdxyHaN0rH+T2LMUwya6ZZ+
         jRPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648040; x=1797252840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=uySjnVv/xYO5jfLE4xF3EWSGyFnuG/uuouKq9kgAiUUG+udjyUruFv6YqCox+Drgvk
         Y1J9ldEO3uRaJg43f2K89u2728jqzMGA+/JF2CKo2VyrZnMkvhlwuMO1XacFH29sBkEN
         jM6FkbFPNU7fbCeqETvAPUH7Eqz5T7gXgQHJ+Iq9oEtgPf3s2YTR7r5iE8EgVpjIUBkr
         JcTnP0cY2//+vVz4sGV48CYk/aHZhE1llQjsn8FEdIr7thYHcqzp4Q0H8jaUb5fVig5q
         ifNIl9ZVnOBhhY52gpZ4uoH8Ym48Xx7BfmIIGr8o0oxyt23JwXAnBpHZ5NfMiIYDjdzy
         vrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648040; x=1797252840;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=JDF2pzEn0UOLIqogTaf85Hrw3gANwsFWiPnfRu8QsEgFHLI6H5QnJVG+yuV8bYWimv
         IR5dsf1c7mheGSkRKrNnjALdMvqM4/o6jUDrzza1CxY4CmETCnwq7oj5YxzPhPowWQ9w
         3FRDO3LeSFOIvKIL4xjLdI+z/xzdeMCLP+gNtA2gnVb+Prggpz6w22fjgTYDyVjC1OVm
         HREJ7kbwXhIj2M3GthFjmCr8MdaSh8uY6go40YIdzRkgfW0wmtdwmiMn/ajl4UjZh7PB
         8vauVawnJ2fMq332ER1dj+vQ8j/yr2vC2tSux5gDF07C8eeu0FyKdZ4Z8h4RbWjDt0N8
         zvVA==
X-Forwarded-Encrypted: i=1; AL+hErExGemtIKbA4Uu0KoOMrgbSxS5VNyKcNG7NXlcIOB9/Ugr/VSS5tTij9v9zRNxC7W1bcCYgxjqorVtU@vger.kernel.org
X-Gm-Message-State: AB4q+uFgtawzmw3mRn2IWhrczBZkA70TBH2gVxNDi5RQPVgYg/HwjQbp
	2tOz4oZD+s+3UlECPb5cdT25TdJ+6jXZqWVoiy+e4RKcoKiaG/UuJjMcF/qyuJdkN2u/3lvl2/P
	9jc1jQeuGtzt1p9uKrh2PZQpocPQtZ/Y=
X-Gm-Gg: AZFdTZez5D30ZrN8NYVRaKhtVJp8URM5vLUWfhvTdnQ14RFoTaQFJsmZht7xDL+lzup
	4dbfBs3kGVxOCLjcDXiPo/qag4zVkmIsOH1bk8FB7MxREQ9VU8br/80vw/lPuQBbbHiX974SpUg
	dDgy0rZBtfblaBbKvvYfWVJawoqXT0DH+pvMdWS25Y0nnUahhtCTE2e7FP3hnxuYnWPQbqL5rtd
	thM2GWTsX824DG2JYuziqCQDqjr25IkaZ2tvvnBA+6Fye+ZYW6ZX3as264XNPNanwsAsikh/zbD
	51WAm4wZhPZPQWNukJp9YVRmmTTntoIydK6KkqrZ83j/hvRmp6GbzZH33ZSPpJJqO06u4A9a4s+
	b+YHfV59TewCFMY5bnT8bjKmBewAIWktm7722pYs=
X-Received: by 2002:a05:6512:6d1:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c3a2dc197dmr403957e87.17.1796648040044; Mon, 07 Dec 2026
 04:54:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com> <179662836550.586375.6380650501100407104.b4-reply@b4>
In-Reply-To: <179662836550.586375.6380650501100407104.b4-reply@b4>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Mon, 7 Dec 2026 09:53:22 -0300
X-Gm-Features: Aa3M54pM2s7UZ3uw_ozGVAF3Q6ltdT-htTewdIMTKnpJlNv96qkqhthCLd0bTwM
Message-ID: <CANxzQdF1G=riZR2i0pYSxCq1_9Ln_DV6agYBoOuwEwEC6HzX4A@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Martin Botka <martin.botka@somainline.org>, Alexey Minnekhanov <alexeymin@minlexx.ru>, 
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-07 08:26 +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 23:01 -0300, Fabricio Akio wrote:
> > +      - items:
> > +          - const: qcom,slim-ngd-v2.0.0 # for SDM630
>
> Not really needed. We do not document each version. Optionally we could
> switch to SoC based compatibles.

Understood, I will drop the version. In v2 the SDM630's controller gets
a SoC-specific compatible, with the existing one as the fallback:

  compatible = "qcom,sdm630-slim-ngd", "qcom,slim-ngd-v2.1.0";

Thanks,
Fabricio
