Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307465;
	b=WBikHok72KPDN/FVCkCJLq+45+lux/POqqK4yKoa5ijTrjn8K9qJY17vX9AdiM6AVBY8
	 ETd94liWDJAA4rktyC9AbCyhWocuwymrZUPPRPJEfvItLTr1GzSyNlhI3JUExx6XDPpD8
	 6DHmt5+ngQirPWmLXTesVXouGqhU1BEZ2ZzwczvtjNZ+jJwHqJmq+Fft1+3p/KZvInmbQ
	 1CXjVkeYTv2WVIT6a+891WLM7lxOyjrgCRH8oCyGppilWMedpWb+5ykWU7++wGaLRz93/
	 RFJALCAGVMgprDJVZsL/7dpUgOcwE5s2dk6bXkCpS3St/3z5gI5FozdY2WWEv6izb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
	b=VfKmFb1ERme/6/Z0hXhHU2+gwCbgCZugo+mUVlUinoQa/2TTDWVlusZAN2wu31jJOOns
	 4BPL8y2xorQjss8XURE4TCunZiwhsJiGkttyzGLl6yWWC/vyYJbnUtkE4W045EHQ82Han
	 QJH2/zi2BeTH4upMFjx1bhfaJbUW0l1OLqgSCB93FFEJjE18/ZfDqXPA6HXIk+OUKfEHB
	 ntCQOS0/CV+C9nk2har1Qx6O8gCPo1bzPABRXj1axrhI5p4jhvGi6OtkN55ZWzDJIr4RX
	 MB67KQtfCkaQhS1L10b8fg41A/Kbg4TNY63UyOrs+3TawaewFbQdFD5npMpJ4rwA1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0593C606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0593C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c515369b627so1661603866b.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307463; x=1796912263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=rwoPu6JTxuEFsIsefoQnLEf8ltkb3Z7eciPEidaEZ6UyRHTCxqXDvj2j4pvW9jJrm0
         9QYfV1Kh0HUZukZFDE+h9bFwPSS+gjtmjkIzGtuWALhP9hAoz3k8aS9pbws6xnKOu/8+
         RKfeX4yHD0AAzHt61wgE7wSoHLqS1l0IR9gbUMF8dJXhUZe9ncukkB1UPo5ih13MjXI2
         Kzk+LXEGOtVvll7ni39kaSWqgLki0VUI9W6ef77kJvusejXOmQ1nEUdq0FzH3ocjHzmP
         nR0oCKPwT99xF4RpNDWscR7WsiCVvduvHfFjZybFPuOR4vAQN/KqyNesOXAvOXS9zg7+
         wQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307463; x=1796912263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=Dk97MEr2OSbJPMMu6x2GSRAG3YEPhDqrGLhmvFSpzTkRse+KRfJyn3gB1mosY2ImGD
         k2rN3Pr4vjuqe+fu482r0fGXAx9AnnVWzEUjrW0O67br0vxpNITiHeDyr4EY+NNznxZ9
         8rUyDbmsXsOYq95l6+vdPVA4SpK+h6fZ80fHsvaTDRwEFnAAle+nMikOvBZrqZK+kwEJ
         LETmewhJ5/CiJ54UGeZgqwLvKzsTIR0EPLzU7ldcM4AhMneSIxnLTzskogJVWIi+fDcC
         SgM1twfaHKyDPhkKdc2KJr1ol9CzOc43g3sb1ABZS9oFVSmFngNaGDLQAEZI62e5Nyna
         uq6Q==
X-Forwarded-Encrypted: i=1; AL+hErF94KeG3IW3CK9yXluRwG0huuB693UUlXZ45yMUHwSBUekcB+zXFYZKK3eKVIbqiwx9kuSQkX809a3R@vger.kernel.org
X-Gm-Message-State: APuU4Z+y9OYxy5jaXPSp7IrOpQH6WE5F4/1g2bqqTDA/yj1/XllvnV+d
	KfndUW7oOMO1zoZgriAqm+ZOiAZPxJ+8ekq5GXMoNu3PuTMWoOq43XNc
X-Gm-Gg: AZFdTZc/XJDG2CkR6W1piVFDX3ZHeGqbEHe2/v0H/F0lQuZ6v4WkDCytECECzT9yqTv
	wm4VGG0rizOLG4RNqFpZrn3uvJMzsvhbw1tNwHjvfc5RwGtQnejRd0MX2l/gWJ/7t0+q0p8krsB
	BnGuWMsYP3i2ttPh2l2bKG+xrskaeaxePeoba2o/BO3ysNFQehbXAP2GfcVajoym78fexW7pIn/
	cdAyLNyjUatvTanMmzeFEazeHx0Etqxp52d7oiPiNloZLVjoHN8NvtDr3RCYVLR6yviE4tQlpAo
	3WWRwExyQLjmNxjv1Wwy59MbMSun9UuvpabryaSsgMI9APRjN8a77wgUmxDAJ0IaEbAs4nuUWLj
	1H9FlSgjQiAET9xWn2oa1FINAdcnm7zorFQdVwA8sXZ8zwrv34WupQqbXCE/sWVHW5Xi+HLIbzo
	RNPi5rVrHTUNilVeWJDAHtiDWkIFEfGIY8ABaSMhHWOfVo8fwlmkIADKKD+agsyedzbxVFonLg8
	8W2ALuFANfKmj9lpzzxJqEhK+kriZM+hA/t4ngXSuuz1CLpyTkwj8ixf0j/+MaNH1N2pJ7BIPr/
	J8IsNjriIebQEAqFTB0B5spVWxszyf9un2q9KeI/9qt9GIh7YNvCXAZR0hv9n1f2aErXDRtgdQ1
	w6sJd9zS+PEqNzA3mG8ToIMCg
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3384393966b.13.1796307463192;
        Thu, 03 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.30] (23-239-166-62.ftth.glasoperator.nl. [62.166.239.23])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c524df5499fsm57666766b.24.2026.12.03.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ca4fea0-f4f0-4cc9-8fb2-bac4aeea3e37@gmail.com>
Date: Thu, 3 Dec 2026 15:17:41 +0100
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
Subject: Re: [PATCH v5 0/3] Add Xiaomi 12 Lite 5G (taoyao) battery support
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Language: en-US
From: Stanislav Zaikin <zstaseg@gmail.com>
In-Reply-To: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/5/26 6:43 PM, Stanislav Zaikin wrote:
> Xiaomi 12 Lite 5G (taoyao) has an additional property with ID 12 that
> breaks the parsing in qcom_battmgr. Fix that by introducing separate
> maps for lookups properties in both directions.
> 
> The other approach that I tried is manual shifting properties:
> 
> +	if (battmgr->variant == QCOM_BATTMGR_TAOYAO && prop > BATT_CHG_CTRL_LIM_MAX)
> +		prop++;
> ...
> +		if (battmgr->variant == QCOM_BATTMGR_TAOYAO && property > BATT_CHG_CTRL_LIM_MAX + 1)
> +			property--;
> 
> But I found that more obscure.
> 
> Will be happy to switch if the maintainers prefer this one.
> 
> Changed in v5:
> - Fixed the commit message (patch #1)
> 
> Changes in v4:
> - Added Konrad's r-b (patch #2)
> - Dropped RFC tag
> 
> Changes in v3:
> - Fix QCOM_BATTMGR_TAOYAO enum ordering (patch #2)
> - Order in qcom_battmgr_of_variants[] is already right (no change)
> - Revert the qcom,sm7325-pmic-glink SoC fallback (patch #1 and #3)
> - Rephrased commit message (patch #3)
> - Design question from v1/v2 still open: lookup tables vs. inline shift
> 
> Changes in v2:
> - Keep the qcom,sm7325-pmic-glink SoC fallback in the compatible chain
>    of the taoyao pmic-glink node (review feedback, patch #1 and #3)
> 
> Stanislav Zaikin (3):
>    dt-bindings: soc: qcom: qcom,pmic-glink: Document Xiaomi taoyao
>      compatible
>    power: supply: qcom_battmgr: add Xiaomi taoyao support
>    arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific
>      pmic-glink compatible
> 
>   .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
>   .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    |  2 +-
>   drivers/power/supply/qcom_battmgr.c           | 86 ++++++++++++++++++-
>   3 files changed, 84 insertions(+), 5 deletions(-)
> 

Hello Bjorn, Konrad,

A friendly ping on the remaining patch. The binding and driver were
applied to the power-supply tree on Nov 9.

-- 
Best regards,
Stanislav

