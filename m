Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203698;
	b=YXMx+gMcR70CMdAvDxNGG7Y1N+tMtVDNIhU+d8pZXF8e1sKzEME0gLZBwKVC7R17jZSb
	 RVht2UTla8oUZrpFHhZbgguBAjcgeurnv1AZ1ClrRorw4b6K8mvooRQtCy6M5hxI+0ace
	 tDTUEF7UHNU0vlL5EQY5v10Z+Ptit7VFtJG6swpeb7SDIhfKMKdfdRplzMAyoWnCBXaks
	 LHKt5ijpvopwfVL22BRDvaw52PTHBd3IPFu0vQxHY/wayePhtUSoVZYfS/L3Db8ZgQN39
	 bqjhDd/64e6Eh9lrhoZ8loP4ZTQQg6eWI5kAdj2gLt3akOzcGisV4YKbecQniDaztkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=;
	b=13C5sNtqB8gR9qVfW0x2tdT/LRK80OpJ+b6OYhsMsnMsYDXXs6GMYnH5FcI1X2AWOwaE
	 0N5wai3hmHL457H1WfoeTYs0cIre3Nceo0opqsTyatOryoVve8I+kS1e/nBL/MK7pHoyW
	 5S9uQPU0F9HsnatAq0kRRZNSkeLPek7MhsVE6o3RH2XmGiS1SSJ6n+kUqaZYZ7k/nLN4o
	 oaGmcQ1Luz0NhkUNrbCZ2p+/ZyE0d4skrE1i0Q00Y0XQtLQVqBgf4Er8cs9yU/jHG4S1Q
	 085gXyYoY5dWE1wBOG7QEtfxjRgJNBxGCKwA71oYNxd4djE7/IZUg89uPq7YBW4VojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLTbggSY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC37606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLTbggSY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9223503f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203697; x=1796808497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=;
        b=lLTbggSYO7FAfan6PnTO4ZCNEFNhPlym2dY5R7BDOLATaxaOKVDB6Bs796jVhV/+aA
         zWJBG2qmZ/pFmlXsYJ5HZZ6ZdX2J61LoLPiDfpuE/phfiaYVyWXrdvjXCxnlu6Xp0XSy
         mKedm6CPu8t1RMzMqmiYwj4yJE2Xsa1Z2Pk+/NNy4rJjrAFhBSDil7ILhu/zqRbQB2zH
         zkZdpIk494bjwgTiUXUzY7sZJWAuRhIbBj+B5JsVQyKCiotQpS93fu+rypC02UmIuceK
         txIdj8c/O0r3D4/BNXWdNHzxC5DXYdMJ7R49dhdmyx2pnveEcY0VJfhQRPHeKeTm/RZT
         m27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203697; x=1796808497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=;
        b=YTzrMDr9+x9CT0uzslbNJbuwoFwHzQDELSYcmnuxHE1wH77dMpuh0Uip62J0aWWGcf
         nbgtZjsWM/PYJH5p4z36U84HOR7utOi+QeccyypXyX+T7dxycClMYDwRYpF7AadjUe6u
         Vk62r2vw8q8HlscuQkzADKsAcadzJMz4Jl9/O5EXHXuLtK9NJHTX6QIXsdMzHYvBWAP/
         UBdG82cqtP+FOHPfvGf3HwEUt2uHNKhBiGh0SiOIgrrqKhZboFAcsLNTOi5NmoiU4PkZ
         NftyZ6xbJ5P4VunfTfZVbPdDdc4hsoX+uxxPOOGIZCOYg8Y4J1uP2VBG7iuE+B7Vgiiv
         9j7Q==
X-Forwarded-Encrypted: i=1; AL+hErHoxTmHErE7Le936khFVabD4Bs8FRFqw97tpzum2cR50gSAeO8HLLEaF5yhkxGEQaJAbmsjo9to3ey6@vger.kernel.org
X-Gm-Message-State: APuU4Z9mBshiO9gYZcyqC1ZHF/a8Qqg9Mtda7AZ9CjBRMncbvfIZ2w2s
	VgYeNevBIpagh3Y65KF0dNvNfN47dsVONYQwCZvC4J9gjaUplCxlE+UZUHOspQ==
X-Gm-Gg: AZFdTZfpA+kMznW3cQOBVkefc5Gt1tDC+tJCzXATUuoovWhO8WgyJCk5eDY6kWpaL+4
	w/8iLhwRsX1z3ENZ3vPwFH9x4b1eDFdCSGUT/m9D4hUgVrR6FOUhL7spt5VqX3otPD6EWGUhRTx
	lUC7ptgl4awIskvqJRRiQJ3Y7nlM0voRjn6wfkYduBYCMWCZ5reqll5Cfq0P/m2YvK0Gw8vgUpC
	DZXy6dghu7KAqd8JRQ3H34exHH/1AcymYgWgm8x/uWc0kHw8bgKba1NjI2a7Nf1nxnVuAJhBgXW
	5K4/6BfIh3LrthHZXsmrdddCYwEaAazgIgfXv1ybJXpSLcGWny3H4RpjCOEvytqwlTnA+2ERo5w
	tUmEQIxsh5DfH3UE1Qro4DR7vgQEwsViOPkWee/ey4njxJ2o8QWzwL0IVI8F65+cr8frXeYj3PY
	2bgptuga+mHMm+QtDM/hpiGs7rZur/6m30WAGjem8l0iALFoUr+INZw/PTdkdGVbhj+za8rFkUV
	FhDSKoh1NM+NdTRdAGnfeP1bHHBDUSFFDaKYo6ntyTWVaDRDbMbsVuUEX/ZeOTk7riqWg/IHTzK
	huGshWt7xPzYtdhBoFit1WViGwrEUsNHjgdNid+I9XI+M1DvYuGVO/GUvAgdekj8G6izUHTXQVS
	PEDY/8fu5b+yxF8Ry
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr832641375e9.22.1796203696908;
        Wed, 02 Dec 2026 01:28:16 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1083954355e9.2.2026.12.02.01.28.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:28:16 -0800 (PST)
Message-ID: <572992f1-4caa-45f6-8ad8-4e2c5112a924@gmail.com>
Date: Wed, 2 Dec 2026 10:28:14 +0100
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
Subject: Re: [PATCH v3 22/22] ARM: dts: BCM5301X: enable GMACs in boards that
 use them
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-23-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-23-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> bcm-ns.dtsi enables all four GMACs, so every board probes and registers
> network interfaces for GMACs that are not connected to anything.
> 
> Disable them by default and enable them per board:
> 
> - Boards with a switch node enable the GMACs connected to the switch's
>    enabled CPU ports (port 5: gmac0, port 7: gmac1, port 8: gmac2).
> - Boards without a switch node keep gmac0, gmac1 and gmac2. Without the
>    switch node, b53 does not configure the switch and it stays as the
>    bootloader left it, so which GMAC carries the traffic is unknown.
> 
> gmac3 has no fixed-link and no board describes what it connects to, so
> it stays disabled everywhere.

You left a lot of disabled gmac-s just because you prefer Linux not to
use them. Don't disable interfaces that are on boards and are
functional.
