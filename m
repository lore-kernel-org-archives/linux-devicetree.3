Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550383;
	b=ty+E9hMVwecwWd5eJi96MzNVYzOhJ+IBq7TSDmwJvJGL77Cy1bvvMOfN1kLMWU/IabrN
	 dImPmUUwASTyeDoL1JLD57LuULGcrGf8HLT1TuExcOyaTCJl2+iQ1vSogto2E14oomrap
	 QNuW4oWoklWaXyLXg+rx5cxg7125Bcxb/HBY/qUKJR6TcmKM8cM1nAWp/0WfPmfeDsqVu
	 4grVmsCE4rSWhhRs8iGm9bf1pMNqYsMkoTo2h1qI7yji+EBKaiTie2FqenCuC299pTH9k
	 xLeS7O0M0tKT1BRgwYoUR947Onz4r8OdqO7LT/xks8RtGaG1O1TVGBonliyTKaPJ/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
	b=dxlHK/zHnt1lv+/4niEkxDl3WMtGszTENsi1znxzGJmPOXhhyg6if4Fr+j8/XRqXxwqM
	 BAeKcjciXO3Kp5zTwe6XdYKpUI4JubqkRl4cGEFVV2rJTBCcUbk2SqCbTqATVDnZdLrc+
	 F3rJKBTowk1lYumMAR1YGjrC9DWeIibwzEzOKVCU/KX1Wh7b4C6RRppABS6SAIFy9V2EW
	 +FRtYshHvZ/64pcAGFYTOTEn8tQXo5we2aKuAuXdqPZpzexf8M9CpavlioYyAmEHoIeMw
	 TNjhfr68xEAetFRJX36p+gK8AGembIyYHhuvEywAZ/oB/8/16JnN/D9Uhl9w7ulVaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01364606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01364606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so816051666b.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550381; x=1799155181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=PuJBz7O9xgCvru5WHdpo+hoJm0VlDFxdrYtem9tuspMBppZi43Ph3JerdWqqCuDIlD
         Q9Ydv2SyR/4F5OVe5yB9dSot8UO/ENMo64WTRTeI19ldJq9Mno7Q9GLGZNPTvrAn98m7
         P+Co50JZXyUXU6OLvLeAL/Esdun4kMVrWuDgbE2jIl+zmg+oN9dUguAd6GgrWPJRNykG
         gZ4vXG1EqhNGbvHQAK5XTfc1dAe2LB8g05unXBfO/P9qgRF5ZMQPN/G4zzhUnooPU3x1
         4A93tuPKb8rGYNnB7h1Y1Dq9237pP9uBuhCzSfuW3F9sHSrgunHqgy4XF65ypzU2iGbO
         nVWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550381; x=1799155181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=qWELwyNSF686Tbhnnn3TDoir36iNbonYppK3w9/fKfGMzEoMs5t71SOpUczLCvsNHz
         PpUi3MbhkAeK+s7bUeVLEaFkgaSiTp+Uy8BSRWp0/y6vwRd8rMAUG0qh9jWIivX4Gsjt
         uFkQVR4tbrHWbZQ8+qXoDa9e4GNHS55YRJVBe05qI4NIBm3mjWxBs3tr6d0BNUPlwR2T
         pjah0x+kldlkP+GndurzAxMqv+VMCEvknRGje1ssfhnZRko/l6fQT/lPkK3c+1nSLbed
         tSNUWSIRdZSZ9kNH4XaTir5WhRwjxYltKlY+PrZ+hIY/0c6DT5OEuf3BTP1w1yt5WBhU
         35iw==
X-Forwarded-Encrypted: i=1; AL+hErGF3ykoiSunoK7kP2duskiTaFXlcIzTZWhp8Rr1G0nkLxxFxUYdDHrJbTUJH9M/8u3a9c/h3AXJAAQI@vger.kernel.org
X-Gm-Message-State: AB4q+uHLws0QlR/gts27ZYKqeuHKILKSNbzeSBFJzVZ3nnOrNhdFOPce
	Pgxo/K1KncQkevF31LpeFWsGxw55EKMlRWm6ezgWPbgHqOAOT6prlNgvBce5+CKTlA==
X-Gm-Gg: AZFdTZcha63eIjkA97t3jPf3nuR5xEiUenZlGXOjK0swSJ1ZcnjiRe0EzKFnYLjn0QQ
	JZ9jnDBC3kBh+vkTVQCtQS1cETh1JOAM5MwwXvebtz8Yg9/iUdwmBU4i8iKeUFuR9R/qkjniihx
	hmr5I1n9/fa8CvfWN2AlswCi5l3fs5TMTYnMPgQdlGXUJ9ijR+yfw7xubCFa46uzwu5O6ZGJjhM
	aKmgKDP/R4DmAED6VEe37fh9tuzmoXCG3+XcgwSmL3McmHWuFCXxgMklEJRE1mj/GckiHdAIfZp
	WzS/vxZnrRt5T7P0/E+oFdE86Bdzy+CiCAHrKwHwfacrKfURhttpbLBeSJEvrzp9OwyOdBFpu3o
	jETUqi97QXKGD9kJXBaQRHJ3veBHg8PoF2r0RLrd6BvOwg1TYisFTvGtyvhJ9QXK2m9Ke1zludD
	Mi1cPWr+3sosFLk0w9Zj8YG4BascnRw1PcxH23Cr5BO4ghxGHVwIy0dW2eAiwpJDOJc+UoCApFc
	ciOWuSZbgpE4crnI7p/0wvAm6BdPZqj0AVsRBWOcjm81W91sNDzTiP/cxaJyCxldxcRzDxRZIPC
	UajNd04iGbtQqRQVFthF9jV70Nbi395eFbrotEOgJFhpFgUuVoNyHg8NohwGNBw9cIb4spBADh7
	RxTxxJL+XMHGLTC9NbrHQHa4L+zOOOwyf/SnnHk7cwu4ZjFPoHO3MaiLn1Oz0OOj4o3GAJZcaxy
	/MjbuEjez4CME08gqiD5My+zHzXa9cXoJ//cx4HgZ595i/YME2ziELX51W9Q+L0Y4Di40XTo/Ov
	jlJ2+4dOnn56kGuPF1VSAcP3BrmBKydwyLwZjhjWCcZT0Hw8nNwNgVQ7BTYNGfAvQ1zVae+v9pH
	mti/0HoLqrCAGc4HxOFWg7ab6cSWDkYn6OhNzpQVSKnpx1AlIkI4Ainiex6Xslkc
X-Received: by 2002:a17:907:1611:b0:c59:9a63:a192 with SMTP id a640c23a62f3a-c59ea5e34edmr1269576366b.4.1798550381132;
        Tue, 29 Dec 2026 05:19:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm868157066b.57.2026.12.29.05.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	jacek.anaszewski@gmail.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Tue, 29 Dec 2026 14:19:38 +0100
Message-ID: <20261229131938.6731-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229-cooperative-competent-ibis-f03c09@quoll>
References: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de> <20261229-accomplished-wine-clam-dc368c@quoll> <20261229-cooperative-competent-ibis-f03c09@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:51:34 +0100, Krzysztof Kozlowski wrote:
> That's a generic name, so where is it documented (in which common
> schema)?

In none, only in leds-lp55xx.yaml for the single LEDs.

On Tue, 29 Dec 2026 09:52:58 +0100, Krzysztof Kozlowski wrote:
> Where is any user of that? We do not add bindings where there are no
> users.

There is none in mainline. I drop this patch, please ignore it.

Julius
