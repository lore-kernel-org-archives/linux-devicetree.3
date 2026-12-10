Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936566;
	b=a0cTXYpuEVFBSy8qFwYUbKQqkaBwatA8c2cTBJWTN2yEXobEO9cPUP29tTdIyBODaPs/
	 in1ObRxuZnGThDRkH64ijb5RtpP4q8gJeNUu1eaWg8PIuYVRBmoO9lVeteUne70ApTcx1
	 HpiwY7ouTnPOALT51HHieaVeP4dmtER6i8uVFgzARSOOO6ljPuvWVLE+YU9WU2cPnDLcW
	 lZSj8w5haXASuDFkhKOSanWVdgWfU5DxeAKOzI57HyxCnbquhekSxDWsJV5KfgNhcnxFb
	 8UZY2D6FpA/WjVKy8V4888B2atxqOPMe4pPxhzyfzexoht/IKNGR85/CO04vtufyqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936566;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6QpSJWkEZibjWX8kgiRKknWIHp6pCgBf9VUwFaLqgvs=;
	b=oy+muvkVAAWN+p/2XLjhA0SkkpQ67w6YTKwGV09IMr/qQRrLno6mvdQOLyg6vwMJXvH4
	 9Xa2dUULQHFJXaORt3t1vWmx7UwiqPUTASrx6hwAxyI7mCEsfSRFV80W+GDN4zgQj9gwB
	 +/yX4HEQ84OOg+O8Cps5XwS4g+NM4+7dYvD2W9N8jdlukFanqTle5JoG5xWW437bkCcCL
	 XoSGkgMZzqEFGwkUj4SExHOkKwqvjpgbt0zl2790+SxDVIc2TohHM5i8b3F/9yRj9wSOP
	 xJBDaXz22FztWbzjnpiExPhAZ+1mPwJQ+z8J6BgTOkdmvs2hv4orXVocgsa3oCYadWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo4gjJk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15DF606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo4gjJk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0711F00A10
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936565;
	bh=6QpSJWkEZibjWX8kgiRKknWIHp6pCgBf9VUwFaLqgvs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bo4gjJk3qC7Lbcn5cc4R2zR2zB1LD0z5HaxiPoO/Zd1DDHvug17g/61JiNoxVx4j+
	 o1WKnuuBJb+tv3e++7Ab4DdbatgeGBzxRr5gkh2ffuAF0pvh3E4MnRcUxXqhjp1vFB
	 ZKgv1tWgHE/FIUcwdSXKyZ8Bl+MRy9V083mSZZ1psAFTJivLFglDMYtKCpMSjTKNtK
	 5stkf99ZPMP8zYXJ3NtscMAgXwBmdyghBawDAvmYYwRlvCyVqEnc4alrvxPRQl+g+l
	 VVKN07rScTqSUhPAFhdfHMcw/t2FZ7/Hh8yqH0O3CkN/2edcvllkZhB3q/cwUlYRin
	 Jpt5xeQl6YEUA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so180656e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:02:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGN70bLgYPoWEEz/prNY2W59CPEaDBqcJcoM1l067XlnmGZjX3X4LouArRm7Jg3wGBgHT9qlT1l0BuS@vger.kernel.org
X-Gm-Message-State: AB4q+uFMOeKG2tSQBE6OD8xktD+E9UdP08/+EQLbDl4OatzVtSID6cFv
	tcZA4iczvZYo15wTZHQoj6I4YhMJ9P3tDsLWXPaTOlbBJoI32XZCxH9WZfgjlxXXzeTg1l0R80v
	nR8DxPWiWpfrA6uNXoq6kX7KLToPNnwE=
X-Received: by 2002:ac2:4c55:0:b0:5c3:8271:7387 with SMTP id
 2adb3069b0e04-5c50551ac40mr110826e87.39.1796936564357; Thu, 10 Dec 2026
 13:02:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com> <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:02:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNa0vm8qxO1xHv-2vamtObvCuSgYwZYcNWoYhm85S38Q@mail.gmail.com>
X-Gm-Features: Aa3M54ow_0OJEDsHSwavcnV2mRkN_6GHOp1X6_f6dmuHNUe4e0QpEfmWo0li4CU
Message-ID: <CAD++jLkNa0vm8qxO1xHv-2vamtObvCuSgYwZYcNWoYhm85S38Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO compatible
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli <srinivas.neeli@amd.com>, 
	Michal Simek <michal.simek@amd.com>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Vasantha Likitha T
<vasanthalikitha.tandra@amd.com> wrote:

> Add the amd,versal2-gpio-1.0 compatible string for the LPD GPIO
> controller. It has three hardware banks: bank 0 (26 MIO pins), bank 3
> (32 EMIO pins) and bank 4 (32 EMIO pins), so 90 GPIOs in total.
>
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
