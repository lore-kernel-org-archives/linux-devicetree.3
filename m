Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797255166;
	b=eereeqYNbRYZ+Lr5/dEZ1uru7ILpwW+6Q88R9IlSca49AnR2P1ozHYCsZO4eYMd6XC+i
	 /OT3R8xtEfm18IHHoYS3Y4mH/T7Ht3AG5Y3OEl1BhAnvVCNfI9nOs7cCU0E6thIo38Bfh
	 siSyoGhIp+I/2iLUKaStUMuwt1+u6aqt6LweKzXp/f++SQh5zhMFtxmtcYVbXR7z1CrYo
	 Nr61ki+LNTr8XJKLz0qWr01NP7CagD+aFfDhWPfGabaoY+I6OuhG6Db85uZDz8bA0AuIh
	 rfKLdPpr7MFlBov/zUP/1axdcDN1DS4+sZ1pjOBY20utcAf+55quR5+rPY7TogRn+rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
	b=ZAWju6mHKLfNztVqwyLmrPw+/okVBgIl4EOcecQcMnz0tSpJ2ojZn+YHRzmNFhvw9LY8
	 oS3b4Xk1xHfSrXrd6sEm2MB48wPFQOD1bLJhyDFeRaQrdEex5zCeW7Y+Sh5hfTQzUEMGj
	 qs6YZUu8QWPJuvSgtco5CCX8mhgG2n2VYGOG80Kjr8n8m8rkPtdkrpe/CBggbBSh0HDDa
	 FR1cR7GHAzFQ6v3bQRbwAQqS0HLMK1B9S77GlXcAVTBvGuPsccxHDViUP8taEKZbNSdQB
	 ybO/KjvVrRiDfhlCJkWLCS5OsCNvIy5v8Txalo6P0odpn64UTRN6QMIWginWiyzJRDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu;
	arc=fail smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBA4606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629ef8613aso1275215a34.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255165; cv=none;
        d=google.com; s=arc-20260327;
        b=q9EmtuYM4aA2E9/TWrlxBkdYPsX0VKPb86VTaiXvoau2wq5iflfYv+O87dzSZW/X0l
         SsIilFVX6F0tSYnVeofRwXd2o0FHA0CctJIPSpYVSaADobSE9XlLOJdNkdr8wp1O8yt6
         WXY8HWCsdCnhnWzD6xubVgnZ3OQ8AmSl58TJwZDuVeDxr6yrYIy6Y1xQXtxgS5o9jAjc
         klAnC4HU3oEFHztEI4tX+tRmHXZpqL32gt4pr+maEhOibWHdjyvuhY9mv3MvDRzLAOzs
         HQXakVpdDzX/dafKw6GEr8RNZ9Eyje5Uhy1Y/u0ozaTTSvIVsqiPzyorRAMg+c0CKT/+
         KRuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        fh=6Fn+XBKGENZBPZMKthOg38n4UscfgLXtqb7kj04iTDk=;
        b=QLlrLXNfeQ4LnkUm9NMOTdskyOizR6gOp9HkhIhA+yyL6ScFT77fAr6yY/KQ9vHVYA
         K/ciYvoSWTRYbDrFZXVRxZYSWZ0Oe0SDuX+qCfBJGZfXHKSk+Eo210pIZsRmY01zjzmn
         2anRfp71EJ6EMZCfzfCotuVugZ4RYuhq4b+GIAUq9H5akfeKI/3oFdeQP4X7Nvdq8DBg
         Shizs6zOZMUm4tuf3g42Wptg2rWcVxY6odOs4hbzTKXdyse+ZcfBBq4rxqHVrFt+ur7e
         8xoYO29j+uAmlMNjgyaf82eF47ylQtR+wSZfRa6l9Ctr5sr8uDvefzYAvoogqI/pacm7
         ZJlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797255165; x=1797859965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=ivSR0inu7LGOzC+YRyNnddVIUy9q0WsyF9A0xRtA9u+/TIty0NQ+EBxaEKUz3+gUtI
         4IriEYIipRU6rmsjzKgNQsNgNZrLbtHe/ATSouSLFIIunskkSFJhoaLTeVtxJNG9M+mS
         aT6C9vCgfd6hvgRBPXCzIZKdAf5uUMZuYJVCFwqBdbWOMKSTTBft80gFs5H0N14c/m3c
         UrfjAD4x24s3gbObDBtAIf7DxkOWCZudyPm8hti0Ew+M3brxFKD8ECZt0dlhXMIL1T0S
         ysBGgcvg+8OwoZ1YWW7D6fAVaXXqOUpITY/lnxarXX8PU+ulW77qhmzWGxrZx24crc5q
         048Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255165; x=1797859965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=UdwLjzfD5+R0RCD2ZSP/Weqq7zkqibazv6TysAabyZsKvt1O1aozMDCKG7+WhjKoyV
         n1ttERrPQiMCSyBVev+Utd2nLI73q4cBlg/rwr/psb46So4XmlPL8bpoUW6wy/fwdrJu
         ILaNDC32VoN9v0xBpCGSCuqClhLL6qAGMncdd+2lpRy9GCWyWDiUdmXl21jqaL8NY+Mi
         n0s7fjpBYArOCttC+2qZ9EeM50Gz8ybHAEvvAB2YLQCk038bAEaSDSa0P/cdBz8+NF1g
         2GkGpw1oN5WHYf/stYo2XCF7qUhKKgEApDg1bUjde/CQ4vmw4Kxz5GdlfD/MnFC/HFwC
         xjmA==
X-Forwarded-Encrypted: i=1; AL+hErH38+7T1DQuTC/hLz4xu+EbXOzUXbkibZa+9jMIjkXcMaw8E0JXuAJ+iVm4TjDXAPKWQASskGciZfIj@vger.kernel.org
X-Gm-Message-State: APuU4Z/vb6LDZDRi30Fqq6PtUSxFn2PpLGqfEq5leYaVnJQBSy7IVq4B
	tIo+Zv/N5EPvwbtXgq/BgnfqDvilWjgsB9PJr8ehuZyunJPOxEqWBUtTvCqkzggTB+ThMNONnkd
	t48+gfIZwPq9Y7/JOQONiv9MqimiK5H0Fmz8M8+xAnA==
X-Gm-Gg: AZFdTZfeEAPdA1ltTr2JZ0uOw9a7Oqt8rjzg00b1JkZuYWgbcLgykIeriAOhviIPDda
	SmmFP2g6pczSe+ttwoAWGKPX0lVYVQaRwH2s7OkFNzYk4n5Eh0h/c/8aW22pS89u6IyiuiIMpMO
	GQhPgre+I/d9hN+lFbphS7rtliEFFEpBWq9xM6XV8qSRpQcdGcWhWx0RhS+5BEBdS5aw11Pam7y
	moEJ3XuQffXrZoTKWmpv7sRkbxRAHj1keSfKlUfN6cKoDhBjkHe3DkOsewcnVT06gl7ENfd2d9w
	FiXOyZipTQbpAPShu3ne+czxGJpvmbL9/pSWMd4WmAgGR34LrrhOTs7N9/48XrjHUovxL/iyznn
	p5P55w6B4bW9uG4w8nHboLMkf+8gg1QQeoj/lioAuU3VShVxd+Urmx7BlpzY4
X-Received: by 2002:a05:6830:4120:b0:864:49c0:eaab with SMTP id
 46e09a7af769-8646f5983c0mr7759950a34.4.1797255164578; Mon, 14 Dec 2026
 05:32:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev> <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
In-Reply-To: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 21:32:33 +0800
X-Gm-Features: Aa3M54qRtLYA--2w0y-EBC9oXKoU8tEGHCXNGTWCLI8krHQRPmmu6B_ZPdPFoA0
Message-ID: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: Atish Patra <atish.patra@linux.dev>
Cc: Paul Walmsley <pjw@kernel.org>, patchwork-bot+linux-riscv@kernel.org, 
	linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
	anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/11/26 7:40 PM, Paul Walmsley wrote:
> > Hi Atish,
> >
> > On Fri, 11 Dec 2026, Atish Patra wrote:
> >
> >> Hi Paul,
> >> I have sent a v10 based on riscv/for-next that you can apply directly =
after
> >> dropping the existing patches.
> >> If it is too much hassle, please let me know. I can send the fix commi=
ts for
> >> appropriate original commits that
> >> you can squash as well. Please let me know whatever you prefer.
> >>
> >> Thanks for rebase and queuing the patches!
> > Thank you for updating the series so quickly.  I went ahead and replace=
d
> > the rebased v9 with your v10 in riscv/for-next.
> >
> Thanks. Sashiko found couple of minor regression against mainline this ti=
me
> due to previous rebase errors. I will send a separate fix for that. If
> you can squash
> it, that would be great.
>
> The other sashiko review comment/proposed fixes are new corner case bugs
> that I will
> send a separate series that can be merged later.
>

Thanks for the update and for working on the fixes.

Sashiko review:
https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83=
ab%40meta.com

Some of these are real functional issues, including:

- Patches 6/10 and 8/10: with perf_user_access=3D2, a cycles event can be
assigned to hpmcounter3 and advertised as readable from userspace,
but reading it causes SIGILL.

...

Personally, I'd suggest sending a v11 incorporating the functional
fixes along with the rebase corrections, so the complete series can
be reviewed and tested together before it is sent upstream.

Thanks,
Yunhui


>
> > - Paul
>
