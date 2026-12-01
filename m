Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141588;
	b=fud/4GYKoCK6HL4F3eo/iMUk88+Ng0UI2hfXzj98DZJJUKEYq2hjZ/p776NuVl2i/SY9
	 ILJdhUyPhT3jSFBMJEcDldf142a9s59L++qz1k0H0epS/NMvp3P4pcN9qJsXHdWO/JLnK
	 gdJrDMwjkjKJM5sFXUuZkufrJvX7NCm+42pNMJyzy89cJApijiuj1t+55FaJh2+w4tp/C
	 C2BZjs9q6Qnrq27u2cNRQpiPBKl7SqZAQvlld4+VYi5x37QibjSFbYuMubZClNYCzmXxp
	 khTEekBuhED08ksCQcRZGh3tGty2V+l8teB020dinAaxhhhRpBswHh542T5l7SPCM/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
	b=WuZE89SuyoGeyGRMZHjAf6XNqaBVQTXodWnZaM01Z71k1gROD8OMqA/XijYqURcNgVKa
	 o/uVFRXQxwj6hVUFSCP+DSLqS2C8XFROxswxDZPGAj+/hIgRfF0ILwgwaD5tZ3QCJpdKo
	 wpHQoEZeTIdeDPwwbVsmq28RjeTzLJCGWkcfQcz7nggrgpoJDihn5SRoW9NRy+YhkRlm9
	 /89TxiDnrySNpy5lo79u3r/IPxabaKur4BEReY82ky4DolEujjKe5wEK0xl4Xh7y8erei
	 iHJp6QsmwA5HC/JgnLCL7ZWeVjDyK+DUFTvONnxfsCYv6ip72WFZ8242fqhAnEvOyMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFD7606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFD7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so7337083a12.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141587; cv=none;
        d=google.com; s=arc-20260327;
        b=Xe3r6QRYSCa20oxWNI0bwMW91911o+fqHbOma3mCGbd1epj8PiNRrWnmITH8S8/oK2
         6BehpBj5d/LslpxHqCD9peKQ8j8XMZojUFl7DVbmykpFZiiloTm5amSjGicLMeB879sn
         YA/OipsHCE0xgE98O9Hje7QHekEe253N537pICkk9htJXPp7JWldlEaZq9uRfZw7qW/l
         27fk7DCsliyAiRC9HTrRSkdzXOVbF8UpfJsfzl9A1pBGS1q1nQoGJEAiRcoCQFaAoZru
         L2R/KVo6kza5d9vohyL4/cAL16A59/j4U0fFF+iJdA2NEmGkfNliYeSIv7+fvK8750IP
         UKkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        fh=ZhS0fu120AyGPNkUHX4Ailfl59wt1BhmnrBD6uHDvVo=;
        b=g/OSWEPq/1xJnlu+KgXrx0eq1HTlxHQSoigXTdScFGVLjFZlS/xboKyh3ZVDKUedar
         hciPS5M+WkYkYlp7dJVKj2HJhi93bVHw2nPo671AWPmPufmg9yXlzdszm30wQNYV2bko
         KzuWz6rgoRcZD0Z/b2LAQAtJa++05QxwH3S5g2UsS4Qes/zzISL3Kn4YS/jG0sJ+O92/
         INPizpGS+Oz+9KJz3J2ZBSYrXVqBYs+5Qp1V0Fai/VXwHKCN0cEhqQ5KvH9gcVSQ3ZJK
         uiRwSyrJ2rBO6axFWUWnTF066fwoiD3yiwpHrTEDV5jy1ToEVvrD3PfXzW430YNUVYYG
         H8ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141587; x=1796746387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=PEAcCEX7GJgKzkr8uYacW++u/pY5I+nlkzYZBQ3yd48jqWAtj6Vzo71BcGVgoALquh
         Y5hiydZE+yFd/Lu7WVHXuFLfNRVKTPDxWCZm+PIuaQMc9GJUQmz+hzCV1RqDmwGoEjvm
         eZWJntiXOObrcfM3VexGv6qqREslO2dL/LKWWA6uShVLrBy9dyjFPLdg2RiDixskACrB
         hqxveQEaeBqi8KTaAZTRW1jFIoDczWe+7HsiAcPc6KL2GE7YIabh3DpMB/9JnYAuG5zq
         HDhLXigpdnUjldRrX893BbXPv+PM79ow3q9/PtZBK4B7E9hf9wa37rHgqYg5rzr8+yUf
         NFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141587; x=1796746387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=JAoJ8RDTMJAFm0pZMShtybo383TeWw+VHzYsf7nWmkbi1xELL7h1c8VpsjtskVtHVn
         Ez3O2kEG0z7AK8jOmHDMDI2SZmg05MA/0iR7vByjXbnJB17RUure+TBtoacU5LX24TXC
         HvCyzl5bevUrJy4wChGV9jISkG1PUwxW4ww46iB09qvBrnDqcjQ74FJ4rSHI1Awo1tDv
         LMgT16jaVcRtF3IVNKG9Mx/1mS+sQTmBJ4qeD5CbE0/+S1rvhV7rZ8ueYIRej1u1rQ3l
         3zDTRquxVKEbN/yfM4rEzEV50tT1j44N1ROcVQqKRM9wHdV33XJsbKJVmnQb2pTAkNfo
         MEhQ==
X-Forwarded-Encrypted: i=1; AL+hErGttEvIhRwIfV5N6/t2ptsi7Pmy17oOCaNjgh+yfBN5k0aPAu90+7BG4GFqqbuioMnriqY68p+prQGY@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vpg5NlbkZuNO7IDRrIc6H4m1LVOOvpB1dWIjbRmGUBazw7BUX
	lLcXXztjWLJmy148O8mYnwWAi8ggLWT91pxQJuRs/O5Uw0SDhc0d6tu3iQ8ZouikPO29f+z/80g
	AEoVCGkU0rvMTp8SKAQNl6CzZfr946d8=
X-Gm-Gg: AZFdTZd/diuvmuOOV2KokL8sTQ4cL4rPcidsjI0dypWzWOTnSFW9pZihJILeqIivwOA
	SDgzmKbblHHnKkUIh2on6+53rHtOQEUuCRpQkcjUgtziFqDagdr6nMgCEx0Dh1S61R7b5EmkxWa
	IBPIYFxiiOvP57JmXHcp4HOlF7rjWWLQ4PiVrB9aFIr9e/rLp+RqXI1hHm2VVQO+pOLvIWsKLL6
	8uJU1gQZnWl6p/WP1mTJIxir/90ujQ1RTgEFMOlhNezqZv9iJJcsUcOlQZgM7xJvKhdyxYfU842
	5fFy8gCw1VUSRh6Gag2rXHXYq9bKn12bB1xxuZB+WFSrfmpAd4PkWnpwBvP5vnIKLUqeeBTlN2g
	iliW49DimiuU5NMC07/YAbD/6IFFBvlXCGaGZyU1W/M+gTQ+8D4o9
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b41c58ae4dmr37000270a91.0.1796141586951; Tue, 01 Dec 2026
 08:13:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com> <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
In-Reply-To: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Tue, 1 Dec 2026 16:12:04 +0000
X-Gm-Features: Aa3M54oT3EovQpZvmtdyZrPzQ1ALDQXXvkjnnND1_4RNDXRJm-z-ODW-nCpXl94
Message-ID: <CAAxh=jsuxaUG7yx2sk66Z5cr8D_Le862tSGJG=-BcEqrgU1iRA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/1/26 14:42, Andre Przywara wrote:
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.

Sure, no problem. Let me know when I'm good to go, and I'll send a v4
on top of the fixes branch.

Thanks,
Pablo

On Tue, Dec 1, 2026 at 2:43=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> Hi,
>
> On 12/1/26 14:25, Linus Walleij wrote:
> > On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> >> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.o=
rg> wrote:
> >>> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmai=
l.com> wrote:
> >>>
> >>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA ha=
s
> >>>> none. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> >>>> around that, the A733 would need the same, and on both PK is written
> >>>> past the end of irq_array.
> >>>>
> >>>> Number the IRQ banks like the static drivers do, with irq_bank_map f=
or
> >>>> the A523 and A733, and drop the PA interrupt from the binding and th=
e
> >>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> >>>> made-up interrupt.
> >>>
> >>> Patches 1+2 applied for pinctrl fixes.
> >>
> >> Uh rather this goes for-next because it doesn't apply for fixes.
> >> I guess depends on stuff merged for -next.
> >
> > Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a serie=
s
> > based on my "fixes" branch:
> > https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.gi=
t/log/?h=3Dfixes
>
> Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.
>
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.
>
> Cheers,
> Andre
>
