Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473193;
	b=yeI1F0BykNK1afaVtHfYCD5/FJTR/uQezdMfgRUw2cR01venPbiQzCr6BknqhwDtO1+/
	 HfOrzRxkkG/5LK+J70JS3zcfx1BLr0QKGU/NUfnqbC4lNDjkaaCOukD6+gGwgY/Y9BN4w
	 k3fOtIpjpyV7QBcJotGYTIj0z/NBCnCGIwcMWBEQHoNmrH4X4E0c8Kwz2PakA9sN8x/qn
	 D5+PMRqJMtUuCaYDmf5chk33eHOk3NwFH31RKf3xFFZstaRnSdU+01r1VQPKzf3PJ3LIK
	 8BQDL73PuHXu5lDTvBFoznHfhyUd4iHGcz/o+Mjmlw71sizJ6tQ0imsftHnSh6ivpFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
	b=CpQMpGm7ebuHQFosPSgNpzVCLsO/dVA4Lf0GKdyCa9RfxOy0u8kCy0DBZOzqk4Bu+RXd
	 QaXjfIJqRNLNaQpjb0NXstvVYnclzXFGHEjQ+QI7X5TE0Yj1AuihOKNLfdST8e10lDSrF
	 o9HqTVDw+QCS0mj4/tFKE59PX0TkMjCUE1Lck3rYUt3/HCwb0vMGZ16DInAnARhaXIpMl
	 ygqhP+hlfDzz2pGA4urHQH0lDcfdgUY/aqwKg91HqqdAzLPSSARgaB1Xtv0tuE5VNnY6X
	 twIKazjDAvVoAAUqQQpFOsT8xYACcbvJAJPLK3jrBHNQWs6nu+xNUE5xIwgv/gaKM1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4mEE3l/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC370606A320
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC370606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4mEE3l/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so539963eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473192; x=1798077992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=N4mEE3l/2zHNBXWkirhd4F2zjQvLCjW5096SQh1WkbGGqgZpy9skl5ZflBuu44VmY2
         6EdkDDaCE4vcnWAMD3TKGA7Zq8TxSL+W+eXsOlUChqVzspHKafUWA63ffYS+Ou5LbRF1
         2dl7jPdV0lVSk9BGnBE155YC25U8UwvUsm6x34MWD4rFgwrA+amtWcR69TX/5WvVdJWT
         +mm1BEy/VILTlua+6G0xfqCPnDDJrw0ZZYg33vpedzLFrgZujJ5o5pHN1fwW55RncRaj
         IjXEDimAS+932FWUO45pf/EAWfbYeyEcK5DxUC10KQfwsZrdQk4l2SCivW6oygzN30W6
         1CYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473192; x=1798077992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=OF9u2f4ti2T97OlI4Zi+vmXeZFrdEKsOIslLTvzbmM7RGVQvrGABeqOEvYguIzMoC/
         LWUh7ORhugefM1scbkcaInC9XWaDmk+EN7bMqRAjZtNH0UhgNI2sLxe3lrFwZKslt7Hb
         I1RkTKxXKYIdbpGjtFbmIjKHBBAnsgpe4/s1yv1VRILEc0oJshx4TevcwfbDFOCWM8lE
         ayVck+vn/04knirtzlq+W7tA+bDlXlT4w5YS0Y+hBxj8nlV4EEh88WsyN9RrFQ4KbeRl
         uKYCnEh92qQDJ9rBjYYu8KlTMazQxqflPg6u0DvovC6KbLGCfu5R/inHW2CDL5+c1ykv
         uWRQ==
X-Forwarded-Encrypted: i=1; AL+hErGY6ejHhygeOPYTq2OMlebmYa3oq488Xb2rzDAgviRffzN6wxPg6fAu8uESMfgrW6q+x/mvA9UsXMyF@vger.kernel.org
X-Gm-Message-State: AB4q+uE+09li5bEvEKMAgMIpNy8bx+9NJBzOzgKoVvGExCoemtvLCpzt
	HK0FvOWn41DNqbk3fIFv9ZLZno5NZKTYuR+1h4ahY5DZzl/z6cGAXWLY
X-Gm-Gg: AZFdTZdGZIHwWuRIOIUweNtKMwj9l1wlWcA2wrnPfg0H0BOa03lUUcrTk8OywuMxkf6
	g5RTfYhx1GlHlqUh//tdjHJ/oil2/vBCzq4VnlPUwD7aUmkJAl5IzL0XMq1KqM7TMs2bbdPWUpo
	thUJLuvfNRhtOVO2GkHNpv9R9Y5+fkSumxWd8oKgrJFnqrQDZsTDvUY/RCk2/58FpNQvXbtTNcp
	Og+18jiFdSt+SSyZCIMf7juAcaj/9D70USde5OFgQBdrVR7SLNQARQfXlkVOCi432RDfELi4f6L
	52TKVS95na2CcQ2CiRPQhkdE+4mCUl9Gh9PGUvO6mWVdak1joNn7n1BZOaxnm2M1oMgBiHDilB2
	MHhINMtsoGq27IgAFzGvQGmf4z6oKcsBVM9/roJfDFeIYTrYMfQdmVRs00W8vOrFhMWUYaAIxz7
	olS23zCizb+UMt9gXcoVjGCJIpkMXEHawF75mnTg1YQks5pcB24xMDiQ2JlHiaMxLYxTI95q7s5
	vIpSpCk4b+lu/uA3kTX7nc6fdNXM7qeTVD1uzw90OJmP9MZJhsAD1nWwPR2kiJkWMnSRXOSr7B+
	FZKV2aL0oa/ID3u51jEf+s/7TkwbmVg+3Wtt/RnGRbUEBHtjM0Z71PTjgcmw0hF3qDoWy7uo0Hh
	EmXnWsUdQO4dLNnex3mtj
X-Received: by 2002:a05:7300:4347:b0:386:8d2:929b with SMTP id 5a478bee46e88-38a72620864mr291733eec.23.1797473191935;
        Wed, 16 Dec 2026 18:06:31 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm15762476eec.12.2026.12.16.18.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:06:30 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Thu, 17 Dec 2026 02:06:06 +0000
Message-ID: <20261217020610.2225085-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com> <20261216135757.2179563-2-weihong.guan@gmail.com> <20261216-scotch-richness-b5003fe6564e@spud>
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

On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> Compatibles should be for the company, not the brand.
> Company appears to be called "Gedu Information Technology (Shanghai)"
> not GEDU Tech.
> We typically use the website url for compatibles in these kinds of
> situations, so this would become "nanoland,.*"

Thanks, that makes sense. The website is nanocode.cn, so I take it you
mean "nanocode,.*"? Then v2 would have:

  "^nanocode,.*":
    description: <registered English name> (YourLand)

with the company's exact registered name, which I'm checking with them.
2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
compatible and rk3588-nanocode-codebook.dts; the model string stays
"YourLand CodeBook", as that is the product's name.

I'll wait for the rest of the review before sending v2.

Thanks,
Weihong
