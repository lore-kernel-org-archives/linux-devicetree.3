Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313776;
	b=HbjQ6k4lsb5fviLrbXbqhcEpWMnwUylgY9N8eKkyd+aQw36mX40VJS+jxZf5lFv3DYuW
	 GGhtKNPfiyyoXpCS8vGCTy3RF2IwUvVDOhMaVkPmMT8rKgyJdB8tiJ4+8D1vAZwnWAajC
	 yd+aLw3F7jqPyZh+Q0bx+hmB3zBgLxEEdHCXp/wEfrs6wYctndfXjF7eOA/lu5xkTBlXt
	 oPnT5/ianALJ/Md1bEusFDo0M+5bspxzAJfLK6CcGSPwCAEVbbzZXegFxyfy0lk9IrLhb
	 4bEAst9N4EZJzYo3y+5JqHmwhFRGaQXy1eOIZ0OSmxVCtrTZ0aH9IMt92WLDSLtQsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
	b=b1lttwqPJwD408xe4XBemswvUPEI1/ZUCOJyKMhgUy+W2yXPAny6CHQZ0Ygf2qrpEzXm
	 rOe1pY7DOyLhFgXtH9pHHmZz9CVpb1Is93zwALwmNy8pCzPv8FqC9KxeeCUCC+7/bfAyW
	 1cyssrG42CZ3C+TOFnkzqQKdZ76nQ502APsJO/JSlhdFbRYfB3rA4/ekvGWPdgDy1ix2m
	 c0usaJ0W2NaKnz8HfqmZrhfC7cSvw/mnwPvMDlwqxiylLIux4hDsEOkKDlX/BT2bafrGr
	 qMc4XKbXFUiqRiRiG2+OdZABstZP+CxH4f9XzOKJy/i3mdzebjZXilxBq/kA81lKeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeTjHvBW;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9218D606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9218D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeTjHvBW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0481b35c9so2692005ad.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313775; x=1797918575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=xeTjHvBWA8Rpra7ZYTCvzHSHaqaT3Mx40PEjfLdZHKcMoHzdlEGYdoRE0TuPohJpc5
         6UEaxwS0Buu3gzuJO5aBR6YxFFLTqoKskof6sJFs5uqIZhU3XTvobHKdmmox93uWxkZc
         dPqd2LUTV9iaYYIECnf1JI4eFVPfuZI1JviCY0CxDhEYpZ4Tsx4unSmPzUDgZnLM0UQn
         XAPeELf3wZIYFhY8RuB6rzkbELcU1DMD0y3iFKmxL8LM46BFBfDnE3kRXA+2O/nxeNwx
         VQM6JB8Lo1ZZhHuspuYVsPbz1WumH2xjZIwvBsrBGpou3RDdpwMrTmbBXGYccP7t5e1X
         9zTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313775; x=1797918575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=SvTyg2CGmM17YO3bNYo2TZq9+1RfBEnV6UPnREHEBidfaDBaN0JPOVcM5q3wHir2vz
         HPcF109+36EQq7PStXN1N/kwsRn4DvUETzVnsZlDoyssZPJaZsYo63Ozcfl0ib/3Hb3D
         +Ld0816WATiIPA7A5W/wiLhA6yEQshLUD5gkVFTMq3/clOoJ00HfFpX0CIOhkh7RPg7T
         QH9lbQYO3UTasG5RX+T4E6Ykvs4UGQRWcPrX7aNa1gTnvFbtd70pfamOX5HUuG3XqCzD
         o1MJ22dXkdscexV0T51Y9itz85bGxCeNTMkClCD2yh0M3pgQg+nfId/WGGk7wyE5YDj5
         8DgQ==
X-Forwarded-Encrypted: i=1; AL+hErHm6QlVK7kZU8ARPnSVDrwapdPElSvjOb6o/A0YkWogKUfzl8YGHq8iA0hlI+q4lThBAeIelNw7lmYs@vger.kernel.org
X-Gm-Message-State: AB4q+uEjz4EAcg6tFGC2E4pqpKywGMM5OfffbnY9yk5sCp3GbqnvU4yx
	0r+DOJJg7+f73MKY1JxJZmDL7BeyWTOMiRTRfGY1C0fToVM9vcwGeQzujUbVLQ==
X-Gm-Gg: AZFdTZdrKIxYUGD2znOVcuR3mrtTtNshtG/+kz/eRAxMl4euU9Fwim6MOj3ysvhirhY
	YnbLrtBngCiXhuk7SGqVFyDkDD2UXOQUCX6j8BxP1sI2hbWIOgVib+CvQRdNwkb6LF0bZggkUJ9
	TVXj4HjJsaeRb/j4W0j8A0saLNd3IwtvRPqdx2VVzZjn5VX2Rq1dx/u1BYzxkUoJ3jkANZykdtL
	VwPnU5b4E0Bwf0YTmtZuBl6qSyvY4HIjjVtDpMh0BKMd1RB0lEuphPh/pa65r8XpCvEGcOoe9Dl
	Jb9KniLTeXJSQLNdj8D0s5PDHSj6jc7DAEFH+YoWk1+IDWfSvAittP2UnwDDXMNS8zyZn2yHSQL
	D71OS8iN1Q8GYnTI4Ld49LEnqwwR1gVwR5tVmRpxhvIfaShM7Gh1xNLh1auyGCEfcHd3SzACuJU
	3PkGXes22buvQtYdypUAh94/iQpNxMQ9UYpuUCpUJZvgh77jPxpFBx11nFMK72QxS+xrsZzL7Ye
	LTSxJA1NGVYzZZ1YeqVKGtsfsXz74uJ9Y/0MWWe1yJZoH4PUVtvdQf4XV9wM0fOoRgkWusly7lg
	SAxIpgg7fY1DhF+HaE/jFWX1nghSgeOecVftVGWa/FL2I4IGD4eREHTSXd4EN5FrG0kE4Ad6WLZ
	JF1rH5NVSoCahhguO8EoljBYMbmWHHJw=
X-Received: by 2002:a17:903:2b04:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f5047b977dmr7823435ad.64.1797313774836;
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ce8f6esm6623755ad.68.2026.12.14.21.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Message-ID: <3b4d3edb-c57f-4ac0-a4ca-76e163b05fbe@gmail.com>
Date: Tue, 15 Dec 2026 13:49:29 +0800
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
Subject: Re: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> The clock-output-names property is not useful since there is only one
> output clock, and the naming of that clock would already be clock-hxt
> after the node name if we were not providing that property (so very
> similar). Just drop it.
>
> Clean this name so that both HXT and LXT are defined in a similar
> fashion (since from a description point of view they are identical).
>
> Another solution could have been to rename it "hxt", which would have
> been more aligned with the other clock names. Sashiko complained that
> this could break DT compatibility with an -EEXIST error because of
> the colliding names.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
>   2 files changed, 2 deletions(-)

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang

