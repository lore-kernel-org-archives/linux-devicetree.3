Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796579288;
	b=2isKsWjdqbedloha+kNXmNFLPfmGmXyIc+f8Yzuz5uQzIrSZbF3KYLriF73u1SyRoEcg
	 ZJM3b2Dub1gVeUIJDz682JvFiDf5NRSJjXeIYIFgKtOKoSNFCJ48yLFDXmbHhPwaFy5Md
	 wlXl4K/WazWWKlvRE10Rn0eEQlnJrF4lSuOrlQlFz1J9w7hW9HltYwnFNbLhC3wGdmVaP
	 dXlNUwGZvpKdZuq8WIvz2o2Wzy0/qxTsYbqm43J88eqk9e9CLtMcWyvPwnUdcf5pRJrxF
	 MLd0oD2gZBawAj0U4oRmtSb0hTElIAsdBlJcQBc7r/Ul9m7v+VrBy1qTI+uQylUNGMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
	b=0NCDXC+n0TqoK6FM7xal3zo3TsKI3Wlnz6yC0nMotERo1iou4ROkQC7Hby51bA6pAD87
	 hBMScKNG4SJjVI4FN7byPtvaRGQROyTQQeGDTzPkD7xVf6Zo/f+oDsV8RC/lJw31ubjUj
	 0c/b0IdhZs/pxNPDOAoU9R7XDLoXs/q7OwpkumEXxcbD6JEju/BuiETtOnlzpXY91hlWK
	 kSInX3zm74xvZtzF/Xkx1LQTfeOnUQopGlACemEgKkU39XIqc5qQQ3uzKd79ne2LbWpm7
	 skXaBoLaMlOL0ZwsIJNfTbfbJvr6N9nq5s8Eeo1/IPqjvJSLGToxAWKAx9yap/OMkRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPdmqfIH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD1606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AD1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPdmqfIH
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483a66818edso1396206fac.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 09:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579287; cv=none;
        d=google.com; s=arc-20260327;
        b=XJTBYRQEHD60qdyT9h4ZFw1Sg1JaCtf/i8nWVChseAvNyrTNHccntsIrGLmqnXgH4e
         72f6kofhTV7Fv/LHXcY+/1UOHaIYcfE4suW/HdzvqFy5p4MFE4kMx4eM1oQ+/VbzPGzc
         3zjnn4Ph9SyXCBW3tegPdKO0qeWm5roh+kD51PRvNv4CNao3RimTS8goy0YjkZ0mZ1GT
         SS0IlWvy8nANfnt3UGauu/d8CckkrA1zzebCtZQnqvo19iN3b9Zy0SAaKrXYsmzhTsnv
         s/9ET87FXi9HSe6I8i4H2/lUHX85ziIyY7rs6/SujOQT1No1DeNGUT62xQneg8uWWDaR
         P3fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        fh=MA2jMTtciHnNXVDM7RhTGWsaqA2OyCLFRCs6zFgBmQM=;
        b=SXlZ81bnwprtwjEBIIA6Uc4W78o19kxrU8vVJRWGQrUpvhI0ZH3fi7D3iO2+f7ZEGM
         o5LJy+nXgkhSzNxz5CM3MRF4Us3pMXr2abCrnmcsORAQE4yWkL/vwbhF9s7S05awa+Fn
         XgtbT9LBXcr5EcVf05ydnHXcPrTPjGCOF0o3eHICUkPyIXCAaNL8oBuvBfVzV4/FiEwx
         TngtOymX28svrnb3fGo/D1emqQ+aN+wtqaGplOpNWEfNxETJ4RHDP9ZvunnCY6VGnPnV
         Lm9XA2Yjke0BagEM6p34tVIOXcEhyaL+cp8ZEe609A0zai4rR9KGrcqYRMW3gRFYtbpK
         ZdSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579287; x=1797184087; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=MPdmqfIHg0c2fmNWRlWemKCkJ5BchznWUONqNRrmcfM5TX/U2rYGMpcIWJQd7My0zz
         +hD4PMuEO1/EBgFb2/DQ4F/eHvTjaB75pTupxPkpwDeai8UkYgUbd33m0728RDL/Yxtl
         pDioOXk8f1pXMfReCkDHNBIGk0JLtVBhHHH5Kf3h41KvOZxu4uk9Y1U0ljnBO5EqPIYW
         PZ8auXak3Jma0jJWQUIvSLBBMWCpnIKZODsnJCg3AsQ51ZvEIvw3Jf/IuTzUgW9esl+v
         Q1wy+oXzwEqjTPPu2tlAcNCrWy1pBqoxTIHuVuhLbWfrBP0hib8EPySYSGuE5jmeMMGF
         UCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579287; x=1797184087;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=vHDKlKv7PQKNorB9Sdw0C5BY7GbUDqgWaSl68Jz0U1k5Q8TClV1q2gGNQI3v68nge+
         GM10KP/BytihTtDyxGQRE8N6XMh+IMqiS6zGuA1Bo97BYax6To8j4Xa2zD48Ox/Rx5Bk
         l0vgBxXpdDthPQBrMYk5UC7vMYvyM7N2LhG76Nx6Yo/WxJUKiLgMCk7l33ZFMZADawOZ
         MZPHKQW3Gs98D6TgmKIOEK9cUaa8oq/oynkLoPUbqoPoAM8ARNPLZ3eIcL7agzwNKeLK
         ftV681oKgvKmhZLSrWDRywliZbVucMdBaq0fTVqXeWSb5deFaMZJXmT4XhrxABC4+ZBj
         c+xw==
X-Forwarded-Encrypted: i=1; AL+hErE7vrm/SNPi4mO6PZflWaZExloUODbtYSKifhYiaBuoMlFj24b+CU9PzbthXs8j5jg007PBYpj3JL4y@vger.kernel.org
X-Gm-Message-State: APuU4Z9MbFmfA52opbWKtxZ+OTspWqSadEVco0JCpSY1yNij5uoDticy
	U0BeDfETyj/jykQOlJc9tMK+qva3e19pwdCFVTJGHcpsdjVyNtQXtrjpyZbnnKfhEPyBMGx+LX/
	a/FQDxHzCs74N8otiXQje7omDjmg9IiU=
X-Gm-Gg: AZFdTZc1QEUkgcFclzYl7d4xZUvpsqFKT0zQp5f7UwJ0oRWvQSh7cuOIHZy/XToAyFU
	cL70I5SQpuykjivIrcCx4NyAe9ihpzxZVfjBJWwWTsj+8ZWbEbiwQYwlwZ37GKEUJkTZrlDwU3y
	VkX2T55nm2ZfMKMqtp/rJJDhdd2miYh6nUxPvbKcsvnHN45O9Vmft1//WGx59PVk1EXK6tudxC6
	9XbBLfd5qJEaWKkATiFQhjWc1PDgwBvC/BI14PH+5t6MYhRguAOG/93eZQeSJVe+GG+kmQE7qgA
	Lre5FjVgMuZsg4bpX61SGr6AWMyRNLF4EU6gGBzQLEdSI9dW3FSeHUC18gas3JZ6L28PgSBc39n
	LwtEiZmoz/VrBzE7G0cCYWZZxBXVf06v+MToaTFztxi3quEouKrFl9a/jr9e+ghOgtcb47gzQYO
	BVUi5Yvl4v0SNsVoWUfWkkShVNCiCxg/E=
X-Received: by 2002:a05:6870:176f:b0:4e3:7cf0:5705 with SMTP id
 586e51a60fabf-4e3d73d445fmr6713377fac.35.1796579286891; Sun, 06 Dec 2026
 09:48:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
 <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com>
In-Reply-To: <20261206165727.71090-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 7 Dec 2026 01:47:28 +0800
X-Gm-Features: Aa3M54qOEFTrC3cz-QR1oeXoIw_TNXkAO6dZW3WBUwdGrH-DvqkqFguauJH4jpo
Message-ID: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Linus Walleij <linusw@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Wadim,

On Mon, 7 Dec 2026 at 00:57, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi William,
>
> On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> > This smp enable method was already added by Linus recently:
> > https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/
>
> Thanks, I missed this. I will drop my binding patch and rebase on
> Florian's soc/next.
>
> There is one difference on BCM47622: it has four cores and CFE wakes
> up all secondary cores together, and they all jump to the same address.
> Linus' code only supports CPU1, so with more cores I need the holding
> pen. In v2 I will send this as an extension on top of Linus' code, it
> keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
> should work like before.
There is already a patch for additional CPUs, see:
https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/

This patch can be dropped entirely.
> Linus, I hope this is ok for you, I will put you on Cc.
>
> Thanks,
> Wadim

Best regards,
Jie Feng
