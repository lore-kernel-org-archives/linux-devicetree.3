Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265698;
	b=vtHtFCV+zFsKNrTTeY1QFCM6BDA6D203T/S6FJgMyKDnQpkzix8Vr/w0mMwilk062TXu
	 p1a7z46oPmc8xWYrPNfT0skJFL02HQ8XJ0AQyxnXZXH8tmyR3kBinn7tYevt/8rUeZWI0
	 +Q/dwLOpb0KuOKe+HppUwrvGGP2Mku7eGN/x0g9FnXPXvxijyWzAHBS/ZG/ZTgwvsHzG0
	 Qrg6O/LwYf7azefX6LuMui9QvVLvBq8j+wUAsi+U2uzyPXUP4VO9HtRw/ZACODA0YQYus
	 /A00kzHRT3konUE7HLaeCJ4J5TnQetFY41OQzNenZf8Bc/uR+OsNeO9dO9A7/wYz5kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
	b=moX+8mtQhgjwSWGus2ui7KQsNhy56GDfago61zs17ckPDz8wBUy3T1tlTzBLtg5kRxaw
	 m18jnyPJtbPQ820kNXXHf9/qRX1fUutWpMpcBzwaNH2uhorRstD47ZzmA7LJYHBtsPksj
	 YX3URKvOCm+fyXl7J+R+NFwN6ONPfERt9JPGI9PBnLEbXrK9axJ9dY/T9FZ8iL4O3PqZy
	 6WwflrjT79HY37dSZWpPYlUz22iadS0sGtRFLENJ9a6MuMqmC9/ErNwJAqBatR4bOrrIu
	 syTms3tBZ/BDdZSNuLjrFh2FZ+2va+a8yHXDxzCfBSzq5osCtftwLk7swJ/fL3+Xngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoY8RHQM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31577606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31577606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoY8RHQM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso8243928eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 22:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265697; x=1798870497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
        b=HoY8RHQMT1wUra3z4mXpYdn6H9k0F2gBT/sHHHX5awU8vw62AeCE5U0djXC/33QRKY
         pPMPt6DZ5xkYjSLVVke8Ewe5MD/BzCnq7sFXEPW8UKtgeSo0yVXF2UEGHPQVFXEX0Z7j
         mwtXLEa40x7Rs2yqeZd+P6gscNbwOXSmmaYQfCmA12YmYItGMlSVya7trX7mfFq7ybmH
         hQ2qejJV2m7pjOkDMCe0k2dG1xhOitN/241LQ+8/05T4I4KwXROJ7A+0Es00aSVBegTF
         UUHzsfwZdNZFXi6/WQ9axpHwGOe0XgxPP1y0CEf0ZbqgsPelIc8t542SgN+kf3+1RBn0
         b09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265697; x=1798870497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
        b=zRJ8ofW5IgoR0tllKdPdmukxLVSeE/FvvwK3Nre8dqFnSrAMCJhEMGpFWok7fQLszb
         GO5/sCoNlNrMggbmr7jYevkTAq2RpydgzVag5dAlggJQPhW2RouyNF0eXtH083lWuZuQ
         ih3A1YJEMZKka8uqxqF3TmjhJbLQma5t/wC1pPat5dNkfGAyNFnfgj4xxr8ykgozjXXe
         t84ZmH/yndg/+UiG0ADDLGxMNZU4//pHyf5aP8cUVreYENbVhx3dsaJrNMqsAuta+zXc
         R8QJfngA/hZxZ2fNQPmaTYdGno0aGIE7LkgelAf9F4WKLgrKXs7d0pdTYOdpwmpixd7h
         bv2Q==
X-Forwarded-Encrypted: i=1; AL+hErE0vpjfMWlhWxMiHBMbLO7/lErON1kQfYUUjuPlXlCjr7/4vxSspEZpegn0VtS0/peV+gTR8Vq8ibti@vger.kernel.org
X-Gm-Message-State: AB4q+uEOI1zaSIz6am4Bt27sL6EsMYbzBcCmMGu4pxI2Be9kUjJHSLre
	417kOGl7ieRdH6BiT3cNLZDc7wsyjuuooL2XJ8CjK7kO/AoXpls5sab9
X-Gm-Gg: AZFdTZfKobFERuMXa3bQfkKCnl3A3kKNacLCkYI8OJ8P5RqSOP/14KWoHE9C4mWvPvr
	l86QAy91ikCWoAKBBaeF+DE8A0JqddecxrxrTPAs0tS7syP6tZ0plSXAyPtnjO5dzfOGGJLWr9u
	VqSXwpiA9WQtsoH+R/QxWu6y6OgLeo+wZw0fzjtywiSLRFRRixWzXF4CS1MEU9z6ku225hO+99i
	fvJ/EkiapvwSb7Kj+G1wmH3nexKrXBW/PaX0bOxfm5QWcGABdTJllRuxIL/S4ZpmVX70fxdANjj
	DpV5GYpSbRIIHhWxkCj/zK+wFb1Tbs3elb/KF9VDnrKl9qcOU03a673qkd48AZG8tJJtqSs+/V4
	NxO5qDpXF9myqiic3EgBUISJcyaDrCpsjoHP6VAdZZf3KYYPQLb/fW28CrFIL/svW/jR1LAfxzm
	sSnO1SmgpaYPQGtJ+jMoYAxOaQmpJZ+MpnKtZtGN8P/6YTrrQm/C6mf46RY1meT1C6QBUerTkKW
	8m0DbIyVkqOMr6wCnYUxq3kMa19vVxfpwf0WwCzbWP4JJI/Fk5WrLA21anxhaQ8uRGRy0rf3g1v
	u5fepzBRphzKHWj5eOo7DJ9H0GHTbkiIDNcP78k2JqGUN515PAgGb9+BS1wV21Z8DkTNE7v0VAM
	/4vDOfKafHE8yCUo=
X-Received: by 2002:a05:7300:fd0a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38b1487b239mr17519253eec.2.1798265697267;
        Fri, 25 Dec 2026 22:14:57 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm36669199eec.16.2026.12.25.22.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:14:56 -0800 (PST)
Date: Fri, 25 Dec 2026 22:14:54 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	mkorpershoek@kernel.org, clamor95@gmail.com, Frank.Li@nxp.com, 
	linux-input@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: input: touchscreen: tsc2007: allow
 standard properties
Message-ID: <ay9bWRy-De4asbCO@google.com>
References: <20261216080848.1381645-1-andreas@kemnade.info>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216080848.1381645-1-andreas@kemnade.info>

On Wed, Dec 16, 2026 at 09:08:48AM +0100, Andreas Kemnade wrote:
> Standard properties are required to describe the x/y range of measured
> values, So allow them.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

Applied, thank you.

-- 
Dmitry
