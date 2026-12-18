Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587659;
	b=XSzshNrxCZBhildQjGjF0wai1WsBRNEYB8g2NR0bM7tgqj45ZdblV5DBeTOUbQEUcnXD
	 TBb2MG24hy9vltbvk3dy6InNC5H++E/Srt3sOKsarJIUHNyvNPgbzoPrwy4xzZ9EGWxT+
	 Qu85jCanffJ7wGP2yEk9RGWvX0lSGhJMuu69oReolkPQCXAcqSL13cUPAEEOufB149qcV
	 vU/U8s1dsBWsGezC/ZskptBkuewjJz/VXUd1tOY7iTVWNS7UEhG2hry2lLIY8oE4R2fE0
	 KLS+SA4x5zNApe9eSDvkjO2Gv7f/zaQKzVg9FI2TxEgdfOl4euuuH8f2qgg4VMNAcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
	b=hSuyZU0SPLC9aBIC1/VyWd9ZY46KRXW1fDBB5Yf4R2d6srZ2IftpRHfR8XntrLPEBBlp
	 US21/jYwhpbLt9Sidu8hJ2nMJeXjbDrmdl698Rh0cNl46S/DaNLJIUCL/CoUMjHeGzTfn
	 FYWp1X/qIc5weFfwGWfH0cn4nHsVnqMg1QLcCHDw1dvSKCJqDxpccIyJFZYp8YhtTxHFA
	 cdXSstkadsfSl7kf2EW2yEO6NVV28C+Q1fQVLQiCHCE+oqWrAa8sUHJfKxaE6gb869Vg3
	 eNZ17aFI43YjWa951Y1ecibRh2dlo3CG3zjgUQXONxBLmjPGxSreiCvCmov7e+7YEJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SncCOUmj;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C04606A68D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C04606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SncCOUmj
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1721066e87.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587657; x=1798192457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
        b=SncCOUmjnlNHXe+u1DKPiWLoLx//8DRVhGu9DkXDrsjEfibciFhUiO/p8UDGl3oLyl
         qchjExtbe4ozZYsupd4hucKiDTIJLnd3Bk+NSvlkD3bCEfn+ekPjQ732bPBNsGHI/f+a
         27FSgtozYmfC5arIIHs4fDhW8UOV5ygkmRnlHQlgQ6q+HvjjohCdMRQLrpZY/WqyWld/
         B3W8P6iPU+07HfDoxzZg67LpuPjwA/euvqw5VacNlnHcQhE0YsUgAPzc36PdptweZatr
         QgahSFoknRI+2AjS3D7rc10A/u57nLQnKXJj8zlUvOdZC3v/NTUVpaQKFLWe2kC9hQ42
         sLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587657; x=1798192457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
        b=Q/V47H32IZ5FXN+Ke1c3ZNGPSsnex1wn5yviloZMW5fsT1nGx1zzbL6egC+Gl3sjPt
         nksFPiH8tDyBLeDJVDGekaC6b6bTawdZtsNCTcRssPe38uI81ntAhP99jrOf1HyjUwHU
         gthljddSvCWBzamJfKidvGvmYrSL5Mce0zXiss2mZTIcC9A0G30RZeYlxw5T+GwdYNxr
         KFwN/5kA8DRSGoRBat3TLcM00v7XP7h/mipQhvY3TEl+xrUbvKuXWvpioCTmk6obqx1B
         NuUtkGCTj6fjn1VPvOTy1Y9lTCLkK8T3KFSUc07UW28vHS6CUf5l66pkIOxGPmEBAlgQ
         WJwg==
X-Forwarded-Encrypted: i=1; AL+hErFLXjz8PMH+s9osLsPbzkZEk2LGhyCxsDR08UZc6HInu2kIxtbmARJT6YYQY81yQzmgAlpslD+KHIca@vger.kernel.org
X-Gm-Message-State: AB4q+uFUUHkBzaQHGV3GzjnSiBBK9ZOgAoLSw9NslrbKQJihISbz2zCs
	QKujqphCW4MAuNIYq/KayIZNaY8UbvdsnfwWqsOSKZrCo4CZYD6ydRu1
X-Gm-Gg: AZFdTZcwk56HylWQwFjbFBeLlk+2f4sFiXJVMyvco+EW4x144/VVB6QruGbsFU6pEQD
	1qCKsSoj9FgX+F3I3yw90INsNL96ZIbPZQrtQ41zjijYEiIONNgWgPF0dQSZrrW6b0p3XyOJes1
	20gC8/X/NpJkJvhtJHDL9E2iB7IU56a+3WkB/an8O1um1gwnQKyzkgv5ufkj5v/DWSyDrYBl1Pt
	Iov7PJTMJw1OBTujoI34wueQOSQ7nXdidMJ4cKjqk3laoeYIrP3Mg4vb7gp/hVca3GBBu54MIRY
	ipFi5KceJRNijes0eKvZoYfUXEXhPDVZn7sw7ygkTJEt2znMTF80xXMBswzAMzaNXDfWIgZkwr5
	Am7d6vycaFRpJMPV02B9NJ/oNZU+xWLv+cX9YM+cTjRoI5Uxcx44IdoMiZyzKwowJCL6CIZN2Hv
	se9Ne2b4Zs5EnOz8tSvJaUDecJMQhKBoF1vYAlZJeKaMSWIjCxAwe8DJfqalXxFAWM/2E0hRnOj
	9PKoUevqiLvPr93sYi3WZ9n4AsPrGUUVckXSzRhu/8iwO4uTOl79rDIoUq33zjQ03nlY4grADof
	hOZpHB9X11j8D7b4yWfjDk8RJAYquZVxuD0E1X0CgE8O9n2qxXsJS+m2KZ/wA+4vJ/Lp6XjCq7T
	N8hJ+eGjubAxh9r/5qsgysR99f9IMzHE=
X-Received: by 2002:a05:6512:3d23:b0:5c5:6d5f:5d57 with SMTP id 2adb3069b0e04-5c56d5f5e1dmr390250e87.31.1797587657363;
        Fri, 18 Dec 2026 01:54:17 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56ddf419esm297241e87.7.2026.12.18.01.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:54:16 -0800 (PST)
Message-ID: <c4015d64-2df7-47ec-8ff9-c62f6e8c8580@gmail.com>
Date: Fri, 18 Dec 2026 11:54:15 +0200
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
Subject: Re: [PATCH 2/4] dt-bindings: iio: accel: kionix,kx022a: add
 KX120-1089
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> KX120-1089 is an accelerometer supporting +/- 2G, 4G and 8G ranges with
> 2048-byte FIFO, found in smartphones such as Realme C3. Add compatible
> string for it.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

I am wondering if description could have a table of ICs, G-ranges and 
FIFO sizes. That could make it a tad cleaner, especially if more 
variants pop up.

Well, this looks fairly Ok as it is though, so with Conor's concerns 
regarding the commit message addressed:

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
