Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621240;
	b=LnSGi/dXCMItUKQ6D8gv8Z/279GIiepq2ayEz08ckfYjUkFTmhRlwGAjmhqCDFUNGxre
	 cAutUmpQOupj0ZOCOr4CJ2zE0sCM4hIHfgR5JdFNP2us9+8BU21GMCDAgJYupzi7IiQ2t
	 BK7yHWo0T5oDZqmSViyR2rkqNQfU5rO/nqwhNPLcIQ2M9MO2CEWoYfdUmr1WJ0HcgGnNl
	 mP+qaSY9xfmgK8AQKyAiOLyhs8hmZECg/zfa2V607MvJMlsYy3YVX+Jb88q1kph2Xi9ai
	 atPxzl7Vo1ykaOrIRHGXJDVvpJmvP6CHnrmOM4RYa2+2I+XsqpxC6ZZrMWcDoQB37KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
	b=LfQoGi6ccMnuabgTZGnHjt4uUIB/oYWQLJ700SHuR+XOudNrNtECMj1YiOdSLw7fu6CL
	 IP4bfjQQtXG1VwhmMkKEhqn11PClH083/ocZvWKFQtUEeBueEdcPLLdSGSfqT82BXC3vi
	 hmbtbdnaAHWrIg1ldSVb749DAiyf04egDhFon+ThZR+KgsJ4fFMXNdB04tGyiHr9JUXgb
	 k+sTSkQwloRumgfuP2jAnP8Q1kGhe7a9eUbWMm54s7tQrOHNTCSCSH5GIWBTHY4UIz0W7
	 IZzoZAH1eydDp4hc55QOYcM6bPmHOWsfSadiWm+mN3u7cdEwwtkYdlgdk9qCt7H23Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759C4606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759C4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so1988813d50.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621239; cv=none;
        d=google.com; s=arc-20260327;
        b=gvmKowDoBa7Ook0gCojUnsPkLWXGAdaah+qJX5Cmy1a7+16MD3nlwPADgur+q5LKDQ
         B1SLkSOwtrtpUGCC5L35oKMzIicdT2La0peduv9ufGakqRv6Gq6CycjUBe44Y40DTNT4
         3NBgWUthRHFwzMJmNqGr/6/9EU3E2PKeESIGKRqksrbjmSWyWA4umZeFvaP9Vb+kxDw5
         GDvT7ls35SHfaA94qG0B+jq1cZuSd7Sh7bSztnLDaV6o9ergdUTZg9VLFGLT5PMOJ9gA
         Fce6OuKTfYzfy5fs4y7Xqdh3o3SzWdzCCjPKLcyHzFCiPApOUKKvL6Vyvwal/PzXNLGx
         jKHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        fh=cNi0lTnhxM40NAnPyErZsLHEyuZMF6+VTCZ6PTdebYA=;
        b=jGM/XERvi/FEM+sfDzC5aHP3mo6MJEGuX03IRKgS8CsCPBCwa4sYBpe6l9YRmkAQ1Z
         5xwvEw4W/ISHykphm3j0bCQeYBpWQ5vZ6JOGMyumYNZ4Wmi09lPTBxqBbN/38B65FsaJ
         0OKoDXJCmpjvHUfVSIGtVAVEEGy/pnGcl7ag6shOYk1/5dqvfE+aIQVyjKpwZcWDZkuj
         e5Xcb9evGJLbtZElSqB4gCRbM1XR8aNR6OTMKtZQ3ysjSTweUa4iEf5w20vobgqhwY8C
         unS2fY7RzMSsj6fW+0nnN/zecXb+KaLgzbW0gL5tVXTQStoJV2kXXQTUJpFkUadZtWfy
         C60Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621239; x=1798226039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=EHEyUXanj2OqNVIjKMeOvp3xGGqB6Iy0IAuPunpWhII8wvYR8NIQGBn9Xt3R2uAn9w
         k21pYaVxXqh5YmkzJjZQrglKyAdmtzZ5dYVkvnSNUFbHiLgeWSaqKuGsb/IdfKk0cgJq
         XP1baiHJeHZ6IUifckiypN5GnTL8je3kHDLnswyhC5wtZ26IsOHD4L80N1U3IWIaI1kS
         8mqw83jhqFIqTcK9oMABOMEXnBRZhiovVEctOGyoDU6eBLjKnRYX/A1gR95I2D3Wpfzg
         fM5TycccEMR+RsdU8ZXkHOLK0ct2cCrSCZYLpir5YLFxwa0+FaPZVcatq1Ujo7YI0VDV
         R0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621239; x=1798226039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=eaD2s1oDSGDa2HswnZBwQfpEiV1oWQig3CovdK3e3YZ3GF+Sik8ppoMZVi4lo1b/vF
         tJwgDckCzXV70D5MyB7i2HpQXIkLH4wz3RUzaMqW/qwT20lLhsLHFsSx6MFaoAl0ghGT
         BlwUjiSp9iXUyPHZ4G/Ck1ERZBLE06CAffs41K3IQJvLiAatgG8L1XqxnrMuxmzcuqfb
         Ns2VY/cqL18eXdViTxddVB7hYsVUYSbC8EL9UjFo+R7lrPe5qBoxmcd7qLDJToWRueUq
         YumCW6tuVRICAFes14zdCr9inSNAusKDwoALffg+XY6YVfyzn+TLtSWCs3yEIgzGiO12
         sEuQ==
X-Forwarded-Encrypted: i=1; AL+hErGf9vijllzLfjalZalnvu2H+EkiJZ9KyPaeNsf+nl23m+DZWFLO/jsdfda/SES8eTB1fXE/0pY3sdJV@vger.kernel.org
X-Gm-Message-State: AB4q+uGD4b5d1e09xGCDSW5iXt1KmLUO+YBlh7zrzmL7aC6VPdSpWBie
	oqQ8FHD7n7JFR3X6MAPIx+dbsTXLjJPqjFWRyPv+aI1s6rb+k48VALGAPBxaNjqN9f+0W4IcqqX
	zM1z3WformNfEHZLOak/g7qTvxTo5hBU=
X-Gm-Gg: AZFdTZc0jance4CXlpuL0vNwOeNPB+U0FJNrW6FxLr8LJ1PToqinEnWcsjsNyRzxf4l
	M4RX1Hb3YKeoxFOASlVxj8KV9gFfUIrwPtCrwW8cSh9rL3l1bkj+sx9sjaA2c/ArWHly0w45Y24
	a9A2YX3pBB8TlZ/dwt/4MU9Tmdjnr7FL9uD+S9N2sXUHfsDqMSBX6eIrhnKuBoidcZz5+uSpfcV
	+Vbs3hKd9atozIA5FP7zazU/t9bNbJ6sZfpCGaNPSdpa8mJhJ13Iamm0kkGG3Yw7XJAjG6/JsGr
	4CArsmiR2/40tZiNMuGPX0wkBhQki93qPs60ciWjlphFsRtxt3fjnFR9UCeqIeapRmapB7YXjns
	k2hoLEiE4Cx35h/SbmJx+TSVpPbwFSUw/N949wVFF2mAu6+PPz32EueA6L5LmQRt0aTcAXzcZ8P
	TTtunbYkA254QQeA==
X-Received: by 2002:a05:690e:150b:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-680cfa9e8b0mr1400966d50.105.1797621239142; Fri, 18 Dec 2026
 11:13:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com> <ayVpQGGG2SibpSlD@monoceros>
In-Reply-To: <ayVpQGGG2SibpSlD@monoceros>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:13:48 +0100
X-Gm-Features: Aa3M54qAyqu_KmxFY_yw1tlrqlOar8RCOwFBj51V-f_RHr5UNmAxcQpyOe1su3w
Message-ID: <CALcvxfGvYd6_zUNL71LNDF0EeVo+WJO0S=b=8K0bavN3Bfw7xg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:18=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
> Please don't include <linux/mod_devicetable.h>. You only need
> of_device_id in your driver and <linux/i2c.h> already gives you that.
> So there is no need for a replacement.

Sorry about that, I will drop it in v4. v3 no longer parses the
devicetree itself, so <linux/of.h> went, and I added this one for
of_device_id.

Regards,
Michiel
