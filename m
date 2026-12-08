Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770033;
	b=xd4gZF8L4B85EkjgxmqQ/7P2jsjkifrPpWuxw/NbdMl4w2OK/jtcm0d8zykRulqOg06Q
	 PoHsT1IDhCCo/lKbWYLzLU5IBbz6yboQdcRtQi4VeOiwLBpNPWApqdP6QkkwtjK+4m+B9
	 6CMrDF+MFcOqZpCBHgen1lETf6z+2ltfhzkfrPrgn+EH9bBvhYpda8wRI9gyIU3wujsYV
	 nRZl7yhK/4OE4RVJOtGJ7u/+DCg4THAoEYU8NDHOrpBqL1EPOhIR/TOieG1Cr+qanSK8r
	 FjjADYqT5RsDOdmCrV75mnBg6SdfsLlWA9pMNCNVgRLCaDn+yLLXs3FlVzUQbZF6WAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
	b=pcLTPUJtfNOtZdDtOxKKAub8O54nIBAIyR4Bpxu8yzF3gnsCeKJWlttZlqiOXlRubqv6
	 hgkGlLJ26TukwSk4e+ko+qlWaa6VHWqYUKXZCsuVTsGmNZxEbldkzYWt1yfUZrY3l0HJe
	 Z0o/X69WQm9REicWvuk7Gb34dEk9pSANRXG4Y6+YuSVKx+CoCx7mOhO2hbJtKll7hEjFq
	 /MzAOqFyGOoh01y/vaEtuz5wuE26OVkmloSh1t5bGa4wnW00QBRIyoJku+r4TEvGfDtNY
	 7anTYcqMtxy03f9/xAN/U00NswPzHKuvV2WFh0NQUor0SmY/GPj33knnOpzSjjJbVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="SyD6H/6b";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1102D606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1102D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SyD6H/6b
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so203001fa.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 14:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796770031; x=1797374831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=SyD6H/6b3M12dkmXR+J4dIy+EdSnC78Ocq+wGshj/PaLjFc3dEpp9TpYeHhUjjs2ro
         3awoXcqrJggqqOqtcnEfngyo9bN+N+b5yUeysmkE89ltYHPSW+s3uBTxKKtzKKS5WENH
         XFCXXt7sa2ukPun8AbGMQ5X73NzfFditoVdVIQGkEijTToXrjflzc2/L3nY53CAor4ja
         VwAOrvE6mUZNBUKno/c50Aoja1vWIFsKaENMKkFjXh80PxHSBd2Yg8tI9iti+02mrLhc
         9iDnDES9ZbfN5ZRBDQx3lJea5EfuK8tBDKjBnIzE173Q70rp6fV/NNGBFjRQRGPzKHHo
         igjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770031; x=1797374831;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=dhZxsvnP6DlSoNqteQb926n1XLoq7ZRolrcgLIQRVUe6l/RXBk89mtWDuaL5+M/8dr
         47Ii53Pyl7Z8w2r5QoPMOnWaiHraoD5zYwr3sXp67xPUMH1YOuOMGZPqGQJ7iDzifXgb
         eQXSxeKRhAq4KIhCRlsRamv79OT1J1HOaP4jh/W16Bw5Rmcso/Hp7FgFl8o6ntNkk5MK
         MrHajAH4jWl3QWG2DEttTDc5MbjNqB7rHX6chIRhsNAs/+4P61O+ZTRUbbGL+o4QQUC/
         1lRW2mjTuPIpxGXc03/260kdBcZx0zdkKfDG4CAXG39bbG3iFM49zt9LtVPHlt8+U7Qr
         2n5Q==
X-Forwarded-Encrypted: i=1; AL+hErFeeGStTUQfMnrTpTFcZ5FAOjbP/8pFGGF8LaNwYjxdkTnwrhdqGSRWTFz+KAfsuKRV0zR8xRjQYk4f@vger.kernel.org
X-Gm-Message-State: AB4q+uGitLWn5Zy2n2AtWPL+BiSqaMeRJbqZiZjVHOvnHAeI+ShXufKi
	KISU+r4M3SXU8RreseyrIcuIeJdH25JWCUYWhw3akn7zddbP2okRKpyRK5llF6zRy0o=
X-Gm-Gg: AZFdTZcTuQKPoI+7GRJ92aqcQxrqFXCW9YCbIGdfePmwUmCpd9vvPOXvoQwVhdbVHxs
	sIK+2TZ22KO9S3756e62RIdFuR6GzH42UP1f1cg9CUfkfS2v9rnE/lz92N9iEIjsOMEY/G6/kj/
	Z9xWmh25kW+1A5Ht3QuLHlx2vE33C8Lby8kom21BiGB+ZQhKBMvtBRfkFZ6qC7RBdbrNVRetbrU
	UjTn1CRB1Vu1xTXzJ7h16GC0PueMoHGMGBCd3tCxRLDU+Nu7YfqXUiwcC5WSLlH39ysaFn4aQn2
	i6J/Zi76LOrhDB//Vp5zhFvzY9C8muNxQIObK8s31bzB50CXUp00z4UaQQUQKLl5Jc1R2iO1821
	UMSRwRX/yrr09fpd/kZ2OBRFNpDkYR9449uhN0yy8roqxVaXl6lo9SkIdnv94eqIJUw9TNeWM1H
	kqkbh+L/l1xE8fXILDY1VhTih7Vf/9EuQPymZNG1xnI86FmGgT2rofvkJFOmPFDniU6Dj3hwmxX
	qp7ZYuzsKhlvedwAbKop1Nxu67Ci8TwMrGNHLdhSlUVnwZKIzOunPNBZE4zFUWZ10inZABESqs3
	ojxy4YLpZgM3H7eo54orq7Z0OU7ai/80AjWAT4nQDqNHwJ2QiClwlV10XjRGF+SIfgAbhO9zohX
	+xoDA8Q==
X-Received: by 2002:a05:651c:c08c:10b0:3b0:3c4c:4808 with SMTP id 38308e7fff4ca-3b0447ec69fmr1475181fa.2.1796770031238;
        Tue, 08 Dec 2026 14:47:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743736sm952631fa.2.2026.12.08.14.47.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:47:10 -0800 (PST)
Message-ID: <393df700-9db7-4d4c-9c9e-e79948becdb5@linaro.org>
Date: Wed, 9 Dec 2026 00:47:09 +0200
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
Subject: Re: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable IMX577 via CCI0 on Hamoa IoT EVK.
> 
> The Hamoa IoT EVK board does not include a camera sensor by default.
> Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
> Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
> clocked from MCLK1 and powered from the CAM1 3.3V supply.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
