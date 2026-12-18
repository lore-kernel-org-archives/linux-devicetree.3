Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620487;
	b=aI0AYJsdD2RjOx+SxlUgMsWoEmz3grTNhNMmm8G8ykPWuPULcQ2gVZ3rW0gIzkSarWQ6
	 HefHzcGPaZLR5hSkl9bPApTbaqbnUmJtOz0OIrZtGE6Ov3+FbBwpT4fBYYlzU7+M2bXIo
	 HnYFQRaIbGfaCuJRsRGcEOzkRRvTKl1NlqkYRqymI5+98Jbrp3ey4Ra0VBrEmZ6a/Ga7H
	 3WH8OolyOZWzoZh5OVgSn4RhzM/ICjKxx7b6ipVmgK6rfRigFKIW5NAMZP0IR2ePUUYcu
	 9oPQiem0j6oA25J7pU1LaCqRyLCfSUvrD3H+T7hyZaLqivi+XJml5JlAWuirBx36JCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
	b=y6etyu7u6N+MwA7AFeK89E8Li+0s7+mTGqEGgBlC0wGYHrqlZmC2y2mFfDDf4+KZrBU6
	 bzBWLu4sznNuoVVjbL86EtKdafI8NnZL+LZF4+reG4pDANmM3stWoaMh978rQRmbGyKCa
	 V91ThFBYYUvvE9+b5VLZNS+pDO/Qdnondd2ZvMzG0YgnSbUQ8HQGxHXi6YQK+5qG2oYpO
	 MHyv5JNLSMpKfj71LRjKAAo+H3rU5ZnPhI0I717ScGG76iNvwDe1Vpu3dx86G2MgLn7dI
	 xEp8hkYmm9uquIqkIbOLw/kckm3MnDxXTQdo+zM0XL1otmmz+0JqAa75S6JrVneJmeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE24606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so23133215e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620486; x=1798225286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=slsB6Cr1hMk2WeCb/h9XTBuWwf/Rvofz10NohXtXN6mjAqMUjXtbCHvKiN96Cu3KUm
         SfRh4UV6eUbl7AIDT4mC/q+BFYLtQV3pVqvwUeZJ0gXcVB5swdVjOuNi8TizNFr/iIxg
         7X3HqwVWiFeBfxK5fiu188RYFVfp8igU2mk9or8VZ0cWuO8iVzJZTovUoNo0KF92QoSq
         CkenWuP3/joWd9ur/Xr3QYkvanuRXtNpnSgsyEtQtZymdZ+ADRupX8yUZdAQGsavW6Qz
         ynXSIMVHpzMSiMtDDvetA8cmIDkEhG4K0tvGInfevaslj+Gzj54ZjEg5vhfEPZQleCGO
         N8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620486; x=1798225286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=o6JgIaJBVwY0uoIw82K+T1KhRuJHrdkwjaTTUyGq2Yp8ZpaRNg1zi7P798MUxI4fWQ
         x4STZ06G8NROx5apsFHQfyCJ4AiWeZ+jmcxDlXjGe2e7Y3pEkEC7XO9CGgLfLL7y5jZC
         KADZdVAuH5Fi0Te0pctjTSdlFeV5EnE3JbQ8qwnkodRXlUCl5fK6wEJDq6MJ51F6ME0w
         jKdUhIlg+ZDNGDVydvG0TmVg2RMf7rbB7Q7bteujIJOYl69EJ5Q62ILzsrGlQ5mqOtZw
         S+3CyxM4oE/TiRxyLqr+Pt5+Z3BdlLaHyrph/AL2X6Zp9nSG44TqQTYQ9U6nXRFrfpe2
         kw3Q==
X-Forwarded-Encrypted: i=1; AL+hErE8GAqJRe/wLZE7nQhy8/CK6e1IboqfYULyWx93p6d3SpaAQmezIFPiFFQcnCh9Cmok3jG7HF15DG3O@vger.kernel.org
X-Gm-Message-State: AB4q+uGRWgfc6nO//2AoG2eDkNSbOmlrrO/KMZ2/nzA7Vd3dlpkWOxIe
	lwnMHFzJj+OIQy3ckwOTfAqGNGon1Vk1BSaZzHExa4EJMjPi4Vbilv0=
X-Gm-Gg: AZFdTZdrXAaZrRnkX+3EpQOwj1cGwNUMW2kWtzc44B3RsgANRHRM0Tgr3G2dKlbJOMk
	FycYnEqrWAup6HsYc4ykeipmllAiDXei2qz+Wxf3mpscuGKq5ZRCElQ47SOQ7LlYmpON1ntxR2t
	1XVPdGy66kS82HsXX5uhdV+0va8d9kjv7V/qpv3yfM9RPqyJCtEBMrAKbSXJH0KrJo4DvTDm2bn
	X0u6BQJPfaqPbig+TgLqeLeecDl5IaoOpm8YYiRw814Q3I+NCndKRVOXNEi2crXPSQwCcb/TsR4
	9t/K91mtW/nujXH2kDhIE9P2gYtKrHPPgg1pnRZM1ILAPGU4/gFukh73Z5R762KJ5gr75CJlNwk
	c6j1zPIRVWvulyRQ2t0opc/N3j1nA2Z85hMg01RSknsNeGR7z/uJQ7u8ghsBWZxeujD8wXB5ItY
	YPbFp+yPof2kLeSsjuApGHEnPJjaVY1p6WFZrJcUNYm0eNwBirVdrVHVYNqmFPyp3A1vaev5D8r
	gDCH+lCencYPWMgtWSaPFOizmUoBRbLYh9Xu4bLMeY6WEhOj0qzH4gVSQumhDRJThCnxWOh5dYS
	hyAZByhn/m7Jowgv+40FyFdClLGtESAb/9VZJELKS6pVDxsQy5GbjkV0SFaHx533PVKcq1YkZ+3
	ihLllCFiIHIoSC6c=
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr119441925e9.8.1797620485587;
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2cc7bdsm15506505e9.14.2026.12.18.11.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:01:16 +0100
Message-ID: <20261218190116.45888-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com> <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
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

Hi Linus,

On Wed, Dec 16, 2026 at 09:54:13AM +0100, Linus Walleij wrote:
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

No, there is no pin multiplexing on this chip, the 8 lines are just
plain GPIOs.

Best regards,
Gianfranco
