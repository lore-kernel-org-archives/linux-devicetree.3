Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255199;
	b=qrkHPx2zkUnLnRrYYcdqfGnP1cMDICTO/3+P2R9gPe+q09eLCCRJtEMSLk+cA5KYpdH9
	 3+i3XfL8qPtkE+J5KtANUhpy+C2ilQcF/YmzbL8rsm2y5zkYSuiOcVEruqqO+v2t4pMN1
	 mKt9wjWWya9PaXI3lPZqygD6mApojMfU9zREHe6V/wVmg65pxcM34o5eWsqpQg2oN14oV
	 3/MKS7Ajoc/h3nESHMuw+MWX/bNAWdvfeyDOk6qgcu5ajFNrzZFgE5b6hTqECoup7qyan
	 qWkaXKyP3FSELpPNwQVKHoM+KQpPYLnwYZ3ZpbB/5bP7lNbSg65sU7XX5uIBwhw2JRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
	b=37TnXUHgEwHXumOH8yCB7/RVGa9xVNk2s6IkO8JKWGBJ/tZVmUW3+/NZSeMMtO9Mvwwj
	 KhbkfNHiKrnclo9O3UjifI4HD/0Fe7ilE8KcxlIafULsrJ2uNKVAnhIiTlTTYE+CDwo2j
	 D08y5QyFZMfqWDhLY0tAvOVcrkUibFlFe7fQhTc3vJ2XZdlheLZPBhCFvn38iLwQENp4p
	 wxEg7ek0Is2qEQAWfqomY/dp7jwEUrpZg/hBJTl0D4/HQK88dujg37qHphhp8gXq5sVmk
	 YZaGShIdcfy7dQRPc4ONmdDsgbKsBYF7jexAFlUnEuXejS+wRkRjx4o+IIUTTWkqjag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG8EdTeg;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1321C606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1321C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG8EdTeg
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso6310943c88.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255198; x=1797859998; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
        b=kG8EdTegYAcM6k8dBt9Sje6C7keaQFLPJX7DiuNrICJ9+t+VFC2m7XKdD2TxzDTiAi
         thduJxY3IWZU/9B6O4Ce6Hzkw6VUNWZckxohwa3QOC+zZvWb2BQ7iBk0mTWR3QLsX6PK
         6wZ7fro04J+C2lZt+lJoyxjlwQm+uyMFb1/+cIfgj5dcUY1pIPV6NGCuHyA0hAJpSztI
         ULp1TL4a35Y0hg+8ZHYzfg9+VSiF3vchSQikiqMbRa7ZyGC4ZYLrT/jdiAca+VS3dFUX
         ENU9W6ASB+2ogDTVLEutZmTQwu11efAbtdXkk71jAVv/L5qdkRn11GnPd/gqokY5QBtz
         ZgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255198; x=1797859998;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
        b=N4akCtAEIbpSplyAXaj8+kPxyqLznRpsyn3EIamYHUGD2Sk7Hq07Gic0l+qgUrPPsc
         ZwzlDDS/S3j5YSXq6bTYok9dnHXsA84tfq7GfmGNeCkcfrC8nQucvDbRkwm3vGnzLwFy
         0Uggu313GDDSyprl5Gy5Yjo7UFkzxVBIVP97j1KAlh5a0I8BEb0UPAizSosQ4Zzpgstl
         ELOMIfTu3MjyU4uQouNCaWt1tOcdFZcephTYwHp2ybqMJgYDaJtiI+KCTw/AUmw8bd6E
         BI3GC1oIU1ewSr/wLnpE69IEhBWMv90YBtcjDjZQUlXcf+ns4sLmYxPAecwwIy2aTjwW
         rg6Q==
X-Forwarded-Encrypted: i=1; AL+hErEneuj0RifkIshnKuFS2d9KBoLgT01MCUd03PU6H0FkWzhdkNVXWStm2m0blLIDGgR3xFX2LCGWN0Ne@vger.kernel.org
X-Gm-Message-State: APuU4Z+ectU+hDQEpD6tv+1VYcYb4UZ101bveWvOnxc5pOAFmF1vlLhQ
	+y0s63kMPA+R3TnS7ZPnb1Zs1nHfZspZubHg+cnhhZwhAumqn/WlaUk=
X-Gm-Gg: AZFdTZcCvmAsjurxR8W3NEb6BbJwwolukdBvwpFMUt50Vu8XomRYjMo124U0Rt2sKr5
	HLMEZjhbP11ajl6NszRPh1yt32woW38958OHnzbgTzEOa/UO3lIPDnFc6jeymeqUX2v9gS1FPs/
	E4yIBCpINYKEh4NMTAUXYf2fgNLnI3Jds75mOSB8UOo0KFdI+jUXliYiPP/L4wBvfyzB4UoeRQf
	wTuyGILJQUQVkNiRWAI498orPZrinOAUPjsBmNhK8dz8ELvesZtwgLcxC17FGFysVg9yfBQeddk
	aY6NatSkKdDn+y7mrc5U8+Simf4uxsvc1LhkBoafCalmlBd0lsoxFJz7cT0/f1N+3XyrsBvpwCi
	18QFTvOIY62X2KlUzhfeP2UQPm4EIcHkHCugb8NH7lVzUa/woQbth4LcmVNcxcrG7PFx/yDzBKF
	4N9xsovY6VP6YvOHRy9UmTzmGSntTs1LpGpjo1DOirWUgbD+dmdT56oEHz70f1Y3WqXKyspnmJ8
	zFuMo5ESCpNft1xCtiRVd+XS09Y8UaJQBdujIYmZWWBNQ0MuDKejUcG3/smstjbj4/W6EYIFv1N
	CSk450xylgSTZPeK0gySDGQ88W33ezkcH1F/OkwMizqDKXCAhUykkjq9sQFbzsifdo10R04rkWY
	MBQJJdSvrzGndYI4YV/pdcD6d
X-Received: by 2002:a05:7300:6c20:b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-389f63d1b92mr9380916eec.32.1797255198073;
        Mon, 14 Dec 2026 05:33:18 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm28508277eec.3.2026.12.14.05.33.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:33:17 -0800 (PST)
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
Date: Mon, 14 Dec 2026 10:33:12 -0300
Message-Id: <DNKHSL5QGQ0O.1UBB076SGFSOY@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Cc: "Brigham Campbell" <me@brighamcampbell.com>, "Christophe JAILLET"
 <christophe.jaillet@wanadoo.fr>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jori Koolstra" <jkoolstra@xs4all.nl>, "Shuah Khan"
 <skhan@linuxfoundation.org>, <devicetree@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 0/2] Add support for CH1115 Controller
X-Mailer: aerc 0.20.0
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1795008752.git.nico.antinori.7@gmail.com>

On Wed Nov 18, 2026 at 10:48 AM -03, Nicol=C3=A1s Antinori wrote:
> This series add support for the CH1115 Controller [1].
> It is a monochrome dot matrix OLED controller that supports several
> interfaces such as SPI and I2C.

Hello!

Following up on this patch. Please let me know if you have any feedback.

The issue found by Sashiko in patch 2 is the same as before dismissed in
the cover letter because is a false positive.

Regards,
Nicol=C3=A1s
