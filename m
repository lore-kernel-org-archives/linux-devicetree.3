Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451089;
	b=zpb+WZChV0Iugg8/cLyePRNadRG3Iyx0fUpoDp/cYb3rlNxNcmCjt03tXOzZ5mHEtdZQ
	 1tBGfsXCrIUxgdZmsqLC3i8mAMgzcLucx7/Emd0su9uZ//8polruQwJSgAyY9FLurKVJy
	 mxS5myL4sM4mp6M8LD4eOEAGXeoARIN+tNMbgATsImg16yLjW4gCCKdRVaVZzcyUqTjn/
	 XQEppNA1Vv3FO4WF8XkDfBIJzoam0sj40OoksW0tRtVLkWw91WT2w9l344YiuYFqkvAqt
	 Cb+yyhHj+yyK2VZ8gPZxLwcCXvrEfkFEEf1upEoJTsBGatB3pANlsiVa/77hQDZviOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UdN7MsNwqz+dIOj3fIfRwnMPzytLuoXY/XpXNkN6hMw=;
	b=taDYAShYynVJBA/3CmynMb45Z0OAek7rsph3rrnavWvoEmBjBJgFDUoIPiUvlF8sIKp6
	 b2CmgJTMlbPNhqzGxrzB42AiV+iE0lUPYhHyDWpS8coRoaPzy1noCFxT1xXvegDrdyS3q
	 sqmL95I0hdUyUpUpoitHDSO7z6Mu4TB8Wfk1LWhT0TwH05dZYA4jn+s1qd6q1sPWrit4R
	 B27DPbW5VmvAk120CyE6hXwLyWUyI4/fDi7fALXbXzdUy6mJLpsrwyjTc6cypNf88WytP
	 wvSu/0PhbFvhl9N3IvcAZ8VUrK5i034D/M4gx9jjrwTZmxo+yOAFvFnemiFWXdXI58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=c7HETppH;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74AA606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=c7HETppH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796451086; x=1796710286;
	bh=UdN7MsNwqz+dIOj3fIfRwnMPzytLuoXY/XpXNkN6hMw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=c7HETppHbZHCzV3Qm/BNlfeCO4vyO+3A3yUdHx2//j4FN/YFZIUrkQPlzZ4Yap0NY
	 96Kz4n8dVGGertQn9CRM9O+avUsR7os0qQPvjK98s8wPz0IQmKb7zaWMrz8z4UAh11
	 CUDl0y1zBPslH9RUxMWthhe4G11skyO+2clsBScvmmv6emLrCxTYmjt5hv9m/AKR0Y
	 Nd5ggCMQL93gyTXFghs45sJBuwi2sAsok1e1OyMwihJn6QeBmX/WvqIQDnOqL5E6Mq
	 thakyXfjdCjvXoqEDqxc9gmsRg4fOIQI57jeG7nex0XJbTcl/dzRGvOXtElNlA4+p+
	 VP4mPBsy2ISUQ==
Date: Sat, 05 Dec 2026 06:11:18 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Benjamin Mugnier <benjamin.mugnier@foss.st.com>, Sylvain Petinot <sylvain.petinot@foss.st.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Peter Marshall <pm@petermarshall.ca>, George Neacsu <geocausa@gmail.com>, Hao Yao <hao.yao@intel.com>, Fernando Rimoli <fernandorimoli11@gmail.com>, Emfox Zhou <emfox@debian.org>, "D. Manresa" <dmanresa@gmail.com>, Jizhou Tong <fqwqf@fqwqf.xyz>, linux-media@vger.kernel.org, platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Message-ID: <20261205061107.14640-1-lsa.uz@pm.me>
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 6a7000312595d9c8dec060c47dddde45db2e263a
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Sakari,

A gentle ping on v5. The fixup you asked for on 2/6 went out on 11-20;
there have been no other comments.

On media-committers next (fd568e1139cc), 2/6's MAINTAINERS hunk now
conflicts with the sony-starvis line from 371d2cfa918; the rest
applies. If a v6 with the fixup squashed in and that rebased is easier,
I'll send one.

Sergey

