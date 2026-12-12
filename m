Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065140;
	b=2RoSoJS6YcENuaX96vbshDIxvab9XUDanhC4yN6FSzgjaLU6vYZfhNabcUFxEsRzWGx7
	 p20STVDcHDLmiI+Uzlc3ypsP6joXe41gNMlO7Ux2Nzva+7HFkJ6ciVlBacqjjD8TZqWqI
	 S0NAXuDL6p0TLqu9MZ9CFI9bbVEe6DGQdHtwg8D6s/SDurYXEHXa0r+OoaKZC4xVqqQ33
	 xTzW0kJMl4WVPAB3eHN11LsACN5ol1Nc5gFr+PQk6pQnBwAWy/nq5vd4Ia054munu3bBw
	 Sjh2eaaZMe/KAUd12APZvdF25dZ6KTA4o9t8XMFqSmbqNxdykcciBHnolOAOMqhPWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
	b=BPWNQwYiVadMnQF0lPGbiKwkcGoO+1zpWMvGwU+5ihPNXuP7LeFIcCbib4RiK+szu05/
	 bJFAv/1qIUlctYGYGm1FKfQZ1iKj1zLqUAWb53OIjbSSfPa02MOyTsB5u5FMSsVqsjX3b
	 hxgYrDtWMS7QurAz1MB/0X/6SA4raYVk+5iZTP3bBZWXhUyJ+v9dpJ4e3QNWc8t89j9wI
	 twDRFBbbJXZOew4E+BIznELme2eYQmAlGPCMkthmvmlGXysK9HZLYXDxSZvSDtgQYRrsu
	 JGHxjUc2N0pzWDgiNHZ0gHiSbH0h7PXX67F9tlGqms5tsWHWq4YTyaW//vGjpeI6Z3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E022A606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E022A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so17996841fa.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065138; x=1797669938; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=usGbu5Ccj96xELMCElijd5J2hE9yiQvnqaPvB5WAC8SQwMJf/juNKjuBvCvcWHV2wO
         y7wnFeaOrOLrugbkX4YxazYlNK+2TB6kFTOaGh0bRB+JnRl/w+cIjYtM6Yx7vXLT2hcG
         U6hcQk94ViosvepfcMH7PNW4VTu0AEaMwaar4XbszA1H7CNZ3xt/zjDVdnrer2auMzKu
         6J0xWekT2/5pOkK2Y/4Z9CJSRBs9XT0wqyJ4CYMdbEftRzLhkSwVkd1CV5v/6Rnd5h29
         lC0PePQNCxz5uAnq4YWOihxGtBXAxNOmHemkXx/QSmtLnc7Sp6RGlXxceRvZoGaInfF5
         YNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065138; x=1797669938;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=NBXTZPY9AH3WltCHtXgn/1KMQ8kofFkeyMTV01iJtcNznaadEEwkwiYycXw64LoUoP
         GQ7SWca9FgjKblDLpwevSUTDv0KsfCvFyCQwdPv0cAEN0GLKUOYCEvjAxjuljndf/whk
         pRpiZFiqpfcl5QZvmltv4Hwr13D/UDkPpdd8f1WczkJGmyo93MJIW52dPBP/KU0Juv55
         pVQ5uof9UgvOlcwqKERMp8NknCNlb8EBSizuduhJdgS7rfwJLVD1Z+272ZjwpxykjSE/
         iDiqzKrhGRCS25f2LeQKrMzIqk0Ru0gM1uSzAHuUoLi1PHUafzWkg5D/ooAqPXCHYq6G
         8CsA==
X-Forwarded-Encrypted: i=1; AL+hErEJEjsDO80xwD7zQCm6hRhMwzz5LniMhpXpkmXm+mCovHQBIc7yaoX+3y44l6O+M9t18Nke3gWEQgJA@vger.kernel.org
X-Gm-Message-State: AB4q+uGdNhvgNPuQFZUK13lq64c14ZKQZx/a/u8HGfcmrYVxjfbr3Luw
	6LX1uCfrrvZdcqSQ4iFGwV6/VvPaXziUUm7L3pM9pILMj7Z78e3Q70aQ
X-Gm-Gg: AZFdTZcrj7lWf8w3ixa8ZKLg3R62Nw1uS4+H8tTwbhAagatsxQkUqmC+82IN5ko8RHK
	nVwCCLm8By7z38ip8U+qXoceP7ZkVmgxVX1P7pvwKj8OmyJQoPa+DOSsQHvhRDQxmKPiOp3LY37
	u9swGo+y1sVgitWa9K1JBt7bj6uaZUTxpIepEZGTHU16UI0xxkguB0OtB1DYTGukC3c3njq01eG
	yoJe3vseHZC0sgCWsuKVFz2sBejebo3unSfwskNYYiL1zOApelK1unXR75YTeJtivVo7oRjycua
	9gEKHxai2u0TPa2WMJpz9arAc8NPpL5+HeVFQyQATiaU7TwLpgjvZfS8prM8pr0Ur0tydaQ7bKs
	/3wTD/Q1nr5GExfpr/s1JsGJiPotY8ffb+dA3NJjBCgRPrYFwlOSK5Pn+Q/ZkcNyur1KKr1PqI/
	yt2rz7US2vv1+MivecF7EhCA/6tSlpG3Yvh3iUF/wctoSmlt49cGgtdzQLXTEfEVPqbwqs4wMqx
	qc2ChI314eZWxIWk/ZkYhvKjQ6Z357l9A/rsbFPfLR+eryS/llC3eB7PR5ZOFKTBNwCG6+4F3rR
	4TKen7g9++4yc+mZKdLoNc+R7g0huD9kl2MlffIZfvkZAEd7C9uXgmE=
X-Received: by 2002:a05:6512:b93:b0:5c1:ace3:1313 with SMTP id 2adb3069b0e04-5c5189507demr102465e87.29.1797065137838;
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c518f36a01sm58709e87.11.2026.12.12.00.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179685725722.364129.13176771017870447526.b4-review@b4>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 11:45:22 +0300
Message-ID: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Hi Brian,

I made the provider selectable on ARM without ARCH_CORTINA_ACCESS
and kept COMPILE_TEST for other architectures.

I also checked all seven strap values in both GPL trees [1, 2].
The nominal APB rate matches CPU divided by 4, 6, 7, 8, 9, 5 and 5,
respectively. AXI matches CPU divided by 3, 4, 5, 5, 6, 5 and 6
when rounded to the nearest Hz. The standard fixed-factor helper
would report 141666666 Hz for strap 6 instead of 141666667 Hz.

I can account for the rates, but I have not found a description of
the physical parent. The code only reads one strap field. APB is
needed for the system timer before CPU and AXI are published.
Using CPU as the APB parent would require bringing up that parent
early as well.

Do you know of a reference that distinguishes a divider on the CPU
clock from separate outputs of a shared PLL? Would it be reasonable
to keep the nominal rates until we can verify that relationship?

[1] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-2.6.36/arch/arm/mach-goldengate/core.c#L272
[2] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-3.8.0/arch/arm/mach-goldengate/core.c#L272

Thanks,
Fil

