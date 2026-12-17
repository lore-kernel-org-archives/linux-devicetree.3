Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490789;
	b=BY40KahhLGavZC4wJ1voaZgG3QimX/vAjvGbYqPme+YVwpCGdOdix2tfKPLODiukCHjh
	 L/LoHgyf98F59DBmwPcQBji3S4t+DNHNu0uiSsIVGn9IPaOrtjkQL4f92DdK+gDJUnhw1
	 j9cKqbdExhEvzYBCVzUwIiqIrYKbxxCCz7YZB25z1c4SHaF6J96A1IWeCCTu8mYcUzygK
	 fSdsxzLmd8mtIhw+cuIgn0FSOADOQTOJlNIBRxiLaeFTKhtYGHMIjexM7wR8Bomi47UOo
	 kuKzF0g/WAghdkgrYEU+UQg7ZbF17t9opwAdlZw6HQu/oBkkCHhzVJPYJNXTRDPvIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
	b=fInv2CcksSWQNDbwWCq/VEYude7RK9fDrWSd7dMYlb4QXi6F7Hpkg/VwZNo6NAVpOtCJ
	 Q3sVd7Z5ilFfIW4fFTKqkc3lNofR1b8ycYgTsHCCAblcMXVlWijI/U9lAqphQnNQ6x798
	 Ek6KTB75KiChuSVKuq4FQku3EdhH30by29WQXHtylsujyJ74a76y/4GNLSLEikh6WqRIk
	 O9FQLeoJyM1ldPcFygHeu9mnb8wW4Ynrt8M3sxwJ6r8cdt4QSBNirS4H43ok40z8SLztC
	 cMPZ+uxWElfdukvEuKV4scZSpZYpR8W2sLa/Zw67kR9s0q4c8140Y2udsYn0oKu4VPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA15606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20c3aaa5so39993185a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490788; x=1798095588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=kG4mw+dLdSfjfM31c299OonJ1KFgzZuZwHR0nG33AfDQ5HDAEvMkQqqDjOcBRav6Du
         WnsPvM7aWiTVQfFyLRE8mYVV7ZtsLz++Db64IKati8fa4jnTntAlHdAYIrMEu9h+R0ay
         B4UzC9sf4c6fSdFPCADk83CfnKPK6uYOXVWUH9bQ2aSAtH0oDS4u3rG+kwNuwvh7/+gp
         7CRWBYjw9MnkL+jGYq+zXC8m1QX7uGrblqT97YWB7Ujs9sTm49G2vRgOCaSEQMC/SmMk
         gBYhrbojl7QGXRGD5f0G7jlcAOfiYW1YpqODmSOrZFt7ipZ1mdyeV0oUe7pU4ZXiB2xW
         P4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490788; x=1798095588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=Eq5+RIskhXKErUvRJpiDFoBpSrd91hDeQ2w9wYei9Xi9LFBaAQoZB+TuNpvfNoV2M7
         TayAtFw5n3Nfoz8EIGMNsrII62PXmoJIiJIclYHcL4HamWeuASJmKtmvNyUTsJtCeGyB
         s6Y6GhXcEYni4Mru6XsqlieHlnKp4HGc+jxX7XP950IfMznypa4amWSSvsne87HHP9Qz
         sE0Z1hhE7NjJD18TCXxNTc2lVaAS4VLZdJchZ7xqFDaxdKOu+xS8/6tyGOFBEst53d6T
         7t/8EOe0WWY4WP1sPpomcDRcBxN5DIvJ7mV13xDCQb7Z+aXm3P3wt7PtzgWhnHY01aEr
         o+uw==
X-Forwarded-Encrypted: i=1; AL+hErF+8zI6Grnk93e0dOk1LmeBKSvQekqHq0j3Q52UwPDGi1KU7yvym4rUcTcRJBkhV8FdiEXQhfRA3txn@vger.kernel.org
X-Gm-Message-State: AB4q+uHXU6LTiVNIx/Ha1uQswQQ4zBzERexhmwxTcAFgsIXMnsnR8uY9
	VqmbtFktTeUh0ovQyNW7NdtsIzZrto1CzswlRHueLQihHdm9ywpI3rPK
X-Gm-Gg: AZFdTZfce4GDoP0O0pgOV1BfZM2kQsLKGu6W0KcfW8GuwJhpI0OfRQK0CdoS1UDns/u
	fkvNRd1IairpaH2WGfVVVSU9FvvfGDZmUL/KE4nAVywqfk/xkIg5yY+x5RbfKlxwPX4ndMXbdq0
	37yhiitM20i8HK+m/kAkEpJeOk0M3JMlxbj9J76QwPz7NRyZ2CvI+TPRSeFgoRZpRmpbs1qQh+w
	/PEhgxtPM7LpYMfIRt9kspdtsnJJ/H8azXb7/x3V8il/3WGlR56qUGdd8hApDdkJGqNomg8g6VL
	pNIFHSy3OIOd6vXIFnGF+lYDWtlmlG4qlCOqQ2eYTfqwEDArbdhuGAhhrvliFTUKyERHPWxy5bl
	a4O/Sa8SqZ+a8DWKgFKcXl7EhxXcJZp5VsosSS1yatEPOmvAhbPb8+2Oc6U4dexP7CSF+PMPbnX
	AUSc0s/Pn+STDBryObLc2qKt0B2yaSOFnUHz3le/ysc1pA7/ML5PuwvBDFWy9lssUFdk8meb0n4
	f7Kn73+iQwYFBF2GUP3C19BkMSV17JVQm1RYQuIhMNEfAUK74PKp4BVZtXHiV0BeZZOaTdi2T9o
	3Vm54TYjSDfGDx1Vcjvy/wZTDe3UrJPElPyG+D8Qim5zNxke/9eDd49zsz2BAZT7MLcy9zWXaLz
	k0rwWOjakdwGcmUNFs/MO/xfJGQv0S9tj3PrZe2EDCUQ93xz8CI911wScepCai6nnxY1dE+/LQg
	==
X-Received: by 2002:a05:620a:40c5:b0:94d:7587:2d63 with SMTP id af79cd13be357-94f120f337dmr144168685a.37.1797490787720;
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm308135185a.39.2026.12.16.22.59.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Message-ID: <c1f5b0af-5bb6-4727-a868-8d01fbd03201@gmail.com>
Date: Thu, 17 Dec 2026 01:59:46 -0500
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
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:20 AM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
> +      the amount of cells must be specified as 2. See the below mentioned gpio
> +      binding representation for description of particular cells.
> +    const: 2

[...]

Sashiko alerted me to this stale reference. My apologies I missed it
during cleanup, will remove this description: entirely in v2 as it
is redundant.

Haipeng
