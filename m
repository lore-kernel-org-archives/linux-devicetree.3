Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796185600;
	b=s0XHQ2T6xFb8ky0pOkvD87273iR4PDwCRC3GuuEu2q+mlZzlzponDcMXHNfZ27ZiYtyz
	 VzxjC/fDHLgBo//OVgaF6l13qhJF/G+cgtjPmcjvRLM8hbjuqNxWCJCe9mt3HD5Z3bwj9
	 3Pgw6Wj1pM4NhXLe9DLBha7Qf1Jnch7ToUnR4A9Mn2VOnUTEMrbOP8tGrTsD08t97fzUK
	 7Bw1QID9Sz5iDcZWAIddWmb3Ug3pLnzwDtfsuNePomtJzSasiPlbq/HRwV02Ae877YbMF
	 aRstdZtMkp13XSOOvFarSFI+VrLC7nGMs7j+4l2r6sFrPvk8/dYe288KxC0UFurU5qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
	b=QCp3rVjvrr/BOV1vZU7RtWwFaQvydwGX/P41js6Adi3T6ChqUGkeLaWBBlpd1vn7h0sr
	 z7uTtLamTuSkbqfnLdlrRi3wXh3qV64UlMO5PO5bP171J2OOe7uL5t7o88aThLEn3AgSy
	 QuSOmETCuqNQP1BOFaWPiu3FK5xu3RGBqdThVjqU5sH2c4Hfngy+UrHOAAAxW3lL6i2EX
	 a2dIP8XfSRghWjBdXWVntdfKsNftEFzb/b7vdxDp4FhcqsOfTwfvlc4CMuRRvlCOe7Rfl
	 yajWKoXnepNk2YBSthCVaPrqd2L8hGQ3orO9ngwANrhZQDHcAsS69QgI0bnsZlUDOkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFKlijjo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B07606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 04:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFKlijjo
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495d543b91so762934485a.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 20:26:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796185599; cv=none;
        d=google.com; s=arc-20260327;
        b=MIU6xcorlQFubLbce/5yw7+jWG2uqodLvfT6dXl+vzKfGX9cdPjlZz7aBhQt71noux
         B/ZeuTm7TuR1s6E/4wd9sP4/uh1vi2FgXCy78gnwyTiSIvke9mXrxyr7adVv0vzXPHxo
         RCDFS+Nw3xsdh2/pg9QES65UF3FcsCiUbpb5Kc9TGbgfIaCPjVp5XkMrnB+bMoeGGMTK
         odMXqqajFQ9qPKg9IN5pWyDhkfHQbEJVjvJtVBcQrrOArahCsnmimCHJVbxIFhSJiuP/
         5omXd7T9NpMzy4FhzHXuJk6iWipajDAhk+tbls+lu19fCmoLJc2jOdhBgZt/80ssmKF7
         nmUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        fh=OHNTZmw7WkEPZ9w83nX+r9NhgptV5X2MTGjHsEoqNmg=;
        b=mlPxAMgxczI6TSgTHrMffp0dlsoih+Nn3fdmhyK5mHjZS1PKboRsSHh+wBlSKmZN65
         SrucFRSrYlhT1lFOOe72He90sMAdBugORrGUJ9GGV/Zz1B19UI9C8ifUlTc6Poia9uvv
         gURJ9aFDABqlBg+5rEP20yHjbPbxgxaFlA9VItxcd579eKpByTpBJJQZ1dDjD4tPjByK
         JRBUygcH05aWFLBl23y/mET2tP4y3QO1osaDxC0ouwf0O9E5HxtRAQTh95KDMsfC99ek
         PoGS4PbCboavUuKpCwFlwsQRvGWEw1ndFz6v4oevs5l+o0mSwwBe2bEPL9D2VbZ6odCj
         know==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796185599; x=1796790399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        b=TFKlijjogCg7x5uurKU0Lf/1PEVDEUDFagAeN4OV45pAO+qbX6DsUQeR4HuTqu0oKP
         kaK/kZZx5cOG0fXlEl2fTIDqNuOQz+8jir3CVeqsf21DRSlVzo4AB8H68R5aqm2Y1Rd2
         12lAfw+rbw86Bu9zW+uer4WGP2pAmFmnDRmHEsZtVTkm+E75VHPgIwMhmFjfxbpXA+pU
         Zr21VMZTFLmhj5C7sLX6S230k2+qJSbAAcm9Bp6Pqk/ANMYIn6UjNwxxcr/0QR8YDu0s
         fSDMOAZfkhMO2FcC/k5nbaOGCpW0Ot04fdpM7DODJBr9tjiI+hEFAfa8tSJnD6HNV6hd
         dumg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185599; x=1796790399;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        b=aAgENWH8zVxmy0UnJ5uZasjLT5UZsILe182p+oqycPOcz6fPUx3mmBJy0dMSUuC/Od
         yIKvb4DN5rr2aYaIfi5R8tjNRBwJDPlbvezvsY9sY1jc7M6qRc076hKmEoUhp+JHGzZF
         8qA9Au9cR+sv3qR9uJsb4PK0MC62sehI6ALLIU2RGYcnf7kv2pwDITbJTAUSj9Gzb8Pc
         5teHeAUsItWMjZzl63Pmk1dADxty3SGtYblaeiW+gjWV97Uw0tYzKQ9mNzobkjM94rlz
         w8nnkws2RW+Ngsbm84LsmeoPu/ycSdswTgfHJZ+WcC2uvZlF1sk3PeBayivNflAJW4o6
         kI9A==
X-Forwarded-Encrypted: i=1; AL+hErGMkoPNyGtfd+AvEmEUUDXKTzzuOq3Kd/16TKAPck4e1wf/WCS7xY0lQg1aHAA9tzELrzY7IEo4zQps@vger.kernel.org
X-Gm-Message-State: APuU4Z9NkHE+TKeDvnF4cQGB6Qnuz+NDOWL9+JwCUVh/hXq0TSXRv3C3
	XlM1gxZBBvP3J3JKIKpj7csAOGdSf0z2WSfTPWNL6my+s0gGhl6e5HpgIK2HDeLeQ1zkdKYdqga
	12mBtcyZjde0Z31ZYYXJkJYfb8hCHN7Q=
X-Gm-Gg: AZFdTZe+v+huqbNlJrMvQEeG3BdElqLaDMp7wwLa4ertyKNFiLf2uOvkKUs4ZEfpQUR
	VpnzZktgJqyG2dYYqzNpNOMkWNLzUY/tEHZsDDhZIJOOVv2Aq0fVVK47KCo88ISiqX1frSg++aY
	0G836U6QVESNB9DPKnMW9m1P+IWmAno+Ju8lpcjciSkSouaAnbxRafN5Nt4C6oVGZJW8l04otIJ
	Ps9fdj9T9rOA7c4LlQXG6g7TSkwoR6Idfyuv2NaEhzw9PHNDZ9uRLszKuXJurM+bLNC8w4TaTQM
	4KlHrvkkq4vYhDs/Ybti4q5UiRenbnmdShg+kBY/xOvs+BmTx/+g/fpNpm8lzeIYPPrx0rTUSrZ
	2MLz6sSJxkCf6sgpM7v/lRfkTGNQRpdlID3PWteAU/MLgkwfSePK0yWqPBA==
X-Received: by 2002:a05:620a:1725:b0:93e:48fc:aa88 with SMTP id
 af79cd13be357-949bab1293bmr7449080885a.44.1796185599250; Tue, 01 Dec 2026
 20:26:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
 <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com> <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
In-Reply-To: <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Wed, 2 Dec 2026 11:26:27 +0700
X-Gm-Features: Aa3M54onG0-gs5St75T5hV34Xkcazcq9DgGpwqd2eXygxy9zKV1_EcPpOnSglLg
Message-ID: <CADA=zON6f4zHNg78=tUqy_MtNpgUu=2QFhVhaGYHhYAk4zPumQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tuan,

Thank you for your understanding and for offering to
support the development and testing.

I appreciate your decision to let my series serve as
the upstream base. I=E2=80=99m happy to continue coordinating
with you on the remaining improvements.

At the moment, I=E2=80=99m still validating the driver on
tissot to ensure that it works reliably and remains
stable. I haven=E2=80=99t settled on a timeline for the next
revision yet, especially with the upcoming Linux 7.4
release.

I would prefer to take the time needed to ensure the
driver is properly tested rather than rush the next
submission.

Your offer to test on mido and contribute follow-up
improvements would be very helpful. I=E2=80=99ll keep you
updated as the validation progresses.

Thanks again for your willingness to collaborate.

Best regards,
Hikmah Gumelar

Pada Rab, 2 Des 2026 pukul 09.35 Tuan Kiet Huynh
<huynhtuankiet33@gmail.com> menulis:
>
> Hi Hikmah,
>
> Thanks for the reply and for being open to collaborating on the S5K5E8
> driver.
>
> To avoid duplicating maintainer review across two competing submissions,
> we will step aside and let your series lead as the upstream base for
> samsung,s5k5e8, and we will not send a competing v5. Please feel free
> to mark our [PATCH v4 0/2] series as Superseded / Withdrawn on
> Patchwork.
>
> Once your base series lands (or during your next revision if helpful),
> I would be glad to help test on mido and send follow-up patches on top
> for any remaining items such as the 1304x980 @ 60 fps binned mode, PN9 /
> solid-colour test-pattern controls, or runtime PM / control-range
> corner cases.
>
> Good luck with your v7.4.0-rc1 validation on tissot!
>
> Best regards,
> Tuan Kiet Huynh



--=20
Best regards,
Hikmah Gumelar
