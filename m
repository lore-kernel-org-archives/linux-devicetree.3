Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139817;
	b=twHgp2nzjp+jdFd7UEVm8lgf891LDdQ0MvFNyJQAzDAIBE6rphsTgyHK5HxzQ/FG2y6N
	 I5IgmOUtnrbmmlTuK0XnF5ZeZo2YuWNljC2Z9CoiQYzEMggKhLboKCLJNQuqFhxiN1B25
	 CL7ZQ/xYyZVN7+LzQ+tihkdhmF0e+DzuOdVMP/SZgY5D0JaZ/46toO0uE5nifCNuFM5E3
	 kL+1hUjjofSVY4LPy3z5vDSS/VW/IindlNXYvbWFh+5Wd+gTQeX4vUbV+tt+IG4TGhRxR
	 DIp4Ztn6sB13dmP/lj7finMYIwiqtiaiuGI3nQcjVukSsoukvyU3ZdrEqowlDnKrDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
	b=wYzMsRrsc+2ZN9PHPWi/wJtxQsFjRrQscSa3Mlhp+Y+cDZ4Jw3/1oJuq9l5Yc1YlX3Uu
	 ukDMLEmWywVIuA2F2xZ5d605ShsG9e086O0gUTVWYYV/uH+UyZSmV22L0/881L8S55VyT
	 CSNM7slvZff8fHQhUcKN6Nx4D+O9DIvu/WsapBDdWe730ps+A+FE2DMrUfczV+9tjHMzf
	 on+c7z9YsUlQkZ7Fyr4pQUPEBNeMx3NW8+Fhs+/S/ZVz8QibQqpqnOYpyD/kB7Lp1YhiE
	 djM0s62kHd01jgTcoFtVlkOJC/9apXNH78eHzlkq2BBtvOUpVKkEXQRuHY/+OwYnlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0dkcy8EE;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA38606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA38606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0dkcy8EE
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so7029292a12.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796139814; x=1796744614; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=0dkcy8EEM2U6jvhR282b61oLghO0DQEE9xFf0ADMvuU1D+Jh8F5aGmlNWD/xy4cgw5
         39XCy3FDBSZmUqLPObqg/aNUww5EB/8dYrGVUuMZDOYzyAy1HUbjb98m0h95bF3dzn4L
         ZH6UB/bfQPsjD7wuGE/9fkqkkEWmBxe0bR6jbpHX7UREul7h//s0i1kKzecYZAi9P32U
         dgwVMOwuFGF2Pb3zqxw0Bh/CLyMKQ2ASr1a4rmvssSagmstEifI4fIO6Qrfye9396CHf
         J7G2bNoLGTnQTVEAXtUsMR09jXu4U7lytkaAt2XbTS7KRLO92bw9MrkwduUYu05t/y4X
         VebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139814; x=1796744614;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=CMm+RxIWp1R4/NDh9Cez19cHoIBrF63WbV0D+3gSHXNneS3Mjgv6rNbNq0Fi40jv5C
         mK8Ioh0oEoVT01YhWrYRmIsOFrPS12rjLn6nTNwVEiys0kqFEO2P0mi+WiwzOgcfO6pU
         ApWt5ZwbIFS744H4faBoNO/mQW82s/uce1mUDjDe+HuFMfjEfzog4GOyorQ4w+l+yxi2
         Zk12msUq1RMXYOm1el/WhoDazMXP57woDncHfzFTwUSMUFy+h1z/UIknoP1wOqbA3TiD
         ItcsVyTLrMhksohDrmARz9czd7g3Oac9oRRnyMc53EOo+/yYtULEVbGGV0p+4z50wNA5
         N5dw==
X-Forwarded-Encrypted: i=1; AL+hErFTXnW67ITXB7gFapIAc7/fkkV8sf0154LJYpFyImaoyJOE9d/h9hv6ix6cB5eWiERlaLyUHV69NP5Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9rtMqEwmgTfSI39EQsz17/jr67nyJRqTGXZTQf3vhoGSWwQsyd
	RQJEtvb0lC3div7GOD+lecE3B3L1MvfxT9uW7YXmiFh/eSP8jhLMbg78+/ADwcoh30U=
X-Gm-Gg: AZFdTZee644aUW+p/JZej7Mzpjsl/BYmjdzZZJbvJBI7JnJMOUmnhegun6jvT0YGK83
	LoR5Mol+mmxqy8QU/KHYOTMmUgmmZqOv0/vLWMPXUrUIfWczeef+OUkj4+dL/wHKXuGT2P2qY7k
	5tAJYY57ddVfDw18CsenVnF1ldtipGuwyiu+7i7yf0J3iaIihRRN6LeebA4+RXs7jAr+99HL9Sh
	hqJLWMQRNZ9xDhCKN3Dv/+vfjfDKB3/4L1dpIOJQun0FE0X3pmDBOI93bUV9j7GIidCg3Y77HqE
	c1jNBy0/fSMMvQq1TSNqFmduomcKw+VhfePhciNPpFPglg8joxPl9lYYMFUfZo/c9ca3h80c93k
	jM2VGHm2suUIRpJNXcFEvir9PXIoY4ZgThOt0E4r/CTyNjTqFKLCFlpw3aLI3yViu43MQ97azsg
	JibkCz1nl0jVePbbAinxx2I7xGosRi2W/QJhDy0wyKhNACONqi95efsBpg1dcas4OsJ5fIoxlvE
	t/wDMKHdV1yl5g4ASeUzKftJ7WhPAbgMfFeP7s5fA20atK98CpeEtQwCRfW9K1eqXX2xHDCrTk7
	Uch4VvtrjRA1U1sF0kTuCn+MFkhGXX/rX/I/gRJ9YZkfdKhZl4jA9YnAOSZeQBmReqzY7l5Eyw=
	=
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr29249632a12.42.1796139814218;
        Tue, 01 Dec 2026 07:43:34 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb11ff543fsm8174694a12.2.2026.12.01.07.43.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:43:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:43:33 +0100
Message-Id: <DN9IFB18B5ST.PTF44W4P0SNA@fairphone.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>, "Lukasz Luba"
 <lukasz.luba@arm.com>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Laxman Dewangan" <ldewangan@nvidia.com>,
 "Bjorn Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Hans de Goede" <hansg@kernel.org>, "Jens Reidel"
 <adrian@mainlining.org>, "Casey Connolly" <casey.connolly@linaro.org>, "Val
 Packett" <val@packett.cool>, "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 2/5] dt-bindings: thermal: generic-adc: Document
 #io-channel-cells
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>, "Rob Herring" <robh@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-2-14d5d309ebfa@fairphone.com>
 <20261118164229.GA2892053-robh@kernel.org>
 <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>
In-Reply-To: <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>

Hi Rob,

On Thu Nov 19, 2026 at 10:13 AM CET, Luca Weiss wrote:
> On Wed Nov 18, 2026 at 5:42 PM CET, Rob Herring wrote:
>> On Tue, Nov 17, 2026 at 09:23:12AM +0100, Luca Weiss wrote:
>>> Document the property to allow using this sensor with io-channels.
>>>=20
>>> This means that the output of generic-adc-thermal can be used as an
>>> input into a different node.
>>>=20
>>> As a specific example, generic-adc-thermal takes in an ADC io-channel i=
n
>>> Volt, outputs temperature in degC, which can then be consumed by a fuel
>>> gauge driver to provide the battery temperature readings to user space.
>>
>> But this is already a thermal-sensor provider, why wouldn't the fuel=20
>> gauge use that provider?=20
>
> thermal-sensors =3D <&my_generic_adc_thermal>; could work, yes, but IIO i=
s
> way more flexible and can support the required use case very well.
>
> From what I can see no device binding (or Linux) uses thermal-sensors
> apart from thermal zones, so actually doing this for another device
> feels like re-inventing the wheel when IIO already exists.
>
> Please also see the cover letter from the RFC[0] under "1. Do not
> implement IIO device in generic-adc-thermal"
>
> [0] https://lore.kernel.org/linux-arm-msm/20251010-bat-temp-adc-v1-0-d51e=
c895dac6@fairphone.com/


Do you have any more feedback for this?

Regards
Luca
