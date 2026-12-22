Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972632;
	b=NUjI/e5/BoTleRZEhVDYgoTjl00CVrGUxSjubqqtVBWEC48LrGuaosufuaT3OlmX7IW4
	 9wyj5xua7u6PPw7HP//1UwXyGf7aIDpiNhmsqQ08PfSh5rb2p9rx2h3R4cSzL18s727zP
	 x5ZqHe+UhqvMxwFLpMg2yokdGgeHgeKTM5rDDnpW/y9qfVdbitXzYPHzKGkCEBXWj6ed7
	 Kbvok5VRecUnq1727FjHmuRxtClUuWzofGbxomyePpzWqGl6aIozAy4jrAyqGSxQbn0kg
	 ixWexThsrurkQYOAtsJHFo8EOdQOASiShvnMzmUT6r/zEDxaugKl7OiKIIAgtIqAc3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
	b=P55J8txyxHvRRuAwLvkMH5QTz64o16fIOvj12N4CYdRCoI8Z4J1n9YKeGAnqjFah18Ni
	 qRcs5cw6o45z92O9xasJmaR6FUGQ0nOw/AsGDXrJHvidqgQ6pKPtYluTyPJ0hByt9PsMF
	 tsysACYUC1AE27h8x9nSnBlT9tD33bRhpNyVQca9vlVUK5TiCsvKE0Gty5W/J5tAPwRKS
	 LuYKNQKZPDbkv0WDT8mU8AYiWXm5VCABLgeLz5cb3wEGKVy9jeQ/EKF2CunUpxcxo3tOl
	 /lGIMh26ZeSWduOs2lP29jb3AGp0XfbrH5ZRSQuWJ1cVAHPnTmuORLkwODG1x1qk9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082B0606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082B0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso132598f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972630; x=1798577430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=jiHXMHTrjStZIcpMpvCAjdZsqjUxlm4t8bfpo3jP5k7S/paS9EjaXw1v3TS64M54kb
         DOauHIHLqZsi1wj2qs5tJhoUhnYix6+U4WtUoR28n7pTqawJbsXnH7uvB7UICgINesbz
         lg9xP5Vz6DHsPIOmc6N7awg5hqbm/T1s6D1c28OhSLEqGI/1ZHDiVZRYkJF+cCN6wVSp
         TvjgBBFoRgAdYi6cHmjl/rWS8Ib9W7q7YE3/TMNH1TZ9A7Bu52gwWNBKCkVPatPGlvNf
         CNEXkm+gPfI6xApYdxWjyfsqOF+FEu4m3ESaxAeS6h41U2B5MNWIedGxJIVECMw+Qdby
         K8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972630; x=1798577430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=FW+FokDaRV/WrDwFDdL5wtz2N7xOsnNq0UeNcyJzmWPDiLCnmUumyymUlgljrQI98R
         e1I1a0gqHUzMI9aPrRv5bQPgwrgIf9BvGql3RBmXlEeVFUK35QBiXOfQM3/lL2wPNUfO
         E/vTwQgFGuWBc0dE19Aqra3rMJZcYeRuJcON94Ce7U+b1TOaGY2AmQ1UAI8EOtNdokqb
         +pe2q9/CoxZr+l8NMyngK4fS5/ae8o1q1NmF0q3L9EAdO7i488je1BlAAowoRjmWr9Rk
         R2CzKc7jx67oIlvv4zwx/S2OfXXdDjPBZrYiI4oUSH9q92a4qtBw648eNpHN+zui8Jx7
         3wpw==
X-Forwarded-Encrypted: i=1; AL+hErElCgU+lYWrzjPN8nK2GLo0dWTWU9ZEmoqji9KMF1S+WKVbSJhG/t5eHKbC5lb7pa2JeBQt7iq8Fhlv@vger.kernel.org
X-Gm-Message-State: AB4q+uHEMLIb/7pHam5amSAIkPaw8rIQKXgx+M6pD/IkWQLXtF13ZO3U
	VVglDrNuOrCwamJXr0vnXlz1pSPZXdt6ozBkje/ZZrjruxsMdZYHu57v
X-Gm-Gg: AZFdTZeBjnPtiZLLCVGte1o7YISNJUnSyzfOOkRqF9FDbOmsRlru3le3Xz1M9Li5rmq
	DFBaKQJePoYOv1G8M7O6xsxCT47bF2EmZNgE3AZ/Ydc7Nki/ctDq1Xxr5D576TQBPcfAxI/HE1C
	U0QaiEDfQXRrBybXvp+MS0IOH0pbGMoITLgqxOqsUNAwUeeWzuds3GGKlIK2+OtmSpao5uJWfI8
	yOGgOBzfMC1OkLClfa4LFdrFfAtpOt78xcLXkKrz7Lc22uiLlxnSMuN0Zw6jzeSDXLFk6LdMZLJ
	aUkUb0//5CIjnelXXYnqNvAzY8ANZ4z4TL4EQ4zs0Htv5YimQTujRMd3uWAeKOnDg7/nrfWFWxr
	zHm7DbjuFgeuc4T0lScWCs5d5bwe6EBg1j41yud9XYEloE5MPTcLelbiJaVLZ8kl8E8HeZs8pcP
	0mKSrSHnjXBzeZb9U5HBgXGgCUbwld36jHKucKoSNp/Ir1f7nxBgw/YXIH7jSNQZJgWSQOhAh4F
	C599qGXK3t+YclVP2O3ZsR4GCrWdNUFD2SNBZeM78sHOAUMBtF+lXxUvJ6EBGg7UtRjsLSB58cv
	FWKfUglBLkcHbwamQiuMZXs837D9AMg3PLDUB1gB926bDyuNXylms/n0zHd2tTgqh5W1rp9ZYA6
	lxGZKa5y9R5RzPycuLuxzjnJ/TF+rZyCBub4=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr51939965e9.0.1797972630173;
        Tue, 22 Dec 2026 12:50:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm207041975e9.1.2026.12.22.12.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:50:29 -0800 (PST)
Message-ID: <3fd8b506-2dfb-4974-9ddd-3b93d9cef4df@gmail.com>
Date: Tue, 22 Dec 2026 22:50:28 +0200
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
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with this driver on top of
v7.4-rc5 (SM7550 support is not upstream yet). The AW86224 is at 0x58,
with the reset line on a TLMM GPIO.

The chip ID check passes and the input device registers. A 1 s
FF_RUMBLE effect at full magnitude takes GLBRD5 (0x3f) from 0x00 to
0x07 while it plays and back to 0x00 afterwards, and the motor runs.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
