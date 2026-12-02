Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255577;
	b=l9x51WOWLYNZeO0hgsLQhMs2JGgdvIdNeXhINbcFa+NcK0z3W/TKhl9XQcuRaFPrP9V/
	 WdnEbADk0VF4VvoKeIhNNyTV1QqU5rcgLhOxYckDJ+IAq5Xh5NlVwRpM2llzZpM50FEe9
	 loXjDDgL78YN5+z9wL3BONEE2TfTolCFsy2YjkYIjEjbKbcX2EZz9PWU0ErUtNmeLmv88
	 EZeYY/a4K1biMwX8bsJqtjOjcQ6QQypW8We2mT+973cNyYWHtley7EHY9Kj91bae8U6yv
	 82PFVB1ddKMlGpGpts2zBbfnU/UbQqSZa2yKnyBohJHl6zbWKuLQ/Jt7TB1X0k1W7bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
	b=3KXGd5nv5r8MxE7JO8RF66MDKDzaEZlZ6cE2+m2Gjn6GI/KjWpcJKXTOvju6hzHLkPQc
	 lA2v5nEJQR+/G99IdBNJ0uB17Es7OfMaTuSVv2NsPaSpdR44rRqhU7ZsfxYvj+VZEd3gI
	 N4Kx9rem8OZ7QCDs6IC6qT2vzhvnrNsZflce8K6gc5wMVsO8BdOFM05OXw3fyhUHfp7wU
	 4WG56vUilC1VCuIvrttRHRmrAGd1JdKtNs7428xyc+MfvRc76evwv75L2TIlKIivP1iB4
	 /vs3w3Jk3mRU8cMnBLhoxjVHPtzsa4e6hzIsEfnrnlWjFsbuZQioBR6sM74FSjMf+3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRvzIkOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA060606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA060606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRvzIkOo
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so17775751a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255575; cv=none;
        d=google.com; s=arc-20260327;
        b=boBZ5UWhLEMe9qHUhCt55f7eVCBenFQJJat9rwBb9IMB6iSGvf/k5+TFNJ6ULNj5yg
         lE7ej0r1ZPNZ/cOUpI6rHPi8KAITdr2Co+BRyH02e8EupIiROxIW1+hykibTixcffuwT
         Ex8BglruoAewsoInEzR+ui0O6IkEk3P38DzPUN6r6g5SpWf5q9Ok6+1tl40Ivy146wWj
         O9qawCgpfYHmyC0TszuJ5tpPOWSMJwFNCEEzcacpnGbprZeHPv/Hp1qrH9xWFedxUQvC
         58U3jdbd4+GXd9aSthJoGtM4JVQuQaBK24rpFwAGD375YUr7H0vZXgC+rH7oZGVMFbtH
         /SlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        fh=espXnjgXgR2ejbTgzYzB4ALjq5u5dCw0Qrf7sVxSxuc=;
        b=Fkxt9FlFMQG//0vbL+NeQ8tvqd8+TSGQ1Ois6NafZpl3D5UHE1/zlDsVLluDrcZIyZ
         IVSOoFQPvFZ09L0Nyy8AQ7t4C8qhD1EDhHbQgPcqHfL8lEcm9qGgqgWSE4aLRpMnjJV/
         m9QbuhSjB6T0Npg9KPibKG0+vRvj0s1+g0irQ5F9l/5wO4YU5+/EHavQXBJCulN2BCDw
         jw+/SPu02BR3paKHrPek54ENYwJER547rxFzxqGeWSMeqQRxdu3U3dDAlLaTkYcWk5Ho
         5I/xo7m/vC3GPlnV7LHJnMJChg/exmpSD/tad67Hl/IpZEf/C89uII9PP5gO4cj5a/wZ
         JyVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255575; x=1796860375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        b=NRvzIkOoeO4crpJ7HEwg5Eyb8SIA3HJqP8eBFVEfLH5m9m+UpFb/DLGgECOyeSeR20
         QBMOd71unHBBn5Wb9Lh80aG/xRsIx+9nIsZSOQdjOV99psXcn3NK6ztiDxRFaoTppCJ7
         LYZi7tY9U26R9TWEQJ6jqLT4R+pITtohqhSaNwBqTmRjqnN/pRK+lUjxA4feKLn6vpE5
         13/AjVv4njeexyuHcHmF4OtxNccYJrfEPYXvsl9Hidrko4C+U3ksizReKP4UjtVgwV3L
         pnNyw/tz4Xq/LvP786ry/mPb0yuRG8SkQ0L8uhbv5IdB60H0T2Rr4ESuoetkIjzAkZvB
         DjMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255575; x=1796860375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        b=0HkC25bhej0r1hYqQjhYTLfT1vmGJw3nxa7SUbre15IuA7xf16VBqBJxt7G7BKFZNF
         hAlnZHHQ/Xd1qpnR2dXSi/cOyrouWC2ZOr0YqeJXbp9jEwDSU1S2kFUVCGrh86B/CWnf
         iY5Z8Nr/dADvdc+0E9R3NhZnjVnDm+NiQED73eTc5afTL5qhEWe/RUtiq4KFRjAVFCrL
         uY2Te52WCHY5elUi91Cq0jyth+cLTGrZnh9zgmPEpMTVtFYkN4dkV37ccCZu2Lji8Qun
         EsUiQ8MMiXQPoU70dnd4qjcwpThyOR0L7fOTgHrEc0dXWmTO7ZgzEeVRtcDucU1W6QAl
         m6yg==
X-Forwarded-Encrypted: i=1; AL+hErFN2iPuMFIkNpPgUdMyZIcnptic5NDdtVVlGiDqHprACLrxIT458MKTMaozDA2liEhbEG2LcBMiCAn1@vger.kernel.org
X-Gm-Message-State: APuU4Z98Y/VYopcj2lpjd61vmWNn7B0P5d15scJFWeRdTW0Ca51oBAD9
	99fsEPKrmRbUQqa5W2Piv6sjYCeORhJFd3VrXOP6jcUlyc8BBuSz1nq+Dp4jcfajM1Jn7tHtKKg
	DXlrT+y1ndqa5NGIVf8PQutMVxzVpEBc=
X-Gm-Gg: AZFdTZeOhzV2XTs1g5Rl0oWWNM+2cHVxGqWXkzMWIX9YFPfC2slWeOuhA0UuDsCoZlg
	PoBcBVdAVc6yQLfl880fLeA1pMhv15nDrFqYAlILUQdgHLf9j/Q7zpzYPgimuT4RlrVQwE8tqJp
	PpwnMyMAwH3D8U6iQxOGEc7f7jBF4+z3PpDNE5vKibq4EIXMk1G/79dOUYvSq90j+ChfYfhM5HT
	BXYck+srApaAhHht3m6AQyFTnuvTf0vE2jQUG3s9A0gM642AMJ8Pgdq485Btlkv0MtNkRDARlDT
	Wjpd3wZBzIskp/Blz42baeWFSmw4thPCwH+63lqtgTMS8mPGXX+zZY0B3A76GmIHnqsi+JwaREm
	UYJtoei+IiOXf/MYuuAP5AzMsXx7G5hSg13F/mLzy5Un3DhrTHbydZgilydaKioa2WiaPYkflVU
	ivoOFLLjHaoSoHWrNxtbogSwnVjdBxgA2ONax2xGLF50Rqpg5Rn4AesH8Y29gb6FTs8mI9cogLg
	+6QU88d/ZQlB0t4ouFzFHEJdRuuna52feJcz2qE3lSRSlVvfw==
X-Received: by 2002:a05:6402:280e:b0:6b5:875a:c2a0 with SMTP id
 4fb4d7f45d1cf-6ba37d4d344mr26828757a12.24.1796255575130; Wed, 02 Dec 2026
 15:52:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-22-rosenp@gmail.com>
 <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
In-Reply-To: <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:52:44 -0800
X-Gm-Features: Aa3M54qPzedvgI6E1krAPE7ICAlD43lvfWSnjijEn8TwhyGsT3dDyayp0F3Dgnk
Message-ID: <CAKxU2N_aQaEZHyAkVg_zJYWE+BqhNV4GeLgY24sJenXeD0vG3g@mail.gmail.com>
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:26=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> > Port 8 is the switch's IMP port and connects to gmac2, which is present
> > on all Northstar SoCs. Several boards with a single CPU port use port 5
> > (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> > nvram MAC address to gmac2:
> >
> > - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
> >    and port 7 (gmac1) is the CPU port, so the interface that carries th=
e
> >    traffic never gets it.
> > - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
> >    R6250 had no nvram node, so add one. gmac0 got et0macaddr through th=
e
> >    SPROM fallback, which gmac2 (et2macaddr) would not.
> >
> > The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> > bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> > gmac2, so drop it.
> >
> > Boards that use several CPU ports, and boards whose MAC address is only
> > known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> > WZR-1166DHP2, BCM953012ER), are left unchanged.
>
> It's some huge mess with all those
> label =3D "cpu";
That's true
> and
> status =3D "disabled";
Matter of preference. They can go away once port8 + others are
supported by b53. We already know from git history which GMACs are
supported.
>
> We really should not have any of those. Just drop all of them.
