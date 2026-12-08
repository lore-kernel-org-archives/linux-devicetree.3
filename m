Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729140;
	b=0npOpZ4gilHO7xWjSNdb3pEmbZz5IBHYOOWtH4eqd2J5YRrCk1gUh8/Dzkk2oyN+uovL
	 bpue5zGAwee+nxy3F0h1zl2dPdMTuSDNvz4KTCcIJZrJK+HysUZnjrHP+diDgUq0hyRXi
	 Q1nDjVtjF8ok4rlECWjwWbIjuVH8ElX6Fn3CLPE4oyuAKCwmyuDEil89haHNeOuAIgF9Q
	 EU37onPZ75giuskQ9DZT4/M181YTf0taV8Kkl3pLCHUZQ+6mBF6ClCJx5XCDNE/6AvfVw
	 GzK6gVSMxzBduf5/DZnbQEIMhBSgitzf9H+ZJ18V48PnhwpAInjPsiagadc0N6JFOPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
	b=uUyUV17VREQdHhIQFfY7r6VFDn3Su8tEIqxD5ds8aon1E5fi105aD5dR5dVMQs/Cih+z
	 nyxwfYiaj4uvnhQpHkI1WTcR3cerL0m7y9iSLp8MBxjbK6BIlUQXdmQ723MEtb05oIF85
	 0TRJF9G8wSU8Tqhqo4VyKC/eOuRz6TgiMDxCVK4L6TDiEhTWP9Noqdz5JWWSE0OjVQ7Zg
	 LR1hTOc7CTyy9Ljz4aR6cwgGL/o6GKZTsvYC1erQvW7bTbjzQg8fp2wX75sQJWlE1DJze
	 nf/5CYUlbEDh5v4T1YHRKR4ZY8mcIGdouhKluDWKOTQ8PwxWOdGg26uESzWAjv7lwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy1Oe3w;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F53606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy1Oe3w
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so30380845e9.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729138; x=1797333938; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
        b=yvy1Oe3wvXqgQpemhsF4joNKyg91YvYV/P/ni3eAaWiBadaYdtF6nHolAZ7ArbjHCi
         PyI/14FFGirXbObpajuP/sI6wL24DLjYIV/+oc3DQoZKpTZQET/6C5XwA+tPROSablz5
         c/I8ElGIcmmNL/f1zPj0lQLBJhF7CExPkQjswLesKSVnUyZSX0Ss4wBCo7H/V5+tKEke
         X+FI8Mc/uT7qlPyhJRpy2AIqUGqnA6TJZSsluhR66OSxa6vKZYRREy6vqFKBXduSUq2m
         joOgASt03AX9iaooO25AeaziWWCE8R9oPCLP9Qjo/qgFOCVkIk6SdT9uQjVv2Wfoxe6o
         WCyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729138; x=1797333938;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
        b=fDZNywz3LeCUII6m+O8I3+fDb+uoBKgiWak/GsRWJxzn0HewbIYMb9KRdgjEdmtBX1
         Qx0c7YaOcJeGy9k+Y2SfJJLQE+6a0SS/Lc6JnXQ4T4Vwg7ycmVPJPRnFFR6wZq3kqde3
         xfQr2zbhTm/ya+H8tUgr8sh4QeWQwE3X+Kzugy3w6rqG3sVRGuQ33jfT5zomE2Yct24i
         8kYdvCLWvZ/H8Yf1IHpO2iFEroutskRfDvv0LyLA6vsI4fPLa/GZhHsdOIczJcE/ZPuF
         Ygb5nrH4L2pJnxR41TXAjD8qLwIYFKAqJcF6uZxBqCT+BfZMOFmoslxiTXrcvj3abTlL
         ODsQ==
X-Forwarded-Encrypted: i=1; AL+hErH2lxJK4j6MkZ297ziFDA1LwFVj7Jufl6wlniyC8wTbEbjm7+UjqjDl+wo9N5zT/gFDGm5qIKIT06ms@vger.kernel.org
X-Gm-Message-State: APuU4Z8sqyonXnmNkX4DAMgmEidrUJsRNIwACpw8DcuQ0A45vfvSDSPm
	uwCOTVtmowsWUgTamdq6oP8bQsbwEEpoEcXxqN+LLV25utpVkKeDxsFQ
X-Gm-Gg: AZFdTZf9eihMP7M1CN5atUquqeCCFUct+RgelnLzNyN45lyiEOcIp2JEQDgv9LfasQU
	pKq5wQ3ZcvEaJa7BgNDQQVnKfAlPwrryw5OEO+WXUU0LSMhT+FIqRv1LFQDCiPDf6qfZBLlFps7
	SVbEm/wnW4faTs2Bkv8NDG+pQYJFJyRTzzqU+yPnxZuF2wAVsDbpYP30Lcl3+3KhipCVfOgmRHZ
	PKBiE/c+hZ5WsFukTYy5Nv+/GM3F6wBjPo6piEuDpgnWAWX9rRfHH2ASwVdFks7oNhYyCSQNbuD
	9NNYHgq8vooWM9FSOIYgBLtt76PQHYLfBXbkfircNk5SAuNcL7gFPAI/No6Om1Sk/6fYSn6XxSe
	p5glAHwiaF/N6BpLNQX/flTizPxi5oLEE0wUJCJamVgtUoRp48PbBmSMDSqRpzPkP4xEiqY5tyX
	+GcQNCtQrElzRJxmcAfk4BJ1l+EBhGwF7WX7+hzMmhLT2CES/srVnOOtPvrCSE/jU0+Du6Ov0W0
	+zWMHCkmD5gOzNsl5aguNIAw8wx6oMzHisl7JvOVmt75EGAQClqfUyWW+RBu9/HOqglNt7pVJ8G
	1CH+m3HC4/FYVAAOHcG7uju69Sl+9VDvm3I8qXHfxWTyAXn5hNM=
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc04a5e404mr74978155e9.1.1796729137706;
        Tue, 08 Dec 2026 03:25:37 -0800 (PST)
Received: from [10.176.237.11] ([137.201.254.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29258209f8f.28.2026.12.08.03.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:37 -0800 (PST)
Message-ID: <26c32e9601cfd72f9fc8ded97961d1fe99fdd41f.camel@gmail.com>
Subject: Re: [PATCH v4 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference
 clock
From: Bean Huo <huobean@gmail.com>
To: Ajay Neeli <ajay.neeli@amd.com>, mkp@kernel.org, 
 James.Bottomley@HansenPartnership.com, robh@kernel.org, krzk+dt@kernel.org,
  conor+dt@kernel.org
Cc: alim.akhtar@samsung.com, bvanassche@acm.org, beanhuo@micron.com, 
	stanleyjhu@google.com, peter.wang@mediatek.com, can.guo@oss.qualcomm.com, 
	sai.krishna.potthuri@amd.com, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org, git@amd.com, michal.simek@amd.com, 
	srinivas.goud@amd.com, radhey.shyam.pandey@amd.com
Date: Tue, 08 Dec 2026 12:25:34 +0100
In-Reply-To: <20261208092123.740245-3-ajay.neeli@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
	 <20261208092123.740245-3-ajay.neeli@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 14:51 +0530, Ajay Neeli wrote:
> Add the reference clock supplied to the UFS device.
>=20
> The AMD Versal2 UFS controller supplies a 26 MHz reference clock to the
> UFS device. The device bRefClkFreq attribute must match this frequency.
> UFS 3.x devices default to 26 MHz, but UFS 4.0 and later devices default
> to 52 MHz. A mismatch causes timing violations and link instability.
>=20
> Describe the reference clock in devicetree so that the UFS driver can
> obtain its frequency and program the device bRefClkFreq attribute
> accordingly during initialization.
>=20
> The reference clock is optional, as the binding previously described
> only the core clock.
>=20
> Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


Reviewed-by: Bean Huo <beanhuo@micron.com>
