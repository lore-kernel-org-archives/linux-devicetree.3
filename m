Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797469465;
	b=SIs2qSI55rFG2cL6xuboFySDsj6u6k1ujUKPl/YXBFeO9PYKbGWVyXlJh703JGhlYls0
	 EGaNM20t245AaZyiveQVpBhtA6s7b/Ip/PhmovE6nMKQ3JRGZC9ZBZ83Cqcrd7s5fDRBr
	 z12TQJOABo9mCkll1tWKGc1cieaBLucAdx21+wk9uWf1/KHR2nVERKVrkJONk3xwXkI+U
	 +AuDVYdmHcAa85A6OQzdHA1SbsSzjkgozka4ZVIPPhKTp7jYUklErsm8tauvnUVCuxMDo
	 Bic8d0QXlksuSYIprVrB+trN7tmbVXt+wNAAhyilA9AsnLYA1JypfsDNlxu3f4JVGSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
	b=T2x3wxWkhuAUwde5z9zITVJ+3A5qNS4G8A79WFoVlLR2iqi3/xJDGy1Q7nppQrjoT8Rc
	 oUMgVSEhJrtabidsdrohCI3DUKUhjo0sudkj7+yjr8uod1YXMQYb+b0/HbIrh6LTsV/VD
	 MeRAXaDXnVOvU9QlOqPb8NquWK+xnmXw4CZkRchS0ofOHV8tp9alYfaMck0EMf08RrYvv
	 XUJ5vJW7oSRqv4llzrm+/30YQ9Sak2bhoikm4Ds36cwXyKfbEja6lvGkaDZQibnCWADUd
	 cAgRtqEUltyXANsYqMQ90fTIX56SJbap2ZoZF6pv6GLvFI05KgT+ztAj/h6y3ihQSRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF40606A320
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b035644debso2231211fa.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797469463; cv=none;
        d=google.com; s=arc-20260327;
        b=G2J5yrgYvFEQ3txlvyvBubJBOQ5L2D4INnINFuYFUhx3r5RVmA1TROn/HvC7T0DJVd
         73DAAYXKCEBERT8IQ33JjNhxk4/n9klaxWcqJgQHsVlLlJ1HxPIj5bTxQ6o+bZ+PDTYK
         SaX+rpbwVqIbbNs3jiSSWCsdAv7dfMjndJPhgZRjd+uCLPNP/2hnk8ioPhaswMOVHPp+
         6wqBez+WQIlaHfP1vYt4F5RuGGancpDlcRJE+0rIt9Y9M9Ue4H4158srt8jn8g+nqDJt
         neuA9Ac+/xqH3Gp0CriwlYmrPNQT0G05+2f2HnulhUMeHkLUzdE72nTG5UdzI4heYEdL
         u11Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        fh=Th9DcFjnWRh42eHHBEsFcjxsQFTCON4vPaVfTzxW00Q=;
        b=Fyn5NRrbj44tzMWRkDrWkwrsOuzzjD5oRxfgwgKEOykgpRBP05SKjeImBUvpvJrSkP
         b4UPmOwXZm/8xC1aroJhYY2uMnHOSBnzKnw/HIANlDEDvrnx0Je90Px/EmZGXvmOqOmi
         doDtlcKaV28dQsCj7EoNThgDF/bQlbWzVTy3O0YKDMRirWI/Sx1OnikgGbXHvQXmlMIm
         toP87NKUa8JEkm+8o+N4KjGzj+fX8MN4/Eo8hm1wuBJGVZ/XAV/3fN6B4kY1s2djn8Xv
         YhsSQghF3TTL3uXcDYxfHhV4KQgLb2DcGruqWslWdOkoAo2Ylg9NJuk8QKL8yK/02rO6
         O5Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469463; x=1798074263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=t6wwU2NkYs1juluxrCs0KB8PNMBJXUGqNQJ1QImEeOJxBMnyRCzCtEhEF3O789STU7
         7xUnGGw2G4iVxO5iR9bSTLw4p3BPzeIv7x7cw0a+2f2XFXaxzuo/sJ6Yjejzgexzj4Su
         SCYwY7RhYcO4xCo2l56+2oOHlvbI3acZVV/y3Y74kSYMEgtCunq9BSkVwWmZMR5Pc5Bm
         PP9Mc70FLZscOGT7/zg/NFLKlJMaNgROaLSjiQWkxLqk6r1n/4rr3KvPlht3O0ZZo2XU
         MjHyN4BRzOez1dTW9m7u7qHcIXD2rdXfQuFIb3aCTpGQ8JYXFgX/zJz4WpawT/6rQbhn
         EOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469463; x=1798074263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=H/G8mHjosRHtgZHs9b3kCai77LOtcmPziDK7iqYbIWYYeKozZSKQP/IRQa+nbLLdSG
         xBUFGQR1SkQPspj4hbkwC/gqHP3quP4h0N9NfHqcx8k7N6Bs6C0f8R1Rpi87OQg3qFuN
         6UvmkugWWN5N+Ilb4H7sBMsTZjL4PltID+gGybRvayvdqws1RaiDepx6ZeOwU+7wyMxd
         VY7x8JFS/LfLvXFoGHWr63GVnBkIdcIYcPUq0xEgCP6AS032B4LatC8z0MLpo+JF5HQi
         3VN/ztLwT3+vKKhMWHkB8Ha05eTgE5nqxxTUA2/MM0j0O2/U7yadzJGDZEL8DDkv3m1g
         6K+A==
X-Forwarded-Encrypted: i=1; AL+hErHWyBzXW2dvuD7gWM2DDD0mIONY+ET3rSYv9nK+kEEG5ladShmokMtvsDc/ppCz6ZrXFpKu3+ZZq2T9@vger.kernel.org
X-Gm-Message-State: AB4q+uH27b8AHT6Aou3rzzx/O5fCJDMq5rKCpGfJTW65HjXRQ3PGHOIH
	bD7Yku8Chc35fY3S/aNCq/H/tjbWQNysUDSJ7U7kUNZKG00KCr3dXnlKibS4zUoQARrtOjWDaO5
	SFyayEx6KPouEO7cU4zC1AA8twfVLdc8=
X-Gm-Gg: AZFdTZdGM8gBXEvdVMy/B2ohnP5gzgQn9DBpOSjpNAaWOaYJZqUWYmZYd1nrot5K2SL
	zAy6xOPgV5jP0Wss6jQclcksF5wXO/QumMTT8ACgWlgghxp9KXvv5gFj65rm2KP7Q44XBm6Mt0w
	V1kDeUWBQVGm0vlvDy/A1cDzZLKckgkxMJdcfCkecHNHWjndVx+SxNUgSYUlFAKdZ4kr4nluuI5
	jbQrUlPW3v4n0kxrQedihLxKNe7oOjOB6tx4JJrfcnIjBXB4MP8QqEpV78OzXtt3xxiQAJW11sA
	1YJiQL2BQzm38eUzTvEHW/AamBGbG0hvOv2UguT066K2I46dO8BlFsY5eNWiTYVMLKgljWspuaB
	Nk9qYoZlpCGlvgdIbkKbJzz2ThvO1/twN3cnlLW1orykQeLicafeq37Y4g1Q=
X-Received: by 2002:a05:651c:1581:b0:3b0:2572:6516 with SMTP id
 38308e7fff4ca-3bba511d614mr252631fa.6.1797469463002; Wed, 16 Dec 2026
 17:04:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
In-Reply-To: <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 09:04:09 +0800
X-Gm-Features: Aa3M54o4ABa2nCDRGAvxzk2UBV_VTFKhlC0rZVLf-8bgLBhzSHXW7zwB_A6Siyc
Message-ID: <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8816=E6=
=97=A5=E9=80=B1=E4=B8=89 =E4=B8=8B=E5=8D=881:56=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Hi,
>
> On Thu, Dec 03, 2026 at 04:46:35PM +0800, hsyemail2@gmail.com wrote:
> > From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> >
> > The NCT7719W has one local and two remote temperature channels.
> > It uses signed temperature values and requires separate SMBus byte
> > accesses for the high and low bytes of remote temperatures and limits.
> >
> > Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
>
> I finally got into this. It ended up being too difficult for me to
> determine how to proceeed, so I ended up asking AI for advice. In short,
> it recommends adding support for the chip to the emc1403 driver.
> You will find the rationale below (best viewed with a markdown file
> viewer). As added bonus it went ahead and implemented the changes.
> You'll also find it below. Please feel free to use it as starting point
> (or not, your call).

Thank you very much for the feedback. I'll look into folding this into emc1=
403
instead of tmp401.
Also, I'm busy with other work at the moment, so it may take a while before
I can send out the next version. I'll review emc1403 and work on the port a=
s
soon as I have some time. Thanks for your patience.

>
> Thanks,
> Guenter
>
