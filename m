Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943351;
	b=NYV0KQmHYOzcMFwanATUvdOKyxHB/1/8x+BqmZkxFnG6Do/yroceichXoaw2IN0vqnAU
	 4izVpWvDC1knarYLxqY2zRWl+LBY1CiM1GeTtmGY9JM+qsYZHHpklsGQizW7IoSicpybV
	 b7xhvYeczDFFdVPjmeMlyNIZI687juFh3l9CM+YMjy3ER/RmZ+PhkdF/OHY0Qn6m2o1U1
	 zp6PqhfgEp8U1wd13FB1XBZdzKP95U/muGp9nxUucq924ur0JF0/BzZjbPFz0H5YMDZ9L
	 zfzRsdqoMDykPYslapUoKoJpTrTijw7E05elcZoV/SwbkDRJrKx4llYMm89z107PG+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=hAqlZtI0GnP6DRjYMWLbord5yoM8JLetnE6M5DLD6W0BWwtxfv0ytfzwea4GqtBQVjzm
	 RZ51bOUR87/vJ0eFEYywGgz+z0EVtwx36oLPyHu/SXjEKjyAAnk6rBxCE/A/kvamdM3U9
	 CE6ekSqW3+PGAwJGo1padtETkNRBo7hnfTI2TfC1L+y7E0v3N/OPS8BBJOAe7/7hdXQ9A
	 Mp/XWoKJkn9RoghdJ8+MnjcsWSUpR1pQUoJd1fqzzJRjKyvlX8hYB54Tr491qKW/3vc5s
	 CFNda6/AlU6/mYFUZj2Ik+Cc1brQGcusN3J5vTBCtyt3pYTNARopYyeQVKTdBSF6KSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D609E606A32A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D609E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9495e8ae23aso777197285a.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=OenPnFAFmzpewHc1sOM4ML8SpEAL+kPk35thQ23BZYFqrF513wg2fTxNDQfV5Texxq
         HdQzK822Ay3aLYJOud7X1BN3qJelJCi6iE9mSAeXbxSWAUNrLDB0R47XazR9ZglP/BGo
         Zxyli3jMJ+q2VCm4AxGWTOyQ+cEzTIV+qMGsAHxDkfy1QDSKw/vl2D7Z4KfNx5bjWq82
         bThk56wzAOrm0KVb8RBLyNNaGQLInOvg5M6Bm216dPP1/S1mpWDcLbtZcpI1hDkLR+HF
         XhKv0KQ5FhmJZ9fWnA5+BLuvZs3FeDP9sKmi011j+HLcUSh1t2ON5v98Ix14wAASoz1Q
         GfWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=OwXuCzL9gMXcaHgLIqnS+67jNargxRjT3/x3x7heURM=;
        b=TaXpnxo4eJurPfEQeoA+4dI26hEoMC2no4175/tOCHrB/YlgQO7o2hFJyEvYGdq82+
         klWggO73iD/bbqJQiMAkiSwXiimIPXf7lRL2cPVYCq95Zz83s8z+Rbok7/dZHZcvBNdk
         ZOV85FnzrD+so3+t9b31ggl7ykzvRKqU4VLnVcR2lc5k001lndBxz3hBzreeJvK8+VUQ
         KOM4h81cABovHdEwM/sAE+0ey4MzGzMXuAVUtuJWbc0itRFQbTz5JCMJ+51RAnJ6llSx
         2jdriOlxZeYej0Z4kTPE3CFEra2nLIZKtGZ2Kt2XXyatDG8Bo5F0xp2dfI8coCjlvLwJ
         Uf+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=Uwot1fKElaNa/LozBj1q2UQkvvb7gKzlNItZ6ARIZJXAztfpwCvfNIFZI1cZLIQT1h
         Qyjld20wCBZtEUSnB7ifuPkblyjMFXZvW0TJQqDJ8P64GQYPi26wBQxBFK101bMGG/Jh
         5SA1lpsEhuEkpYmKvd+77jLsDvxlMQ2b3lLRgyGQ1G5O6ja1uO2ALmuI0xrC8lvXXg9u
         44oLOJF5gqcxoL1vWm7Ybt3B5COqFgWqVlYZm5PZVpW/so9XhxJtU7IsfZ3afIxmvK15
         Yvw05VgCBZsoOuM+WothoPaO2OxnKuV7fns6uThKaap6BBooqC49x/lUkQ5tXDnmROA3
         5EQA==
X-Forwarded-Encrypted: i=1; AL+hErH5HXIqcwGXTVvTtnWj9QB2j4m+jbtSD81LIIdHek9WktrkPlaO8J1IQHw8LFJez67xOPy6ROuWXDA+@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fbsip3ijICIpbCGumCLDhpDL7qWOghppVWDHNg1DGXhc8iWrh
	I1iFCq72IRTuq0/sp2yT0BMAWS1MpwvkCw9G2aCI6oxm+ZmpsOOkX5ef93ENojE4nYgM/vN/IIV
	fdXiE0JnSheE9ccHRNhz847z2oSBBn5zYrroNZ3PmYw==
X-Gm-Gg: AZFdTZdbI7U8WwACa05r9CbvVA4+1zec2fkZpCmea07hwxk2hBXfAMdT67Ap/vDDxep
	c7X+S3m6afJhQw4tCDyZX02pUuexRVVFY2BHjWT02npGd30M6k2EGt/9NMU5pUwnas8U6aJe5Fq
	suq9tmiXCBdcEIvYWrIx7FchUuJvGDca7Xn5+edgh1gC9bMj1058JPn8a/BV5AoTqpZ2R9O8lkA
	XQP5dkGzsTmC2AsWqwhkfR9yRWa7dfIjr5bUO4iNBtwQDGgOetWFGXqIeo1HTMNsaVnUAHcrmz2
	vlKQV5iz2Uv0k4U/2wA0Dm8z3vILLs0MUokYSfBHoSzFBlCE1dVXv/ohVTr6DyO9XEpjDOAL72F
	CP1DrO+zZnUxH32s23Pg5MgnZwYMZpn37rkF+a2Y0H4D8oyMxUh0EM1opcvRD5xxmM7BkdA+6uq
	GREV9EAlePeic2rERJz0o=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
