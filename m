Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908528;
	b=VwOiwrbr9RQAx94DMOh4XTQXoFwcsFUYaoaHGun1bQURXVsD4wuQjuurumxCQVSx3PWu
	 w7f+c6CYZEzRr2klOrktbKS/5A/q6n+7L9sGfbM9D50p5a+85/ZCKo8NHvcv9upodqQIl
	 PIBrRYq8ng1Pva6vGVlRy9XTBAsBz8/BGD6+L25sEEqLGVWfN+ayz7bnL7lN4csqZQceP
	 OtmQa7j/7ZZtSz4zdl5ngocSnGP3FQNj60JuAm8sgbVEJq2pGqDWiNBGLmvyo65PlWUDp
	 nKuKTIws6ccx6PIbGFMWgwkxLqWck7DcifYzsWiCnQtTssTM5jSDSDjYYfgQwQnNK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
	b=PL44oUKFEGlQ8Z56y9LCm+gOG0BEcA9Kgda2EfaID3XfVc882NRogaUhNT+bpNDkwLmF
	 1LdEFBscUFpNohkNJNGmC7lWSke6/RLDTApAsr6HiU6K+BhdQ5/WW0RvV4c1+vvLgdBZ8
	 sbyF5zI90OT4YPfjPBtILYnjNqumoAkJgkfXACRMTolcxoqMfmL4n1hbTZoHferXwvj0K
	 wXW60SGGzgTv102vnmJVOHRm+V1uN8bcPnlhe6JThbth10MeoqNrdZGPgls7ioxVJP2xS
	 HZYrgZemogB3rC9KearisT/wQlhlzoWqB3dZRvNNEwZPGPB9Vxy3lJVaafrdX2ERU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EA6606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-953020da262so35833385a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 19:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797908527; x=1798513327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=fVyJhImy8boMIQLkP3Leq/UiChmq25zdB+sC9y//lYMKA6uGdIWtR7AdmVprqQgyJP
         WiOk+sJOBbgeKkM8gsS+ei1rXTZDRRLDnOl/+LrSLHbwDdTuNa0GxdaF3Bzfwczt99vi
         aVbD2ACo9JwYHhR9OX2FSS5HU3XnigvZKjucHAI+SXSS3YffKfJmK9hpjG/GWMdhwAK7
         5JgGobOFUCL6ilwpYUMN+oXdL1A6D98CvMUPPhB/jxoLodCP+gmSc3/0CAA9Qqaew025
         S27RJOOzG4kjRI5cxDFDEDWIrsHjiWJWiWrXQJtqlCCMFU+OCoXjD9g6SwTzc8oY81uL
         qHBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908527; x=1798513327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=QuKkelF0Pr+23045LBHbwN6PY8LpJgolDcQi0HKKWKcQjct0TDgh0aNo2K8xzamVfe
         6/yHOicgxI3sE6xf3tgSGLx3q8SwH+J2Sen8DAgL2Fj4ZrwgETkBFZ+QBNoCUV7kFZOb
         ciddkyCq/v730qKvRVCwTg10c97d/DxuTgudmKMld9fxDAozOqe4doFoYZWdF1LoeZ/R
         VU2zziZvnsZ0RkH6KQp65rSRXTqEO9oUS3yfRi9OjEUlFlWe2f4N/CNJBPLi1Ugtz3Eh
         Cb1StkbgqGGLEDMB75W6fUaBiR/uzX6T/DdHY64Fco7SBUbBX4xQRA9YY5d53dw5aQ6R
         xlMg==
X-Forwarded-Encrypted: i=1; AL+hErHdNMTnfOTxqCLHHW/e8SclP5At7St8V6nJ1GhzuhLWFztDD+ykkpFOUZQhlbjXZwl7ESntBYo+bwWv@vger.kernel.org
X-Gm-Message-State: AB4q+uFz3bJ4srgjQIWD+htbcJPzPqLHLrpmaHVksikXghURft+9ZRpl
	XDylhVdEvD1DZpJUuKezHFAd+E3TZ7Nj4VkbtJMCukqB1jbQXzQwQ17f
X-Gm-Gg: AZFdTZfb4AjHfaJ6UfY6r10a3dxFVuFpD/aexblxoHDUAlyOUS5JkM5GiATLHVezs3x
	hP0enfue+2SpXdvZ7x9+7K0xIIMfcRIqVclt/7I/Qe5cYLOVohtFI9JwrPDNjBedVzFFL/jQGBO
	lB1yRIca+vp4IoH1Q1XCShjqhNCIRyRwiE7de9rVteob6EVO8RZvK4FwJHS37WqOaVH8Fyg0G2k
	Jv6mDYMD7cBTwvl3gXEfqMOY4mcDMZDNG51Y6rGcddsdK4xohg0sdh41gu06f3/36vaYiCgbLjF
	WHxqGxmOX278KIcRakNVt+ufGj9rPyzt/deggSym18EI82Mua1kKo53v1x/u4Q//LuQYKiTDkZo
	AdBWfLWlGOx3pwx/FhfZH4csIlWqvyKR742WBYDd9PzQG6+PzJPYJSgR+lb3VKcFth0JaiVntbL
	usVWRNw6Ea09/NYac1ZhVTDfPObxicC3BdqD/AjwNWkEHqgLzje5m8ybK1K1+xBfV/IK//dUIdf
	NTUmYd/XU9VB0rmfTzypGdAoiRSZh/fOujwlbIPsyNbILNJKNmllkfPMX6llB1oELljwnvBksj1
	4voDwtk8pPjMyxGmoAH9GvkRy8fhZQYQK6UcRH/g7wI574vQopubOkf+8T90rIaz/9p4wkNefJb
	F2cpkc3X2vId0Fjn4qlRbEwDTmInRJQ/rzEOTuWtjjI7PfSzwoFY21KIhe1AQCzdZ/hGlnF/Mcg
	==
X-Received: by 2002:a05:620a:7301:20b0:94a:10ce:64b4 with SMTP id af79cd13be357-95627c1ed59mr77162885a.7.1797908526599;
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm29502016d6.23.2026.12.21.19.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Message-ID: <c76f866e-aae3-4e17-900b-528ae0cccf19@gmail.com>
Date: Mon, 21 Dec 2026 22:02:05 -0500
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and
 OLED)
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Dale Whinham <daleyo@gmail.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
 <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>
 <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 5:23 AM, Krzysztof Kozlowski wrote:
> On Mon, Dec 07, 2026 at 08:33:01PM -0500, Haipeng Lin wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> new file mode 100644
>> index 000000000000..dd34e7abf320
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> @@ -0,0 +1,13 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
>> + */
>> +
>> +#include "x1e80100-microsoft-denali-oled.dts"
>> +#include "x1-microsoft-denali-5g.dtsi"
> 
> I don't think this is manageable - final DTS is consisting of completely
> three independent paths: SoC DTSI, Denali DTSI and now this Denali 5G
> DTSI. This should be still maximum two, especially that "Denali 5G" is
> not a separate component, which would justify mapping hardware to DTSI.
> 
> Best regards,
> Krzysztof

Thank you for your feedback. v2 drops the x1-microsoft-denali-5g.dtsi
and instead the modem regulator, pcie5 supplies, and pins are now
described in x1-microsoft-denali.dtsi with status = "disabled";
(for vreg_wwan explicitly in the denali dtsi, others inherited from SoC)
and only enable in the 5G board files.

Link to v2: 
https://lore.kernel.org/lkml/20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com

Best,
Haipeng
