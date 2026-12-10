Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936616;
	b=nZra2fLowdWzriDKSDq3ohLZCInTafuOoSqnocGsbtOOkafurYbm8OL8rktnNVE6O0nF
	 CWxyXzDxs4aXS+7tC7kPEF2a40ea4IlqH3A1e9AnGzuLSp6nKrlkKaVf06E9Bvbxo8Upo
	 /wF9S605yeag/MrUH7z9Zg/p9ThuxJOqDDM+eGv93FsJjGh+i+lA6JBttwVh6aMymrU4Q
	 zJ5GJDu0+3yGiN58YYKTioiT8QHWBJuP726jTzfxSxS+LD8x3ja1PTbfQflE/OO+7VcXK
	 oa8preW1z0SLknVwcbNchcwfZ/IjTWGtoYi1ebhvzcxx1r7zM/3StGNEJdXZmV0bopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936616;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=;
	b=jIj79uHL/JHS8Fe/oo5urMs6K2pHaXTMzwdurZ4iC48EFIQ/u9cE9Iqr5KMquYRfdHQe
	 4FwsdSknH6Tis83KH6XE8fbkmL1Dy5XkHEeiMyiy7nvuF5Y+QTlPtFm8vZFqq5lAhYK1f
	 bvBhAWMYYLw5NQUuyC506b9zyQnY/9OWXvAA5t+F49tAXXg5E2lin06EqnOu301dBaBnn
	 up9xXA1ygZSiKOUT6kzibFNZ3y3K/xrr5rlX1x4pgZtZro8TpPsGpYyytGgbCdz2+i5h+
	 NpQMmolXLzKcSZLzDEEUVpRkiknqdBv5UNVJlG+zV/ogC3X9iz35wmIe86T91s6OCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha7ZUl6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20610606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha7ZUl6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98D61F0092B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936615;
	bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ha7ZUl6zIrbypYgIWKb9BOSM4IeU459X6iHBs3XhEF2z72Ihz6fZ2Qd4bJMze9nzC
	 idsxuZjEBs3LPEZ5SDZHHgzthE3RFfhApesJDQ3XQJUqIfyzzK5xfEn0mnnjiTn4UT
	 7yXjfK5DmcXQq3s6b7Au9Zi4IpBWnafL6qnZ+pJEf4FlHL6tw+YeyBKHjm/QdeF1UV
	 DKUJapIzV7s2bRVWx4HhHoKs31Q2Vy62GN0aE2FpiYAOq4YtlU+GtFCuBTxsmVj0Vy
	 ejotc8UubNSwXusWBwjM8cIiIbmjaSHMAiA2GEScAtp/IL1OlohuuNZeeYJaucERX1
	 fv26lg8B/e7Ug==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so2277451fa.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:03:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsFhniWAIjhVOxgZQOGrkDY+ztVmFdcIzWXxgSO6VmHyjNkE90H/I5gKSAmd/ckdUpco574zDSiWb3@vger.kernel.org
X-Gm-Message-State: AB4q+uHBUE7TyuubxJafZhPcsB2FIkMoaI6tPM7u7RmKd9uXHLHNNwUj
	B1M6M9/+JcSesLaeIKUDOq6pDmCJPPGhQHcaRwXtlLRiuBqJJDyHEyYvZm0ATumGqXEU9kkro+4
	+LS24C+P9gJZaLeZpaMWkE4P2Xqe0im0=
X-Received: by 2002:a05:6512:10c4:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c50558ef1bmr95055e87.66.1796936614578; Thu, 10 Dec 2026
 13:03:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com> <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:03:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
X-Gm-Features: Aa3M54rP2hNQJHkz8bv2sr7Yud3RIVHAH711v9N3GIqFXGezaq5gzyeKAsFaqe0
Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
Subject: Re: [PATCH 3/3] gpio: zynq: Add Versal Gen 2 support for GPIO
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli <srinivas.neeli@amd.com>, 
	Michal Simek <michal.simek@amd.com>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Vasantha Likitha T
<vasanthalikitha.tandra@amd.com> wrote:

> The LPD GPIO controller of Versal Gen 2 implements the hardware banks 0
> (MIO), 3 and 4 (both EMIO), giving 90 GPIOs. Banks 1 and 2 are not
> implemented, so use GPIO_QUIRK_SPARSE_BANKS to skip them. Add the
> amd,versal2-gpio-1.0 compatible string for it.
>
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
