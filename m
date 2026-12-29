Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563961;
	b=X+i0KPl+H9hXsMWBZUhdat0n8o13v2/aoSSsCXpbArcDpi6f2eGHmn5+KPnoGJFwhRsg
	 Y1hReB8bRqkwwI3tnz01pRcqGh4llbkKCptWIVPmO9+gztPkS5rsN3xbgkbOYaXpCpxa7
	 SurpBygsH5BTxRGJ8nx73EFOYSBm718mYNkjM9yncxPRZQcEF+ECOzM47HvIhcbnq9fP0
	 Sk48x44GYUzPkk1Nsi9mEJ5PAYlCYauhY4PUqVsHnlf3WNQLQTOeT2xXWs4/6MKq1/CDo
	 Tj3fEDMe/+uZLsfvhOPQfDTt9e/zhM0r5TeNbEcFTmUzTgBmguRWg71+rUyhsgREUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
	b=DApbvw9g3o4Ixw9bjxPqB7tWwCZr6sAtVS0ikr8LcW9R1dUTB64T9KKpKybStev6Px7r
	 Aa2zpsDQQfKf7BSpCV06gH/b5/zxJwvioJ7Y/Gsg+bEe57dDFF9u8ZBrCOBTrpU98rKQU
	 geeai/yQG+HABKGs95ur4xg5Yi6naaK1Av3ZOgmVlwf6uIdoIbz0cK4Teqc+YfhUYQSqA
	 vbHPcy6fJEuqP7yBdItQzWXxnelTKNMcD+xE8kKvGgyQei9fDimTJNllXK4OCkNJynPMw
	 Zjnokqq8cBnsXA/fnE7i/y0pCvsYtEOAIlyVjhmU+L0SY6SklAyxYb+K9swn8MeZRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B297606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B297606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52860835e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563960; x=1799168760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=OrMYjm+7LYLSR5o5TAO2i8BsDmL4SNk3dBjutHKXTTrGQRqEGQiBWZQlWgBkm8nA0f
         TlFNfOh6XzlyelRrUjeImuuB9qJtPa6oXBDNpfrW/rkvmBd7CCrZraqn1MPem/08D1gO
         C0Z9xS6iN3a/IkCOdGB3w4fNdpSecOmIN0srqQwPXfda837xe/ChLnm2c8/zD0w5l6tu
         iwfJETm1Jso5JIlNHWPVSfBD5GHnfg3a362TrbSYaPLOw8T5Yrf4HmtyeXroac0YsrVQ
         2HbQyveJlicgRDCoa5uHmnOFoNGx2eAPkeLS7lnxakoP+lpvj2FnGkQYveQompROBg+v
         n/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563960; x=1799168760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=XeylB77sLAMFVadQPfr5spE6f/nhyzLc7NFUMVJiiubM0BpPt5wx/4Pnt5IFLWEz5h
         1PRfPh+1ejFpfpC8ZE/Uz1i1ITpiJua+yV++UAFzsRnG3Y/169far3bzKQXi0E/DQ12s
         DZnmhK14ACRgs2X0Z0IvHeUR1FigW0Sz8nUAorGKupZ8dGaLFrGV5cNJmIYsbEzNDW8u
         /8lSHli3qIna8aTJVWmYYGZEyXRTKAAIti/yO8Sij6HSLwS2YYQGjPGk6UEclzIdeNaA
         H5/YeR59U6Eyh+i9hmkTfAXWf5RcRKIj6128KAGGRVw9zNl69tK+R0BbXyjHBN9999w2
         VeiA==
X-Forwarded-Encrypted: i=1; AL+hErEqq/HkqirOPrRoDdikQcatbPSiHT1T57Ad8hj4+OXrqvQJgOVTdmiAqWX6oWZiBDhPPL6o1gbQCVUH@vger.kernel.org
X-Gm-Message-State: AB4q+uGtoS52KBRd6zgf3Uq4jOFUgasYStiDT0+PC8cRG9QBs+IxQWLY
	jGBIIbKzGhSExxX6b83YY19isQ3HbAAA8vhcT2BG9nhAUkZpsXmtabMM
X-Gm-Gg: AZFdTZfSdGroMUIrzbPHcdCZASffvo0JhDenJQtALDGKWrhC9rkBKq4mGYBEgvY9Pko
	1I9PAx7xrZH4pPv6Dd2VuvF+cIsRGQ3iI2nk1KToE7ir2dyjTvH1FHwuyHKNzlD4JuJjtaZvgTx
	iafIBs4xeYBBdk/WufxgMcLG7G5O1W0VgfRXXVho/9rNfijgetNLc66NakimVOasOIpXab9FUVh
	Z4zyTyA+XMEzXjQRybwamXJCTrIeyA4Pqpofv3zgDVGqVsr4z3741CB6n9MCzMh4lhiaaLe91jF
	i7GUFvfXbJA/KO7rKhBwsQwqU/t58NVxbxkPc3z73WB0KVVx3H7M6kOlhMBDuoTIGS+42H0pbTj
	C/TtN1ICmOqS2TkPqx8BlVkgfNNmLBCpGQjaQdrUWcv5LA+o0mvaAJWaYjXEeMIr6EPwP4URvwx
	gFVrUFyr7/yjZX7Wg5spstNj5QynwVRYUBbPpGLOgJr/t/qZb+faZ2VoRGlcSV7wtTR0wuHI6KD
	ayMz/r5mzaGY9kzUan/OdWWhS5Kkpe9y1H/kSAilxQLqzS9pWZ1khYojUhYCxPXmPMmPYC/HKma
	8So395TvXXqtX2KCDyn9tDxgG3Pa66JBJrJWDQmIme4HyncXzxjvXfj1V7owpY6rPynMNVzE/hd
	6cPwOO23AyEwsPg==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr378770365e9.26.1798563959822;
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm542992455e9.1.2026.12.29.09.05.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Message-ID: <b5acab18-6e12-4fee-9523-69cc67f3e8ff@gmail.com>
Date: Tue, 29 Dec 2026 17:05:58 +0000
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
Subject: Re: [PATCH v3 2/4] leds: flash: Add support for the TI LM3643 dual
 LED flash driver
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

Thanks for testing, and good to know about the OCP81373. I'll add your 
Tested-by to the driver patch in v4, which will be just the binding and 
the driver. The ACPI board descriptions are moving to ipu-bridge.

-- 
Rillian Grant

