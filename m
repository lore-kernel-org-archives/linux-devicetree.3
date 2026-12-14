Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281048;
	b=0QW6fqywAkeEAFqnmJ20MuEe+UFsNC+ux8G2imPUPMdzp6vFEGr47WULhvM76qhX21ds
	 R2idLMWSH5u3WxSftX5+eYXYpV8RnqhsYq4NQFnO3o1x9jx05RsAU2JhinyPJnYCMIF2c
	 xzQjyMWBuKbG0upTm4kjCofXEQMD96ZTpd5EFZUnLFpdG4Ug0505AUNwHkZgXRXPxFoQe
	 /y49RoNNv/G9Tqtp4hXgxP4kcJTGp5KYr9ocqqYCGIxmEmuLK3VKJ2u0lZZNgdjwfUIQm
	 vdSnp8fB2mDZIUy4R9CiNB63Aa+fKOZVCaHFdrP12YuTO+bEWJWClJy9ZrTtE+KiN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
	b=EojHWC3NDePaqFSFyV2P0uDefv9zkOVYPFItpzg7huHdgbn6ke+zmhFZrAUblKuGQqRW
	 B+J+sJvDcJ2T7WamKR8sbSoOjyHXjh6O4rT8W3RUvC3IygZXlmsnAThyep5oBT6OwttNa
	 Qc1eDWLgDzZpb3NMotrIJAI4YgNReZgyPoqyebquIkyE91tgTAkX0hs9OAqOcBcTw2zt2
	 /HTilMDvj8aslxd3H9x6LdaDG94ALtZJjQ3HOGID/j0PHM8BZdAfQ60QhuxbMtf56mTQD
	 vXF9Rl91FoWvCPyykKftyLb+vbEDgGoTCFWq3XUrwb1DJ8nRNerCZWNfF8xr/+8XPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F99606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F99606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso358435e9.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281046; x=1797885846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=AqPhxHpjc9sZLCS5z2rAXMjGkRq1SZOdLDHXHCKLsVyd0jgArrHYLQMkVFxtWwDjP3
         NN6LPrvUTytJW1kJJpisgweDQFR/E4j0bDS7uw9Y/4grj5Oajxe1r7Wpaa9fSvIiJ+YD
         CNdC8br65z9Lowil4uuqDanOdIqRqmA5hRGgzqFs1JRVQGc4uNKC295G495araGcK/ud
         cgBeDioU4/e+aOEjnV5jXoS/dYE2MV0BHQy9x/9S8i7Wuf1N0H60kI8X55l/6PoD09U1
         v7vfQyylXBzQ4mfoTgRJA5Zf4qluzmdV5LAujM2DHUEOuJWZPaLvdgD8RTfcAgA2Rcz8
         wKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281046; x=1797885846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=SJX0r0pdMqsvIOC8zej69qavejvWqAEB3+wO+Wc9a2z7J+v/VAxhicLk3K5d9gsOE6
         NC3KxtzlDoAM8umecKQd4oQiHUp4hCVfL0+5lxiHRw1tR3mKfmyYQMF1ZweKfjTJv+0i
         aOubn0GB6xyeAeC+5ecWNAd+9YNCPabrCE8KdQT8Ol2jyfWvIMAkDUjv8bzo1Fr9TIgK
         vs8ZGRWyylbgRbez0oqEuaE335oqGyze2dvkGaQKbBEAfazsj0Mys0ID4TQSYsxGOPzK
         3+HXd8G9PAcU8eCVeiPnP//FOwll16oF3FW2UO5gzvJhXIbhWQtM2LsWp0K3OijpmQhC
         dXwA==
X-Forwarded-Encrypted: i=1; AL+hErGHkStV8emjSu2eUXnbUIwLejy+vy9BS/XbuGxoxKF5sEiiSo02C94R4SakcLPKXuzlipOH4BVZ4/FN@vger.kernel.org
X-Gm-Message-State: APuU4Z+cNVZk5DBY30+DWlDQ7hVCVz8ZFUxVu/NWAQnUbhJMmSv8J50A
	D23TdDmRUZj8/wyS6SdvXj5f1xuy9VLn95C46XtQkZFJtbquEM2oQ6jJr3rcyYc=
X-Gm-Gg: AZFdTZeiBX6+vgfyILkBiFXPAjbH5HqCWFbopwIxAKWH63RXl1DvGpyEeJZcV5J+6Tt
	bZVQGzMjknZO2IB1bCBcbxKWczM812XoVWIMXAMmOt/oTomhkSuVYDqAOF2vcBNTtx2wlmrpjES
	fZ3Swxp4VaGm+T1HHjBXC6XW5RiZ6nURYxX94pmq6B9AKRywgdALxd6VBK6fVo1Tjr+Bzi79JUu
	s2DDQV3j4KzuhcyxsLpfuitwPpaaeroo9n1yiBKbVOngAwVFNyFVHddseXIRJeeUYpgn4g3s5NE
	Pj+g6JjXotDH5fBrk/WFrTklQWLu/vHv9UB2Dl+EZPpFlUp1asORJuBfTyymC1kG/YeNxo5y4Yt
	G/1MND9aaC1n4RRI7CpiJjIj+0j0Dqo0DOXuU8VxoLLlw8LOSetOLEjtv7pKYb81/P+3hCtEshC
	03c0rNvByTBoQHS3CYqEu1bpYOPXBzDxPQAakguGAr1pZTR2NLa1tBVuo5nFhO7c8u+8auHqMIP
	T4VHH7uw+ejurec+rWPAWJjJL3rPJP32vUZ3CNqlW0J8T7VZ1fqRaLAggT2AfPSh+4EgAamu1qT
	DVPy5gcAqVBo1+j4z+vdVSYPICDh5mEd3m3Ca4Jcr3JkrAHJqQJzqwecdkbl5IaDRVeWEeoX
X-Received: by 2002:a05:600c:3b2a:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd84dc6bd7mr65342555e9.27.1797281046349;
        Mon, 14 Dec 2026 12:44:06 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186db3dsm345371f8f.3.2026.12.14.12.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:44:05 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 21:43:45 +0100
Message-ID: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > Enable the optional vcc and vddio power supplies and pulse the optional
> > reset GPIO (minimum pulse width and recovery time of 150 ns according to
> > the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> > regmap and reading the device ID.
> 
> Since there was no support for it, just use reset APIs and reset-gpio
> driver instead.

Good point, I had not considered the reset-gpio fallback in the reset
core. That also helps on our board where the reset line is shared with
an audio codec. I will switch to the reset control API in v3.

Thanks,
Gianfranco
