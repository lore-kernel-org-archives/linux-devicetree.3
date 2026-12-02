Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213075;
	b=X9HjogJR+Rcj7kVCy+5vTmPumDUZLMreGvGM2q1c0wINk6OgS+wiinXpo2SVoQ9Lw7+9
	 QCW5AS1KE2Jqd9BRAXUjepENkhXIXzRUwtwuUdWVgg4hnsd6KEXg/hlm29yZqaDn6ipkg
	 rik5Ny7B0bh1z3t6XPhjyv9ded/a+2zpzpv05tPB1lwIebY4W0GNaYfB8BZcHb8H9IcPC
	 TGI156pZz/Cah0Fv4UHEO7biv5VPAWpigG9CClJiYWTz3ApcSE95qRWmTvHXuRLlVl6DB
	 K5PClINH/4RnuJMTFmgi+Xprhh2U9ri845ly9KnZ5m6RL9BH1VnESJvokd3Dt3oov6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
	b=H/nA3tYECmzGugda1vcs1hQy/DGTVXW6pgdSg2wn/x/XDCOJskdS9R+1PnZty7QWaY6O
	 hYsfWE7IMwjAzs5wEAXlEFbU3zE6ixj34U9JFIXYhF+/WYE5/7k9HrD3usYz1z+w/LBHk
	 x34Qa08qdn/LOfkSEY1w6u623G8z/dH+lKP3wirkaORvYDuyPbOnrtPz0OOglgcc6Ccv7
	 gMlQ9QcAYXFZUOdXmZQzHWeoU6T9VtCs0G6O4or5dXnAidItSPXjnkOZNTn0zJgguaC17
	 NHgAaQxVcQIZmjxuy9B7VaX5wcBYhrYkzfQyPwD41X86LVwCPiENUof6WmqIjiNN9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985DE606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrB6yvYX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51bf011392so954183066b.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213073; x=1796817873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=NrB6yvYXiwOUaJmclIpZvsYoiH8x+u698owbqR68RYp2tw41VvNXB23wFyCOIfvCaS
         jC/NznutUHEGYf8ZZOEMyyQiCAKS6ke+OM2tyQp6yqiluryyUgMRbznXgBLdpjK+sHwG
         oKGK6Bgr4XRLEFgxXsOICC5KGW7u6rx/iLXwdrZYkMkkY8PhVHqXklK5dOWo8vqJCN/c
         Vq72ZFm4IAwbV1F/GZyja9Dbq+SfxQ/zHAmtX8imuHjHqwyHFS7AkEszzkyeMi2gfYxD
         AWDCDUhmamjKl4p8ciZk3QvXngNjb3GAVxD5iCuQYYq/jXqvDnDpopdUbssvJ7KA8UeB
         WDAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213073; x=1796817873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpBifcBWludrpwpfH6HJ31FF3niiNLp2/1tWRo02fF0=;
        b=woA73jJJwYuUWb72ZaDNZhuglhta531W557kWtL8LjCCZyzRbi8aqdeTiif7h2mTUI
         oXSxMQdV4uIoC17mC4o66tnZCOXoywj3pkKvPRY9ULeHUJZpY4mm9uTgRolXR3UAwEh5
         mAQ6T9/oQNbd5tdVzpwjvAiQqmxFecnz+inxNyvPNvKI+dY1t+eBs6+KT1HpfyjETtzN
         +08WH8OFBSFLCcazI6Ad3jhuhADRvbzUT1x25Kh+9V8GrDniqyg5lvv+XNTY8evSI8bK
         LT1geR7O3H08EWbgRyg4gvYwtZFKKDGPoFn5h/sS2md3oAReWq6cflc1KngpqqZbHQyz
         sVsA==
X-Forwarded-Encrypted: i=1; AL+hErEjYJP9WcrycQBo9HsVAbF3LGnfYXa0uHfPiiQdQPv8mHKkwOOW0XZ5JoNtYuhMfYos0XZpdCTwtaXr@vger.kernel.org
X-Gm-Message-State: APuU4Z8aAwoYvQ8B1s7j91KBYG2GYaByRjfRpkYUxRlZ0ljy1pSSAI59
	bsdYp0eMgjatDc0S+8iFZTQwDHcnDptTgVY0FgxMza5z9adBbf0Zn5oDKuDamEb4
X-Gm-Gg: AZFdTZeBuCkI6j2T5sPWRtiP66ANoLz9vnIOAAs5/rX+g239sTD86zj5pDu6jc6875N
	1mOtz8rTOyN9ARerCaEjxO/kwSu4Tl9bUc9y9h+fCW8tplVSP4JGKDHoknTNcbYfR68AJ6qCWfA
	Rcu0jEpRmnXcHQXfVrq6HNPCG1N4s/58Zj+f5avnPebgci/tSU0aTUL3l/wAAYLE+MuXdnkEtl7
	o9CA6Y9j9vEpI79HuZ5sgrtkkEClA9Dgig+LuJh8JusaVE8Ta4KEe25vMEbwCMPH06pgdwBSK2e
	qd6xqpe3BzdYRNhLb5NVGy4sEfRqsVa+scBobaVqZmvnuv8cUazbjYi6i4zNq0IJ+q/fD+89qcf
	yRU3XWhLkYKd2EKjuM5xocs91eM0SUVhRWYA31FjqKN6SAkqJlvovYFZlFYdb5xVmzDj7oLJeFF
	0DlUXo51gXt5pbMGN8bjU6Na4U5JLVCX7bB1sBMVSosE2PriD1L5rRBKNGtSY8aq60MT6v7+6aA
	TBi2k7db7rm4hZbYFeOqir9OQPJoxwHWMnNke3e+yF3FqL5I+S7KyKB3YBe85ik951WGq4xKaW/
	Un2YuZSmhySvEH4Frp0jlA7qUetjKxyCoBj1phJ1PdVbXqTipFI=
X-Received: by 2002:a17:907:c612:20b0:c51:2583:78b9 with SMTP id a640c23a62f3a-c513ab477e2mr2320139366b.34.1796213072770;
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1330896666b.53.2026.12.02.04.04.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:04:32 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Date: Wed, 2 Dec 2026 14:04:31 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 13:01, Konrad Dybcio wrote:
> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>> gauge.
>>

[---snip---]

>> +&battery {
>> +	charge-full-design-microamp-hours = <4500000>;
> 
> This binding:
> 
> Documentation/devicetree/bindings/power/supply/battery.yaml
> 
> accepts a million properties. Does your downstream tree give you
> data for any of them?
> 
> Konrad

Hello Konrad,

Samsung has its own bindings for describing battery which are different
from batterydata:
https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
trickle-charge-current-microamp can be taken from
battery,low_temp_topoff and constant-charge-current-max-microamp from
battery,max_charging_current.
There are probably more, but I'm not sure.

Respectfully,
Erikas Bitovtas
