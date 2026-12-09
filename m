Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849220;
	b=GXw6AA2YintlDFFjJm9U0yxnuMSrebhs5wRkKVJrNpV1x7EJDNU1yRamUP3lBDQ53/6G
	 hmkqvymMvrLSxPn36BraFUXBTMIiyrGonNTG56pqjQmuAvQlz5AupusWmKRsfEpsQoNKA
	 xPczleaSP3L9Phw88c6ul1mzIUOROu+jPPMZX/qlFl18VhBDCp4u56p86E4XsuQ/yevI+
	 P7rOwxNsnFf14OdvS5tw75/f0RFWbYUPG6JM8Vr/hrV5oFt6En2hg0o7ZTXKn7GYspwi7
	 ML6w2PSnU5/IgsJQyuhEld1Vt6DlVk3nJuC9KwreAcCha4i1Mb7w/RNOUhwEDrizJvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
	b=3UifN4AkRP3M/mT3mHOh2PK5P1CVyHoihRuz89heVWOmTloiLBW0geVwFBcPYceiBRwJ
	 qQWrn9QDXh/XeTvS5GtZgqyJMd+gM3z4+d6gfeuBkZEbweyKfe7iGx+Rqje7AjPAwTLtF
	 XCFDTNEd0ee/4Q2Nt7O8dcQ5sM7RSqmWMI/GgWOu2mlJ1COZImhj0KJvnI4oWtkPFNPv4
	 l82dxS5FOEI4gMgNAF8STvSkYZ3s5YxrnGHr24JTTx0ZCoQZAbDKsCz4wRzdHCoC2ffnK
	 1hMgoCftMWuHBalEaf5cYDb4H936IwE/8480rXkcFCzRDgcXdLTDOR4Umu7jvWZlDHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx78GrbT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DDE606A680
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DDE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx78GrbT
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso202934a12.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849217; cv=none;
        d=google.com; s=arc-20260327;
        b=ZequlatglDBb5rgGxlh2B7xJrnDvEmqyQg3+JxtKw7HZnpS49KFBj+n9JpzJQ7GW1a
         z5vgt5qIQD4eWezsbdRZfYdHK5UGLL1ezD4dAGP/uvzUQy8MHvn3Qt+rphFCKoDoa44i
         nZz1/KFqZMqG4czcmyJgpLWtoEgCEZ4EVQLwPj/+uTzEn1AwwWPMr1UCFk2BeSK7iZwo
         aJKyj/bLiqbPH1MQ3pBQcu4yoOZIjLlM3JABo5YGsroLpI+fRiGLifHMd2IqT7dYKkdy
         EX9DD3SVIK+1Jw7l75SBFX+zxtxL/dcWapSWWFn4ZqqrRDV1k/NpPmOdGvz5zbuTvpKg
         wtaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        fh=G+n/NAVfS6VpGyOZAcO35eZzkTvfPkgc2UDpLhCoQ/U=;
        b=ekuTR7M2igRGQmQZp2+QDPmcPS8pkxiij3jNnOGan6U3VJNdgQB+uRS0OxsNhL5YUr
         PVjJYYpEkQza/+IhteatKVHuZHfkqErgtOxlic2XAlolA/5fCHOWf+SpmVnvrZRRucKp
         /1P7fOrKHLRnQmXcPugjTLkp9ctinfQEk4sPS7tQ05kxE6PfUuodyRdtbcsAdI5HajtC
         8c+BBTk+iVsyhxpKT5lJz8xMnem+ZqDdkd/qHjxMwA0R9Tqa8Yuq6aV4uWrF84qdNi3E
         5Yroq3LKwC+RZDKEEMw5NTtbIhwT1cCOZEm+02X/kwaivDP8CdJBNv2/Amr1/IxixSfJ
         NMlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849217; x=1797454017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        b=sx78GrbTJRXMNVoFetgtBdbMzeKXDOVd1mgxhyYiagVe5TRmRTJT1QhU8RerUEyqYW
         QcU5vtHH7QZqCdR6oqSNhVsZssnZ2hl1GERYkhcnwlGdRmD3FiuCCLuUK/QL/ybcHA4+
         x+td9l94ZuCR1p4kVXX1NvOSHAaMGp0Sd3APxY4eSPM22UDbeH5+F1H5I3pHkDAdFGeN
         283JoN70iFLr83KIDLR6NdoU5KQO2KCDz3xAB+PEbNa4LIl/+ITM5TBo6nNqZ0gqixMR
         1NxeL6bZUMuQ3u9hqsFIdaHV/u/Hi+O3rGmgR1MZ+/A0x6LhzuqLe0jOD821phQ9pW47
         Narw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849217; x=1797454017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        b=L4FKcR4fXLgyMuMVGABBsaBS5poH+ZBkH8p6BZqa5oIzxBPU1v4dRrmsB5KrRQErlN
         JJgFgs8FH/Fcy7HcQEdsPIRDcHuNtlCERmO6PkjpGgT5V2j4QAyk4XAaP4YjVH7c52Ci
         gAAD4bQTmH0ix4waZetPjkDuPyeETQQL68z1he4t4XsXnwloKALJLNiCtp6qiFf2b8MI
         n+Cla1tvna0AWc3Y07vwCvtMuFUDXE8S2XTtOe5M9zMP9BCATPhGrn1sjkbf1kiX57+w
         VGqqfLu+loHHuIUFmM4m0+RKGyJme55IyWq9Eu+HphGNEjiy+Gh8FiU4ARkoEIdkN2Zj
         mckA==
X-Forwarded-Encrypted: i=1; AL+hErHJ4G5IvgsWKp1TqExB163tOwDlbyDYnH7K1jwK+CbpgWE47w5YDIPq6kORJj1UbsUbzuCWvvnazhfT@vger.kernel.org
X-Gm-Message-State: AB4q+uGhFy1RYf5MwQD5KgCwYMMUDxGPw9+1DABeBe0i3pDO6HDks2aN
	ZtWq4i11exbY3b371jnN6OsJ7qwgu5BLs69oYSbrxtswGCdwlb5d6Ti09PwGN1/k7R/OY3tpJO9
	/b6uztlDYdACmMhBrgNbhX11kn//MO84=
X-Gm-Gg: AZFdTZeDGG0EvQ7MbjG1n3jLi00/UOwokH8nPO0epXANhSr+p5i7FxDzUHXEcjIXBaz
	ZZDDakxrlkcvpoJLPvYMcCtN52eglQT90MawJyDwNXbYCOhPSU7dGWMz4qjpI6ptd/W+j0K7N4k
	ehzCyzVEUlQGYbt+gpvtM7Gdi5OMxE3yai1BnXrZNUAG6HCVbUoYUkJtC30kgqRjlS5MlzhEJXs
	a8+HftqctFMKvDdOKXsnKWBisZwnlnSQSTrvgoOFvhxfMVJBhL5sKnJJCDNzmj0Lks/nKqp/CDz
	4xZrjgUJtLxA4b/0d5oBEl57LFtjPRjaVLWkY5M097pELnjQpri2WFexm0hAhoPsYgIhXE0VlJh
	fmD1NwdGr3XmAKEoa+AInq9xzSnOUeA2QmFT9J+Ca3T879uoNVtFA7cntOkjT9Mq8eHaWmNE=
X-Received: by 2002:a17:906:e218:b0:c55:738e:ef08 with SMTP id
 a640c23a62f3a-c559e9de82emr203607666b.0.1796849217090; Wed, 09 Dec 2026
 12:46:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260721-ti-extcon-palmas-v1-1-cd4071f0b9d9@gmail.com> <178464282938.3584237.7639159420132002251.robh@kernel.org>
In-Reply-To: <178464282938.3584237.7639159420132002251.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:16:44 +0530
X-Gm-Features: Aa3M54o_JXdfbRBqRp6m1mGYJWZX3i13w38pQAi8nFELcWBsJ-G2aghBQLRK2kc
Message-ID: <CAOWyW_5BDYS98w7FdJ7UyYV1jPmN94Pe5rT6HDBf1mt-a8s3dA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: extcon: ti,extcon-palmas: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, m-chawdhry@ti.com, devicetree@vger.kernel.org, 
	MyungJoo Ham <myungjoo.ham@samsung.com>, Conor Dooley <conor+dt@kernel.org>, 
	Roger Quadros <rogerq@ti.com>, linux-kernel@vger.kernel.org, daniel.baluta@gmail.com, 
	simona.toaca@nxp.com, goledhruva@gmail.com, 
	Chanwoo Choi <cw00.choi@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Jul 21, 2026 at 7:37=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Tue, 21 Jul 2026 01:51:39 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments Palmas USB Comparator from legacy text to DT
> > schema.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> >  .../devicetree/bindings/extcon/extcon-palmas.txt   | 22 -------
> >  .../bindings/extcon/ti,extcon-palmas.yaml          | 74 ++++++++++++++=
++++++++
> >  2 files changed, 74 insertions(+), 22 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

Thanks,
bhargav
