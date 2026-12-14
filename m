Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275037;
	b=C2FAw93zt2uOy4wBbD3NxT2RVp8OkilBRlktVvTZKMnBucnEIZjlRytyzYp7/UqjWnFW
	 tGU83UPgUS2E940W7ocDK7mTERKizvS0Ucg9ggMK50QYZ/bk+kic2EdxJBoEsSqj3BKar
	 xfid3s3n3v4clELh3B51FeMKn+w11Q1Qa22mkAc1nTcMFr4+8PvwGdRsjYEKS2T6ejPSH
	 e99h0oRO0iJBYOjmOE33ynwYXz6CG5v8rbvLlAosvZYiFXym6CEF91Z5SzwQs9YvKfbb/
	 7/dAZrSPITLoNYKANHcIuj6p9V9xnzG0GBNMkgyF/dCTgZZ1/kCO8n+YKyVA7vG4qcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
	b=JwNbAhsYYN3kOrcOpHKahxRfOBXy7yFpeDrkQx/+IWXI535StI5leMFjb823sTCMWsHm
	 kiGgVhqzy6UoZ0N6ldmW4mbWwhseEMsh5PQrO/6/J5zttujerA7b5dsH65/qE5HOd1HOD
	 f/j07peSMkQwRVP1sV0UO0zxJB3Ij3dNx9ohJmoEisisaEnGOmDhW8B3LH8wsAJEHyztF
	 p7eupPYlpPt9+1X3VEke+XysongpRGsZ6II0G8l/QfMuzAT0pZDw/9Sdq8gcwvWW5oRu+
	 D+JWIgrtUUV5QMG2+7N1RPH10ZOcIyIktlKPHy/ZLWQc5OVG0qXv1c1opHhOuW7+OYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634B3606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c7445cf85so31401cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275036; cv=none;
        d=google.com; s=arc-20260327;
        b=KWnWeOR1hef96MN5sXqrVxg1HrsQWM7qdJfoEgL2tKVsaxBhwtjIyp6PBCZMEhUurm
         3+eoxRy/Du4oOQkViWjgJJHhCdjaEXrX3/mFuB7P8M7xshw83yO+A/TgTiTdkf+DsZn2
         OZOJpoASdglSDbSLAteCyfoP7wclOseVKJDCPTc0huwpIyz+hcvtdf+461yfzIRnVFCS
         rvW3bN1pLnLiniHo48JEi7MECBUTf4MkcSZ/OfWwK3P3c0z/ZLCsRq6vfeewH2mxL7pu
         HcAAALl3hda8AfzTDQLjgfv6223jdxh88EhN+5dJXukuY2iKeh1FgmQ9TCXkduFnHp5M
         LvbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        fh=UdOMQBPhdyraCHbdKmdWA3uYzmEN8sSYy6GQS3Pm0cw=;
        b=cdi4HP3Zc6WiXmIdY2oVyKaKFdmwx51Qz95OFpXZeUjQDnaXI0jo+rv6zexWdmeS19
         +Ct5TWhswSdR9nSYgs80OkDhEXDHnrZPOMWTSXbI7TAn9zlh9HWlJ3vSx+RHMMg5/jQ4
         xrFClfsUuLdsRS+ek70CBkquTuGOdsl/Rf0OlFlGcfpFo4uxf1T5jlJUqjHFNK8hOsGU
         vgQZWj64dSZ0qMhRIFMZ4//Kopl/UIhqU9aCBFPbmRRYonlzXky53leE0HxXWCyeelwQ
         +0oVQWeub0whsvZVzrtxoFtr4UNdgTFHzecRGng+KPO49EYXWOCxGT55RNh1Fyy/PHTF
         JC9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275036; x=1797879836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=HpMRegsAp4brFGoecDwIxMa2ThO6Zt5jPZmjZsst64BVgPmmJLRtufNUGB2kXIlQi9
         QGhXjwVMRF2FrIxto4Vlt57TZqTs3SBK81n8Ng55sCGHClzd/Bs8EyLWF4wuSV9DveCM
         tZ8W+A0uvm/tTLdRfchV/5Wi9Kcc7ZPlEjjYzIs3itsIw21M3nvmKocIs2YgtrYGGiuD
         jgWB0IuY0REWpctdYMRLsbyyRHf73vHobbXtuyUVXNeuQ/DhhZDhmeL3PBFsLbg6n232
         nkxELcy1fISE5GCjYybLHDaP0qA2C0F5E2oCYoPBKdMq+jP782VYnVx9PUU1oLA+HORP
         259A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275036; x=1797879836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=jE/Jq5Meeu/H9lauAHH/SuPbxRigh4yFtIrNdlmgxzcM8ysTY6YU/6dVCTBjt/CeGL
         3zTtz2t/kM2Ge6Mc5rTqCqN2TfN3Kir1md2GAcyRk+sziKL+yGHPIvzo6hncO2RQK+qO
         AukudxUyR2i0n2CgROyY9yxa5q2DsURRO37tX1VmD7AliavSM1BckKbJpBIT6Kd3U/Ka
         b4g/oSXXYjjwIRHZ34ZNH2ZkK8dznsLZog5tsMi4lWmty+jBvkxorDHyRIWtc9mLbZxH
         pUkB6Nwluf/uPqCNhX1fORO97ry4lErdDKOo1gN4LzTyxdQrNF84kEnpKL18/jmZp93m
         m4vQ==
X-Forwarded-Encrypted: i=1; AL+hErEtpawl3Qcnn4zNCJTj/TVJBarCkxgUdDgxX1J6wjEp92EiQYiJ6t6wU2lWAWZG+8G7o2Nx7t8a2q5X@vger.kernel.org
X-Gm-Message-State: APuU4Z8MAy9Eck71v1kysv5yS7LqRwEi85k62lADG6DOt31bQioyguWr
	cgYq5fkTQKDQultIEWgkhJOOds7NBNJGaC0UK+JiffVuPESR4J3BOcr5aFejIYKJ2mX7/EDH76Z
	sUWPl6O7zrgHblFcaFxTwACwwxeWpzRmDpZXCz6Qq
X-Gm-Gg: AZFdTZcI/MhFbb35DwlA0JZ29WhuO7It//+4NStyd27PKbS4Qxm29//0/W5GcAf4LKB
	MZX8Vx4J6r5L9eWDgi/quhMjEsk5SpSU3tDS1uA/7Xm2O7Ww4IGWyk04/i4foL8vX6ebJmMw2Ib
	msGWfQHnnMciJcbmqG3A0duZPIkFwN1mmbk1vntqwjXl7WfL8FESyxITKVQFM1yDT3AsR7/Fcjx
	Ax3JsE16/mqG1z/j3vLSU7A4zMTsFzdLOufWh6lKn/b+v227UwyN85Oamvfgxjd0qDi0ILn9IQq
	/uUobktpvH4m6txtLghKyAn2RWUa2vXhhlPcO5mT+DdIvS4r4HOfmL0r3o3o9DhGWv3Hz/tX8MX
	+hnCSQ7pjdhnpZacUnZo1wGBFDRY+yl3FDDVDVf5kJJY+wz1u67tvWtFUWvVwXGSac9Tur6JZ2B
	WBib8LDpMkQpX4
X-Received: by 2002:a05:622a:4c16:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5602f406597mr561661cf.27.1797275035737; Mon, 14 Dec 2026
 11:03:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com> <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
 <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
In-Reply-To: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 11:03:44 -0800
X-Gm-Features: Aa3M54oxZCo7T-dUC85Fxr7xAb6Hs9WwNHr2mZPJVhoUs0ql81xDVmoeLw028Sk
Message-ID: <CAP-5=fWRD0AgdF6v70=t7sStNV8VDf-aJGj4hMLA8S-+aTsD5w@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:27=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> Hi Ian,
>
> On 12/13/26 17:38, Ian Rogers wrote:
> > On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com>=
 wrote:
> >>
> >> Motivation & Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> Currently, Linux lacks a standard perf-API compatible driver for the
> >> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> >> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> >> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventi=
ng
> >> integration with standard Linux perf tooling (`perf stat`, `perf list`=
,
> >> etc.).
> >
> > Hi,
> >
> > Friendly ping on this v19 series after five weeks:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-iroger=
s@google.com/
> >
> > Current status:
> > - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> > - All three patches passed Sashiko review with no issues.
> > - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
> >    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
> >    and another contributor independently reproduced the v18 multiplexin=
g
> >    timer starvation on BCM2712 D0 and verified the v19 fix restores the
> >    100 ms polling cadence:
> >    https://github.com/raspberrypi/linux/pull/7671
> >
> > One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> > it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> > message limit), though it is archived on linux-perf-users/devicetree:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-iroger=
s@google.com/
>
> I am intending to give this a try on the Pi 4 and will let you know how
> it goes. Would appreciate if you could also submit the DTS patches at
> some point?

Hi Florian,

Thanks for testing on the Pi 4! I just sent out a separate 3-patch DTS
series adding the AXI PMU nodes to bcm2835-common.dtsi, bcm2711.dtsi,
and bcm2712.dtsi (with the BCM2711/BCM2712 VPU monitor at 0x7ee00000):
https://lore.kernel.org/lkml/20261214190113.793840-1-irogers@google.com/

Thanks,
Ian

> --
> Florian
