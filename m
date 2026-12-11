Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994979;
	b=aKsRLdwxKzK1YtVIx7GuuPYSku92zu7WAt4olv5kfkfLY516jJBIUFtFEhedxY5m3qry
	 lqVWAN9MUXwcM5VQ6IshbO87s3MfSB14hlZPJeb23VJ62ZpaL5I465uiqNC/T7DLFe/uj
	 d9JtYUwuYydwkJDORItaxxIR4EmxH+87FkpoPZu+7NHpOezeMqFce9ycTBqnt2nv2QcMW
	 84No0F4a1CSpswO3qI4GMNElIpV+xc1vHqGXKwGBO11ZaTTuWfNEuLe3Ir23voUjEQeDr
	 HV+rm+IWcsfgBYUYPznPynlsrZwFopocG+p1fpFmrJRhXw22BXcHA8cj2HxkYfyosag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=;
	b=wlsp/jNei2qvzVi644mX8t1cnNwFNte/swZgFErIHpoYpwXrYCo2Cm0yqHDje6e/PeHh
	 bDpluinWC6b55f0omjcEGOY3nYHSa+hFou0uxiQWqK9JpQGkxy5V7bhWZlc3Tn1iCDZz0
	 xCkx/PyBdNfZ0zWeX1g8pdjW5TE0nSNKBEXe/mK8xFWlc+X6BHSXm7x0VH4m8dMTBBQnj
	 vPmTp/wwNs4fZtmb5Zt+vK+Dn5kMe6N0rWQfczxf6jnJ698EC+/jpw7ldfXzL3S27yGGu
	 pxgfKxJvkO4uBA4BmYb//+Hz9KA1eHPyluet2hw/4qBcryHGiCps7IjSkjRZaep5rJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEk2neLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6096B606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEk2neLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A9D1F00A17
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994978;
	bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jEk2neLN3ShPVk8TeULMwWkizn8V/RThidZ8R0tbXcxBmiTeh6kJFvuTFPqkIdUhX
	 EiVdJGjg+GyQvZmGQHk1iplVbgcvOUEmeuPgdfix8wbTCboZAcpz9pWF0edSWCQkEr
	 iXr42QLGbah7XxLPIPYwZ8wkgTNgqDOpZr4uNj3tSGq6LePDm5yf8l9F85XJljs0WO
	 RgfPmBmCxa+5opGgmtAki2OH6HzlK3a6GaWm5lKfWPjdhqtmdKKSypEJOHP7gCU+uN
	 rZORHE7EeVF0DTT/35XgoD3Mp4NceKB0QieY56fLY9M6mpvtNSaoBssSk1a5SuB3p4
	 0KlYA9O2K+mHw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so9455371fa.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:16:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqKbQHftTNESdBVVtoJqp02S6OxmXFwyBP39uggL2xGWQimhDWbDVHdqgX+b2ZKhuxXdhZn7lujIPy@vger.kernel.org
X-Gm-Message-State: AB4q+uE384gsDGCwC6AX2GQjK+4Z8DVCawWE8CX2FXEt+jHkq91dZjLE
	J43dGs/5QgIhIJvwZwuudm47YUyslhalTL1RYW4BqT9BlMzq5sU/c6uz81nHLdn+QAN5+T7QTHI
	jJD4Trj/qedvxmdNZSmnE4YK1wwo5aqw=
X-Received: by 2002:a05:6512:b94:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c50552ac61mr614256e87.22.1796994977707; Fri, 11 Dec 2026
 05:16:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
In-Reply-To: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:16:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
X-Gm-Features: Aa3M54qLbrNjaDvMPBa0nmDK9QxNSyGb3gx6oOv3nIPKmMgGdqQMVXgKNBSMvVg
Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:

> Alright, so it looks like you decided to pick up the bcm pmdomain
> changes as well. I still don't have anything queued for that, so this
> should be fine as is.
>
> Rather than pulling this, I will just defer to queue anything for the
> bcm pmdomain until the next release cycle, to make sure we prevent
> conflicts.

The driver is pretty simplistic so I don't foresee any urgent fixes
for it this year.

Maybe this was the first MFD driver with a power domain cell?

I'm kind of used to Lee's large-ish immutable branches since there
are often GPIO and pin control in the MFDs. If I see conflicts or
new development I just take a deep breath and pull it all in and
put some fixes on top.

The only problem is that all the other commits from that branch
end up in my shortlog in the pull request to Torvalds, but I usually
just write that in my pull request letter and that's fine.

Yours,
Linus Walleij
