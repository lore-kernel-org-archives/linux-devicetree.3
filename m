Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590585;
	b=GcKHygqskYG6dI45cxeG2fKU5ZZwL0M8Xvmamg/C6epCf3Ryv4uv92sx4N+Oth08+/ry
	 aQ7fSosA67uuuBMHPW8D4dwmaFT21zXZVsfOO05e4nNRM7WOfjtC5Mm+63RIKjxUg5bqa
	 PfBZ8Uf/VJL6Jj9MFNzf/RuEd+rr8WqqAL9u3969qmIdK+H+Qx0D4fNUH72ouxn/SqLB0
	 jOC8EoD26Mwc+ds/0EpL1VwttahdaG7VZ6ihFVWbbqC6ofmculSqbYWQcKV2jc173iRYq
	 KhtoQYUdAxmqMdzBj17bFxCCBpawK4WzG8tGgtQ4H15T5OLEBQzgU5FJZV5OcvOyhUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
	b=iKsMQQvFqp3SWR1DoQwzz7v+W6453g51N5cQyK+cZg2Nj63BBnXTYPDS5nqbAVVsyLSv
	 /98zLShwjfSP3eQZ8DfPTBCafwpizC5Tmi4DgKB3O3jZ2qSRkTyZ033H3QOEbMzCaC7dg
	 n99t/1kLAIA+XInSsqm1NU+hrIhhIzVi+G6oSgL8oa0cJp0FMwQfK2KvwJMpfNlRMrCwu
	 7U6DxlevbPxlRJ5KVtKCu9+NSgBbWK3YzPXKc5i6dhKJ7H+r7YjDiZuz39iOyI+UwrSp0
	 5jVr7jYl0ZNXwsjuhmG5V8XSJWo9NgTiPTDBgNyx8Oha3Nmesy4lOUtrWm25kfk09xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE24606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 20:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE24606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1767920e87.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 12:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590583; cv=none;
        d=google.com; s=arc-20260327;
        b=iO1uXCGpUgujWOb/jWNpPvvS2glGy4WMHjw//jW/gG2ENG1xt67MPcOEin0emyLc3e
         N98YUTyqEunsd0hCS+nkvbJYkRaBW3rLUkniE3iHKwOoVEH5bnqZvPI0rQnXMUM11lMr
         MsxXIXk681x0RSKXW4j9CPnSa8Ify1qF/i8YCg7PnhhkvsuCvl+O5DNLTEXZndO0EL5p
         w/Uum6Ko/Qwar/Y9BcyfdLbQM03MylVwa2EAlskT5Veb9K05mYKPvUpr4GAv4i9zUbuZ
         oxwRPi4rcZyRTjacQIIOAIccVJlgadHPa2b9N9OkB+DLTup9dlcfXYebmPmuFiXH4mu8
         hnnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        fh=Yu8083iP0KuJO/hDQHjUwo8jn+VU2QV4n3YIgK6eErg=;
        b=TGJ19wgCaAegb7TQcyLdTwijCnt2VdqokIVEolF/qViiyQviSia86yaWfZ0oy2IF9U
         IAQ3B6HVuXfIKh6APcEniCrU+pAp/dOMUZbPmfVCvo0lekE/HWX99UYZ2qgKcgGNW32Y
         bobzlOINIyfkKNteRLhSfbkzPp1Y2BEzGebfeB2w8q0pp+A971wNTLFGQ0iYgpQN6yep
         iXogEFI9+Pi9g6aY/vEDiNlpoCEpsH/2nFktvH5XcDCy7HBRwgIFLmwXZ8THdG6pUJet
         oRNqcHkj09JJxOlpvye11Q3OWJ97CYfA8WZw0BReeIuDasN4VWuRaVSQMM1YGyGhs44N
         RRNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590583; x=1797195383; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=pUBZvGFIYlWF4hRljbwnTDYpn8c4m56+jsdBRfWeV6gxjaampeM9hvWHSpDkm1hWGd
         8vVh3LIp+lfnpyjRkbekALThtxo4jp2mxFoBd5AmXgWSM/bkccjVd7p7IGdxcnsLzsPD
         EYzUAxJLRwgKFj0l+ZUQQDlplWbPT0dRoV4bya/jX0hUfoVqNL35SDZOr6kG+84Z02cJ
         /fWjtFIzSvvrGybMohpZrepBN+g8NfErGZosWFBJK/EyxxrfHcLFz7AW71lvRWv4OIMJ
         n8mnvBZ1spuC29imi2Sd63KEJu6lkO/4RQiPpElau1GRB8/HpIGMGlWiMkJbgt8Uebu+
         LlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590583; x=1797195383;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=cfvHYw/FkEGJr4eOczopxSLaLu+NiWxlDuY9Xax/P/qVb5Jb8ddQuOyUnEsD/M0pId
         uAdtfyvMa2kxf48ILOp4yZw8d2utc6U8JcYYLjdIFc3Vb2aBsW3ZFET3E1mh41e4F+u0
         wMqHViu28bib1neR+tiFJRAcvqCqHihlCY/XQFoRyFK+JBpUp4BYj7xMRPv5fgJmFq6l
         yaClyt3vjN/oGfbtJ/28tbn9acEs5Jgt0xCW0rBkWeiveXu+yarbtLG58IzRI3Gk00GN
         GxsLV5H8S7dSVE/egwDJIIpjKZKCxMvvBqHW3I6U85JzBStNnyx1M0/5GnywAKqcgXT/
         arLA==
X-Forwarded-Encrypted: i=1; AL+hErH2BAUa4fwAxVCanklN2iUIoFtln2mVMIKgElu10BlbN9Eid40ae8vM9nn8IRGaBhZ/MtbXiQeyHZc9@vger.kernel.org
X-Gm-Message-State: AB4q+uEFma9KUcKVM5xoQryfjcUeZ4oH7J+Rj/fnh085JUSVqtP58i6/
	HovR40EI2v1vtoSapguhte+eXFvQg2bA7FBZ26WhH9AHPqLo1IpFI7ZKOIUo788pGjv9zFmkjY7
	+lYS7oql1dLraKeRjdASwoj0M7WxKYak=
X-Gm-Gg: AZFdTZe9ALSkREvR/zwoa6NLtxdp/WH0hXMCectkFS+9aZSj7vEI9cYiRhD0bQXtxw/
	+whD8gjr8k0JuzeoJQ6Stw4u6UUvvkoRMY1fs65rN2QeVkb+E0JZQxU9Eg9zybO/+zu9oamUYfs
	xcOiaPRZaq5eNUi5Y1+JGWnPYpKxtMNUu3LrM3aCQu4QRHioFp31MX6twIzINOUhEx7nV4dw81q
	p185dNvriohujaq+rnBBnY+elDwJpmm4Jlp/D8x+zCpubwH//dKsW/B+zhZwSTFnE/qKKsoxP+f
	jBxUWg/Zoa7T8c6eEJPtY324m/fRk4wric9GuDwiIrQQkLW4iawxIzg5sKzDiSK5Jdr5yqADqHX
	ZXkAU5S8ODlnutuQQXHlCA2w51Em4UpAoriEahoccFXkAj7SyW3MJKgLRMVRQji3wBvMuzSNd0P
	CR736ThjH8FV9evR52oA==
X-Received: by 2002:a05:6512:4022:b0:5c3:3a8b:9de with SMTP id
 2adb3069b0e04-5c3861e8b25mr2105386e87.42.1796590583279; Sun, 06 Dec 2026
 12:56:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
In-Reply-To: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:56:11 +0100
X-Gm-Features: Aa3M54pFpu62r1nnPfy1mj7QEe8FNp9IZaLhMmLDvOnoP8wq7XKTjd3FJ5ci-0E
Message-ID: <CAPcTEm-JOLK2HFg=+TJU6P4Av-GtJx-0c8cEgwbivOG0XOGVCw@mail.gmail.com>
Subject: Re: [PATCH 0/2] remoteproc: qcom: add SC8180X SLPI support
To: val@packett.cool
Cc: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this series. Val Packett had already posted the same SLPI
remoteproc and FastRPC support for SC8180X, and that version also has a
Tested-by on the SQ1:

https://lore.kernel.org/r/20261104080200.135431-1-val@packett.cool

I missed it before sending, sorry for the noise. For what it's worth,
the node layout in Val's v2 matches what my Surface Pro X SQ2 LTE runs,
where SLPI boots with qcslpi8180.mbn.

Thanks,
Robert
