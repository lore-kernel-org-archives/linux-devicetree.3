Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991900;
	b=fwGZtrJAmLQC/FQQ+DfBtbFRFBpbGzRwhr6TwaRVDBjOWUk1v8paowlkUoY7hOwuV1Km
	 huq2WX2AV+CcjkRQ0LQsMy0kM+clsHHQKebR2kaw/rfGNoiKQx9fdXWgaKJSGSuxpXozb
	 BTtyMVQ1TgPWqa+souHYg5ztop50sl/yQ5xNcucNxnXsCHrMENabuMCtKB0AAA34HHrQn
	 6OPYRmMEkyYanGttQYPXgDI1tfZjPcAlrMvXRsyC5PDcPKSmy+W9EGuWS3P1ee/AfcXMG
	 M4qpsciQWaBrgtmw4lrBSqANK1dRAZDXD0GgNboVzuUdMo0Yg/4O5TIVPNYnLOo92AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
	b=3evWa/Z/OO9T1v1Vr7eV+vdYVJ79DRcC9Y0BeK7y4Sd2sXJUCrEFWqOC04Wk6fI7MkJ9
	 5G7wFp5V9MO5VGFsFd3Izc/kaMidc7mzJ7/ESppX5puCZci1dAqeSsGFCblxebIFO6DSO
	 RZ/+Yp8zULAVnBQ1uJfBpCJLPAGe+JgltXG8c28HDY5LJv9cR/CGsMGVigFUawcJRrjAx
	 /9lD3V+RxCJRafmsHn1X2neNQlZApIoZos5UdThUYNkRKgx4Hp+FJ2bHk+qwlzywEzGFX
	 /I9GwmgwuuhEfZdvPUZFg6evuvsvBKeLWWrJRy96KqGgvtuJszc1jMvZKGAKc+W7dmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E35606A336
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E35606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsHGHBI0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso4637725ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991899; x=1797596699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=FsHGHBI08yxwMfQVRtU0tWTPs3aukQNfRu89F+pBuiPbPRcJsixqXaBZCuvyrvmf2Q
         46uArxexjX3GO/fjQdR/HyCqBO31Mggn52P3hGkoDr4PlPoelAdZePYWDdRWMhgrWLe8
         jeW5JnfsTZ981N78tFt3V2vIdhE/x6r9uABui+TrhZKF3/brrWcA9jACmnDdXNK8c3W0
         tMsLe3FZ4iTzvMdWbNQiY2DtVvoA78pz8QKL31K5BYaPWuX5G/NEuHkEicHoEAccYhnD
         ZOsSd2VCIS6u95SfHX3STSiyxu7Udz+GGVGLMMClfEHb9QsSdaHfa1oB9w/sFQrK5yXH
         dexg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991899; x=1797596699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfZMJcMJR4ZsZoBID8U12rIJVO91yq1WTXEXPRc6E7k=;
        b=H9G0in3kNgADUSOig8eKAS8SeFJdYehId7/fl/U6PmzFtX2RgbfxpYWK5ZaA9kaxox
         1uWlaEZ/g/Suq9y5rvJFTyMhFPCYiEB2xa23eogHeazU9T42rD3L6OFPcFI6rsDd1DlF
         ICNFg/+lVJuSDcbMTsKXeSd8wc+RbAjcey3xweEgfmQCIfNg+YgmxBkfRi0sEjSFEIys
         gujBpjT84RGcaN7fh+R0L9/rCBvjh1IJSnXCiqy/yddKXVL+TdDFlY0tWQ9rUwxQc5Kd
         6Bcka9gZjUNcKfemn0WktmGhkuMsXCfSWw3W+WZo8MFD02LVi3OJ1EukNvhLcmujvibi
         TJaQ==
X-Forwarded-Encrypted: i=1; AL+hErFBIkUoRXWFoMFKrLvbFuYtexzPOQI2Jq1g4+mfbcWs5oNQCWIB9gas7md9v8WVgzROmPPd9CcYHnEj@vger.kernel.org
X-Gm-Message-State: AB4q+uH24PRhyyZ8BHRe3qr8+wlY2XLy04SksGIDweKr/64WFH7xg9w5
	qv8hBAIhl+BCcgmYKmanfL5yZekOJ0AX1560Qi3X/nVt7Fe2ZZPp51U=
X-Gm-Gg: AZFdTZdJzpvt+rLX84Q4s1HGdIZKQBW8OOgfSbrKI6JMBrguLE0tqKeJggR/sG+jybY
	RvFkWEf9woAS6DWZUJoS27DCdF3D5vy+bdgcyBuYDdtu/v/Lb529FUREqmIymuDNxs3ks3g32/w
	d3p1fpOlrtzQi6/IMRtLksJPdYyxf07ywn/VGexTPMCBx9qKb8VsJXeJqTwUv0oMDHSbevGoLdB
	eoAnrINdGrrH94eZ8aKOmbcI6eblZdQWxhCqYQFgjkl9ux8l+qUNhnvrviAbe20r9t0bHDNX37I
	WmBnx0v+jAZGVyGzNf93qGEuwyecOonmPTIpn4gOPnBT4/LW2tSI2S8hkRV3dtGKahiCc96LSap
	eUUBuc7v/aGajCOcCjvPVBjnydLS/yO5VAUAN1XX9YP6GjjMenGF4JrSvcLhZF3gp3xWBjcLs7a
	2l5iMREUdD5ERaD9A/x/W/SVGWyHRqi/xVlo9pv9nUJlAgIvzxO52w3/NcukArtn+MCgzAfNMqg
	1sv/5SEgy3vEGxpcwVoVdgXfT3d1WXeHjogXyMuYN/M7czH34/KORfLXzARhGKhXqXpfDPoQNfP
	w3EeTVOetecOY3Ks0C8LbMM7CFOR/FMJVAqKIBfGs231uZoGwB5BZn8Ex9Cqp6l08SaKlNVinQ=
	=
X-Received: by 2002:a17:902:cf4a:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f47b59a51dmr26214375ad.8.1796991899164;
        Fri, 11 Dec 2026 04:24:59 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm16951095ad.52.2026.12.11.04.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:24:55 -0800 (PST)
Message-ID: <5ffd38f2-b249-4597-a3fa-74c3c4c33639@gmail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0530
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
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis
 MLX90393
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: andy@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dlechner@baylibre.com, jic23@kernel.org, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, u.kleine-koenig@baylibre.com
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
 <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261209150958.21237-1-yadavxashutosh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09-12-2026 08:39 pm, Ashutosh Yadav wrote:
> Hi Nikhil,
>
> I am interested in working on support for the MLX90393. Could you please
> share the current status of this series? Is a newer revision planned, or
> has it already been queued for merging?

Hi Ashutosh,

Thanks for your interest in the driver.

I was away for a while, but I'm resuming work on the series now. The core
and I2C support are nearly complete. What remains is addressing the
review comments on the last revision, and I plan to post the next one
soon.

>
> If you are no longer working on it, I would be happy to continue the
> series and address the remaining review comments. After the core and I2C
> support are settled, I am also interested in adding SPI support as a
> separate follow-up series.
>
> Thanks,
> Ashutosh Yadav

SPI support is also almost done on my side, and I'll be sending those
patches soon as well, so please don't start on that.

There are other features still pending that you'd be welcome to take on
once the core driver is merged, for example:

- Buffer and trigger support
- Interrupt support
- Event support
- Power management
- Calibration support

Let me know which of these interests you, so we don't duplicate work.

Thanks again for offering to help.

Best regards,
Nikhil


