Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=88.99.38.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427619;
	b=gxAWoivvU0tl/AyFy68m+NqpMS5ZDr8SOwhE1f3X6HzIvg8i6CjwVliKxwBk9aox2hri
	 yFMO3+Yv1nqYbXld7xR7fiRLIEjkA/DjB1DPLlMMSLrsPuJMqNm4o4dCq5aUdI4X1V4gp
	 y76DIyPGxybUimhRTSaZsa2PQVddavHQIa0MNYTE66eytEXzEuedNvkg0E3a63lOY07+1
	 hp/v4I7YFJLXN3A0g0OIyNRIME15qGnjnkJw+pU8tcCpj7BmL2F/0An/5n9JXMapAh6ir
	 /ypCKy8M510nyaSrgQwfLDdSYC1Sr7hknUjmzuu3RXUgWyL67fkDReADZj0YciG+uyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427619;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Received-SPF:
	 Received:X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-PPP-Message-ID:X-PPP-Vhost:X-Virus-Scanned:
	 X-Virus-Status;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	b=M81hjGNC7JLjAd0UX1O4xvZGFY5P8D+M7oayUN5wuPcQgbjJ9Y0B2R7bjCSqh5IldYE8
	 X+HI1uDNF6PWLVdDJ9hXcBA+AeLB8tKSF/H3JwKN+kxCOUBYWLHsM+EEHNh8qEqNdNTQG
	 FusvSEsLUctenDbaPVkjSgpW5P6p6z1oHPacd6TN0SizxxjUWAh8960QfjaPZJPoMxKYN
	 3FzBosBNVHhKJOE9uXneIssJuwa7Wul2ad2iX+AMMYPkdwbCs1xKzywn85lS39r2lT3AI
	 F9HRpNAKGBR6d3czf9kgu1Z8aht4kpG0oRBTl8DnlLX/SQRQhKIa7bvmic3LiG6RnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=antheas.dev;
	spf=pass smtp.mailfrom=antheas.dev;
	dkim=pass header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=YE5IR7AJ;
	arc=none smtp.remote-ip=88.99.38.195
Received: from relay12.grserver.gr (relay12.grserver.gr [88.99.38.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90C1606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=antheas.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antheas.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=YE5IR7AJ
Received: from relay12 (localhost [127.0.0.1])
	by relay12.grserver.gr (Proxmox) with ESMTP id 40C1ABC0A7
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:40:11 +0200 (EET)
Received: from linux3247.grserver.gr (linux3247.grserver.gr [213.158.90.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by relay12.grserver.gr (Proxmox) with ESMTPS id 8CF56BBEBC
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:40:10 +0200 (EET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by linux3247.grserver.gr (Postfix) with ESMTPSA id C3C8C1FE2C7
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 01:40:09 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=antheas.dev;
	s=default; t=1796427610;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	h=Received:From:Subject:To;
	b=YE5IR7AJxGKT7BA/vuvwFbL8dR5pbiE1mIGlLlGxF3nuk060QTuTCgGmDVsYvUBHc
	 f+cY8B6C/qfrD7dE9KZzPQN5dM0V7ode22++lhVS2B/Tq1alewrTrRo80zW/8M2aVk
	 N5nURuTwrGZy3pwK6DE6SxuyRXzYcFNCM5leKuGgqoHdqqL/E3jUQr4/SuEt+IMXnT
	 rklJYwYvOrLnKy20xdGJnhFc1xR2sLymdIBDGtbc74kSzcGBYdPaHfUNrTjLSpL0ZX
	 xRkWyF9K2P/8NILVeZf16dvIN22JkTsZQXGHTHOHrcdPknMKAQO3Gop3552T4bIcY4
	 MFYieS6+slOGw==
Authentication-Results: linux3247.grserver.gr;
        spf=pass (sender IP is 209.85.214.169) smtp.mailfrom=lkml@antheas.dev smtp.helo=mail-pl1-f169.google.com
Received-SPF: pass (linux3247.grserver.gr: connection is authenticated)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f07a960666so14910915ad.1
        for <devicetree@vger.kernel.org>;
 Fri, 04 Dec 2026 15:40:09 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGB4GkHWMAWnBUR5nIL0nivyym0uBWzAV56/ZgtX0ZWpC0xbB8EkIvJRrercTG5X5r9eg+Jn82Us5Kb@vger.kernel.org
X-Gm-Message-State: AB4q+uEaUtP2wawWs6gkGiHT6/mW++t68xH5ik/YXC183x8qRtqcOdVk
	ESkwqU1um6SrMbhmMmL+XMdJ/V0u+bw6p7zKctb2Jw2wNv2BOvYKmbYUfiwBYkXz0lyJI2wSygV
	jYHQWUpLY9IARXpFJv1eTKXD8Z5KtuaU=
X-Received: by 2002:a17:903:41c3:b0:2ed:379:159f with SMTP id
 d9443c01a7336-2f1ba139d91mr30999485ad.20.1796427608403; Fri, 04 Dec 2026
 15:40:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <179642739300.1649732.12686872861267546062.b4-ty@b4>
In-Reply-To: <179642739300.1649732.12686872861267546062.b4-ty@b4>
From: Antheas Kapenekakis <lkml@antheas.dev>
Date: Sat, 5 Dec 2026 00:39:57 +0100
X-Gmail-Original-Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
X-Gm-Features: Aa3M54q_jUrblvrUoTtX7ao-bmooPt5DYKo48FU9GM467mvpQWAoR7S5m5XFo2w
Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
Subject: Re: (subset) [PATCH v9 0/3] Add initial DTS for Samsung Galaxy Book4
 Edge
To: Bjorn Andersson <andersson@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	Maxim Storetvedt <mstoretv@cern.ch>, marcus@nazgul.ch,
 marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com, johan@kernel.org,
	konradybcio@kernel.org, kirill@korins.ky
Content-Type: text/plain; charset="UTF-8"
X-PPP-Message-ID: 
 <179642761002.3485043.702130464593645610@linux3247.grserver.gr>
X-PPP-Vhost: antheas.dev
X-Virus-Scanned: clamav-milter 1.4.7 at linux3247.grserver.gr
X-Virus-Status: Clean

Hi Bjorn,
if it is not too late since I spent time reviewing the series

Reviewed-by: Antheas Kapenekakis <lkml@antheas.dev>

Sorry, I have been busy lately

Best,
Antheas

On Sat, 5 Dec 2026 at 00:37, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 22 Nov 2026 19:43:17 +0100, Maxim Storetvedt wrote:
> > This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
> > Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.
> >
> > It continues the earlier patch series started by Marcus Glocker, and the
> > previously submitted v8 [1].
> >
> > Supported:
> > - Keyboard
> > - Touchpad
> > - USB C (as init by firmware only)
> > - USB A (on 16 inch)
> > - Display
> > - HDMI
> > - WiFi
> > - Bluetooth
> > - ADSP / CDSP
> > - GPU
> > - UFS
> > - Suspend
> > - Touchscreen
> >
> > [...]
>
> Applied, thanks!
>
> [2/3] firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge
>       commit: b1e89add14cb737362e6ad117544495d73d71af1
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>
>

