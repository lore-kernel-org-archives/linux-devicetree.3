Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714973;
	b=ScSGES5w5n6DF2y+XF/Yj24bHIR/CkIwmSjSS1WCTcugFBXf4e+B+D1AR6JqsB3y5RW8
	 Gt9q0pofptawaBLBenX3ZBexdytrprujrbTaXgoXOnLszsWGhFoncJ8am8YO5/OLg+60v
	 jibrCInZQduGhv68ZKqrXEdJweaOBj+ECtgrykn4RRykBlIwTofqlzMEPcX+EsxgOK909
	 /5ayETvebIGCbAMPUB2dhps4tsh3S7HHHoJF8fzfqXnRDczP3EvRSO/l4N40Mo7Ab83hD
	 Fl5+4issjzpNGkzJTaIUl92PZ+9sPv0JOV2+Pmn4F+EIlqq3b5xo2jo5xwPsaPsx9SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
	b=2e5JaOnGWOfEdMCAkUTo+QuRIxN228c6/6JBJGRrMAP3wkPJ5heH6qJ07jHea9wXWuNj
	 Pe+naW6VABmR51UyTdLpBa3CceljqGXRXrBAKviaH8tZmDN1f9VTy5aQJEPv159WvIPc1
	 JC7yegLOWLcYO9Hy5v9V0/5Zus3/NaC4e924p9IivLwlqCRRTmqXzhRqqIdfMDzzS6YcS
	 f3hj2XYiXQFXCzNqMtR2SLXhztO7pkx+ZoGQiODziQyvkFY8XCOV4fJ8eZi37ItyBlQFl
	 qFe4pezbfpmbLYz+FMP2XJhqAN+g64L4vouiiFbFKPPYfeeFTXqmEQ0WAuFHTxjWJQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BE4606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BE4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7badcc59so412128485a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714972; cv=none;
        d=google.com; s=arc-20260327;
        b=UVGPf9Rtb+ebstHcwu4CzrXuxPmawxkYL3MeUL6Um7yAojjB6idE8arAG0QEhKlSLb
         58uZPcM3IjuqA+ny0RdlnJ3o7Juis+CmMBEiK1KRbHPWuLDpbDVrY42otq1wvxfKBHbO
         SAGzCzQfuFqp+ZJ62ZLsO58dYGpTp4tLGAJ0CHatmzZsNheylVrHqveOrrixysIJCRqt
         vx7yRhpFAiHy8HuYqYUo185ohOTPqbUGDHVcYY8RzvOhddptJvFBVZ0H7aGP5KpEe7JT
         OP+8zfzYugHli/b9liaAMmX2/aK22gRQ0xknsrY+JYQoPlF+GlanV3MvCHL7tPc1/pOk
         2Dcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        fh=vEb4LIpeDDdfOrDtSoSHxveJg4SOnv3S7cJaAzTgWac=;
        b=h3w5q9fGvG4+6yaQ8u+gBIy8oVyAwp1EkVA3ssWxrToIQ6G4vnVqblfsjkFu1lccBy
         5R4UJWgNaQmDMz8aGBuUvTCaVsmBtoh/5FXu/WL9xOCz4FVH9TDeFO1b1IR14raRR61h
         V4s3t9G7Dog2GMcYRg80iAUwtti/LSCfxF9srQKqa+J47YWiZ1wmNhJrwX1AJh6Y2TZh
         allbBVl6uCUh0KE7ecQzwOmT0fh0eWpERZoREhIdyHkGbqw+40ocIYy537lBfvxhlf3y
         xPoM+bRpPbbZzygroEJpBqhfv7yGBBvkael0ghX2E+FhOGQ54kXwcQZlG2JurM+3etM7
         kDZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714972; x=1797319772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=vI0TI16iHi12Dw0cW8JJEAB1HtVEqVkmEEyCLrRyu9qQHwMDBeIsVfhN+SwxWYouLg
         jRGNi/ds5mWhYG/tv6g2GJhoRYwJsvKCTocX0uUTSaOcQLg/bNUtPycfuPaLxKBuh9AB
         rmQAYJy1WMojADueR3GPXlg745ej44C7KkiOYC5Ihbd3kFg2ePbFsSZKb9LK5S4UQR6W
         HqDn0MR1ALK/f91R8sBv4uVwtCvQBOgrGQUK9fWN6DYZfAPAVkz7ns7FJmoLELX4exE1
         FS8i7/JOvW4jTQnS6zxf6/fDrCKY6rmXu+2B4cHS5ZGEtqcj0jyMrMK1ZewSYakh3Lk/
         M3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714972; x=1797319772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=Rs/g7WXiEsUzJhuSBB86wTjutkiIlVrH7l6QZtQTknYQrpze237/LKrigPF6GswwCC
         o3dkMhUXW2QKe/X6nWAvoJuHVdEYtoZo29NMIwP06qHgnHzg7+8ux5eMNrio+aFTw++T
         4Au1IlSZMc0yyufAEF3J0TUm1cuBEBzYRG0IipN6w3SBgVV81R+c5eS9pe6WZ7tv7yV5
         jqWYUiQ2iPRN0jT6ontsD+yzSihOu+aDpt0/YhDwDjgpeYGmMw6brqOFgr8wgJhoeRei
         lZjhbw36l5Y3uW9QOsO44+tVhZhoB3wmLxTiX9EgSExS3vm/JdToiaMNCG4YZHaJ00ol
         ch5A==
X-Gm-Message-State: APuU4Z9XkwBuIGr3AKVqZgWcAoXzPglZYr5XFxewAl6+PES7uufnIpl5
	soI7YgD/QEBn0pogaf6F2rsOV6icKt1EX36+g057StLpK7crFewFHF8MT7YqysOdZ30AxSxsow+
	hs7hTFJturOY0aLQfYljo3plibEx2HDk=
X-Gm-Gg: AZFdTZc3vgdlKTYcCogQmZWSw58wrxKCUJfy4ZUBFxGwmwzLhcJDBncOsj9kQJ/7mv9
	rHaFHqyaYO6PBt0vfjzQYFc0ZvWK3O84MnmicjcWAsDx4XgtsJACKDRyyCVGMC6YHC2WBxDHqpB
	IbW3jNIllfTR9EZMnZ+kmE09iqwkWTx41Q6K0wvnGugn1Yft/94JHsp+uxvErzoFSvregAj5iZ1
	H9F+PzOljJKYKm0ITuIr6YvpHgpk1JbGp9SZGJ/7QFoV270WZr1EclWH796KadLAbyNin1MpADm
	EeXiwET9ekLXb7o5UX28jTbLkOsYYQgSscLl/mRp6ciLv3N8fnOEOoGLqiBOMjSOaZ4DCE1+2ij
	syS7KEBRBYXuiUqbS1Cr2HtSKwVkPvAxCnsA4yGLxcP27lrkSaCHZOFxjra58B2VpGTVolUA=
X-Received: by 2002:a05:622a:486:b0:55d:31e1:fe1c with SMTP id
 d75a77b69052e-55e38d7fc10mr188707531cf.63.1796714972540; Mon, 07 Dec 2026
 23:29:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com> <sashiko-outbox-255013@kernel.org>
In-Reply-To: <sashiko-outbox-255013@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:29:21 +0000
X-Gm-Features: Aa3M54qJCB2Rjt_g-Wl9RjmgyH-nQHvZ2UudgkRAwD4MRStlj04ovPK4wtH72mY
Message-ID: <CADT+UeDSNM4mrfS0HcxGhXHsHz9jojhy1RPVJHVb=Ssn76Z9vg@mail.gmail.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: enabled sci1 console has no binding or
>   driver match


see [1],  you already reviewed the patch.
[1] https://lore.kernel.org/all/CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=3DttLaaM=
2+gPD2d-jw@mail.gmail.com/

Cheers,
Biju
