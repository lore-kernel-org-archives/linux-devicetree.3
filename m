Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087838;
	b=cs1y4IG0s8hTfJLBMtqBRRewBeqtwpnnsmACl9b1FxE4LzTd0DmbafqguhmHGfTBGpOF
	 cc5LtNA7Ytggx6SsJmiqr0mLw2d23QuhHOaHoBF0xKfzK1pUkdlKvRVXt1clXGQweSece
	 8VCDQT7qHZIqqJ59OEk479PRwuIB6Zz/yKpnJSWWJfTZRvxPMGmUNDXmYMSj1V17ydyNz
	 HK/MKhIXXlKOCrVjB7DEzGvlU8anmRQDJFmiMuKMohQz8mNCilsGYRc7kAQG2YE2nSqMq
	 Vg2ERWGhyr5HnsEqQbBVSXd01GW9x+nbBzQG9pLwvXoz0T5+poItOsIV/zE9Ai3itJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
	b=Oq+WbDNE+2TNivwGLeaPGKMDY+TRWLJyGddR3GfcRlfCtn2KsF+WZS/UXJH9JzW8DkZz
	 yefSQRwZOOm7fVo6L8UWcuOVkQp9kv693wdEzKIrvlySXfHxDZQmfJw/AkZs4d5MYnm5A
	 EetOgnbDyo0CE4dB69K+920J1QTYbPmQR/lWW3NotEkJVNfU8SzfdkubUBfPxp+3PLytg
	 VShLahFAZaEZa1hi4gfuAmr8hozTqwqeO9ltOpNzWa6GKnKsTY0Ubw94gIF8DewTTcY4K
	 9YuPq+E4a+KQj4zGae4smt3JYRf4R7kgJPtbfmiseSo4Ufdpv6EP9fr7HHSFHzMMTww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5252E606A32D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5252E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4fb5d96b3so20794467b3.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:03:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087837; cv=none;
        d=google.com; s=arc-20260327;
        b=qsHCwKtxzSUrxAOCEiiPC1/vJWPHhlOEoC0kcT0MHtZ3dzyGSpSlQJUEqbGusNeoE8
         Gu/Z+qE8fMQfq93FjwzJSM59pjwlHH0cdLWkJokKmMf/q8ek9/gNSpTTE+fnOeG73PAx
         PJ8MKsAtRVq3lc2WOvEoQmaUyQ2dO5H12H5rWFuh3nX9OkhSAsyjsSyZVDU+InYc+0gO
         moPrKrlHEj8iz3fv04ZPreW+rNasCMOppLKNN6SDtSQfrbOTXhdjXzlj0B3hUEd+k2qE
         ZfIBH/A/8LNkSGkzmX/hKGoNCKC9K/comLOdmvLa59IU3ySt8Bb5d0zD4ThWDl557uMz
         O97g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        fh=vjf/uTQU1huVzVl12PVkavbxVY/GTFjT8HEmm7wmaDA=;
        b=cYtkLLXv5zt3Pto5MnPlnydNv1KScejhQaRmg6AaGRU+3/BhIdJsgtvVnidk1si7m3
         A0SVAOkAJhbJ3Vf8tvGHhGZJ212wHJs8QBMOgCeSByPxAIByU4iHq/mHc7SOuGAmpEkf
         E3HMry2J2GO6L05n/PqXg5JHWzZrw+f9e2dHQOOkCuxdBd+rVk7Y96QKLcUEnrpjYb7G
         sMBTkwaWRgTD/0tGGRTab+eZBgbE2sywvSF7j5/I9HRKE6AGVoGpCcpgDAK5JP6fgGJl
         WifHF7wYDptq4fVyeekJ8YXZLVSryDwqrAmtHMa4TEu1ct8Ksam/B1F5wCQ/pqNSnvtk
         5tsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087837; x=1797692637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=DmcNosJrTx24jwGQr8mvFFM1vQcW3DYIWQCaE6yDavBKb7yWYA7b2ke2dxmowyuM3P
         bhx+9HfkEnajc/3SubnE5/pLtDiCuVJoH+j8R9ZS2b3k/bspjig88T+LJxkwTmFXQdt/
         rky/8v0cnd0EkGJfuhwOhaZXrl4w5d5VJ9VWKCIGujDpirIcepCRG0wbTiv5zHuxPFic
         HKnaDETo4oDArsj6hQQUde4yGocuvpftSwtBWZ4k9j5SZQr1/apJWg7lee2ux8ZV3dy2
         ZWzfN9b148yYCA7SKJweZMCVVDtUuaskj1IPtoW80N7dOLQG4MhuJrg68aVE1n8LImG/
         kfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087837; x=1797692637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=jfOlTyHQGT1ewXhwg9CEggVoCc3bPnhChUDTJIpg/v7hMGduV5Sox39niyNuCsE+3Y
         VNhFBH9fZAiRkq9pYl1iofw15JcaeIoydGnHawbnrtWBxEsm2EfZR5O0Yj33Q9kQLqEO
         grLgYuJ3lQyRPSktp6HTrs0M9p8E7i9CBCUuTxiwzSve6Vulh2XOIxBVZ96I6qLAh18C
         xsaUxOk8MqkelrxcDXbn1VtyrhNPAeHEN2mk+WIr9zvVZSKJc5Jz+7r+ysi0ti9SXCmW
         ObbSLYSyQbwDhE0INm/NvRZ4DqZ3D/64StE2z1Nif7XMt9YKcWhelb7aKFA4C0C/wa6l
         2vZg==
X-Forwarded-Encrypted: i=1; AL+hErH7O2v+aJk9w1QEmyNFqy9g+W8rtQmw0DPVbdCM+FWr0G0vXkLQ/hQXAZbEJbvINfhdTtq0wR92ZZ+W@vger.kernel.org
X-Gm-Message-State: AB4q+uEV+QRvBqw8K2KOhDNs36wq9CJg3ODetOnzcpUYxQzEcq65qh+X
	bsF0jt1+VZLXFvWDaUiItczaOKOks7tLv8Uz1/vUaY17Tu+1ks8e79wVeujT/mhj/kiYf8j/Ezk
	+HRbztjSiH5599Z6wXXFKLuA2H11Iclc=
X-Gm-Gg: AZFdTZdV2Gb3TFIoBXMUF7+hLHYJQUrBNh2S0AXAHcM3F36Aq4VU/B5Cu8DJOU/KFyt
	0Cbfj3kE3AU6vZAM8eU5ygPLvqOYj44iiN2M+PW2uxOzT0JHhJ/GWBHRymEzxAVofrGByoOfx9m
	6l07DZmZSyyRHQCurQnCg2zjoTobwK/bLJY4mdyvOQgqchkXcnCaxnMVBavdhuOH6G7gJCEFpCx
	ZBMbl4HsHpiID5Vaydq+QbNm4CvXKHwFGMMgkh2w6uM9/G6BXU6IXFuOj7FvGvR0nDKMBdjgsas
	cTpVR6/FBZcr0MGnagfS8KDxKXkYJm96KnnvlsXRNvwW6ZWmibJQx/hb+QRQYjVlLJ/pIi8IBJC
	hpuSN1v7+qusnh+wkLQw1E0lqheCxPWfKIaPTdD5L9IYr4GnA/n7jOikh0rbaVSIZLTk/
X-Received: by 2002:a05:690c:397:b0:87e:645c:182b with SMTP id
 00721157ae682-8b76fd6afb6mr7432777b3.26.1797087837246; Sat, 12 Dec 2026
 07:03:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <179685379813.65207.1340494861916028450.b4-review@b4>
In-Reply-To: <179685379813.65207.1340494861916028450.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:03:45 +0100
X-Gm-Features: Aa3M54pglJBo3MosaPJLJhKw3gZ_YWPERcUIOWCjr9w2t82YmrCkJuP1qxYCv_A
Message-ID: <CALcvxfEHg6LO6CHNg5An0tVAuPY8bkbkc0e7k-KwvaPfQVDy=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:03=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:

> The datasheet shows two pins, IN and INN:
> [...]
> which don't appear tied together.

Good point. v3 will keep vin-supply for IN and add vinn-supply for INN,
both required.

Warm regards,

Michiel
