Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108256;
	b=hsNLuQnQthBzUTo9FJBjwEH+nehdRWCJejygtTQFXfTd1l31Jsxb96/OMN41KhV4iXWL
	 on/CB+UxbqpVGwoPFmxs2fZZT0lZlV7zJuRkbPZqYmTqM38vfoiVtXTjLdtH6WiPhvzhk
	 gixa/cDhiOGpwX0vX8MczpsAbArCBXGOmObAm48gDeKHokA90ZwaHfF8pOhWarZnKrjGQ
	 AcHe1erfAOfam4/kWtU/DmPet2PU9fOsLrevhGQY1F7slhRsteXEvxWmxj4HSz9OEYOL7
	 lO3svuuO916Rh1Pugy7VzGtDLunU4oh4r4iPq1ppdgSYvWSf6XsqRMqFe3kxOo3oSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
	b=ARO3Xt/iy4g5x3BLZajLDy6gOPw5UhJ6Zf6okhl+bz6sswCtQ4b0t/0HpR8xnk7w0gim
	 g6u/ksLDuBKleUjR61LXB0+MftpxS3S6jwuLTm2a6iP+LWsnt0RR/vE85TTrYx2s549rC
	 ZHrGHZ8zdZg/Do4Qor6hy+vxPsQaMLoAm6dJHrAz7oEEmCaYj9ocMgUKEI97G+mTK9jT3
	 ajlRMtlEwXpST96B122q0sl7flKFnutwANOzD5c9UWBte5x8tPRHaQRALVR9G70bErmeS
	 85UnIK0o+aJe00AeIgVMEsqx64CwK1OQtKNt4tgmiE5bIw/1TE6vfdRxgnlRJtA+I1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE7A606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2113373f8f.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108254; x=1798713054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=HaPR6naZJ+0qhdbH4Jun6kRic3EUztHJ3r6Li8l9AZgkLQRhutZa3Dk5ekhgmw4EvT
         vrgro7UFoUKmtyN+0ZEL0uuaBa3mRF5xIU+VvcZh5fGwr5oNV8/PvhIgZ2NCFplbXKwM
         y5GBYEDjxcIssGBupmC3GL77Q2RIRI9RzYGZkoqtDioQ0Xnva25xgB7SIYGWjuwcYqWN
         pF0BQVySMnGBR/MPYg4K83t+lgPe+mlEM6LqCLOw6Kguovzc1PgEEfBPI9FqfUa3ReF/
         Sa6Y7rc9LH88WWGU9ozK8+TruVZ1+v5pHHibXmslVDt8b1q2v9gEQYOAKKzkTRARz3ND
         ztvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108254; x=1798713054;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=e1W72KlXklNstigyl/WdqM6wby7H6xkRHmUj6Fik4dPOvrsaGTMoc93GXQRDnkJ0lg
         NvJj+yii1bq4EkIzeO69hhMXRsNPtkabZnp2Ylmmf6wK2q7XqLiacXkIZCa3HVhQ2gZr
         20XQ68OIsZLrlqw6zxLCwFRQG/L179QOqK7NnvzHCXNKz559Hj1I7CnP0sYwOtety5rc
         ppxMK80nIAQe+/U977kXaj7HsrVPdYBMi0tZMO66tTiX2aktwanjQw9g5Nc9jA0VjMUI
         +4qzn2vBal8Q4sRUKsEeaaZ3+EKCQ3S82QL8wK9Sx/kur6R8V7lsd8Ye6vyl+SKBSTRZ
         An2A==
X-Forwarded-Encrypted: i=1; AL+hErHlNrgfcveL2F5gdD70YYDFy9NQ9ZqZUMacYSQVfB6YTIAoJbrlhnbTTtJ415ItFs8SMpDgQ1vyJQDX@vger.kernel.org
X-Gm-Message-State: AB4q+uE2RmxPsDquIojTXYtfHCt4Yoq31QQ1T5Spr3Rrg8Hlqg0RkLLY
	f5b5Gd++nBTy8Vm/fftFCOmZque7iCikA/b9ulU3EZ+TS+Z1aOHRqLF69Nz2wrqS0ag=
X-Gm-Gg: AZFdTZcWlFYUx6fUpI5nHO2nkIwj/vLeKXuNGSAh9h77cpOQTEfDW9PTawKdtW/DaU9
	15Vt4CLixBEFzSIxSIp2H2Yi2GDjMVf5l+tLJ/1XrG0lGziFo8opLvlAhmzbO5QC6NLnw5V+VyO
	XEIUgysuew3ig8bHqGpRXXaKJlBUcuU2+vvLPsvOQwB+wRdWCXKsbkbVvfOD1aYcAMypmjbMEAT
	QVFn+PzAZomzBDbqmUSN8runYHibU+s1uVfoxT0442Kp4Zcst6ViBC3TRVth+cSpYAVHnS9CtMD
	eqLJ+8Xy9FGzMmL3JnaM4k0uKSaAgpTOvjxZOrRz17oRTY4eeFBKVtXHVVYaEmpd6L3tDjIM5dB
	yUPjNI7TsGhqdv2gT+WiJZF5SyjE5uNnoHYRZmBk1il+trpbMO2Hi10DJsFVK4hLQKFrFxh71TW
	e1mxnbyAEEM3js+eYbsGp5Hqz1jAT1G97/eoKSch4cSfItSqHPmDJitDv1lWNq+0pD+5BV/Yfvf
	R8XtajSUIEQChZu0h3TU7cDbkT7srIG4r5aAl46/PoHaGnzSgoz7KaPWnXaO2GL8rHYkpx3Zlwp
	jLrN5A23vjUWHXT0D/T54EmrKgXFNnSre02LJgNP/3IRu/Adhw5luQ02EWualKy5
X-Received: by 2002:a05:6000:2381:b0:4ef:21d8:f24a with SMTP id ffacd0b85a97d-4effb7a5c3amr14935556f8f.1.1798108254164;
        Thu, 24 Dec 2026 02:30:54 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm11600753f8f.36.2026.12.24.02.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:30:53 -0800 (PST)
Message-ID: <d0b00c43-b2bc-4d23-800b-9abd32c9e9da@linaro.org>
Date: Thu, 24 Dec 2026 10:30:52 +0000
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
> port, and its registers through the config NoC. Describe the four
> paths, named as in the sm6150 binding, which has the same two HF ports.
> 
> The properties are optional, so existing device trees stay valid.
> 
> Signed-off-by: Erik Peterson<emcp@enser.io>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
