Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214233;
	b=e6HbEQRIiZpbZhXTfgO5qvfFRZoW+te6UaapPKjnhDupmy0pUxtifWx42fzgHyN8F3Rx
	 6Y4vYhDrYcfxwL2RRQA9F08RT6UPD1BTSJuECy1NN3EY717/yla2tEi3kvsLRXeOEu6BH
	 ZCbtDIFW/ZADtTeQ3qIaebEVBZIEbXL0h3ACDyH2LegvKavRbWXbUTSf6XUmou8b/sc5S
	 aRQ6lXdA79XFb/+C+Fb62vg/da9f4LoA/3L0HEpjP7+aoGDhqyol0zehfUBA08Crb1XYw
	 aSk5QAFs03Y1yhDiHPtV2lf7KUztQ7ayxdGQHzkAPJvTLVreuHbFvb1NLuvhj6n70Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
	b=EmyV99witE45shoEScpkHNbpQ+vcLwxwiSWBPEzTWwY1FDuVQAqjTG6uNWkY5lHH0CcE
	 VxNxkyuSU+XlaQEB1ZRu/bIVEQKCnuXUns2j8PHbsvgXlwoAY60pOUpkqzYQ0qvI7pOei
	 tlZ8oBwTKfOrUwi4WwPPLbQYXunPVoLvaOhcDCKH/NWpntZOCFf2qx3I7eyRNEMKLkpb5
	 sJj8OPqGn8Bz8NACiNPNv000or+zvHxviW06nvm7qfUENqO9GfEI+nyjFSSDp3XrKV8H0
	 4Db5NbPUJn4aNRisv4adX+9NwKz5ES19/U04gW/Nn/T/sGMV9f+u678r1REG7YeE1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A73C606A334
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A73C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4c5d8c7f326so1110227b6e.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214232; x=1797819032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=k7vxtG0ItZzgwrP7TC0nLw4nXgOf+A6GkDF42t2x6SpmpDwN+veJq1jUCgWlxwMJUL
         9P4Uej9gMsrV459bdMfKNVeGk3Rz/4cRI3R5eD/5MeyCV7SWssaSvqJIX+9jTyndB5R6
         PGWJ77mYEETSda9oAFjswBccqfwhD2ADWQm8IrC7uY02rg/YFYi08LsoRteu6R3+0gMX
         G0KQoLyK5Yv63q14a8mYIN9QGu+ZJTar/4rqNPcaAaqlsg2nKdIa76Jrqq6KCYdvI4TN
         HMRSSBlSjoyP7wbMUUxmgyUaRP2/sJ/RwRU8LxG+7IGWV+Sb50UBxPOxwFl0ZqvzXhEZ
         Dv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214232; x=1797819032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=dDWvy7Wujc13fGr9Rbk5PGxCqr/b3bJ/B++aJKO7RzxFI1pjBrLRZooPr/drsaUTLN
         hQStO0MXOFFRtpygw6BlvHmYtC0z887WpFBOLz+Ll70KNT8r0gmNGc5UYsUKt2Qhw9Rf
         iJmQmLPlH8li5N4ZdJT54vERH1BWaEnpgF0TkWr81mrVLCHX27fWfBvKEX61CzqaATpv
         TUX0PoY4vvUZ1Pp/pi3lefBXGWfNp1ymO6azB5UMm9OQZ8bowSDI1O7W1mtGX1rxc6X+
         jL1Ph0VsRH8YVsWVL8pVqBwra0JqAV2lhcZBoin60aaPMBTbbk4I1HowyNnbebmnFV/K
         E7BA==
X-Forwarded-Encrypted: i=1; AL+hErHHVcF/U2NGbVAZ1M3nUCWZd/Y1embkg2KRKFDw8EEv+PRmoXukzQVwbaGeq0MtV95O1f9F2txV0hd5@vger.kernel.org
X-Gm-Message-State: APuU4Z9+4Y8wQmh2pfDz/GcRcGp3nek7Nm0RnBFiwZaX/ikxnyp176Mf
	kFh7GD0B2NBkV0Ozyycv1Tg7dej6tSYRCQF/xPhP2lrK+HD+pP6uLug+
X-Gm-Gg: AZFdTZexznoeVxKhDWMsHGED+D/A+qkWcWSKF+Zhe+b1QTsByJmEhDhIDm67sG2FF3P
	aKc8foeXlvGzzaC+VAJxFbwRlDtxGMB4Q/APkKDX/duAysh2TVT2QKIJFs+1odniOUQQP33wLLx
	LuP+p/aUjkzkOcpcNC8jm3FVx6UJJi/hOQ+nDxdKtoU+cS8ccvTqjdznqhE9Ymgj8WK4XdkKXd4
	vALyWSQO3KRIRx8iWauVh3H6TTpVl1Kfn2Aq3pvm5/0Lnl/cBaqqaBJjijK4zTgqeJ51vWtEv4a
	c2geXkNaLLLq00A6qJZa7MChXDag4Qx3UmwoBSYrzxEFo5kJ0+1vbmR12bNBHioZcWUUi+JQuvQ
	xHfzHNcCg5R59Tcvo8I88L/4JlenWjzXqRYNXoi6YHpNfIhIrU39Z1iamV/HQ9USZsJ5FVI8Caw
	luPge6XnGvxfzvnriDB+17dqIxUXHxPX6MoOHI+GEydZd3NnIri1gBuVCMgZlchM+SdMMGidRUV
	YUZdVjuubjetZMqAtrPN0ai5RUm34QjPKzmon5w+pkdC3K/iZsVrkaDGZoUW6zVPM25nt66puBk
	3HskRhTP2DbbtYF59nJ5J0HDWFYqPNVynpYp+cbPTYPx8V0pVLqr4pS9EdXTqjQlgv8mqUps9Uy
	aN6Zz2o+f/B/R6EU3AurRdMx+/x4/tw==
X-Received: by 2002:a05:6808:221b:b0:4b3:98f4:f057 with SMTP id 5614622812f47-57fed868a5amr7942033b6e.3.1797214232571;
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bf3dfsm4655550b6e.14.2026.12.13.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Sun, 13 Dec 2026 21:10:29 -0500
Message-ID: <20261214021029.2367657-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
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

Applied to for-next branch, thanks.

[1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      commit: 4dd747770720
[2/4] mailbox: Find a matching mailbox by fwnode rather than device
      commit: 7ba22da0ac38

Best regards,
Jassi
