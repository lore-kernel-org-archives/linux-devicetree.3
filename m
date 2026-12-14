Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239917;
	b=E5ibohEQFj6XVau7oXo0vJtS0Hv/usW3gndGn2x+XqqIGEsAIwih8r8IuEKuGxoJwSXB
	 W5mG2O/9U6q6CtI1+Nr0x70vKBYbIMVRlt5DoEnGtF01VkpvyFcA/PD7+nZjxD3GMH1eE
	 tOT11ee4gv3qtB8sumBD+K3YHFrXVDq8xAHPuU8tV/zFXOqy/Spy2SBnqHgXGiaAOAgjr
	 eXSrOPUKsjGx1DUUaAUn6aEJQTA/WdIQ8DRmJCA9UDegksA/To4qZZukH49sIbPKMKSt3
	 qQUyVY/oAIbUehh7UHdbAA8Gfh3kfbhNoTQ6kAeW6tVFQqOys6qVoQD9rEGtsDEaSjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
	b=Z6w0y1ainN5DwwNqs6Sztx5bVUjIWD8uGocZ69Z3U+4JeybT5JFZY2I/ryQHoplJzXkL
	 oMysAtuOCpqwBaZYJj/isuZmnc40sin1XkXlNA/tr3K7u0byFvbKtQR6Mu+cmOZhBjm1z
	 GCpsmBIlQCIl1oblmVum5mTg0RGiGmWxw5HAjZ1o4O3YFFGqQ75pK7UD6qhzLmwX9le0W
	 veTNnc4g4tVLJeoijRTZkv19/XFZjxjYVCVfgT8e2MTWecIpJYZCqMvroh0N3bBIiLbmm
	 gtmYTfbMehj6QxomKsO9Dz59H6Ac5JDrP4LJ94bPfBE0wz552A2CmsMDv2b67O7MjcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A59606BF64
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A59606BF64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5273da69b9so557106566b.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239915; cv=none;
        d=google.com; s=arc-20260327;
        b=An05ekNf5VBmo0kWI/z4Bor+2HNTbZvlo0lsc+zmH7oCGFMpzKevfz4EHukyNW0VG9
         Dn938y8rHCyuMXV2IxgTBdke7K0xnrd4DsWtIMOtHArN0eQ/sKVuLd6Q4A5mYOcwNE2I
         ho9xQbEkr3jNMzrdq/+lV0/KB+lBPXDpwEaqwVuCi/zG1rYyaW5zjjlY8PabTna1yHWU
         d0AzYFmgkleliMiYKoar8vNWi593rS3XV+pSkCjZK/onQxBe3+JYoRjwAyj3T/7OePpl
         /wAZRYzNCSR2FLRHi6qLwqE7UB2k5LQPugRBHBNNuXoyPeSvCixftcsgvVsY2FDltMYq
         5MEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        fh=1y+7K73aqEqYNciHHB0egLJ+Lk79R/HDw95iQkiw5Gg=;
        b=Ih3f/z6I4jQCFymHFboSlyhSOtdzfDKlvwMay0UWSCUFuhMYuw9vXb1o8e3li6vZgV
         0AFW9v0fCvMGZq+7tQGKfGfFEa0xBQ28vC1cX8oVQEe+QM8q3H7Oc2hPfqyPVMz5P0Hk
         zjSVqCUZ6HoNJLJ6rGZIY3TqhPqggQFxXfFNXx9Vq/foWl3jiWbbbnC3qD3hf0840FNK
         E89ksiYSQby6J8egsefYS0ThwsDvvT4JqElUYQZOoS0uPEY5++RpGpVdCcDveo21Uy8y
         PwnZ5vk79FUgtgdnGZUplZN+q3wrTIAW9Up4qZl7ko9DdYN9T7BlmSHAl7I+cxnCValu
         eJwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239915; x=1797844715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=Vg2UjK0DJzakKYWzSJPt1PSVNzCeG58lzDsHDtrk02VSiMe/J7thBUXCgBQKJt5TjY
         OWYDEZ+RB8jH+fjEkq24PBY7kjuE3uuPVjAAmDl9WbOuNuvActOukyLX38im6WDWeT60
         ztdDTkhNInIAEvo6lZXz+svwGu+yqxpy/1qKaxKYn2AyU6miVBEYpe6LQy3kspPdWA6m
         gdaWoJLjjYrZoltIz4ZSYcg6aWk3+GrgL+XIbdZhC3zufA0wL8xrUe8fK6aJznPP2jkY
         sjyqKp1czCEYQlu1qa7u7jUKOJvvqhOzYbSF8WG4/8MMv7mS5EvRTGtDy7mDb3v4uyLO
         8hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239915; x=1797844715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=DRL8GQWyQZLL2+5pXPZWQvEYsKgHnS8Y9FXLYdq4p0LuWqwr2coLrCJStV7ptECX0F
         kRVDcQU9RV/kmCpKRR9hI37qvehkVr/rCslAhaQl7Vol2ky+fdDTizsnnjAGCuPeMN6y
         hIs/IjJ5+iIsElmg3pHoU+KCp/ttJXzpKfQ/t6Ab5eNPq3lzksNYwCGt8L8fZgLE+nRQ
         f3HSSEY8HyIvNwUe1rHzFIZ+QRc512hJWJlgUC4XqDW1Egmqq8reK9mVkTOTKcCkkuSs
         qGgfMu84dE88Ij2PFisFxM5tTm/dmDB896pjaNGtbp/28Foi+tONX8rJoi4leW2VgBM8
         ri4A==
X-Forwarded-Encrypted: i=1; AL+hErEDlh94W52Yzmu0oggwuvEJoFDVthLE3Tx5Eclv0UuSJoGIxlIt5scaLSob2DWzV0+V+YpubonQYg3U@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZiLiZ3l1qNTBNBn4emdfBob2yXfciqhoYW49QHqNNW2E0hzP1
	GURAJ0ukRMukXnETyyzwVRJXFGf3Mzv/LY3iL2/Jb3yIzsh7hzWXw9GkzNirNc0ZD4Iz5j/8imw
	fh9MneAjHXSbxqaQlXZSBbWW35FKJ+IA=
X-Gm-Gg: AZFdTZdVSM5RKbsKjKxTVYd/dYtXmP7RGbxXSjU6MnZrIGNhafc4+62Yc7eyGhQK3RR
	s3qSOeNe1gdpQGwGcrpGRc12W/uyfEDYwzFW6shjxARismB/LJXojjcNSuTW6YGq7douc4HV3K4
	6cevePf3EPxxaZWCO0otgxJXGm2atDesXNkpbm/uPlR40jqgKqNGsDLc/ERNAKQq/V9ytagK5xP
	MFZEOq2FVd2KJaacwX15HZwNoCTqPkPQW9zk0qLu/H+7xi38oEcdFa35e1+8C5UxLLz/b1QV7IS
	jlCEg1OnplWGjmsnjvclXLZKC8Q8uA8+DJvv/9BWM8Q0i14oNb6GNiyKO+rs8x+3s9zaObqZTHi
	R3WJuca3pKOofybkcxysj8+zZVAUk7P+PJwkhBVmG0rOKSyvogT8b3N4wpBx2M2r5QC+C3F2mFb
	8deleOxicD1N7HmiLmTa8IhrNuwDzMQkIVb+9+37bVPn8kFt9NG7jg2ASy2SNAIJbnpMRzHfA7F
	cC8lxnruOPKwwfcoYK8
X-Received: by 2002:a17:906:d54c:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c55f39db750mr308877866b.45.1797239915007; Mon, 14 Dec 2026
 01:18:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
 <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com> <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
In-Reply-To: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 14 Dec 2026 09:18:08 +0000
X-Gm-Features: Aa3M54ryjxAZgSDOSqfozVPKrVRL5oWN2PyXiMRUZcTNmVKdW94t9ZRM_UmjHks
Message-ID: <CA+V-a8tVJsGXF2B0Ggb6VhSSKKS6JYiJU-2_9oNp-m2SswPifw@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Fri, Dec 11, 2026 at 2:27=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > > <prabhakar.csengg@gmail.com> wrote:
> > > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kerne=
l.org> wrote:
> > > > >
> > > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > > interface. Describe it with a SoC-specific compatible followed by=
 the
> > > > > RZ/G3E fallback.
> > > > >
> > > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be=
 an
> > > > input to CRU1 (and CRU2 can be an input to CRU3); this configuratio=
n
> > > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > > redesigned. This work is in the queue and should be posted soon. If
> > > > you have bandwidth for this work please let me know.
> > >
> > > This sounds like I should rewrite the patch such that RZ/G3E
> > > is not a fallback, simply?
> > >
> > The media pipeline for V2H(P) will also change. Since CRUx can be an
> > input to another CRUy all the CRUs need to be in a single media
> > pipeline. So this would mean we also need to update the driver.
>
> There is no reason to keep bindings and driver changes together.
> Bindings are in all essence a separate project.
>
> The only reason to keep it together is if the driver illustrates major
> changes to the binding (such as for new bindings).
>
> Do you need massive binding updates for the RZ/V2H support or
> is it fine with just fixing up the compatible to be unique? In that
> case we can just do that.
>
Based on the previous discussion with Laurent, since a CRU instance
can be an input to another CRUx the media pipeline should either have
all the four instances in a single pipeline or at least two in a
single pipeline so we can connect them. If we update the binding
accordingly, I have no objection.

Cheers,
Prabhakar
