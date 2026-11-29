Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943124;
	b=cWDz1Fgscqn7cDtq2ysOdHXid+0MRPdSX3MjF8ba0HWcd5WPoJhC0OTq/kh8axJvMo2J
	 Qqjg6yE5ejbQnLxcm85aE1zQAHiH1yO85aieelLcVLZ6UGcqwSUtrc0v1rC1LTQH1Z4/g
	 lax6ScaXk+ZdnqeqsliktKG4L/kl/VZ0r/Is4LHHs5aLAwD6pBIrE6XX3HLBYAjqCq971
	 j0sGz8pvjDg1H7RO7z9awrXqfFJ/RI9IiGVGIo9EGjDe//cpCUYkZSUoZR2MVAQ4Hu2Yk
	 z5VS5xVRImD2ZCq+OFDrHTaw7DqB5A6Crt+uTHkbfyTSFnGGG5OMuC5MvLJcazE5CmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
	b=A2GMJYTzYzxImVE6SGygysM61a1GlpcXRNc6WcdVO/5IMo5DxQpMsNQJ2SJKLVjkqcMR
	 0ESlhaZrWDs6OnowuvaVpEbfGtwugsscjTav4x0x3s1b8GTbAEeo1pCTJk/oxZdPUsNou
	 IFnf1xmKz8gHC0+PQvwyO0jbG/u8KiGPjncV3/d2DVxLNfkEe5WANP56ot96vx/0EcvHr
	 FeTW0vuvYltTbNI6msiFgdcgx50e9GllN0etDMLxyTQSl9VaOkdbuiWuaSutqP8jCFy52
	 iV3vSKOtcMW88Ogw44yF8CBTVzfOHVaezxdwB8tgjTmWfDPXxWP/f06iBircEioqJKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0003606A6B9
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0003606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso3681464eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943123; cv=none;
        d=google.com; s=arc-20260327;
        b=kBqKGKEi+XdI9f7f17bAaXI1TtFl2KBYRozNdZslAirU/8Arp1tWKp1UxAkYA9MagU
         YcUO+LaFlgHamLu0Z02EXZpTuAFMsPsALdLW3d4SBCTJUo8p3J2j+pn8XEsn8qCpurgP
         Md0juJ3pSMNG9OpAcJk9k73868mCBofmB7WwYHl+YHeTneSR4RaxjVpfmEJ8FdNAV8JR
         WAHineIHzgvrlwg/EBGTs5Y58xxWRZ9jYLaCYIe4MKkWD0I31xfAe27dK3hMuDqDJiqF
         5MLLKWEkQkrHxnwffKuUWsqEmB4pBBi4y0vtT5zgURsjppDlG/yCU94+V0WxVlyZhC25
         08tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        fh=JLtGiJAUR6GgwNuPRTzZdqZrDRt20OSMsIjw63eSm5M=;
        b=IhyIBtqeqex0vOa0TjPWR+EdXoKK/8mMkLyRxz49RxGBM5RBMx9zZLvKDxTnpmY9Uu
         5MoCp1eXDknTS7rhTmWxvsL9JEl8Lt+jZArlKUScpUmMIIl2DLPw1Q69ZIn/ZluyKziV
         WeXWEeWuU04YGh4zVavSm/AMUnEkpt2n2D1F75p+5Qa2k1WyAR1T3SgETJCUCXTkoH7f
         udLI08pN9YyUeDTX333jTCRR7o+uNq34+3PsXkkT6bbnRuZWckxHVGyhtOGDwfbrkpwk
         ZP9euNz+rjfuqUMjAgXa+M8OAYAJ9KNusyYkXfio4/e4eW6PS+c+EblH2gUQWByo7zw9
         MSBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943123; x=1796547923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=P8h7HHSfCBjHohZGdBt4LNxJbJx5PMw++1nFtEpp4amopHthRm7V+x48i9OXCYaVsU
         zpp8KPEvOQsRjESFmrgFFG+tpOlou36k/YqFpIMZ6XqgF4Vwz3Eapgo/o0jpHvPisRnn
         BGx0l9jP2Ie0ADn4/oUXb8OFaSRxygf/8vvO35sLpid3FrplADc3Yh2cWL2tuHItMSEE
         6giY3gJPUCBFGZRLdrE8sA8wSIMh+QssIuNlg0vVjsg1GsM96nqUTmZWxgWKCk0MoNrU
         7C4v6oNZ+/5k00FjXlk32zDvmE5MkayvQhvdv7AKjcKi6JDVjadH4dXTGgKNjnZ5wJ+d
         Dtuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943123; x=1796547923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=H5qGwNnz0k3jmCNUJuQ+4/DIpFZdaRROgBY0stQSIqA2ltmVP72iVxJ/gjiWt3Qrox
         6HuaCaOh9DvP2IVdihxdWXb81XYGDLQ25iqIuN7OQkIxR8cxPcMCCvlvq383RK04Fbnb
         +xdCxb5riizoBujOUBFEZLCvdN7GxpdK4rms3bd/I05T659e9ZcgzEO3eB5OpLweJNqD
         sqH27q5e3pDz3Z0xAlmZyU0CgBPmb7U1j9rfRZm16LSI66S8/ZCFm1WT6BbLqra8IlFm
         khGocBTqJp4VRdbWWRY5LmI2RM5hvPRgCXl2A/L+fT/eSDiXJYYkGRbINEh52gB/Ta+s
         bh1Q==
X-Gm-Message-State: APuU4Z9E8/Je4ouYZ31LUd6k1nuN7flv9gECTfh+d8fNeQKJBBobFp5Y
	2ZRcnu3oonh810By5VAtv9zC683sW6MId8JYWOSk+kPTGSoqZ/FdNm7ulK1/qgTXo0hG2BzMz+G
	lI44TyXhsm6T/Czguyz/lJbrA+f9D3TQ=
X-Gm-Gg: AZFdTZeUrIIb8zYXOgmRC49maVy1iGv4YHkG1OGQ5RfvSGSzyVy7nghZ751Yp4VJEhl
	2HCeYKnr7WktD8zqqK6GC6ZH/sQIEiOa2m/R9QwCQuXaz5ILMP0ddeGfi26MjGVcARCQZiNoYVw
	fse2VzT0hl+MmLH3rjSo9NDxOUNzWtfZ6o2Bb8D1D9ke79hlbpq7Qaa0deduCSgr/p8Z3vWnZhu
	BZ4xvQ+J5Zjn8E+Etzxcp6aBik9YHf7PHueo/NYDjYXtRd59Atiti+GNY7j0RlH/cpgvd4sUazq
	Qib/jWMb38k8LrJ+E68sdlFe+D+Q3ldebfRvI1BH9XeJLEaHUdiGVmXCEW1uCbpKJqtzt6ndc9l
	DIUtOoge+/wGVLvgHM1WoVpBJQUgwCSIPvurdw8IHrepG7HgYAHyJks+Grv6vJqCX9J/yE1eTiw
	DbMwMF4tfLc3M8yh2B+U3dr1apaZwVZQ==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-384b398741bmr42607182eec.5.1795943122885; Sun, 29 Nov 2026
 01:05:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260930072450.61836-1-clamor95@gmail.com> <20260930072450.61836-2-clamor95@gmail.com>
 <179305276926.4032096.5720095014424223708.robh@kernel.org>
 <CAPVz0n3-63X8fQbohNERGJMdytfpqRGSOPOMoNRpWxgmMaMrUw@mail.gmail.com> <awtODF0eJU2Ri7ge@venus>
In-Reply-To: <awtODF0eJU2Ri7ge@venus>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 11:05:10 +0200
X-Gm-Features: Aa3M54r2ZwWacnBbVuTdA-_6LEZ6gyomTXG0hoxxA5_JkFCjHuIBWhiciIEOkLY
Message-ID: <CAPVz0n2Cdqw+HjO+e4NMh+j52_FCuPYn8-X8jNzKAh149A-qkQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] dt-bindings: power: supply: maxim,max8903:
 Document MAX8922L and RT9524
To: Sebastian Reichel <sre@kernel.org>
Cc: devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	"Rob Herring (Arm)" <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 28 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:5=
6 Sebastian Reichel <sre@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Hi,
>
> On Sun, Nov 22, 2026 at 09:33:36AM +0200, Svyatoslav Ryhel wrote:
> > =D0=B2=D1=82, 27 =D0=B6=D0=BE=D0=B2=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
00:12 Rob Herring (Arm) <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > >
> > > On Wed, 30 Sep 2026 10:24:50 +0300, Svyatoslav Ryhel wrote:
> > > > Document MAX8922L and RT9524, which use a similar charging control =
pattern
> > > > to the MAX8903. The MAX8903 is set as a fallback for both chips. No=
 driver
> > > > changes are required.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  .../bindings/power/supply/maxim,max8903.yaml           | 10 ++++++=
+++-
> > > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > > >
> > >
> > > Acked-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> >
> > Hello Sebastian! May you please pick this change, it is schema
> > adjustment only and Rob Acked it. Thank you.
>
> https://lore.kernel.org/linux-pm/179418737983.1255445.1422508562467772507=
9.b4-ty@b4/
>

Apologies, I did not received this letter. Thank you!

> Greetings,
>
> -- Sebastian
