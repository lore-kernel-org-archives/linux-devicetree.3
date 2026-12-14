Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252798;
	b=IwjNgCohv+3rSF44XRIVmVxpIiDxt1G11nBsmFFTlq6mW1NT+N4k0CaAYyht9VMmb9yn
	 vkHhAbOB6uGqUPkjCr0tmsvyFU/OZGdfPOHK6IKo1FlcEplwCLNZITmvMlogozq9VSrQg
	 9e9G05eIzEM30JUBgnxPbXTUmaoW80UvTpPD9fzD00V5AFC1KKICXCYDXpdSR/yTTGujH
	 gwZHNn3+lAuGRes7SM8fHjgQvykfiesJ4pJMHI/S80hjREJ+3fI1EZ3g6Xsi1rXVS+RCY
	 12Jl5Tqz2cfIF0eLVXGem+vWcJ7U0ApYREUNxk0twa3UfrEPkB/O8qCrSax0mVfuoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
	b=ro89cqvh5OzwNV9O62y2exTiWVKLh6WDF8Vca5FCdM9ik7Z6Pxu621yOkqrxHvmQ27Rv
	 3wVX6b0qCxHFmRQciEZHFqIAihM8vM3vSYhSCpt5nuHjr6DbSLpm3gQPjoK660w6pzuZP
	 u41RCnW4zrJR0o4+n8UAwrbAYEDLpQITFiR6S5XXQYDDG09wCQ7d/5mhULBMHGLMzg395
	 edB+SGpbwaEL5SlAjRFwkxBemBsm+acSlS2AR8RJmMqOqEBDUiNwDftPSh7ox5Z3aAod4
	 /QZN6r/igPaw3Py2MsBYnrANmdImig75KnAfOVC6yhcmRM9J5waPAvvkWs/oZzfptJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtKsSOjQ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A890606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A890606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtKsSOjQ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c52748f6330so458489866b.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252796; x=1797857596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=vtKsSOjQedodK/DLu+a9/c2bw4gxFGSYAIpr/gf3TWc4+JhQWSGW2szmE7/J4SlpQ1
         3uaT4qxkF4gar5/ubkvwjLx6fijNsARoUzaJ91zU20+S4XLiH0aaBY0Rf3LrnOTKF8Wd
         pjvCanuKCRhVvryg5DH3IROWmEK/hLzQyvNQBBlZT8tgDDGFN4lJyvKdFy6BXJqec2pr
         uM1jI4uYjCkYKhQHOrYR1De/Jsn60S5DZOH5nY3sq4Tv1/T2yVxQ+xb9J4Y/PhGCRAqk
         h+zszj4HAv+HycIA+m4cGvKdtvegZHP/vConpvkF4WZs5VjW+S/618ynvNPrFTJs0xeM
         +MPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252796; x=1797857596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=13S7p+rl8Vyak9ZGLzRflXmx3YHYB3yoWeHKd9YThGMPbI/pKgs5Dan6tZsbpGhUuq
         1nnIbnC68Dbq8iOzFwG0BJ0cWeDLPdIWUvW4aASvEpjtO9LKA8XdVytfIn9JxOKfapgN
         zuc5s/wl8dkmLDsKaravKk43YZmh6XtNVumvGDAyGsTOv8/IUvhnUzDA4lfzKaSCtj+Z
         BTJl3Tkdgtj0uIWQyMTZVPbn4buzrFap5NeZsI26jHFybxYZQwsSd2v2g2ayq4GfCoLw
         g2d1KiLJTUGPMWdKP1+oWqx5/6cdC4g/JAu6cJYCT/1GFXAWwkOqb1rRmN9kcyYpVjul
         aXvQ==
X-Forwarded-Encrypted: i=1; AL+hErHdbURAcNJy9i1QU0NgjnkUWyeaZ+4EXtklofyYvi6TV6ICI51T/Ejdec8wvxwDoIg5flnNR4rcqQfL@vger.kernel.org
X-Gm-Message-State: AB4q+uFyxTgvWU3/oK0ojgLW8adlhSWLI3CpCDNMDXx8Z+We+auf2XoW
	qKLg7Ppswa0AIYIHhM3cp90Km+vpRopcWse9GUvS5GKA/1yV2o8W+tnY7Jwk7VIU
X-Gm-Gg: AZFdTZeCN/2RTfdVtzdcpyEpR47TrfEtBcM/HiKYjIPFAlNdiAcLdeK4wDKZXMtKjBn
	lmawAGcOM80mdy7nEtUFvPTHxZFKSUBc3iIJ/xAX99ekGcUJd1uxnRdOOLVzjen8v4WMRmLvofG
	oZN5AwP792nlwqG3Kudh7rRYIAWyjKoVHC4OOapihJ5nUkjcsPPhJ2aYxGui0wVaOuSLqFydlUT
	xOFG9+Y1YFVT89BHSyg6no9spfMsNBSNEPYNq+69r0sF4Migellgqe4Wt/RGU+iHqNDMsbYwDcv
	ICfVDbF6yPfKcdQ+ROBIPh8XGA6Q7V8v6e2yBD6oseFWaJM77cOLa2ZNg/wj/mb+4Z39y9tRYo/
	PDQpm9CkqXrWxhcEyhEQtKdofS5fxdKvxES4BH7ZcimflgOZMWhJ3LeXC0OLjLyURhjParmbcbx
	urDkWV10h656Al/O9msPU9aG77DhK1z4ILHEmcHogcJXIxqtiWoQBSc0c9dGqky5F5FXujUoKmV
	XBcWPq4Gg5ApZ27RK1jMQeBF+73LgLbhS5TF0I7Qnb+FgO9goKIRh8Qkhlr3KJteMkb53tuFw4d
	MJS1gur0xyz3+cDyYlK3t+ccMSkuJqXhwhcLYFCfjb1rGN27XsA1Lvd913srnlL8GKNI6njjLg=
	=
X-Received: by 2002:a17:906:c114:b0:c55:908d:b598 with SMTP id a640c23a62f3a-c55f382641cmr515671466b.11.1797252796115;
        Mon, 14 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe364sm173404766b.76.2026.12.14.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:53:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Mon, 14 Dec 2026 13:53:08 +0100
Message-ID: <20261214125309.3215135-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-prophetic-debonair-ladybug-5f5282@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll>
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

Hi Krzysztof,

On Mon, Dec 14, 2026 at 11:37:31AM +0100, Krzysztof Kozlowski wrote:
> Sorry, but commit is obviously wrong, so care to provide some details
> why do you think otherwise?
> Since when SoC part of a board compatibles is an enum?

Yes, you're right. I took it from the v3 review and didn't notice that
it allows wrong pairs like bcm947622 + bcm6755. That's also why the
commit msg doesn't explain it.

v5 goes back to an own "BCM6755 based boards" entry with
const brcm,bcm6755, the BCM47622 entry stays as it is.

Wadim
