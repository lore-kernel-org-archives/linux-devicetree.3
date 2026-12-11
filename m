Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001237;
	b=rctO5lvIBhyLfNO4tjuGIFBcAFKfcqm3WZ86ISeNKPg5XN9y58O2YO8XyuDRJj8AQHUp
	 sZk/JYyKCc2/xMCwB+jvhF3xgFIxqjSvQbXt1c31xi3yfBtuLqtme+YhUIL7O2OunVTiQ
	 Xr0UNlTL2P2jD+eMJYnRWaabTJmaEgipLHcKJRNQGEsqS+VxFtzFuYuYBNaltc0J6kd+V
	 YoQ1aGN7Ssfdfw8bMfpLpIRTpDe4Sk4gSTvq/DO3ILv/bfY4tIkRH/Dr5aVajtCfU+9QH
	 TYdTIKc+41pTYUrBg6awkaesWtntt94P4/jBV9OlB50bzTbdT28j0yGGl/9oLGrK+yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
	b=Ksl7pTt1StDHEdtNKIne7zO1s4vWf2YQKsEWop61v4Nwu4Yf0rmubLyUWVaQ+WuwCc5w
	 AXtxLFeUstsdo5dGuiAsvl12wl2fDEPlcr64mf6uDRuUSwoWM8A2zRbNN5mzvJckpQlTn
	 eCVKTOXlEabGSKG9Op9dw40HMeho+jVeumOoef8khH/Cxb96s3XILseXhaXZE5t4iy7IU
	 o4f2V3o6J9DMwVVJ5glZv4qHn3O9es8g3OI1e3pz9mCjJBtj182OnVOZJ8sISYmpemBD7
	 /QceHDgzG1kIEqorTMg4wV+3AMot2bDWEQv22jdcvHt08HnrFt3m/8CEzTQot7j+CpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF1D606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04ad2c46dso5861915ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001237; cv=none;
        d=google.com; s=arc-20260327;
        b=Um15Z4heW8Iy6LYToDuMt7Y9qkX90KRBg13cHCrKguNw3I6bwN/JZ4fqBafCxOgZCD
         9V+G/2kQ6m4uwqAVDLokacAlHMBYxUARrOHyHtVdPzG0VmonVSv4wEwXnTMA+3FNa80E
         7PjQ1scf4f2UwviUea5jtpQcjwLCYVkQWxNCw8M6uoYrT+AFngrlRNgjhva4xn84/dMG
         87TVmo8Yfgn/iITNSbdftK3CximY6pFYXsS7Ga5mXCL6+x3iLmV/sqPS7WcnLUDBz4HL
         ZbXNJPejtfhyz91QGXwdtsdTWSlZSBFwJ4wjSdEnh3JW+Pw6+hyV0O+JfbWbqZ98ZMJm
         ZEYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        fh=AW8w2S8Ze0nRHdKGeP0jl/vL61ILfW0oZyUqC3WbKhg=;
        b=OGL71bjeAJcfqJfF0ulN0SviNr4x3xKu3eB+kMGiFhVGFh4cfSOj0pL7frVyKx7NLH
         bv56XANdN1wa7a6KjEd43g+aKG2x/n7yYG/zquPEPuZsHmXMpsrizH+eaipzNY1RVOLS
         BOiVa78Mt94aDc2rTb5Lfkaz764CSCmHtrNmIz2eB311XNXym2bU1hLFCwgEN3D5B3w3
         II1IJBzu2M9iavWj9ICpFe6dSUKewVqDbe6ZxJsDrhAOb+cfCE+oWXhlhE8CvQt8PQLG
         /wnK9x5lvmSLW07Y35oVXlI1zMIlZixxwSRS6U3fkxKGLk/BQcu70Z/aX4q5KILFLZdM
         BF6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001237; x=1797606037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=RphYzLnyPnH9gN1oHnxcpFDuhYm4mqqg1+WAkid+LA/7ANNG+TSGopqU96MqIjg9HB
         2cYS5245tJ0VZ1u2TkT/r0mkhReOSEpE5MPZQ1gULYlQ6k082EN7gAGXaFMJe6jlkxuJ
         GwEp4+mrQ3l8SUCRlJG657iRtbgxGefWVmgcwnFB9k7SpqIfdkt0blwLGyQQz5JxNEtp
         MYbiV/Cpnf1WiaMfCe3LOEC4NuqYoIIg/yQvo/eloviqHR6+AwDS5TWRGBDDYDb0VNP1
         ROotaA+pIXJ96wQFAWVz/lps4YiJCcElnwjssvPbhNJ9ziAxhCkDxIMm05td/Jzo2lAn
         Z2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001237; x=1797606037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=vYLWjl53V8EvlWGV6N9TUXYenMZqnMK80wBoFPWMvEd+qOVz45n+hIeWiMqc2NgnQe
         2kjuL2MtUwBiWWRRRpXReFGK3mQzVw/V2QxMEr6+TWPGmOLq564CjP+QwNZt0WSpXZoq
         wOrTBtk6cTGoDPZRo4YldjRYPzf1YXN52ug/MF+M1cJBPRbjjdWrL5zxb/qxtUl/7ywt
         EWLl52UxRegnP7plPx3SpfojltgdkajmojpOijjCySNVAznCcg7nmJDpm/RHT2TQTahN
         saVbFeKqdu0Dyha1P93U/E0SFENw/vM/HFEhDRVDVCBHGUjyiHIo1Mg4IY2jadSV4ogB
         QYaA==
X-Forwarded-Encrypted: i=1; AL+hErGRHeCWPHkqvXZdMiv1IriEQqHszcfFzAsWxS0H6UdWqlt2si2shsA5WF278l3xkiXGjoh62n4Ifd/P@vger.kernel.org
X-Gm-Message-State: AB4q+uFL5tauYyJU6Nd7sV+ued00DNs2OJ2KTwYTxd9ZQIXaEZULYqi+
	VcZWas6FgAqRbSssRUWdPEsJfQohMLPtY1T4kSCtgI+/s5XWu9Rgfv+PJyTe2ihtk+J/HpD/3S1
	hEwm60PVd468tlrvtsbFmyA5pIKjBjjA=
X-Gm-Gg: AZFdTZcLfy906B1AWlH10xP7sc8urqPeB5/S0FzEoRquavAgkJAJ+8S942yZXoAAztp
	uwtFSUsQXPUABAWqeFUWWRqvnrzy54tWOcwo5hOHmMG8w3NGVJ4Wveg+2yeVhK3xAtZp3/bGMU1
	pkW8i/v0TaAwbH5KgOkk6mZzkWwu7BqKMwhQON9uKXqxqZejQq2+5TQcMgIVBg6LjZEAEPca/t6
	jFrNrJJ33xB0fAqXFgDSJHwFnR3prZtbCj+0TJgMnpwvJcJ9ystvKpYvEeBqzzOyIaJ75687k/k
	2uLao4EBQOeowm69cz1AZ34fRQhBA9sx3tyWVnpKEU7tFWE8wXC5pDZT9aUWE9e1wIQb8IdPHRH
	0a/uyorzpRgBFub+ZToP/1LmHXUPrTLiwyqOz94z/oeJp4f5Tj8RsmUK7k0CZ7s1F341Oy/mj9v
	EsFKfvKQpMBJ4v
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr33430595ad.4.1797001236353; Fri, 11 Dec 2026
 07:00:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
In-Reply-To: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 15:00:26 +0000
X-Gm-Features: Aa3M54qDVwpvd2aI_FGf3sqMFvgVwRFqIFo64t6d5RKl9c2VUfEniEPkBsndBtY
Message-ID: <CAAxh=ju7vNgcDOCcNF6fr0bOUyy8TFfuEcH8-qKm3MBzJVerEg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:05 PM Linus Walleij <linusw@kernel.org> wrote:
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want

Yes, thanks.

Pablo

On Fri, Dec 11, 2026 at 1:05=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.c=
om> wrote:
> >
> > > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > > PortA. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks from the first one that has IRQs, map them to th=
e
> > > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB=
,
> > > PD, PF and PG) then needs no made-up interrupt.
> > >
> > > v5 RESEND:
> > > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no long=
er
> > >   carry the V861 context
> > > - add Chen-Yu's ack on 3/3
> >
> > This v5 version applied for fixes!
>
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want and means less trouble for anyone as well as long as there
> are no conflicts.
>
> Yours,
> Linus Walleij
