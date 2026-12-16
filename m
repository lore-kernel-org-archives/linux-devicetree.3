Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436751;
	b=BxaU4r0QfFbnmiRdkwFCvnoM87N4jsswtBCrKejMR1EwQMvmHklbKkjrnAYT8fgDJp1j
	 iH+Uh+QuwRJM5n+cwRXOe1LPTIvKYGVJNeW+LpUq70Dj+b3KY2Zp5PqceIvwZIQbVElLs
	 ubgQ1SnGyzIb8LiAimXuyGmiHbPqyY6kAdrqmj6zEcmiTrpZ25VZHR7NUyZsgrAiEKCPb
	 n3evpYbumnvJdBABYnaXULVSD1rTkIMDFrQUigowdVdPPWi4lRCW2bLuIXiU3JljBT+O2
	 B/YZNDOsT0l3YziF5E4/TPoIfkzDXAVWxm0GkJM5wj7oUHiw969b+oeUxHjZw07T2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
	b=obGQNWj92DmFo/e0NrDPKJ0c2uMDye5FGV8SL5PH931NNT61AchAxEe6JaOWoWpN3uKB
	 qGLdnAUPrgQQ7KhtCl3NalTWKBxv4+/vpuSaI5JK7O0b/HqBYCBde/hzt8ygdfPb2EO7E
	 VE3GDRRCmfFC2ZzGtMhLjh70zZFgfG+xK0NHdhsXzOrJKEPE3gNq86CYEQyBcvwDHVBZx
	 ClogR/VWhzTG3dnEgBCDWTa4w2J0ax/d2fQs61sLxKxCqqbfTozqW1p6IIveYi6KNBcNQ
	 LerBeMMjjUM7vyjgel5rqOjuhb5jsL8qbAgM9WESnaj0wEfbzJMLKaJ5jjKJ1lvHWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICcQMUH7;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAAB606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAAB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICcQMUH7
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03abeb440so15994801fa.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436749; x=1798041549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=ICcQMUH7vB88yYUaaVVZdA4HUcbf+Bo+0A7VCKVMS8CbWuLAV6wQvH5Fccv7U+Xy1L
         2dUDYLZc8tAIt7WNWphqm2tajptVtBkC6IQf2uocegL//Gv7OVP5PjK4bwjK2mPcMcxe
         8T6XjCo9Ym1OpOgLoMkULXLGTx/1wXavuCo3yMJQsLOISden7GinSWitOZImQJKGXyMm
         spuFnY6rzLJgbFtLHBWmcTMQlOQclWylcLyGIdWDHn/29EieZTDyGAUnNoByWBOr5ABK
         NHRZJogPVO0gahCOrYQOeCfOM5OG/uy6N5VyrBZ5KtO8Q0N3UG3paaqcYFoH4BUM0s56
         jPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436749; x=1798041549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=jmF8MOuE1502Ll2N1tCgwrnKpqXLb67QN/rbcFKpHz6HQDy5nDABm+QT3SHdU0M+TV
         He7srN4qZulwG26Gb+SYdV6DCahpMDkSvc6B+Lbp5JCLL/o0wmAE8kIJ5RuaK37/surL
         Ha+4+gDxn+3h1e47UXRoyXG/4ogGDhxnMhwaycA4Lzll6hsh955F7G60l+z3yInVesTq
         aHMEG8IdnWALrA2kV7xtpXDcbVD7HNjuO7XvMDAhapH3ycwGHL66ldxMiNTU36oxXHZd
         h7xhR945Q1pZmJ5yqrSZQh8BdqjVt0OoY3AKocEWTLT7bk5SvjAXSuzybSMSQhuYOKTH
         ifXg==
X-Forwarded-Encrypted: i=1; AL+hErGqBtLXxRzEygwHAXfMdHeEn76tgj2R3dP4uCgG1G56DTi+F+sif597qaq4P+jBwZMROzThmRUKn7RF@vger.kernel.org
X-Gm-Message-State: AB4q+uG+mnkEvYswdSzj0rm3VFwpXTnxkY8S+5nrgP8Jra8KNR6UB5Qx
	nvluyUzOzP760yRys5XNfQRHb+BHE7LcQIeWY82gRyblCAoeroQ2Zt3T
X-Gm-Gg: AZFdTZcuwHciSE5r/7Rmbgv1Mj8NqhrUR0TFB7MBSVe9ITuUVMb1OZDpqzlXimFi9ZI
	X9WtQdu/mb9pPzaTBe1vlD2LnCVFHvumbikQBew9YS2gfLWLctaZv3HLpVqBCvawEVPR7d11nl7
	LOlf84E63klaIiGb4vWoQjK2n1DmZ1EFNO5JnXyi/Iibt6W0Z/izgH8nBLON3qEdHsjtfAGWEjg
	qjGOW7PilRjip0FstqxQPKwMoibfUGBuOUfmuCA99QRa1MJdr7+28fCKDgd0CDmJdXgfDeCJBIV
	+xd21S2KIRiS0Yh3E4wutqgEU11ceD+JkJ9BR2S7wbNtu7mrEA5Q+AbUjwZpUltS3kKnPovsKS1
	VZsAuPtU6/Tb49xGOVtbEZ8w58a7n/1PPyYnX39RP0xd39QbtaXvxb2tS8B/CIjlM4qnXRfrJB5
	EC5ThvpE+hrlmfAs7MTp08sQ3K3CXdBRM5UoSIkHggO0XVhFCiqNtzH66auMXgRSxTtzNRHYJ2B
	StMYtlfa3+6F110BTigZQi5XapOv2iGObl0A+Z5N4PkS8p8/utGxv4QVTSjCI3Z+ZeIwJPuNCPf
	aIHRd5wCFI9eoHnaJTy4P97CZIyeQKMjkPO9yknBzKYwKOWCv3+GIjaERQ==
X-Received: by 2002:a2e:ac18:0:b0:3ab:4f5e:3edc with SMTP id 38308e7fff4ca-3b9c930d719mr9981811fa.15.1797436749012;
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa8f2sm7478581fa.2.2026.12.16.07.59.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:59:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:00:27 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <368146494.20261216230027@gmail.com>
To: Alexey Charkov <alchark@flipper.net>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
In-Reply-To: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com> 
  <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
X-Bat-Referred-Message: msgid:CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com?to=Nikolay%20Vostrikov%20<anergo@gmail.com>&from=Alexey%20Charkov%20<alchark@flipper.net>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[PATCH]%20arm64:%20dts:%20rockchip:%20Fix%20USB%20Type-A%20wiring%20on%20NanoPi%20NEO3%20Plus&date=20261216163304&size=0&uid=1603&baseindex=1584&action=reply
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Alexey,

On Wed, Dec 16, 2026 at 12:33:04PM +0400, Alexey Charkov wrote:
> Why phy-supply though?

I used phy-supply because the Rockchip USB2 PHY binding describes
it as the VBUS supply. You're right that USB_HOST_5V powers the
connector. The PHY only senses VBUS.

I tested your suggestion on the NanoPi NEO3 Plus. The usb-a-connector
node worked well, so I'll send v2 with that change.

Thanks,
Nikolay

