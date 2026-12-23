Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015277;
	b=lw+qjHzKDiXfAgb39JEj0wzM+fXPL8a6zqd73EV5+PHLjDZ0NloCX80ukFcDGD1K1IDP
	 Im98mCHhyze3zDMfez9BOHrPUlmZJbfjTWcT1HWDV3+X+O5eKUNlVnoskw+2HsEX0NSu1
	 9H79PYsXC+yFiFW7ehG4ITMVr3jp36wJ5UDKyoLL8PU9WvkTa5t3gz4KpJn02XOM4hozm
	 +MI7BtDxJ92cXSKtd9nMIuca/dcIpLWjdKDmmyhCq1Rs5kdBqJSgz2AurjYLTrfdSJTjZ
	 rrTqedBIoLGcqB7UPNj0kUpCfRPRsN9x7huHD/fcEhcFm0doyltL5Mxm9a8kjn4x1/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
	b=W9IOvGd9oClOex3PhZ97jZS8J3soCc6FEY1y9tiphveeven3txnE0lOjgZtHYlt5ybHO
	 cQ9XfG37xexhAcGpOEJj/fIHNC37zFBflHcwzvjXZY6UATlY2OJC5ZP9B50zReusSfutq
	 FEP/EajggRPkRrCASEzx/n/MUlsxF+HJHqrZfK8/PP0XuA7t6GfnUFGnNtIv/tauIrThq
	 HrNLl7wPLm5zQkqfkf+BPwYFe5BUCpWfWmo6tXmZ2bMfHvTXnAfDKykCZ8kPBJkJDndev
	 jWpT/1IDl42+vPinuHzV/JAzk8RdSByb6sPb+DX742YGRglKWOC1ie4keWbtlwv3zhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84367606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84367606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560211b9935so13944171cf.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:41:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015276; cv=none;
        d=google.com; s=arc-20260327;
        b=TM9D2oFdBC8YWputIXf/2lPsLURzG4GTg7VFXaxHyUT4dx1hlAvu6DY38+pwgypY2s
         K2OdG929uDqiU9u8QrlMthzGFIFhJlBp6rLZMCxPLmT5Y0RaZYo4NkoygHuq6nWe9VJl
         RCLH2sIySfZJvdmDbJYqwJKT+2dSKwAb/Zj0oTKAMoOPFnN6ay615QHuRUtNN1LdLJtj
         HEAq5rbZoHpRyEGhLVV1RpbnhBLFBYlt3kcGg2kNnlaHv+V5dVL+xehFXtouMxRObTzp
         /SeBoKRJCVE1LpsnQKEo8gWg74ur2nHpRLPw+zFEatYrCxEUjcz6EBwCD5YcTd8ArNOL
         /7wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        fh=NTi9FDUQcEwfiUe7ugmVxa1coa3OCWJycQ/f8nj3jsA=;
        b=jfY6ALbm/pdkR4vry5Gzqh9KiqGxujuRx/clLrO+i7z45l7f1onYpHPCC6j9wAbD7g
         D5uENVA2Kea2gtW56o/65A9ifku4vORrnmXKlKy1FLrL4e1dkOmONIy385XAsrgor01b
         deSj3LAoMopXd4Gqk6doqqj3pP0+5b47NAoz2ObsnG6ApEMYDQK3itzirLRcrwOXjFMX
         Wo5y/zL2RNDzxAQ805lTUGXbokK45yqjJFGCYH3Gok/0eXt6FEnre/PcBRhS4dhxEsNr
         quZxV91C/LLPOOPGUSSZPbLS0I7wuEWzjUCCBLSKyv24Ol2aO3Ev1qcPy4DdmSwx1rlI
         YYHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015276; x=1798620076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=eG5yG2w3FmVhTgok4SqO7q3N/IYrsFe6oyhkOMljzh3Tim1mxHrAQQIWhvtP68bneS
         OWYmnf4MT65Jzxu5ViQtwd8JxFDAEjq1ZiQk7ndQwOjkW8xekJRhayOSWJEvIDxWdcxt
         myEyv5LieWrHGA5E6tTqGJfGiGK2ZRrSAhvYL/bCd0k31RcJ+6obSTHwGDhr9rF3cvvS
         GABb2SYWGCnhuI7feK/RW++LdWZek4BrtfokqV4LgErTZMmyUjcajWEZcX1G2CBkCLSL
         hlso5VaIl4cc1GTWQfhbE56oxP3Dh6Q8NRWsUCOpjyci1IVa6IsCP4WwzpYPz1s+0iDz
         hmbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015276; x=1798620076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=oYTk9+mNB6HpDuG6GVAHkCjwNlLOvkbywFG1NL0mUHCLE7UAo59yoYij11JPKsG/fR
         menxKMD8GygQ4wLQp3euLqMBQX9N7Hfj+UObfrbeGbKa4psYEHwp/MrCIbKpivHSBMXk
         oQR9AZTg9XC7rIELCIX5VJfa/Q6Aqfb8m3iGa+2cLe5l5fHObwjiB31Vr2DBVZlT4SX0
         sfoA1sZZx9eNHTK8/k6SXOgUY9svJJiQe4+fksJJ77ua1SMblWTDk8bhQKH5z1woty+I
         7Z4axeutR2JM3WjJK43NoUP55WpMbmU0YrlhmQ2aQyvG42j2jIBfa1MYMObKB3XTUA+l
         udkw==
X-Forwarded-Encrypted: i=1; AL+hErFZB43/x99r5ZN0YhS8t8tMEE5fZbYbSmNYFMWTQ0OaRbqX1YbDuIdFtAqfdBO8HjVir8DO6XXk65e6@vger.kernel.org
X-Gm-Message-State: AB4q+uHJRCJkMYNr6qS8r+prSTGE/SLJ1+2uNJf3K81c/K+mpH44ptSF
	+obT2L072A+Dp2Xnf5x7PdkSvkVhseb1UHzRSeNKC8APncXvtIOqNTS0nWgKxYwn9LQBkNi9C1B
	d6duBQmUDwhL4g5z5FzlCUgzXDrFwhqeAT1QmlbQ=
X-Gm-Gg: AZFdTZenHSkGLpDB0wGTf0GmzGE6f3oOi8Eaq/xV2b6pgXg9UEmOkcxYGH7JEeUPHP6
	YQFqmJp4MnF5Jsen2Jht723Zh78v7mn5Q9fpHLGcd5nYwzsUC+ArAeRTrFHX0EX6lMzzBgu2PsY
	pjryg69z1lPhnUUmHwpjA45HzYpt0eoKZVVdfOTHVYlLeOw3QyIhT4VrBWyCEdaqT38R74J2Dlf
	vdWc+LqdT9GpRy3K3uHhhcErs8+lNB2rDuN0nfEiZCnzPr0OtxqHvexYu73WIp2qz6yOxqCPDMH
	K5tpjd6mDZnzhFvE8/VPKHR+2e58jpVE19BJeYrxcxt6lAO5njiS30r4TY6OcHZ7PFtuqYDbry4
	viJATEUtxDK/sBEO3qwIcZYNttWw2VV7XHSnny64kjb/gVKq5fTO2B+OnvpdZbLMpL0SEaf/MV8
	Q=
X-Received: by 2002:ac8:5f82:0:b0:55f:bbc0:7d22 with SMTP id
 d75a77b69052e-5608f525c8emr92473731cf.61.1798015276636; Wed, 23 Dec 2026
 00:41:16 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 23 Dec 2026 17:41:15 +0900
X-Gm-Features: Aa3M54r1JH_EmEgsPOatdAkkkP4K3N4fLkz9ByWqdguP8cxV2nz-xJ1YJE9eFe0
Message-ID: <CAKr_iV4Xb+yB=UP3sq_Jdut-pxSFeuT8Yf=aLuJFLJ6Zc4-FKg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryder,

On Wed, Dec 23, 2026 at 4:10=E2=80=AFPM Ryder Lee <ryder.lee@mediatek.com> =
wrote:
> @@ -68,6 +68,7 @@
>  #define DRV_NAME               "mtk-wdt"
>  #define DRV_VERSION            "1.0"
>
> +#define MT7629_TOPRGU_SW_RST_NUM       13
>  #define MT6589_TOPRGU_SW_RST_NUM       12
>  #define MT7988_TOPRGU_SW_RST_NUM       24

Please sort by model number.

> +static const struct mtk_wdt_data mt7629_data =3D {
> +       .toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
> +};

Best regards,
Akari
