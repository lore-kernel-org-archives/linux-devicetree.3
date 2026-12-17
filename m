Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549606;
	b=TdL/q5nhxSpaCGotsioxorLoKwLLvRfeeKumUpGFy+KDugFXT9hu8/PwbHHPI8Fxj4W9
	 fAoHdbPP6+hqBdRlH/5FkAXJWQK1HhGnxuZfqcJnmpt9UhYZzmEg5FzyJ8KN++EHase0C
	 m+58damCVexzaqu4NPOPevyPa2ajvVsYqnTGbsWbsbVLHdwHogyNkKwp4oD5FUSjHGRCH
	 a9DARsMZhdxGGXplIa+WvY5Pubon0iuCWQHCq55WiLRnyRQAvW7jHgdCi1UytLDuJc17R
	 TOzyOA6N30gm3GA/W5v/+G5C/wY3aEZxKIMnGGI9TOm7qULRD4AbEllQ0XgC+B+52OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
	b=W6taH4kpRW9HMNx0QcUyN/lFu7Tf7lp410WG8P1davoGZUZO4MWPfXoX48glr8tUhlfv
	 44OtVUViByTQaLW9mwrK/fTmXDEg0GJiCYEuYlyZ2CYSSpPRkNM0iLt/7Z52v/HAKnj4l
	 IBafUgLJ8dGFiCWm4fhk1+AjjC7hAJrwuCQbom0xYKlQ1yUecQ2zXy4yhoXH5W0HirHA+
	 mmGrbM1s8FZ6dchkWF/1W+DZnRQcdCrivuKmtZ3/CwTYEb+UQt2v6BSncJNFUhmTP7C/b
	 uNswxd+Dxm772Mx+rUSwls3hW4ujxBKe8uVy5N2BqzBZgC58rIQbA4ig8c6GDGNxAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="jbJD/Fy3";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FC6606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jbJD/Fy3
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so620180b3a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549605; x=1798154405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=jbJD/Fy3R6y1As+Zgf/lyWQbemrHZ4jDXtIPG64rjISckUgS0HzPw9tkcRUfEkSuHe
         YWmTdbdFCekWQCD8EjCOo2k3ngQrgCTMY8lNY5T92MOer5Ica0hDXnE7QhJii2Eckbyd
         zkptEuyOOFm9fUSnrcxClzfGzLEAOhclcBSFhTnJ+HlNMfKOWuq9aS5/z58YluQFuGEm
         HjPmV05MeO9rmmfmgXo2ki5At3DOssK3MuqfTCpdVK6S0v1WtU4SPF0Z5nK5daU4AnHG
         4o9XFgIL/AhPWM8loVRP4j8f/yRLTuhkgftyJAlDvgmKPQ+cnqomVwAFeSSwq1Igun5+
         6UOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549605; x=1798154405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=uZOanYPQz/7RbGw73RWcsql5G2apL+wtiT3hI6U3fOpC34EzaoXAPwL4iZsz+5Wpzw
         n5bvg+73uYojAfewTrdMMFW+tZaPkHpQsN0SNbnLnQdlqbBlltB1tVKKAFlXmvrHhbXF
         B9d++6BKPILecNGfAHhA546RhImDq2jSUnQP7y+8E0dzlt5GnubT5Et1x9bFDu/Eqwkb
         dkJfsNXKEmIDYRoju94wyfj0aHoVvyzqpjFY+7mVp0cq17FPyVBV1jwDf6/qXGjz7aUA
         OX62StuTw4Dpvmp9VnWl/Igbpye5wJYWyjegdWF4kn6BBer76G3bt8I+KA1yxF5386Sr
         87Xw==
X-Forwarded-Encrypted: i=1; AL+hErGUbpSYb1paqehSnThdIrn4a6gx+Mz7JxJksQXJl72aUMMbjZpg5cp+uAf3Fpudc6e2FJPJWFdxCAX1@vger.kernel.org
X-Gm-Message-State: AB4q+uHDWUK1JxuQv4mtH7zsGtoSa9ETvWToCMbDgapkjWobAYI1kETI
	jqMHSRmpIzHp4uM/AAaZHUt2sgPSgYL+71itXzCS7iqDPb5jHGux1TLg7aqTvpeElmU=
X-Gm-Gg: AZFdTZeBqe/LAyWQxkiCA/3M+qZQWYHhw+dP8RlN7GM2KqZLRkqC5A8HgbObsdBzOQL
	OHk1+TtQ0y4X6yxADGFjL02+M3fzKOdFoU114InbH5/UdUQ1cnEtTiHOA7vMsiYMNaIgk+/Hbkr
	FdNpZQ33RhuIKI3Mle/6HpXQwA5IUZCp0mlWfF/aVRt9cdkXTfoFMXeRQwjge78FRyYdaxa1oot
	1+6YmHuhPSEoO+SxK2ztMFmBgiVY8YWKIvC/w6vQJCDukrvl4UVunz7up+sGLjm+WwrtUVMVMIY
	g6ku3Xl6VNails8G1FPB27XHREz0RHoARzx+u4tMgKimSf5v7QE+IKN52UFbrmoSGdbBR60AXBc
	gVslucjOVXyo7C4EJWhwCiTA8B8hLp6EwG+t8Q0PGZpoooIntEJ7AHasIcy6Lxo+EVPaoXp7FH/
	JI63kR4dYEHTloA28WUmWvn+SHCEvSlb4B3TJO98Zn9SaNy9hAwRMOMtVHDekL83kcmXWSaJH2e
	uLrc5oCB0nrV5ZRiNAJr/utmvi1ZwF7Nxgnfi/Csg01xHfF7pTT9xQgHOYl6jqbBFAxZDJmLtNQ
	h5z9dpf1W3cof+C+Y5yUde375gFE05POSV44HqohRUUu37/XDuymawop7AhqG1Ij9KaiFYAtWpl
	udmdsAKr/VUu6AFbM4f6HFCYuDijiJnupA2QJP2/8ItHM49sQKYUlGzoy
X-Received: by 2002:a05:6a00:9083:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f210f03326mr2854313b3a.52.1797549605177;
        Thu, 17 Dec 2026 15:20:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm9573332b3a.31.2026.12.17.15.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Corey Minyard <corey@minyard.net>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Thu, 17 Dec 2026 23:20:04 +0000
Message-ID: <20261217232004.2324746-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261213005230.3679794-1-william@wkennington.com>
References: <20261213005230.3679794-1-william@wkennington.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Avi, Tomer, and Tali,

Gentle ping on this resend in case you have an NPCM7xx or NPCM8xx board
handy to review or test it (upstream npcm8xx doesn't have the lpc_kcs
node yet, though the same sizing applies downstream).

Thanks,
William
