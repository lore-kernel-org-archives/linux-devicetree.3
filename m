Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534617;
	b=4M6k62IMDtSGZ1wCCj2Wq7hZSjphhNeAg2nJwlGQhWvd9z7mKuQDdbDIjfBYuQwjsBEh
	 gVQ68S4PfRFk/gXAnLhTjiqG37ZZLAt4VJJEQiM/hTLPvXfmoGeb8p6M8AY58a/XUFCDA
	 GjbpM6WN2wpDjKC8I6iuntvEttaCCZ3WkKFowS3RcZwKj1Zd/khkejfZ7KQGA2BckkrPX
	 vgSBQb37AQeJZ33fO15jUVRgsD9XoMwBK50wtQgmj7cg+GfB3ufIHYIMuOT/JJ+l9fvhm
	 3m7L0Qu71gtW0X4KwBikIItknkD0Ig9QSAJ82RzdqHEdofKxkIKMhPDD1b/pFyZSPRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
	b=ndtPw6cgd0vEgjKBl6aEDDywMtI0SivGyh+zWBb5ivRInew7ZSQ1BR3/ppYDz/X1IRFN
	 SzZbwwITKvXmlEmgN+Lgqt13xz+CjdO76TfnaztgN6bjMZqZCTNJpCPpJaGojlkq5bdW3
	 iA9Qri35ELvWEje7UtlI9QwuSQJxBpRQavNGT1ZAoRgyKhmLQzLB3nJ+/NIw2J8OgeETF
	 t5lRhmM/vj3mjdg4NGx9zw/W5UDVFNaXCgLgyYI/ovtwvUxlnwtQws6B24vkA37d3C1wh
	 MAN3EoEXj1wKO2pvfrT7poiizOOLlOhi6P3oBrG7lRdiPHZHloQnenQFQzOd2Bj8o3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1BD606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so233902241.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=cYGYhYv0LssQtKgZtzNemzRbpsQ5R4lweVxXY62yH/r6odoUsuhnF8+5QxK0JcG0TG
         zzgVOaMIkWKIeRDvao6/Pk8Zr77cwQdtJN0W/R7WgzRy9GEWPkWGSSVk9E6wK/DLRVbz
         /WrZyrUR+drIZsoUiTsDZZeP2G0b0CViCI5ZVMphPPJ8FC4nYa69604a9YXD1LTd1Qkw
         5wASW2s+Lz92gPHeSjoKJFRJCjznhhTZ1J5g1q1MCLfU1U1MAgKY2h2e3J0Bf3CkpZ5V
         Hn8ZuOrJ3VO3uR38B6085naihsPPrWywaoMGVSLmb1xDRqkLXJ3bX8xbcv2DmsG5loNF
         JdCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=hlhZZgDmGF9HmdOwGiLhXlfCKQJo8iSjHk61jNKSnRs=;
        b=JYlNQD5sdCdIiT9IeMHdYratcuqc27donzw3Z0Y/IHe7mc9PpfCAmiJu7SYZ7OYmzi
         /1omG5jIWhum1xTZJHoi2JfnHD41ytop3+4oG7Nbaf1Jq/bs2sbVWtSegKtbyw6zap4I
         LtMCpJxYhTLmNydOmyzsAGf1FmcdxKZjKo7zmCQbaoFRC0tyjWUP5FH9KbnxVLxycs5X
         VTHcquLHvVcHepOSirYfwaj+zgR8EB+nRa2d4K46ppCujV5KiBPeQubtbY+hpGZUd++L
         tyLAywJh4HdgJDYp3c05hoKOFKEJE31lUCVnvQLqgD/lnBZvZvWBAzR+kMjpU4HOFw1R
         4rDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=RNW9lVCki5BxbzrtB63nn3qV6cfvJfiDaiQFbm3lQW3RKNdhGn8LWSa8LUywFLSUKR
         za3f9cqbOcq+XifV912Q5lGKRfumnKCYnpiNEdvMfozXJe6EQy3l317mts++Dia3fbf7
         5U4CLGg2G7xNJywbAQPxefFfc9SZ0TRR+xAur/kjHb6jOVOUDKAs5HC3YaPIjZQgDfFF
         1TAlVlaEg5pYOPEH3BHI0BAjYjuRpmX0oFoZeKPw4Akwi3Xfcv7nA62+1/RQh4tB2q8L
         MGWiX8r5r4TQ9r0WuNI6C0WahgsYILdKjfh1Wo7B0ZXgUsCymV8fEHECWV3EZXKzWsuL
         cTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=Ve/QnzyA1vWfQXEil/64nj+c0QTX6NBCy4NekD2R+kmYulb8Z5OkxbF1uXcG0ECTzg
         XWevsg2Ay8GyeOg1jRomeTyOg9KUT3g9osrORd1avACm7ktLMyXA7PMnd0bgxn0KzbN2
         vVrNBe8nAjvdL8Y54D3P6q3O/+B/DeDASNnfGSkc84QdgTvo3NWTxwg6NFO4ZfUovapI
         PGPoIn7QTQZ/dzjq1Akjtt5IpJODKIBu0oQDl0Hg2pGG0CcOfvleNG+6LnPqs/1kt0Uf
         pPygAzf250usUgvwQYUEPPDiHFiMVizj+B8kZMSka2Cvz2qzCkbruQ/x+rUf4sJKxjcz
         oNLA==
X-Forwarded-Encrypted: i=1; AL+hErEV6akQqTfM5JhernUxrAUtpC8SBzNaM/ThcSBuhT39Q2nA3Y3K9vwSGANaMF7PMq88Tz0ynGvKgsMr@vger.kernel.org
X-Gm-Message-State: AB4q+uEG3DwVT+D7mMHubEOzGjMd7naHZsZDK7EVxvTg9qybWeU9znyn
	dbU4ne03vdTcvcDrwBzOv9w4+cjckqt+h4iX1cfvfqLRLmn5bJGrygYh3ug13ZmySLQqyE0o6JL
	1SQG5P8sC20GgJliVkOy/2yv0yg1uHUk=
X-Gm-Gg: AZFdTZetFKocv4UoEl2dQkF8vNbQJBwRCx313NJKB7l3JtVz1j6rGEUcKNd3vEyPc8r
	vGaareImsUXaLdsPX2xe6zVOkmEzOLMCsz6mPPeuP9asZiE5AJJ5oQX998E9UFrwQNEncYkGgZd
	/HnrXNn9zcaoqYiISrPABhXK4rj0+1IBB5BPFR5keVTreXOZE5Rr+nVEOroB06u+3yrE+Rt3skh
	Csu+hi1xooV0Sd9f0TGY4tjyoG72DH2O9JBoy/lL1kbslRs4YuWcS7aqLKo0vhYKU+ofMacTXsP
	42uW1vKFOTe/ys4NEAygI3bS4WNab16i2HaBd1nad7a/mK2ZX6KQOZwoNtQZStL/s0Inad46HAP
	LitVucnZmZeNbZ3V8HXD9R6aOJZpOdeSOTOvd6RSOvPXjLSYIrL3GyBb+jUJb/k1Fp8/9+cQTDX
	R++3QdgTyen837jDbNRQn+Itpgr8gdBlzXlpJCfgbVMuOJiOGbMfg2aQTzJX83U1ql6Z+XO3Eq0
	6TNLdqc0gFh0FKmQ90FM/pGfKRd4yIetjsKdfnJpvsPXBpmenLE
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

Added D1 support to my series[0].

[0] https://lore.kernel.org/all/20261217-submit-h616-uart-fifo-v1-v15-0-619=
03c94db4a@gmail.com/T/
