Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231681;
	b=KP9khSZO4LNCG6DpM+/mlztJcxZ4iat6gdLqq19OUnaRAEFfIqD0wsFFsUEZn4cK+CcX
	 cZY/v4tDBSlw9yhCLIzi2X3aBHfK2q63SSAS+jgJ+nvxyYHJLlEcl2Chx2MyPtWLt9lLA
	 GBZBpo+/mp9K02QtEK03+EUiAiBGWgtqBvFY8JQ/o4slCJ14h1Yq5O/QRfzfRYexQIj6K
	 miwH+VjRkcabGSBiiQ3BVzZjF7X3X4J28p6653yiCnXqfn6Wu5ISo6LE0lDlBlVjGdPv/
	 l8iX0WQbps18Da78qefWiowz8GN771azMZV+B7auztfzy2yz65cVsUg9mBqDGRbumaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
	b=oAyGL5mRj+W9ihCTbdJIIWNlt6h55ODkDVAW2uVQ3be4Msjn+MuyO7cUcu+0i39nKsVB
	 KRzgCOVlW8m21lSEje043/F3ZcdIbUagCLcNRfFYcXxcTVjwP6NyWHD2xvvcMym2qJGzS
	 UxnRfrt04x7vAehiIlk4fyt5EBvEVg7uC+QBEt5htb6W2ozVC4K2EIrnu/T4ufIUJdqsp
	 /MC0fLVf37xxD4eGxYEO236rS0uWWxgK3zVH1h1Cl55rm4acdaQc14Cw6b+k4DBfxMrFG
	 kjt4TvAxZ9lIwOPEG2ncui4RTXzwrnK9EhG0pC8dCbSWxMFX6GRaZ/FUI4ip2xR/fVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3979606A68F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3979606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso31907515e9.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231679; x=1797836479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=REpT2PWEzg0AA5Sfdjsme96gpKNt2KTg6bKnAIqUorJ4YaFu2kxR6gV8iIb/sJso30
         fiQ+19WRsrSitDTFE9E5TmHrYIP5PCUfBrF61MSJIoIjSdsY/mkAxJwh6V1CQ7kUsSV4
         VE0aJgRlORMLUZ2hG8l64mwrIu1khItk53qTIA2RzoAj7WRC3eEd50eVKGxIWo9OEt5O
         32Tm792JYxbHvvVbJiYJ6ZDVm/Nfj8oWEK7ts8WBhovPLcZO/HsrkUoWXVpxCMZ3mfC4
         4haE7aPcp0K+328ywTqEurBydaGf7nopHdDifzqEnd/C6mT0l7CfwerGIz8TqTM2btD7
         HGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231679; x=1797836479;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=Vnf7hlwyG52SNM9HpX1bfBf1EB2SHUkBTj/wZo1ui4hHzSH+EBs34piYV0FC+Xx0Hh
         ucICxkLjKdzwX967RY7JpaxTPZFstBrGgxkg5PjF9CF6gYJXLFoy6iKqclGArMc9mc8e
         2rnKBEZtG0d0fHscxUkIekOLp0WaYy/9HtawTwr0Mub/ZZwiQg/8NNEhE/LvVMRAz6lt
         8mcEokZLmoGuFBWG4E3wik3GUBOb9VMa65CtahQUWoT9POFDnCq1WcedMQnRwSdkWJ5+
         osDCx+ljNMHtycTGgzp00jMw1i6cPveE2yvoJPVd6cKdbX2S1JHYh9TcsOqjOHcV05mh
         SbAA==
X-Forwarded-Encrypted: i=1; AL+hErFn3/R/mNo7kl9Az7XCgbp2OGCUDbd0zfA1n1erYCZg9J0Tgfvpnso2cJbm5WG6l09mCEDO5S6/PC+A@vger.kernel.org
X-Gm-Message-State: APuU4Z+r0DgQ6Ve/sGOlqjvI8ecGh6zZAQaIb7vIz6+udsj2HWKCO//P
	iqYD45rsys3bmcAmArsy3CSZ9K5EKv5fEb2YWSktPZbcKicc7dRRGXFS
X-Gm-Gg: AZFdTZeXmg9jZHrCIRJDfwiHAbW3+cpxG3TpQ6z2JN1iyLzkfrHRhndC/fkVFmzfxAM
	viMDDRsMxmUGrhDGXf390ftn2+AYF7MlWoOCrmD0UiYqj2O/z1U4Mwmk/TfKyeio5WULhBZvB/8
	Hr51NfA1mtFjtGwwGdvpnH7tC4qQWzgq3tsxV4ZMQUa875qTrtXroPZTza4B3ge9rywPcNDuj9M
	C7DiIdwV32gg7L+Hei5fj1GmRiVVcOSDGv9WKBXDtGPcpRElqEMSKC24EVc0RDd17R71FN4IxeR
	t7kmRysPK9p3t6+fUGSOJc1BesTK6kWJI0KzsR2iCYpEstQx3BdEXVGZ8Lm0bCvxpEezeuuXeji
	b1Ifu+0aC5/fW3g+uxN0r8y0WgdzYlzszpRvb+teq6a2dYQKZLYYq6CNebwem6dBbd1wKockmVo
	MGH06qDHkrUZku+C2KihvknCgfa9zh4B1AdW2DvvOCz5FJtPcBJKQKawdQPh63po51eiIpyfkV6
	QTCBHE4FvgMRhLJ4cJgRTvtisxfkVn65/YJ/eTvzk44ntfUqaSAHJwujlsUenQAZCw6kTZC0HmJ
	SLrWeNyiph7Xa0VfLNI1GHbpks9L8wIXK5wCZN0WGcLc
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr91030685e9.22.1797231679241;
        Sun, 13 Dec 2026 23:01:19 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm177762095e9.6.2026.12.13.23.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:18 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Date: Mon, 14 Dec 2026 10:01:16 +0300
Message-ID: <20261214070116.1262687-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233342.098bbd88@jic23-hlaptop>
References: <20261213233342.098bbd88@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:33:42 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > description: active-low data-ready / proximity interrupt
> Active low would normally imply a level interrupt yet...
> > interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
> The example has it as an edge one.

You're right, that's inconsistent. The INT line is asserted low and held
low until the status register (IRQSRC) is read, which is level-low
behaviour; the vendor DT just happens to request it as a falling edge.
Since the line stays asserted until acknowledged, level-low is the more
accurate description, so for v6 I'd make the example IRQ_TYPE_LEVEL_LOW
and keep the "active-low" wording so the two agree. The driver uses
IRQF_ONESHOT and works with either. (My on-device testing used the
vendor's edge-falling; level-low + oneshot is the more robust pairing,
but say the word if you'd instead prefer I keep the edge example and
just reword the description.)

Thanks,
Adil
