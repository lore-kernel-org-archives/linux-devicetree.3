Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848975;
	b=kfsX3wrMUMH6ywqVbgyB9hnOWPKqTksfBU6MIBhTu5MuBVMj4L3DFvgGYF0EgK7QmZyq
	 Oi0u//q5yKeMs6b5bP9u6xps4rgUOjN+Jsd7SF78dqK+fTDDSAMaKN5Cak3Wjlj1MH9tm
	 HUSPriXy/VAfk7KmCTisSLrIas+bCNdgbx95wCx1p4ABFAjP2oDj+S+f35fWAgC5oPHxo
	 Cb0odBMkw2lCh3Yy77QURYy6Vv0QAMUrPGhPMaFijbFBqRo6NFW2gw4TrgWPL2y9zuQa7
	 vCGaNP7hFdXofUPPl2HVyCwus8G4NJNd/QfDBUIpTSGP99Pe9eWTHGR1K0K/PTeQgOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
	b=DS098ir14I41gYGu7bXurwDMMoYlsdxahpQvibZiE5Hpo2LhP/ypHZSEoux8IvQgV1Ns
	 Vuj2d3hSV99Iq03rd6EuPDK+iA81PHGKEECySi4b8/Fzhtj0IacgrcV8FlE5pHpmMdEoK
	 +vtyHXJs9dokJcboT33OZDWdA8lo4YfAEReEvpkq+6yEwG2igYazQLGKA7h6N1S81f8V2
	 7K+1YAiIegqb0wqGCBCfmWChYBdgZJ3xgAnL9WkCnq1wtlWhvwdrBXVty0xxm6uLmlG/b
	 gwIta8+EHZkOaLkb721QjWbeTVA5HDHV43nKvIwEJip0FfJHhJLEFHfvNRTKStTBxnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83141606A323
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83141606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6aa77d4d968so214153a12.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848974; cv=none;
        d=google.com; s=arc-20260327;
        b=CjQ79mB6Nkqt1EMDMdry6x28WkeAG+6KMKlTVifjRxqYFk8ecgWEia2heSfeiGfvhL
         KltA+UKcI/KqkgieQJltPB0l5hcWY6nDSFLygw99vVRw4JxiMbzTYdRDMAqS2TiWg7ly
         XMhW/fRo5itds104Yfb78jgliLlj3BVC6i//JufBLYOyFI96mT4NvF2oUJbayjfzrYNP
         1CqwmYzeNpfWPm5P1qd5svY1mIHglU5olYGSNhUMzkH+Z9Wz9f5meqipiAHDMn02VKrA
         V3XodR9w3WIH6+NrCEoh/veGPJr3zvIhPBU/5eFBg03HSTWs10GsoqUGDo/n4696aMBQ
         +4JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        fh=iKAVBlD/HUkoK9NWb+bwtLhET3rmqZz0jK3A5ELupQs=;
        b=OqPxm7B3AEx8UsykxEE+H+VQVdc9r8M3d9IaygcWJk/+awORUUhed8ULeh8WIFRvoo
         6JL68AsAS8FaGhXJrvKykxGt5SrA6VjckPNYqw63Yv9TJ5EHBZQAMKEVenykMGdRO3WW
         aycLFL+iysatB53qjOpjrFImi9YjgUtyFD0/KqhsVQbET1HKgU657W+TCXhx/xHR4idI
         fXHQVK+rjuOK2rt8f76t3usrEDoxHmv/1VTk/3gxlzUq/HlOaU1oeuGd6WapPKJ1uYsL
         UMyZfvUgMUVV870ceEA1PmegZNPG9KylyR1xKisG+DJaUzSLmwpCTaIEoBzG4QD4EmF+
         97dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848974; x=1797453774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=R9ttLFmLoai7wBeJtdm5ej25On6i4HkgG5mJYU5cr7ItfxVkM7EKV2xKIhG/JTa3gJ
         TE01eNnWI1Z78nqmzOBoG97RhPwIYt46anQF0J0S++QkFj091ZeVWewpHzeWA2t2zQss
         Cb/NEeKGathbyMvAs/8Y6BTgmrXj5vFvmkzhPYcRC9QI/gyKgDxvMcI8ckWqvZi5vJQv
         9yxKnP7ssj6gbfZO3RpCy/95tN6SSTHkZsl3HwL5oK/wNQ48ZkhmhTaSHeCFCUmpBGo/
         /Njhz4hn3DYsvxkf36LqfTe066NJNuFDuY2ElK1a5/BviMCKNuaaxWvrNqbDrOODPX8y
         OyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848974; x=1797453774;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=S2TESqvabtmhRE5j48GWzeT157RvtiL7yA6mJBhl+14+XV9vQVBq5Cg6AZ1tM3I6IQ
         qDWEJYWso4SwSww85qZl6hHS2BQ7fjNXb/Koj9UQw6NMRzyYC4bwhjN0Lb3D/eoR2564
         3fSNX6dCi6PnXOxmAJ5vWi2q3UGCC5VeHVL5gnApXatsGIXqF35h4KvKktN+GSMN1SFv
         e4cPa0HzgTDJsfaWYLtnDSjWGoi9HuO8RLeysOlEE09g4JRckvwVJw7sUX48styU1tL4
         Raz0BM6G2oT6c+4xTsACEdmo45xy8ODxBdC0/gFS8Hqb4JpwrSkTK+g5neefUiw7iSFV
         d+oQ==
X-Gm-Message-State: APuU4Z+uiRriyCVXeTqEa5y5yIA6qqiA2GriVd2vbLvCgWDvUcSiv0JD
	QsrkBX3dpRlwICBl3DiBts0cfpzB5GEnmGnSAJ12X/UK2zhkSo3jq0QbuPzK/A9vOIyHkiRnHQp
	3fxSANUCCWhCeK3U0csIDblpW3dU9F6U=
X-Gm-Gg: AZFdTZf3ByRY2EzfTT82yc1AcIWvcEC3JJ2h0hMhIUfRE49oQqJZrZENbeUahaQvXiO
	I1bNbv97JQmLssc5pdfYf8L5oafJLda3y0RuV0IBN+NvHIalq2vCxsw/mXfE306wL52ZeVM5d/J
	gr25CRZYN5+ga1Eh+ZHZT6qTRVRJ+nKnkh4rDEbEsUIycoNjofb0cYFqjbCyjwETYr/tVKnZeEB
	ftPVH4Nxu6pOTC5TVgBJUSnhLIU/StVMjeS3tpxvISp8iL7pKvd1z3gNaJfeyzuFSzW6ruRMPrN
	UI9KSIUM0bzW65UvEu0A+Jd4JYnk9jgvmO44IFj7qlmswyu4ymhC0QeiAQFUGXuMxGspXVC3JrM
	84cHyXxUsmAoH3+nn9sLC7BpROuMFmInqZ8m9fkQOqBv2KfqG+RUd3BDeVoOtfuwwm17cjyM=
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr269800866b.1.1796848973604; Wed, 09 Dec 2026
 12:42:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com> <179449169755.340135.1858110679427620923.robh@kernel.org>
In-Reply-To: <179449169755.340135.1858110679427620923.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:12:42 +0530
X-Gm-Features: Aa3M54qSNNyi0UoYAX8-3GMCctADttQ-Awwxul1LC8GPrsYQpSuelXcKyz7I-PM
Message-ID: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > Convert TI Keystone DSP remoteproc binding from legacy text format to D=
T
> > schema. No functional changes are introduced during conversion.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v2:
> > - Removed unnecessary refferences.
> > - Rebased to latest mainline.
> > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1=
-41f7f078b44e@gmail.com
> > ---
> >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 -------------=
--------
> >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++++++=
+
> >  2 files changed, 126 insertions(+), 182 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
Hi,
Gentle ping on this patch, Rob has already reviewed the patch. I just wante=
d to
check if this is good to merge.

thanks,
bhargav
