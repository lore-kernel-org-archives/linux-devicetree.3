Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269354;
	b=qBLeIQWNoSFQuwn+tdJ4aaN0cbONMHiXAYqg6GBaZSXtiPSkxUNRHdblv0duBo5x1MhH
	 KoAuOufse/gbvZZizQuNyYPNAkdYmH/sRNYYVKG64bDFYDCIZ2QShcFNxgx2oTCxlNP/c
	 AM/lD4swsQyCYkt4ZW37OMXbqnsy68ecC7evzvNx6FQz+qYxv3RWUDFJA1AWRYz9WZF6V
	 OoFlxfOWAD+sats3bj/yjKGrIzqZXp7eu0DSdK1uS99SWmM5y8wQIdESXhvL8LQS4RByQ
	 JULeYrgW5nf6U0WKAbWEdISPnKxnbgRkXOtnbLfUmvUKGwl6SYkuin0Fk1B2NIAWNrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
	b=0NUrjLr3WiACoZc9MjcdzG63mZppmdE5SYYGkzYSfRRJrnCGpy7/hzZaBNJT0MAIpW4T
	 PZzDxi3X/Ij66cii8GN/iBc3qWraNMi/OAmSRjxkU3FNR/DPzra+JC66KXu+ePoMQXiHu
	 Py+RPumyf5Al1wuQV2IES5kHDNMO1zJNgWY8LnyRqjim2xyX5nYpQWZ8Q+SSmTQoLG1m2
	 TxaB14EXOz6dKo3/qU8ckEr4LCnaFUNAslBO8HFcM4QbVqWfO1JjoRucVxtFsSTwxtJAA
	 5wR9aZYTWz7VFD9I80ma4Ci0qqIXpmJxVtNyE4tLjQ6csbv1NcVhY57yCNF7F0r1ekA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BAF606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6806c12999fso1626639d50.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269353; cv=none;
        d=google.com; s=arc-20260327;
        b=de1Qpi+vv3eNd8K2JWhiaeUaHATJezt6RZM1tiSqUiHi4le6Xipt5iipKXxbCBoSJm
         N1wk8gVRufRUMIoFok7JowgGPohiJIdqVIFQiCei68RiXDmiAsm+C+wWnJ8G8DbBKHHS
         iQB1xYCwcuBquGt7ZWYVFHKdKPj6HsLartk7E9XLHBvwX6PY0fKWT+fJremUuw/3+bf1
         jEaCYcXjspkZLVQMu/NxavYoVxsCDbww4a96RO9YhMFjSIDUk8yfD6PwYLJO2OlKO1T2
         8vrnjWLXxPzAhf75pFaQwjw9t8wUckqDyJXgs//4vH0cbrCNznH367b/3Mi6bF9CHlkg
         IlDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        fh=OXKgaHhTpj00y3rYmpVLe2IHzSmeTZMa58kcV/E8vMc=;
        b=TL8xcFjmOwUZ4MJZzO7HilT72EMgxp8bema430d8UBMIoCVcczneOdMuS30J9pPh9G
         ckuOwKTAZyYfWhKZXdl3Fh7RX/qdATw7tZSnmPPjtsX+HGcoEEnB4Lsa6zoke3EljJOT
         lAxG3yaoFKfgJSyuDpjSR7dVgGVemu7//1/1Bg4vqL8q/R1+yT0Vt2Dnb0UTHPx3wWqf
         8BCn4t0wOM3ZWi8hanRqWW2XqU/V1Xj/FAuwVYORQPYInh3riArPGGOFeASHml/GJxY1
         TN/GfiVJKmqGJzvhYOAo+iwYRPdL8fvgOUqwBbhUd3TWPjQt2Q9h0lH9X6jyOXXiiZWY
         036w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269353; x=1797874153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=FLOfOaC1HxorwTUKDT8KPbu222y2WeTDfN925IA5fjpO/OeaxCDdk1qxrCKg+BfuFk
         waE5DAvpgX+muq2tfFp4N0qnfLapXVkV8v9/oR/oYmLdBQKOWARqLRou2YrBTv6am2Rm
         wbmgB2pMb0WwpTj/1kK2f2wAZa4M7JFWTCC+kk0P66lma1ePVoq2Qh4KXykIGZwDYwFN
         7uRHVd/jz2lxmXiH2lPNhePW82qA7D+ix/yGdoKxnHjdwDLQyGGJNMTk5vgUMjigG/nJ
         NzjKB/Sv5w9l1ONudbATCR6/s2z3PAqR47BCCVD+WneeZly+VzHptSAD4TDS8k7x1A1X
         EXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269353; x=1797874153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=VPGxV10Difjt6PFOSEI/rpNOyeRxZIDZzhKRPDrkq3474oF2dfrScuyrvxicKUyuk9
         tSUrCvIp3Z4dpgJQjLz4BEPhtX8rQdggiJs8fb77o+VrFk8DncgmNb40EWqBjKwwvoNe
         k0U8418mJqELPGwZxFuFKUGD5RmmOazoEarIDE8G+qH2IR8lVia8LaU+Ny2dNOEt1Opk
         CdcGQZe9OROWzTkwul5ZK9XD5ubJ19FtHoJEiTC+w8HIjWX8yqb/6jY0SJBcsLzp4Ms6
         VeoFvMRhKHo+bjO3L8jG9/7sEmptkc1qVFu8/bc/SL28/ZF9WrEoJI6J0QkfMHxeMSZO
         jahA==
X-Forwarded-Encrypted: i=1; AL+hErHeXkVqTdET5NYKLDUqGvA4YILvhvE7ks5qS+ar59lPSpmctlSmxnN+yNdnCv/O9ckNUSIjW1oMzHMr@vger.kernel.org
X-Gm-Message-State: AB4q+uF1XF30B1HDPYBX1jZL75Ih6JwxjKh4HTq7YjC4XqQqlb/rJFoi
	rJR+FAyUZDp9+wLvxCbp8IDzjq/skHskeUWb+8NbOF6H+cuMQSw2vIXmHtIhDuqlp24S1a9xiVf
	nJUJTIFrZcJ14X+x+f80mY16jOvLsbls=
X-Gm-Gg: AZFdTZf/r1QH3j/vJI0zW0ydB6kYULnaWtqhjGqHr/xvKafzcA2wSLrS5RuUxIZ9sZT
	8PpNwuBtGmwKK0ep5+NULGnh8OTKRQgqciVIVS4tpJAN1Xy74q7dlI4OZr9RK2cz1ePmmXHyHqY
	GB8SO7D9DqyEqQPs3O9RDwrCoGx4UuhKIdez87wukjfw0HMO/K/PgRB9DVq2gkOlrilPac8gmBh
	ATgfZMlZRmJOphZ/qBcoZClAmxL4x4BGDK4BVcWVvsAVOecnMAYFXL/eCTvS0hVAylU82MH6d5M
	tjX3v5lBZQpKHLKOQ1d13zcUzxD3uA6xxDLHp7FkS/WOy39qPd6b+jOhQH4XDtxskxfYq7dBQNC
	/tb7vfeAdkjoPdHLCnwC8C1PXIb/tgDVTrxp0dtS9sxpMjEnKGN9WX78CaSl+qEnzE7QVKdw4xX
	hd3yEWZsrii7TGqmhcZl+nK/mtfpyfOXntdPWVT+AVINZbpOqG1WKDM1RrnH7PECq8XOQknER98
	PPZ8EIvyOB8XoW62b7suTxG8wVUuDTj09vvYQM66+LSaVdxrYPQ2lcgJfbhGfepvugMgxz2/32U
	h3ZRFzo=
X-Received: by 2002:a05:690e:169a:b0:67d:b729:eee4 with SMTP id
 956f58d0204a3-68064380f0bmr3587515d50.1.1797269353411; Mon, 14 Dec 2026
 09:29:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:28:37 +0200
X-Gm-Features: Aa3M54rnQZNIZHBX-jCLPoQzkxoCY_c3he71Pz_xn6E9RRxc0EyuQTEE5YMpnL8
Message-ID: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and
 reset GPIO
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> Enable the optional vcc and vddio power supplies and pulse the optional
> reset GPIO (minimum pulse width and recovery time of 150 ns according to
> the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> regmap and reading the device ID.

Since there was no support for it, just use reset APIs and reset-gpio
driver instead.

--=20
With Best Regards,
Andy Shevchenko
