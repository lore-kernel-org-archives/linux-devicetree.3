Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211331;
	b=rf/hRuMMaIiGvn3W6+ztDHgL1/I8rpBWie1op3LMMmnb2YngXXKtKYf7hjND1xCKUBx4
	 iNrXQWBIx5k+LDP9EbBPBRdDyafVwr/jMXRxEwxHBLsPG/Of/NNo7RbUi5UyOYPYb+Dap
	 i8bl3fczYuzq6ibudW/PKhSWuobS68FRS6LI49vsCBc42EPOj4C3uE1p3ftA4EWJnCmTE
	 I5yZMbmBocvHidW9+UmBCqpVKYirNo4Sg7SL+VW5yBoCw/yDAWmVoBmKIZ40575UsjjiE
	 Cvh7nPbtS3edppm+bFhF8zh4CpAPFZ3r4hqt7JVIwdf2kOkJTu2M0iKUmkvNeawrl9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
	b=Y1njYDXzwykvu5F6KPsbJiWs6Kdu7zQsww9xv0jT9zpV8oH1FDecl3TyJray6c1oOyiK
	 p7ST95MHhMYRyZR0eDSAl6Z9vUBFpdegT3VU0RD7czkUafXcKzhy5s1MIQ1N0JC++tLc5
	 v3Wx2Jx0iAkm4pBcg+vcKQ9nTqUTf146M0aY3eCv6MuX82LxZDxlZFjPOxu1GMdBdv3Bb
	 5+aW1dDL+qe1vBCDYEuVMffTIS2rVVM9D05IS2mj7HLX2HyavHQQkRHMfPYyDCebJv5fp
	 HU9lphaQ6p4qHiPkO88o2u/NoDYWSh7wJ0EAno5uZxnauLJM2Fg9+hdFz0vFlpKQ+fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpXtcRDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74123606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpXtcRDN
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso2340435a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211330; cv=none;
        d=google.com; s=arc-20260327;
        b=AuRQ/49eSz/t2ca9rHjJRp6I5u0wGoCMPuPo/X4tQMzyBPAN859yvlCUFkwx4wiOCu
         Ry1y/LW4EckL6a4aVlU+Um/o9kaobBbnUmrs2XYehV0IpFkMZYyVAxOYUtafz3PC63v5
         Y88TgYJJy771itHmoHBF5S4x9bdQQM1cl6FNEPCMUOvCImM2kQLG34k3wFASs7lUEMW8
         v4OUsgB2LarmeqqdbIQjGtond2X/aC5cziNKl6/ZxU4uo+GQ+fQFOWqr2Tamqm7GcG8h
         NTdJ61tQRqQJ7WnltL3huloxTms7n3q3x81nxfqGbCDC+/rT5lYbLfKFkaha9TLxF8Dm
         cV+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        fh=avbg9b5WZmgCf/N046FEpFtsw1Cm4MC9Rzd18L1jV+c=;
        b=ETp2gQ0ztmLe1VvLCsEC1xFEDhSeXDmjrC8x94veY/fWmStUVNUOG6ilP9U1wLFoIP
         wNmbxXP8oOkt7Na3dyyL64beJiimsNzxU/XtB1BrZ5ETlmU3Vn8tYY5HvWsthfyWkfFP
         TTQXVgS0Am7afdNQuVz08Jo9RVPLjfreMwQNgrEAZBjnr0k51jPyB6hjnW+xA81QAuM9
         mhUMRYbWTodBF7cYVoD6NOec+ZMImNZuUSC4ZkjMM7s4NI4gnU6MC17ADBXJGFYUPz/X
         l5Rublc0+jzfqssLXoIoQeFRr1AKt4P2rc2PdKvGv8rRDd7owC8yOYurF/zu8QeMkmdJ
         Eu1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211330; x=1797816130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=mpXtcRDNu5H9cwrbMiRksq6FNJG2rVRvF4MMVy5PfNgHIm60ybEh+3abQpjVjQOcWJ
         Bw6uLJkSAKbM7wgCsaACwtWCXQ6jd3z/j90vh6wv+QqyA6oVioBCLp7jw5FplzBXKfED
         vBetPXdoRKx5EOJFkM0ZkG9E90zbdlf95ZS5ebz/ondAwp9hRXSVahsnqkZpkZ6B+Hn5
         OwpouParqt8X+ksCubuemhxo3I9fSXRZiGK2u9icqvAqs6fWylH5CkC9hOjZTmdrkJvG
         nUpXEDMKHhTkUutO6TaCrH0/yNqawFGxchojpq8ooQ/1UkqEDWfM1MvTda3yHKx0153Y
         Ltfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211330; x=1797816130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=oDaSJ/wHWfOwGU5T+36C2HP8v/RGvocegUZxgzHyVA0o2aWuvzWIC91kKLVtok6a4c
         jScvIa6wv8NqEAYQDyg3PUCPpLta5BrzLve7XPFewSIwnRRml/dA2z8saNVlxhGSicii
         1QaKSl/QCP/zToO9QzuGjY4oTeJn987PW2R232whluuZnx5ja7+Bme0DURsE1FHYp+ZC
         cHmeUPLajV//TM47rcE26dWpEc7ibkSADy5ViTLBBL9TbRQ/VgNgtL7eagJkxTWT0GyB
         R6jzIT6WxWC+axhD9c8jwjwse7yDzCKQW0NgJ8nJokcWInasYwYRnW5yDVkrcuLb99bR
         V5mQ==
X-Forwarded-Encrypted: i=1; AL+hErGjNfx3MTiLPLZ1oomrAssuZ4J1zRyg8aLt8xX+u+aAyuyk9IONo+kcofxAm7J7JHPQRxwEi1mky58+@vger.kernel.org
X-Gm-Message-State: AB4q+uGIh9QMifOT9sBh2wbr+2kA5h+OhebsLtoiEZ8TL7dA6OBnpXWg
	y92kS3PjmjXWBahSVShYnfE+Sn27AzgaZMUR0DXzTgyiBaqkjGIUSwNeYuqhUdAsJe7mn2Oo/Fz
	UxtBl6kCZ2n8rhyyj7BwrgVL3gRz2U8c=
X-Gm-Gg: AZFdTZcK6+S9Gy8OIgVNptC5fSFBs2B5xKjbH8bHpdy+ALrRIK1VyCt88/59aM0SlxU
	T89FFl6YOn38uPGK21VgNBMPODPC2eXw+xd4W0xvgUPKgJtBYQryCwWd1QhvC2akEeopJ0KFgX5
	JgmhnAhDhwE+fwiG4r8p+auXpLiGJuPvtnpveQiYGdOh4wXB0AnPBUu+WWvpW2CUGpiZwte2rVn
	J3/qBi3Pb+BljvUAIK2DOV4ehZ9X94fJa00N9+5v1oPJYQpKUVE7TL+de65B0b/ho1m1VtGy9I2
	3WCv8Ll6seB4QTiomEXo6g6hBkjPOdJM9I1DzptomtpEGEAXjGCMvX4eMezs6laBUBkbJtrp67O
	GLNCR0NrhxLFQWDshpTTC/Ikv7bPITcFLAYcaKw==
X-Received: by 2002:a05:6402:4504:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6c3c2827bd4mr2052208a12.3.1797211329840; Sun, 13 Dec 2026
 17:22:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795761142.git.zhoubinbin@loongson.cn>
In-Reply-To: <cover.1795761142.git.zhoubinbin@loongson.cn>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Mon, 14 Dec 2026 09:21:57 +0800
X-Gm-Features: Aa3M54pgwVwho84nRQiy4hpWStmrcJx23y7j_9S1KiDAnQLs5Q-amumzeiFfHfQ
Message-ID: <CAMpQs4JSiRbe07KhUsstfCGUQKvAdjBxZTUt9zxuifPXzipH4w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] serial: 8250: Add Loongson-2K3000 UART support
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Huacai Chen <chenhuacai@loongson.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Haowei Zheng <zhenghaowei@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all:

On Fri, Nov 27, 2026 at 2:54=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Hi all:
>
> This series add UART support for Loongson-2K3000.
>
> Thanks.
> Binbin
>
> =3D=3D=3D=3D=3D=3D=3D=3D
> V2:
> - Add Reviewed-by tag;
> - Remove the original patch for the Loongson-2K0300 UART;
> - Add ls2k3000-uart to the existing enum instead of adding a separate
>   two-item block.

Gentle ping.
Any comments about this patchset ?
>
> Link to V1:
> https://lore.kernel.org/all/cover.1793776192.git.zhoubinbin@loongson.cn/
>
> Binbin Zhou (2):
>   dt-bindings: serial: 8250: Document Loongson-2K3000 UART compatible
>   serial: 8250_loongson: Add Loongson-2K3000 UART support
>
>  Documentation/devicetree/bindings/serial/8250.yaml | 1 +
>  drivers/tty/serial/8250/8250_loongson.c            | 7 +++++++
>  2 files changed, 8 insertions(+)
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.52.0
>

--=20
Thanks.
Binbin
