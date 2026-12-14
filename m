Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280504;
	b=thiwAW2OzjP5t4ulc+vleiFo19nbZOnJ+G4jFeu07ROGvpa3uwv0OfDfYSYZws6ZgBDW
	 5Q7bNHwaRZMJEfamExFuLZyMzulx5C2XeReooQADsXGz8p7D1iBhf+zcb154D5hXLcM07
	 QhjspKgv1vEr6jexDpkhwp2NsGThAtgg88Wgk1XbcDisXOt6FR9MoJPDO63ca6iBhH5lh
	 2XuWNwDLPKb/wGWxdOPnj8ZRzrYn82BZdvP+qny84Z9ka/HDPw4SdZHWr/oRzaGfHlr6U
	 fnka8Cj6NkI+cN5rP30mgZYzOZDeycAx2i0EA17TcFeTY6vEReONL5WLLcil31VRRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
	b=4zrBve+i9RwwhIEvaF7md/Zi0Z3+QDUI0QKRPU3qTqW+y/u4vw5JYmcwED4MUcKt3ZB9
	 pnYQBdnfyOxXFylH0q4IkshDsO6MNevyVSIel7RoZZSpkABVAOai79yHKL0bfyuxvtQww
	 57nu4yk9z1hZAvcyFpvgJWUAIxfxo0S9jEXPx3GPO3iJ2sry5CcnLpXuXam/3pYWvR0C9
	 QBgAwCC0sLA/hv8K6nal64ZVh6ij+L0GVj4iVmWoxAzbYhIbSm+0owEH2okOM9ZbtN16H
	 Hk+RSYaaZE4ixk5XI2bAoxZsIy/YfmcUrN3KnHIqeRp54DcWKauq9Vhn+TeD0sI3gPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b="ir73RfV/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D74D606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D74D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ir73RfV/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so592185e9.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280502; x=1797885302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=ir73RfV/jIiZs1ThWPyduO5F9MXX1/1aWl/fmPKSrzld/+8v17V3dbnO4YDmVGx3qi
         uubRRxZ6UQHbxVJHkz0WQikV1ViENm9bbQVVEX6PqRBMhgL8KtEXeXEytwcMvE1rh/Kq
         /fpUtWYD+teAg4FmSedL0nMwmLqz6uVfM65L6SeN4Yj/YGPqqorH6OpkJ6jMXJYTRUQs
         7na1XbTByQz59rIM6W3XWAJkPdaDvMNjLOYIZp956RTBEhlUmSdSi50YEO0ElOq2VI5a
         w5FEoyW6YiBD5Z/2KU+LhBZTDAANZsthhz54qCXcSNLlW+lSpG0ZdrHcdkXbm7wTVeuo
         qW/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280502; x=1797885302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=NH0MJlTdCz6SzJ3L8qjll+14fdsMGQGRXKCf6CbmTJsaoTmknTqNaThzSebvqP/n2o
         V4OsHuJTesu7450NKKQjEwQrhu9TqBZtyxYbg4Qfea2bG3HNFOmbdSNbzZ/oblwLL7TP
         J7LUJnKKi2U4vHZHSB+vzkVXL2oxX0Qb6Apyk/RMkrNgETurrhZuS4PYj5hmEpTXFJQ9
         WNSo0kH/isZVWDaelUf/ag+Zu11inHhxcPlLxVQWd63mahW1RSIK4JVaPLrUwKf4AEKH
         j74WRfrRtbX9eEkIYpZq4M0jA4EnXPjXkbT9t8xjmFeFN8g+kWF+bYjQpzum3GiPfbRB
         JJcQ==
X-Forwarded-Encrypted: i=1; AL+hErG9PkYlas8QarmsdGQU5Bi5HIcEw0efx55bVh+tV+cjq5Lmeh9Gal2FyyyKiNrJxCK1ezKAgZx4uYKM@vger.kernel.org
X-Gm-Message-State: APuU4Z8gO119XFw3RN+SCGyqdEbM+erVHF0Ny3hTFEYfDZ5q3IsaAWTc
	ykfRcTleA3i9gk4bUAM8v0wYDpZjosD9HLlNqj+My6AxXF9FrotwUQGo4xI3UI5P/IE=
X-Gm-Gg: AZFdTZftkozxJnap/D36aw1yQPsC5CXW7a5UJkqvlGg/1g+wM+ECVLvkpgiwGRJYYXk
	Jw+zTpEUvL9JpNYs1zFeyNY9DfT3IhwoIn9D/fcr5oavdePfjp8Vaw8aaoVb8v6fsMidMARNtCO
	ZsgrZI2NwhX5NLBxPG6yuf98N8FN7kAnTL3ZTTRM4hlErS0iRR3CIAMmOfVkUkrPU6v6dKl8kuc
	RRKX+kMnbkabWIUfcqVw/Fq3MUgahyUVzefHSDczf6hGrR0EZ+4yJ7MGdfFCLQEyGRoJK000zl1
	G3UyT7xqJG15YOt4W0ADinEX6LlSvS3DTvcpnwoClCJHUFlBHfEvHHkqqn5HG9ywTRbQ7SHNvW4
	BApBukbU9qcPhigrMbicodu/HiZgR2ySghtYqVDCYwFZuhJu4zlR8joHk+e04CZIn3AmZuQM/Op
	fomyewBB9MD0XN4dwvGCUOaijJ0kiw55o39uAQxFK7RkSJ4ipahjtl0kBXbLYeSkMrKdsChrRQP
	hkurHe4HaRvYqDdnGD39cxvJFv2OlGUTctN/a+66yQXHl9AiOKvo31SeJ+48dQpFeZ1rlQMzk6E
	Gnb2oEKKsUyVhbP3fPAnkGDtcTA+lRJ9zexH+A==
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr146553375e9.1.1797280501373;
        Mon, 14 Dec 2026 12:35:01 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm23871185e9.11.2026.12.14.12.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:00 -0800 (PST)
Message-ID: <9e21cafb-6a27-417a-a110-fa6a857d0bfb@tuxon.dev>
Date: Mon, 14 Dec 2026 22:34:59 +0200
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
Subject: Re: [PATCH v5 15/16] ARM: dts: microchip: sam9x60_curiosity: Enable
 OTP Controller
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-16-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-16-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> Allows to access the OTP memory and Product UID now.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
