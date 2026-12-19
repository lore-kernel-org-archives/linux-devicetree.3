Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711602;
	b=lfRrHQ82NK2aQHnf3H6p2D5eB+pDmdgfyztpm/64hoJGsZPfmVTLfgrZI/Ly2e+ZHnit
	 FRjjeTzMFotyTZiw1m4w54Cux+oEj64ZmOruWZQb+oSp72awdeR2ETM9rGmptjCiXKaUd
	 cpon+7RWf2ctemjMX0FuJMPyBHPaVX3d8YArSXA6xYd6xhCJFJLMkhdiEbmB+pN7uLt54
	 9z7LXYe1XupsveqyGzeqTI3wOf8pGzm4SUdrqYLTnMH2VZZPSWKMMsTDulAW64P2O3YRD
	 I4aFp3S9lyGMMQWVIx1RMhMig8pGxDyMbtJMOCvE+IaAO7hDdJ65M+y5V2TzdhAuclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
	b=LSEWn0adm29UZMB8yjFt37V2/or5QpT3UoDiwJyJOHG1bvTrDwYF0e+ngzTTPimZbNr4
	 DI8PffGoHU4z4BpjnveDMfg1TlfCIbPJLF1iooj/jOlrDaqP8DDzy5hu3dWB1fjG5HZmI
	 vui7mi8E/xxHDdXkxZ2Nu6U4+Q3afp3ZulG3fDcNoQOZxyHFQNvTSj0ADp9zm3YiIKmZQ
	 vL4c1y5fk6S28JufpkvcLZTbhJ7wxi4otu1KZr1BezoP9Aa8ndFOpyv9g4cD+RVJ9h7SD
	 jz86nxpMYelaLgszOYTXizbypmEFd6Ig6U7Q/2NHqr3ANkBgXOxPPLh/iRHPhG2fTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687DF606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c565ddad17so82087e87.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797711600; x=1798316400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=E+TqxcY0LUCGH7QxPGLVPjMP7CBsrbFzBbSHMRk5TZiwPdNLIsW4FGoAdd/oG1z7pF
         H3sE4mULqOolXTkLRv84SGmmVblNAxt+sZ2yjyHL2jp0Uf5qMNuZmRTg3xkPhw2CHoSc
         HvhEo4iidduYYQZ+JTF9D2pK3fiZiFR5EeFgpNNUTxFPdkNXZuEDl5M2fV/0+bAMhG+q
         149fnmqwu4Z0iF/DUKzLUKzPCU4eEBd9+sN89ntnETxJo/3NREneM+0pxHsH7gwsJ92y
         mj6NDVJ0/FMcPlFwrjO+h3mfBY2EVPsqYz5x4InNkfvL+Q+KzVxDZlfyfeCWArT3GPUn
         AtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711600; x=1798316400;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=mnwlPPRBm4GWpEhNodqz7ya+h4LSweQwl8udnU345gTAlsEdaWIKRSwDtdi/P/vzhz
         S9dSHBLMEWIzsHFoPybN+iGhBGg4MeqPdJJibk7cbGIUzQk7fn6fqEUFN6FbwHVHOBMO
         oEAnVxlC/GHrHEXnJ9f/Qa3wqE9inQnI8luKSYGHFttIrYQAOj783YaiEIN02LvYz6Fs
         1ctn3YQ2E8UmUmIRBqNbr5Xc9zsdMcdhQlSZ6lE6u1ifoJ/dYZK4h5Qm2q7p7n0PcLXU
         U1nmkkylToXy/Y8mVuk8pfMoMWMgugGcAy277SLVnM3vP49NAb9Ytuq3gKKNzGKJsdmR
         4HZg==
X-Forwarded-Encrypted: i=1; AL+hErGNoit3u6pECHpAZlm+l5S0FQfrYvB9Hx6WDpz//Z2D7AwfsiCrvKKtH4DfB8cIkn2NqMXCUZVxCUqq@vger.kernel.org
X-Gm-Message-State: AB4q+uHcHdljkdaR3N72Cl0ecp82qMbYMXcd84b4ALylgmI4jE85ayfB
	ZO7zowjeYL8QyOncDJmvcBF0a5Cclto9FaCkOgeYEMZiU2yniLjXJFB6FaLZlqALmZH/OE05ZvS
	H1Yxqhdc=
X-Gm-Gg: AZFdTZfJUN/v+fql6E9tTvj8SWE5lbwsyrLKXQ2iHq49dW5rYhWh5re4cqNtEVciCWK
	NvdqkmbJSii3SvZq7+g3hen2lqS2SmZx/eF1otmNno8EUvTZp+rqgNHlQbMzvgStMPif1ADXqYL
	9lPBetsGZ4ALajkrdDe9spol06Z+L+7wY/sDIn1KngnhyFty/Njc/8epFsNoU/ewAdAGXJ2kFIP
	JQ17LECAmOVoo5tnQwxuipvpb6SjtLGJul6NvIvo932soCO9o0XlMXTw6/bgM0hiydPTqjCmuOQ
	GDciXzZqpZ35qUrEfdB09fus60MF8Usev++qx63UQ3+sRXbGINeKtA1d7qAbL/kuF0HRkdsismt
	8D8dM1wB0Eg/ItTHYwbBF9Yd5xrgQH4W9+hHtrjjHhZCI0lGtL0t/LCYVvxqp1LC1nA85ral+xE
	NSrCzEbdOSWD6TDsWSONrp4NtnsWxMFzuJyw1n9k+jcKAPpgcY4pvH2hRQb5nHDBM8XZHcM98EK
	fi/ORB3C3y/lU7eiL9+Tjh+gsl1y1Hcv8ibdlqMbTmipYyDoMvNoUFfthuAgL4hj1MAgoTaiuxw
	wHm3iPZXuT2KuLkn+cClnL9oEEM/7v7g9H0t8D3PTdi0fMDIx+4OnD1aI7HcyJSowh0gAf6wCbU
	ZYskgi469yRf+emfe4AO1GlflkhtB
X-Received: by 2002:a05:6512:86dc:b0:5c5:834b:9044 with SMTP id 2adb3069b0e04-5c5834b9331mr455036e87.2.1797711599922;
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0922fsm533023e87.48.2026.12.19.12.19.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Message-ID: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Sat, 19 Dec 2026 22:19:44 +0200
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:16, Tyler Baker wrote:
> On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> 
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 
>> +&cci0_i2c1 {
>> +	camera@10 {
> 
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 
> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> 
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?
> 

This is a well known problem, the working solutions has been already
presented with no further progress or discussion:

https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
camera clock controller.

-- 
Best wishes,
Vladimir
