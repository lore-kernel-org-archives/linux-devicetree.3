Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178901;
	b=22TCATQ6rptxQyLy/yNbf5dhmxjNwTIdnkkfNFNO0kj7KMMJ/B6AOP/I6371bZgZS6Ks
	 mb2Ok4VccQDmH1FvebpjO+nyCBu1y6gpfmX9PWx4gX1oxOJNXyzfc+/tKp6elFTrgN06p
	 IWQK5kvSxOvkvGNXq7vujxkRtU+XU7IMMC6lRtsdY+VbHMuCkKnKnFBCkeasB3lhSu4C0
	 F6KWuHph4ir39dcUktf/LUM6YA52sHk8E90fnEv6UW2fd4zajAd6ZhOGhkayVVVncVrbi
	 vAPeGs10Dt+PtpalzM5qpNWX4lWbFCIqP1CacJgEER+A4bWg2G9L3unjGoH6FWJIq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
	b=elnmOavE2E9ETpeNiG22Kjda3wwztaxGIzeGZkMYQVSI0bZJN+PHSdao8BJ9Zx8urPMZ
	 6eOpqIWLF6YaAwvZChDj3miAeghW/po8NM/RXjMaAqDvhiHnLa8tBIR2+tU7pPyrEK4jD
	 6QeCbS8D7SUhO924b6/8TXMvmg5L9N5yRqjKEUxlXZ8SFx+7FG0tBRXvuPeFRjZYXyUaF
	 Hp5P1dwmgPaML0tYsS+Q3qAr22JoFscKpidEyWn2a4sTlKp04lUPtqxWL+TeWWAWSj4Mi
	 UHXe2ItXzi3D3p+u+tOC0pw55/XHIyWCTuRkUlPlkTEK+Yx7CehSuQ84iZlZ/nof2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jXF/T2Ju";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF64606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 02:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXF/T2Ju
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so9109882b3a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 18:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796178900; x=1796783700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
        b=jXF/T2Ju8gh1zjJd5Xif1j2Z6LGD07so3APoE465wdo1ImbEyKBit74l3BEoWIB+8u
         IRwAY+OEFeqYt90++2ry6gaB+vKK50D1cSGuoIM3G1v29k6T2Oztr3UTvqD2hvkwAi3i
         w1Z2t0cWAXrBXPNM4pK2AoWxN1BjIwOgo7BUfHEu7NGrFXencQsH9Kj+HkGfVSlQEyZi
         nEgWEB2Ym9Qm/q9wVnMMgKhs/I9Ok1PwYNnswExyOx7DnHImKLupTQxALIi9YRyjoa3G
         yfLveXytnisVjGzdlwqsDWtr0StZgKvF4MdzMgVQBT+ZqKnzNO8u9amh60cPH5wNy2IO
         MhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178900; x=1796783700;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7pZgnReBQKopmS2atQeneKI2Hw6o8CWxCrcBhtWelA4=;
        b=VwPGxc2gEzGhFT4nLMS0gYODcOBNpesZgSJ+Cb4Dj2eCki4aANI1rSmWnycG/w1blv
         6u2gWT0aajw/LSZTccOf82brGhXhgLd8Gjqc1U84mkf/HL85RGzQtDpXX17sXSuzBJ7W
         VY9gLelWfkCtxY1qPsnOSMm709HvCKdGGBfZ89lNYYj8kYSZ7S5DvLna86p3927tH8VG
         rxFxins5uKIsBmz56jnYc23wf/9VKRKV80NQJ9RXrW8HOPmv0oAeMQ08jg/RcQfkYO+f
         r92LUNObVsMdgh6iVN2bUJWpxU+5KAmpFQkOvKCqeLYxcmxK/y412w+oaN9+fhELfQeE
         vE8Q==
X-Forwarded-Encrypted: i=1; AL+hErFQTZPgKU6fbxCLJtdSEQrelxEAdUlxpRGP9nSBcvJ5HC7illNsxv/8bzMW8LR49aMqIROkdq35FGTK@vger.kernel.org
X-Gm-Message-State: APuU4Z9HLb+0KYkPJFUcoeu/Ght3ux6tj660EV7uW0KiTi+T4WWTFY57
	g7oHnSbgl+M8XvDBwhh2C25TvJPLHgGP5qJGa52DcbQ9qW2kJTgzWr1K
X-Gm-Gg: AZFdTZdgr1ywseHZgRkjSqI1PrroemL7S38WygyBXiiMO3WGx+oIBehvPzRn4BCwatE
	VnNftvyTKpEJ0hzVR58kYUsXDSQNZs0A2cgFo7A4k5UV8j/SI1RjvTOFbLtmVNOr/vhIDbj+DMe
	w1QW1BJx7VySZvbY4U4XZ6i1VmQ0UPvl8bJEnk1zP+QM84CapTbLVeezSNGdHUMS6wA/IRsByLt
	sTnZ+mmyumMkGx11o//GYnBdsMeZKknqDmSdfhs6cvYgmcZzOBAuoAoPCnnkczzoaZb0yBjD9Ce
	qPohgblxhKSSMWgYt9B5QK3puQ6T+lN/EPxPM5+nVf+ORXwFbJVo9cDlgSmQz2WCnHbUFbHSR+G
	K9umxL7iYgsY8KW5313Z0fxCxuEFPAC00sY/iOxzXfm7jDGUM6PVOK+i9jLm7R5MbdPUZ6wkc1Z
	3u2PBUXQkbU2O2eRxXRoXtIVNajYVVp3NJIWwP7zXdvEWZ6vmRW1UoXz1G/VLNhU76qsiF/gBUG
	1YviFAjB8YPlLDS6dsaSiMq7m7XgJipAuOva/UYWZqPMcfFNPMmKQf85oonMO5yeX4vov63puiL
	BsKXhMW4+dggosEbHc5QALyiQObM3+vj8RraXOsapX/2eXXVkXK38EclD/Z7NGZiXbu8+KjqLuN
	siyKrPVXvA9lvaFkQsew=
X-Received: by 2002:a05:6a20:a128:b0:3eb:af80:78c4 with SMTP id adf61e73a8af0-401493a6873mr45067422637.3.1796178899876;
        Tue, 01 Dec 2026 18:34:59 -0800 (PST)
Received: from default-vnic.degu-barley.ts.net ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm20987465b3a.17.2026.12.01.18.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:34:59 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chernyav.a@gmail.com
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
Date: Wed,  2 Dec 2026 09:34:54 +0700
Message-ID: <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Hikmah,

Thanks for the reply and for being open to collaborating on the S5K5E8
driver.

To avoid duplicating maintainer review across two competing submissions,
we will step aside and let your series lead as the upstream base for
samsung,s5k5e8, and we will not send a competing v5. Please feel free
to mark our [PATCH v4 0/2] series as Superseded / Withdrawn on
Patchwork.

Once your base series lands (or during your next revision if helpful),
I would be glad to help test on mido and send follow-up patches on top
for any remaining items such as the 1304x980 @ 60 fps binned mode, PN9 /
solid-colour test-pattern controls, or runtime PM / control-range
corner cases.

Good luck with your v7.4.0-rc1 validation on tissot!

Best regards,
Tuan Kiet Huynh
