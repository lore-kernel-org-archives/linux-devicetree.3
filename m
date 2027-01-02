Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798899105;
	b=Qd92E7VP1HGGXrfpsSRZ/3q0rIYmjaCRRcsQsHxVnPgmy39JuGsba99FJpMuJuZIx5ul
	 sbacCRUCGhNJjoJ8tn8lA+Wmf5Sw6FZuUv58/5aL5onii0iJ8M97YlTqV8PQ9cYE7+Apx
	 /941zMk3UcwA2w/gxfoLz+5cYObhPRR6l6ljyywBW33dVbK7A7VuMjhS6qCM64Psed++W
	 XMImvU4iFNZAZ4dO0u33ViHVh5lMRM1xaeEfQeXKIGS/es5QYh38VKy/WE4n/lWUnBWEG
	 N/SShOpXxneBxZajwCbtDHeh7ZxkrXxxHqqGq4S417IhJbwIWhB66AzR/36rzCYZGkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
	b=MJH7hGq4+vRPt2hLxYRnmvmyWThORQwxcAJaQYBC9rzOyShCUwA/PQorBiwu223NbPv9
	 WHcMULl2XWD28SFqbsdd9O8OLfnpn1h24gQlFa1JHVWYBmQesNyF6F+CYar5AP/U7Gmk6
	 aO+H9AeTnd8k9Pl9S7eGLWkpKdOgpJuLq3LPL/gU/KIVuMcl8xXUuJrz2YNvEdm7u376t
	 s25qwcVkF7OZa0SCDdAHeF7TRcskvgy8KuqjFiUMAf75uHHJyy6HBpCfjtrJ8sQt/UYBC
	 KFlhXlge3ECuA3bC18QNT7pDvDiuQ4HAqrF6LLk6S0ujMr7+xk8P0NkaxoVYJc1tY2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E315606A688
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E315606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-732d3364b75so5248028eaf.3
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798899104; cv=none;
        d=google.com; s=arc-20260327;
        b=J1gzuiaE/iBuN9pJgWMOJ2NB6X0cMBWuxajXSEXqMwP60/iM++b212ri1pm3CuxmxQ
         igV9ui6KhQUkBNgacbw36SVjWdyyHn1BdLIonKSfHeR4eLBm9MMoPOjmFOSm7GugmMPN
         qGrCsqgKgzpXVD3nOomZQntbKQcma3yGzWbl37FEw5OYkkCUjElH0GsfmYrNEiaBeKpt
         i4gq6EEEVGFa/KznuuxO4CyxnE/Oj+OcW6joi+yIoAygND9YkPNLm0bDYsWdA5V2bvmE
         qhwMmtt6LnuMp159NvNHGKe1sdJSFD/yqh+7j8ua4F4j2wQGwzGTNtOZVnUceKGqkZpu
         Rvew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        fh=H6l+PXg2txZsp2p9m6T14J0q0Bjw08rrkSzc9HwoRco=;
        b=VY0JKsK6lDM6hcrmLg1euwTDqJNbRyi7r85UBgne1t3c3bPjF1q4SKT9h8jRRdMtA1
         69aqdQZ3GfsfaI3WzZnZEhZzgaXz/Y7JZxEuAmJwaDk0uzhUmyrlHRRyGk5TgYYFlWVh
         jLpZP47JIz3PrQFkYVKg37TO4FjV+7aSUEi82mTyigVV5y+xBlrb1S9s69WEZ0VhILBB
         GQ1T8PogiSJnTxfXvBu96GuqRDZfEyiUUa4q6qr7UzhYZRudGUfwWSHl9o5nNRCsBGux
         cmQ6YNtx/SKVJmYPl8HE5TQrKgGduRT1F4WVUiMw1eF4zr4wjkmBEnZw8Gl/xONzWmCT
         9rsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899104; x=1799503904; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=ceuhcuPbFfZ2SCjCBo3JpIKsgwKK1Bp/DUT32cjoTkOK3nc0AohHBG1zAIcD6fcfsX
         gjJuvFHw0jpTdGan1wN8cFOlhhuPE2BwWoAmadQh/5lhoOn6vX7+EASZWYr1G6o1EDdM
         QuLivlBcNUGzK1dvMyU7r1K1rkYdJAAUey6AdQMR8NWk02XX1H5BYFlJHIATZGkDS4GQ
         w3W9YEJTD00tm4+ZC0yUbdkzzQeW/VbOd26f+mp+88v5wE5GSuDfHlVgn90CoIX8Ng2N
         EMYZNXb/QDTcet3F8C4TPRzgb+ltWr5gHvxXFh0TlKmksAVt6kQ18AkCOBn8OFxSxChx
         PmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899104; x=1799503904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=YU9Ka4CDk87Eq8gOWny6IcfA7KWG+ryr8ACmsUmVEuEwzdc3teKOBWRFMQb0NhBTMX
         gZdhup8XTYX9fjcIK5iV00/FEM6WBzJBep6TM9+/b3Yo+z8y0gRvRrbh7QonnLCsGtHu
         E39SpMjPRM1V66XNZ9L8Rq3JSdLu9HF7GXy83JpCmtzvQM0freVRjTExUQELJt7UZ9EJ
         axIvp0Y3ajw9qygGKjT62GWEvgHpRKQVzqCmKV7AdHIGhYIwIF+iAUeJA65RKKNJAici
         J68BrgyOZK8H2JsGqhjQuSBl2fFvX0iosBpW6lLTLdX+51v/r59RcMV0KpijfAotXzhX
         EZ2w==
X-Forwarded-Encrypted: i=1; AL+hErEowckXJ6+LnzjyJOpQneTEhKP+jaTEJ9qmcGaOvSbXNUxlfY2OPmnsLY8GuMnL2+tA9K0Xn81+vPbT@vger.kernel.org
X-Gm-Message-State: AB4q+uG5I1UFClndnMX8R3/lrKGF870mGAB9/M0SLD0UGj1oTvOxC4m6
	naf+5z8d2+RcE/YCtc5l8PW/pjPnvZCgJW+i+YFCGRXU87lBBldVGLrZmraMUFwYlsqzx+1ApVt
	Yjrj1eYCV58FuPUG9eLmNs6oIrLnGFFg=
X-Gm-Gg: AZFdTZd4wmm3sdbu8ys7Wt2V3nUiwIWbYQtmwN6rFNoLHIbWpvL4IbP1q10weSLrqc2
	wD/U75wb0b3W/8ob3j1KorbPgXfuGMxe/cbGAgXRazkz+kYr4SQ41uqR0pDjlaE90JRmtaWuNlS
	i1LknfiYF7yv9k3bWeK0QT+vtD4dDd8X7R/qo46pvF/KcB6Mc7UIi9gIISW9e158RYWxqeCZd4z
	PLfX2E7a3fpc0HWIFSJQXkJRP+QzMAGqPL1f8xahQXdp2pU6csdAkzjInC4utm0hc/bo0XkUj/l
	ipRr9E2yM+PPQf7pOraBl4NcQFasosbcfrjnHHkPzUevkghnnwv2Je3St+14DLbSOc5od1cJTM6
	pEBM8wfq2RBvsqcrpuI/xa8L3n4R3jXh5klBp/QbpHEB9EHJ8jzsJCOySEGe63npdvX1Qm1nayx
	Qz8ozMXvdS+YPO89pu20pkZashVmDmRaHnayCHwtpCEEo8C1DlVH1Z
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr20276342eaf.8.1798899104315; Sat, 02 Jan 2027
 06:11:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224073316.285601-1-hjf3108@gmail.com> <20261224073316.285601-8-hjf3108@gmail.com>
 <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
In-Reply-To: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 22:11:08 +0800
X-Gm-Features: Aa3M54p2U8INH3hYYLnAdpAQcoqk5VSDPN4WwSFpdwsU6ypWnVQBeYA_l7aQ9t8
Message-ID: <CABOQOSVMYsEnfz6p_T9_46Mit==6x70o1HWvHJw8fFqmp3jWgg@mail.gmail.com>
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 01:28, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
>
>
> On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> > The BCM47622 has a PMC3 complex with the Power Management Bus.
> >
> > Add it with its own specific data.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
>
> OK, this one will have to go through the same tree as the binding, I
> could take patches #1 and #7, or provide a tag for this one, which ever
> way works best.
Thanks for the review. I think the tag works best, since the binding
it extends is only in Lee's MFD tree so far.
> Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
I take this as an Acked-by: in v2.
> --
> Florian
>
