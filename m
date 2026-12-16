Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432466;
	b=u7MY6ycbWro6Y25P3Qs5dU3YnixYe6/2TYeRE4IGCBtNb5jGrdDMkzhtil73fz4MdeB1
	 in2q3g++Xbq5elpzguOV/NP97OerFaiWIA4f+RFeuK7sNSP4LwFFQrFXeOwi0GhRbvRmV
	 DMNiEJI9th+eZD2UH0fJLkVdT6/zxcui91QeWvuPLxOBODSbuPs2KP6RLL1N4uxf4MV6A
	 QFdhSA1ej+Nfjytbi2bk1zpq9pS0097l3VaKFEJlWiCvrWepj6L+tG3sxgUZ5AkU84Ous
	 LPn6/bUKm4+yQOiwKiD0e4F6aHQefVbn6ZEyq0lZJMbZo60ZdtCMyS/glFL8gHblodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
	b=oKjXEO2Zgrx8vi2E0bqhc8KqsaXpp71yN0VXBAPvGHoPhVi4nMJ5p2RSyUhpawbDHSiq
	 JcZA7osqSl6IXFzGwmxy+p4vukr3OqukYCo51kJ0cxjgKJz/7AU3luQAz7klfuGDn+DEr
	 PlcsVmPX6Um/uH5C9oHAt82oNpUXYmQYWJwnsvll5h+7Xi5NajTdI3g9XKpXcIFpGTIgc
	 hjkQ4+KbHpM1F7u7cYat4DGMwBcOTBOyuK79qEuupW1mGkcEOY1l6wUCexA3MewFlR0vZ
	 hcL4efzhd7VG4F2mP/gbUW4KsoisKqe/gyFh0LlWrMOqsM7xW/Cs729wO+vB4Oop7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8375C606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8375C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so17432185e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797432459; x=1798037259; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=TNHPQ+GzVHJKqv4LcgueYcmF5xP5nDBZRXiAmFe07Be8pxDiCR7go+D5P1A+ELlKeS
         +GuFLicQeUUjvRO5/93N9Yjbjo/PzIf/EoDI1v8+m1uzbX50PyLbr3jcCh4YJ7LPJZ1/
         1/zJ/GJTJVLb18zAmRrGxmwpEZwOe4n9hJHVPpLuEuNRP60q6ncSXhR7jxPcnoDnFgEt
         8KumJsy1/G2VEEBFA2tspDDXu/PCSAHtziKtCOiqs7WGWCDtWbmXidc5ZMA+69zkhNYq
         QBj5ysaf1LuZvlxjefxS//0Kdy4IjsuTmFTeGxcNB9RSmot22T/RUrd2G++T3Qjo6pyo
         vDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432459; x=1798037259;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=v1SCy2pzvtrLD+h48b6k3KX4Slp54DnPtxakPc2v7lPuMXUUvwGF821ib4Z5EIcHOH
         Atv/b0iIsLPcO+rFJRKtqID9oZkJ0FY8rQiLkiUy5YIHQwL6mxR/QRaiVMZXOVnuyfDR
         Vfe7misUPFqgiUseyRb4mkjZqiDwjTreDcpKbtUH15OAD1ORGPFyvYU0FNQ2FZJ3ItdB
         8wHcXcEsX90wZ/dqoDTKUY/OczGewhEc0blURNvxh5EUcJyj5dEpHWW/Zj2tDM5WxOGh
         l9lVc44930SqGuCyJ2/Xj/HhQg3iGpd+x6nz4Pnr0aLJGYuy5007CKPENDOAKcTdDU8w
         MP+g==
X-Forwarded-Encrypted: i=1; AL+hErFYn2brEAn7aAqfWfLSV8lnlhE13Crj0VMB4PNvaWiz5CjnxfoaMz+OhQOz0HX3lPcoE+phWOvMCADD@vger.kernel.org
X-Gm-Message-State: AB4q+uGmXg5Bb5qjXOjTeJXkn1/0K1Z1+197KDW1u5nwgFhA2uxwsSo0
	+c2ZJpnfLG/8omG5mYPKZpUHfgaYjkJOeboLR+usviz5CF/qX3tzDEBo5JUOpSjG3Q==
X-Gm-Gg: AZFdTZeI7wH7BVmwCV3HZm5Z+gliV9+JGnTnFwssVj8mZ9Q6VUdFvYisvX2JETzO9Nz
	jFT9LoocY64BOmwFWTfMQbywis+tCpvEHNNwbUjRsHE1N/+fkgaCLqRqHCcHUYdjt8nGqs+0r98
	+v7uln9Ty5wWsmTcOMaoZbOcUsLogWeFSyUlxKPYOVCf/TkUgi45hmW+fboKn4hfLnGX6uSRPom
	lWT2P8XaNDFWDJ6e+uMX/R0lC79sk++HRrL3OOTXgauAwlIw6JNlik9+3I9TdzR4mqiwamuP7Rh
	SBsH5oG69RJtct8KFFe2kfZ0ow6dpHDg+CCa9dNK8H4lxHeL/7CNQLHMMPJY4Vk49NnN5myMra+
	F02wBm83d+y62hYHuCY3sfhe5hp9AiZ8iQNj2xchAqpjLZbalD4wr2iIxb1ZHxElDGI0iduLaA5
	U0JaMeRSMcXa8t6iuEPnhtLzPyUPkWqGj9yU5hNoypPKmEHHMzb+ENdb6CW13bIpztCGwAJZMNU
	+qVd6/1uh/uCmJ42jPHtJHCb5DR/dHMJ8wH6p9XKOJCX8cIBvaX3lhX2x1EfItyXxpJItyTYnbJ
	rvARaA1Lpr0eR6xWtOsE0EdZkAjdpuyR4eJkUm2gGvrlFdtBLLuiq+DqTPxkAo/CQl+6uc/fnAr
	rUg==
X-Received: by 2002:a05:600c:8b86:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd936cc2a1mr39982525e9.29.1797432458678;
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm45025665e9.2.2026.12.16.06.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-Id: <DNM8MN8AJSLK.18Y2F6MW6JE2E@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
 <20261215-caucasian-onward-5ff9b25317de@spud>
In-Reply-To: <20261215-caucasian-onward-5ff9b25317de@spud>

On Wed Dec 16, 2026 at 12:27 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 10:00:23PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-umac
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  interrupts:
>> >> +    maxItems: 1
>> >> +
>> >> +  resets:
>> >
>> > No clocks?
>> >
>>=20
>> No. The only clock (TX clock selection) is handled through UMAC's
>> config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).
>
> So the source of this clock is entirely contained within the UMAC block,
> with no external crystal or PLLs involved and the ?APB? interface of this
> block requires no clock to function?

I don't know for sure, from the public sources (i.e. the HPE's=20
downstream that I mention in cover, prev submissions and u-boot=20
upstream) none of the fixed clocks modelled in hpe-gxp.dtsi is
attached to the UMAC block.

Best,
Michal
