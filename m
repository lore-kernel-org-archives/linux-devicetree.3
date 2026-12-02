Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188057;
	b=g+GYu6Z/Y7DKTmNy+lEiublGYnd4ERcKheJ8hO6pMdfxjghh3BNgWEr8wUumm23IZcu3
	 Ol+QVxklotxulFQ6h3l48q/1j0GJ2seRcQLr1rcIVaZBDEIzQu69Z6FHY/R0tEydymCSe
	 hW7B8KGEAXy/g5AyttNdZyMt9SNiGFOpK7vpSDdXlWlqsngaF5EGwNQAu4wK/efwKzR0C
	 JeGFeRwWZ0q8C1TJ/seYwJybKLScwJ4pooTayn7QyLuK2rm6G7qsjufnUzWbmYb/YYVft
	 LI5jtaDtYck9IxGR9qPVc3QCggNrKoJLW5w+/1MPF/On/oMgEYgv8NuFO+6/UP6dADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188057;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
	b=vpEt84RqeypHhqtag3bB7gpyqowsjktKr8Efw8P9Vwt0w9Tx6mop2/IxCwV4uOSpHhEx
	 xsQA3ree854PpU2/A4N00pjlRdBz+C5lqPGPk5ZjdJ4GD6wE/WSDPNznhCx9nEYmp6r4n
	 CNR/IWrxdKmwhmkJxxPOBAqvbZL08XNVqzJ4vssZtyKIR8rkTL01arCXPHu8s73pdqB1p
	 HqT1Ar3kxfTtSgv/mN4M64pOZ9nJX6mVzR45+S3LewchPMw5keCRqyB2WZKLso4ALlVt/
	 lzYof41Qp8QJob6fsQqLb5dV3HFjKkq2ot5TcSLhXFvOL1DKJ7hd3qvI05unLsOwKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KxCYLvHp;
	arc=none smtp.remote-ip=209.85.222.98
Received: from mail-ua1-f98.google.com (mail-ua1-f98.google.com [209.85.222.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6115B606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6115B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KxCYLvHp
Received: by mail-ua1-f98.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso6632545241.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:07:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188056; x=1796792856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=0R7bB1IhYCT5WSdINnUc/mstcWleDkiXATap1FZE/iDmG14NUGYIwMil12VN/9lr25
         ZEqPuqMhfpl96pUXIJWR6x9LVX/fDhHmvVe8AOzJPA/5FvVWEklJxjq3UrCzwH7CvII1
         dNwUmjkF/ECJuKo048rRqLGXXkjJ5jvna74c1GQEQWIOML5SW/tDhBv0CprQyVTLBFuV
         tUCTAVPrRYn+QSbtrim4rewyItByjUo4w5A0aOR8ePJyumkC9kJFR+WFkkPItI/ZT6rI
         g59430WGLQSmC3BsgPNee8iv7gGS/lv8xI5nCJQ3XMUvm3AikvlOBDsgiFFHxeBGr3Dp
         pVeQ==
X-Forwarded-Encrypted: i=1; AL+hErGdBM83ahoi5ybDKSF2zmcy6qO+a3k1NERl0tTmLsP24gc3H12Bv7MMKs23uAPPm5dgpD1qi8Njuvkd@vger.kernel.org
X-Gm-Message-State: APuU4Z88qqPHptFq33jNPqH6YKLlIL4OZmDY6Z9wevBnhh3Ow5PRhmho
	aMJw6whCCgOAZoOZFNCGSuupKeIhb182bu4GDkutFndHw9535tfni22dz8cbQ5kmpEFKTi779CW
	DI0QQFP02vk+jwH2wM2d16ei1/COgdgRASUFLJMkRXS0Xxco5AkI2LQEdvE1JyIReJUPBWKjeDi
	0VjbHQQec5+3BF3B87ChmCDfrkAVeExwnrSXLfv9/HmEXOPPTIkBcKK1H86HFfHiG+HaQBJGC1z
	DVdTSt0shML+t494BnWkQ==
X-Gm-Gg: AZFdTZeOAhJM0tuOR3cb2z2b2mKwnvy3cwqXYEEOXm3dAMDSZTJKqgoNM6UofUFlPB3
	HzeOFrEhREj1YpXvsc6qnVEb0yvj3WB29N7NIczaOs/8jhQuEMu/pyZzz00gqz2snl76hEzfTfV
	0dja7LVUaBAECAiU/TU4aooWyYVzqkyg5mWHJ4A/8aszuqfp29efyY1ZlDoH0AMeu2y4HuAKtyz
	Vj/OGAKOQluCzbMfq1XWeAcTo0DpkUr3xF2Fn5FzmpV1yTibF1dQ0kNOFtFJvCrGeDwm9SrApDB
	0LynuQ5XC4IlrDHzd25QUFZw6nFpXrlpFSC++MsTbqgnE8ChufOLevQlmLQccUl23sotteI1Ydh
	rIJ4HjoUNodM1Inp/Q6cC3QyVLgUAby97KmXspsXql6TMGKE7OzmO17bUDkB1jy/o29o49XoxNH
	6OHuj6nwPWclZaMGjeSteFk2id78rbNzqArZ3fH5y5SaU=
X-Received: by 2002:a05:6102:4245:b0:7ce:62a0:6a14 with SMTP id ada2fe7eead31-7d7393908e2mr25996257137.9.1796188056254;
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e14451esm3020526241.11.2026.12.01.21.07.35
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so8606654a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188055; x=1796792855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=KxCYLvHp0VmPESdFJUvXezeWdXjkDczPIJ4JGASm5hytycqiC048q6IGx6/UO3zxAB
         aD5FSZXZWzHekjWwAlwt1xOKawPAzR4RKa8eQP6zWNcF8sA/TTnlpFD+28Tfc4yENY+M
         LXfGDTfvsy8YHD6MIfLdg7X5WE1KapRfe3V68=
X-Forwarded-Encrypted: i=1; AL+hErHjzt3IA/Zc3eGPm+qWEM3B0RC+ys0dOUZhwhiD5o9AmSRUk8veNgp1BpRjiJPXyWQtb6ePD91XAbFI@vger.kernel.org
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046348a91.19.1796188055105;
        Tue, 01 Dec 2026 21:07:35 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046331a91.19.1796188054689;
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45326054a91.14.2026.12.01.21.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: bcm2835: remove redundant CM1 LED node
Date: Tue,  1 Dec 2026 21:07:32 -0800
Message-ID: <20261202050732.4065873-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122090754.193072-1-artem122novak@gmail.com>
References: <20261122090754.193072-1-artem122novak@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 03:07:54 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> The CM1 device tree include already configures the activity LED
> through the &led_act override. Remove the redundant child node
> under leds, keeping the CM1-specific GPIO assignment intact.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
