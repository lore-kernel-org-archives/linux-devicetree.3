Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713590;
	b=Mc9MU7lG9IX+3vukLAw2O8v0aWDzPbGkSTKDfU5jhPzjRUdOAum9ehIYlaqX3TbBOstg
	 6DP25FY6MuvEoiKj3i7q3/w39SrU5G6KeJ6UBr5SCqUjb3CobRV2vYiPMxXStGKeqGviE
	 bwfGL1kRGCTcDhcYIMe7oL5ulFh3XNNkcQuSIfZHEGgWai1hPm65O0c2o06KC3094l8BB
	 0XC9my7QnvqkO/XVqLFRUrTlsmWSYdfRigq0MVkOTQC8CShsXeP2aedjL/ECBhtF6IPxg
	 d1A2UfHMBmPJcOyaqHwNiN5W2CAmdElmrh7hS/ATG/2xckKff/r/woQCSufwjdln2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
	b=GavG26AGvy9gHKPisjrRDXPUvnT/g+49mEFXTJ/UsTBxdaFf0P7VXJEJwERaR1kRBUn1
	 faFRT2bEerbNhTO+vAYP7P+iYxbTf2sHssUxN9oLE8iI8zfEeUHp0WV1yVEecGpd+eBkD
	 JId8rZE6HEWLckeCQ/lPtxlFWVSErtpX7uiYWz8KqHXZU3zPwnJ4aLVpE5JKdFwF5Z0OT
	 IZ5RTvxDxPTJm3JRbRPZewTBKrESevjy9xKeJymLGC27jiWvHWR7P7YxRyHWiYQcG7p9n
	 Xnvi+fg+AtEDFtBEQCMJhfIU8M986okZcGf0ZouwvYeYuRsO6DWbylSPJ5S3w736jkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6VdLd+N;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A81606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A81606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6VdLd+N
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2509361f8f.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713588; x=1798318388; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=D6VdLd+NumyvBwbtv0iG4JQ/SP/KLYiMPXCmQQM+APDHOzOXXxrpRrkbif8v+rggcR
         7lFsinv1y21J7SwqO1uQZ/OXepMFaVJONQRyDtP4rDW3mgWCrq6b8kaFM1MDDc9SzbeJ
         /wqgU5z9hTslv+wJ/WHGhmI8kMVKkDVKSlKzEjkSR7zpCfm/ChCY+jug+6pp914H13Y5
         IOOshTglRUnhTXKNnptn+mrt7rOyL9AKd8c07dwQfYXvagbFMatVqYyqHy+nFW7mpbff
         tr6zvxpr7eP6PcdB4e4nGareytLbbjSU06DCUJ6ORJ1rdDGZghWw0xkzeOiyLt5iyzCA
         Ue/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713588; x=1798318388;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=Jp0um9yBb9pG/42exfni4OPOboaioktpNvcKlVZyRwXA3wraVCXlIwHyLT17BGhAE2
         dy/ZaSLZDdGwqSs1i8dr0tjEnHiN5swpzdtvJvL7T5xcm2lPLgD0nJyoLWgPvHRL+NI3
         vmWhE2WZZ8SPaXAXNQXJaizfIrwT71mDxYy0Q88tMBl0YZE7t6LgTJLYfHj3Q4B0WugB
         4h5hFNCIDtT1a70ush5ZD0ndRp8+ovX3jsGlSDVCzNdN5aIiUDEDpg9vIIjeAw8/QOhI
         9LSfMILVufJKwCX+ynbmTvBLBv01o13+OSQtYpfKDl20gVuvkK7LMMVhxoM05fBUS0ck
         3AkQ==
X-Gm-Message-State: AB4q+uHRoew7u8vHMKxBs8xskzA5HcYySYz+rQc3tYp3g7xS9M+5s/yV
	E7Pz/mmRtAatkXluzAGriGTQkZNO6yjRm5Gh33rdBK0xbItordYDXmF4i26TEA==
X-Gm-Gg: AZFdTZdOnznsdvX+Ympictk2DR7TN/eh0oAG0mMqN9lxv4Qr/hCsZgOPmv2NSdojBJH
	5uq64voeQ8u9Nvzg4l/+T681n7P2/0vnJKZbsYw62uQMKVMo1hptkW44XbnZDuFYaaC3y38TWeW
	IqLFdnzl8z7atp2jnTtciAHZDdldnNa4w03WzDW8w/wgOLml5yRl+2akAArV1806EtbjutWnepM
	LooxuCJ1z1g7cu9JE4vJvcMRExuZ+fMhLcCra2IKaDrQcLksoYEyijfG6E5mBt/YDItHWgor6BD
	NK9/3WvT0JNCEcdEuYv+dG1HBaCoZxI5wrOoA7YtUGK8sjdXxgmIfi85q46x6Lgcrq+4InT5Y4D
	8tMBePKdNoal7FRf28QFghhHW7TH3/mAgFnW35Z1Gk8iMF2Y6zo3HJEyECg7rm8QOobHpOZVTt7
	//8CshQyzRTiBRIxUleQPThXrCDuYrPvhr+dpuiSqlkcnwI4v/UgAD2xpZFN2e65l2RnLPWXQ6p
	nVaApVPcYVmfMncusMKeKXChvQl2aSO76Eu1Fbauj2lkK178s7LeeNCZXpdIzyc580QPVzKvXuG
	cAFCxUbbUe5NWuVmFw7CTWbjwFSdzkL6L1M2QzyOcWS5A342yjmnYCHHs8h5ytci1a3jpbnBPW+
	Q7o1kWK7eYBCi4e+FmQNxZ6M3iLbQdA==
X-Received: by 2002:a05:6000:40ce:b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4eee257b1b5mr4699746f8f.47.1797713588014;
        Sat, 19 Dec 2026 12:53:08 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdd1dsm5429169f8f.54.2026.12.19.12.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:06 -0800 (PST)
Message-ID: <6a3c122cfa7402bd468678cce678718693b77cd0.camel@gmail.com>
Subject: Re: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:06 +0100
In-Reply-To: <sashiko-outbox-279822@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-5-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279822@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:40 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: use generic audio-codec node name on
> =C2=A0 sun50i-a100
> --
>=20
> commit 619e620de220371cc9c06c7055021b0d0e10499a
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a100: Add audio codec node
>=20
> This commit adds the audio codec node and a disabled simple-audio-card
> node linking its FIFO and analog DAIs to the sun50i-a100 devicetree.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun50i-a100.dtsi
> > index ba6020989ce97..6e62f2e8981cf 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
>=20
> [ ... ]
>=20
> > @@ -476,6 +490,21 @@ lradc: lradc@5070800 {
> > =C2=A0=C2=A0=09=09=09status =3D "disabled";
> > =C2=A0=C2=A0=09=09};
> > =C2=A0=20
> > +=09=09codec: codec@5096000 {
> > +=09=09=09compatible =3D "allwinner,sun50i-a100-codec";
>=20
> [Severity: Low]
> Should this node use the generic audio-codec@5096000 name instead of
> codec@5096000?=C2=A0 The Devicetree specification and DTS guidelines expe=
ct
> generic node names such as audio-codec, and keeping the codec label
> preserves all &codec phandle references.

will fix in v2

--=20
Alexander Sverdlin.
