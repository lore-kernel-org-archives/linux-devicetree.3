Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849324;
	b=ZvIVTEip1XFA/lVYFvmt5giI9kJgdk0awXz56GA3WWfWehi+v1fVBfKOwstQ8AZd/B1v
	 xxHt7lcvW3bGdH2jiD9LARTSUt5NTmFvow/hevQWuAOt4ncIPMheKxnzxA8goGD4A22pK
	 m4JQnDfTTqOb2rkr4JAk18/pG59MGgDQUhH9MikkBAq5ZWfkXKPGEKeEEETKaTvU3YRXw
	 y6zD9hJ7Y58fDiQeE0S1n3+xgvrAygK+bCsyJ20hokjiIOrprhrf9+TsCFTr8yJQKQ0Ia
	 N4nVwin1fdtBxFZrF4GFbvtcu9T4g9zzpNB3lT+uEoqap8x/v3o5+LGmDfbdRYcVTXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
	b=QUjXoj/MLG+UZNfj2hiuickjlRP1kSuM+mFJFhRDECjvzgQNnS6vptZ7oqSLJo+u/RbI
	 CN/Ipm9pwqKugY1eaC7K1JyG/dBD0JnTPX5k9sCzjAzeRYybysWKHxt1woR407Z7RCqb3
	 zyTjzyWGJGq5Xu0syaqE/APg8r4sgkIDtYJEcf0NXSI/S2TMcU4tJ4hZ5nOfffUHh/NWS
	 gRPm1KA771z9kkOsZI+0mUPrbePVVoLeVBkyFTseoD/1daNK3AHCIwXdl2DrqeJbq+jP0
	 R8oaDQvWYiMMkb4SlfsCMbZ/BmL1icDvtiNgAQs3mufvq7jZhNbrlQo6YMaAxHsEfug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F86606A32A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F86606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c505a0acbc1so16168066b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849322; cv=none;
        d=google.com; s=arc-20260327;
        b=KjTwol4ZHsk3kEyiWAMunbW2oQ+z0rq77D+ZO9ifYOa1O+g5QakhwCjFK1WpAr8G1h
         hDOiGv+fN69HiqswVEEpfSCU8zTHV+x2nwHzTpbVsoi6iRnvzSCOyjwQmd5zsG3FoQg2
         A6zvV8h8+oHAwsDZVMIFTi9TAIVXoL6sYVsIlds1LGZLMYgrBrVgomnrLwWcXqN1E1Q0
         Fy4FM04ttsdMl1S4rRMkHJmkyP/BpYEhqa4YWf2OSTdxxUGZPFOAhsII2yOe/u+R/yJN
         1ub1fpJszCpM2NFliVoceUcWn8H/pX4PsnL3Hi/UZtuHNLD8C/e+/zVq2NdyKevjstmo
         xN+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        fh=jel5fLGe4kUmNKjMv6KNYzxrxlcIepybtbOv9styzyc=;
        b=W6xscJI+aDBaepBTo9AWXeg5pBD3IeDBRntA0lU0Mehzu5/UHwSy8+WN/oI6+aIsLT
         ia6JdwIxx2cpbUJKuX0TcSI6EycvjASQ4rHCdS4xzMYAGGnMsL/yrUvtfp578RR2+dmf
         bcwrT0jYo2O/5ue+o+EhaU3U073GnlEUeucFCtVUF9eh7Q2xnte5XdHUDbt3z8DqEwlW
         GKd4hEic3iu+R7FVmXNYSpVb8AfkfCmIXoDCJ5UWrkEGlsCnHK2HR7z1d4UUHwyV3a5R
         MDbj1W653eHY1aL42dXZ1JEsqSy9hy8NeyapYPC5cmwUI6V2jqJ2+tvVtz6X+xjsMCbB
         WMEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849322; x=1797454122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=BBvM9cBguhJUlpQXoLBJyJ6xK6i/HGs6eUfVsNmkiB98jVlF/3KFcecWfA+WF+wiv0
         uBnlpjeQZYL7vTA3Qo2R9++WmgeNL3Ikc8gj5TmryI1Wusbq+cWPrD7XElDHU3GgARMa
         kS2zBNeVpp7+iI7QktO2Gxmv++s7GyjQOIuDv88/RO2rk5VfTLbO4DVUzQshFXIqL+bv
         /SErKxuAjuEmmo3pqCppTFYaZkQRSwIvOf/QHpqSCS6ZEA5ZgTpBm/Sq7OukTXhw1f47
         /zxIuduRm83tW8njUdT5uJPqw5uk5BNQqtNmH6gV7uhQnFpQ+xtVsNY51lfTBcYBvpFj
         TtqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849322; x=1797454122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=cBdIsennOYhdN7w7x6r/yVpUVaOqOU3c/RCa+QZ2hyHWaAwPndOnKBdQ+n0Xmu0Iy0
         1b151HF/2/kNm781kr7zT1Z0lmXb09gHz8c1OVwnMBpgNPwULY1YpL98rPc3e+4/jlOd
         FcvHll07omnWW7QKjvl+j/r9jwE5z5ElfBLMICMv7I70g9cDnigk///nE/7fQeF/pI7e
         hANS5GbzA+yHKjbUXnA+IKDZVpfzIY5MBFIIhEz8CNAyIdW3KCm4HCwnkGrBioWZQFHq
         4I0fYRnQtNmbw/btH3gjswT9BO+33bqqPeeMxR9WPeEvcMjDgFSmZuMGDBtyqe+2nJaL
         QyVQ==
X-Forwarded-Encrypted: i=1; AL+hErHrGhzEUtjG5dKqf2xPZPfvTAqU3c54B123sXA4EQQp/57AiO/8ZLPTRmR+6dUxzZEnr9IQi2E/u6QM@vger.kernel.org
X-Gm-Message-State: APuU4Z/JbVzbu231BgvYs83ICrvl43ssqHAehc4X8TAmPpVanN9k8m0g
	+l+ViIu3ZyISVXApG17oIFx40C2jFldRp3N7pX6Nt2ocxjSmhdMVLWCpgPNqy8KSCWnmHWppdLC
	KODy0RidozqqYFTgsWpTEkedKvJDjUoc=
X-Gm-Gg: AZFdTZeTA1p3RtqulpCoFP2eibzsiqlhVHOX8oDA5Mcw8va0yHOeofbQ2E5kXiRuMNi
	rN7MvzigbAxAFFNpJMsDDoyrQ7NBYu1tt5L1Lp/89BvCtStyJ85OVav/RIs9T7EZQi3GL8Oc/yJ
	K/M2XceV9sNQgmHudYDfB+giTaLXF5sAuFxZb2RAPd3M6qicQHcDOQJJXHiU0wsaMZDmaJwNcPw
	uyLGDRUZq7AjZq7V7ZKKU9QFNvJz40jx0G763YsIypYg4RsMWkYNE+vUjITNq3vDW/0/3MBHjM/
	JSHbLy/khpyNyLWjUyvSq/sl8mWAPlC/zN/rlxmeAm0lNEiMjiIc22ufIxZ0SAlcUD0rp6RXerl
	IrhS+/7obId+oUdo9/HlP3y+9vbqQPrd520EJUN2GFQnohTQzF94sxe93JmHUN03Zcaxznsw=
X-Received: by 2002:a17:906:fa97:b0:c51:8bf:9f22 with SMTP id
 a640c23a62f3a-c559ed4e598mr186187666b.2.1796849322175; Wed, 09 Dec 2026
 12:48:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-ti-tvp514x-v1-1-151cc74f67bd@gmail.com> <179449196091.359704.1222472038664247368.robh@kernel.org>
In-Reply-To: <179449196091.359704.1222472038664247368.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:18:23 +0530
X-Gm-Features: Aa3M54r8850i4SqA_LHY5-1Rkd9booCu0V0Ws2_KyF6iSQxlxtMc6YpTA-07bgY
Message-ID: <CAOWyW_7J246Oa2HEhRs8b0cNsOGSyo0U=n4y3hFF9GAzhUqmKQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: media: i2c: ti,tvp514x: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-media@vger.kernel.org, Vaibhav Hiremath <hvaibhav@ti.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HI,

On Thu, Nov 12, 2026 at 7:29=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Mon, 09 Nov 2026 01:10:06 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments TVP514x video decoder from text to DT schema.
> > The legacy text binding marked the port endpoint as required, but
> > in-tree DTS files omit it. Make the endpoint optional.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.txt   | 44 -------------
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.yaml  | 72 ++++++++++++++=
++++++++
> >  2 files changed, 72 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

Thanks,
bhargav
>
