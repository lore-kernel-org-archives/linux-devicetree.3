Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317854;
	b=lJ9QGvyM9fDiR4kwIkX9GGD0iUZvQAJUAHSnE/+2VYo8+Z6fCZeRUjV9n2JPP8fGaLDv
	 h/B/vVuQGjudqPTLBAq52Tv3aofM665IVETXuHeDiH0zBwcCrs4D6HaIpsXzeVXwDKtW4
	 aLMDclbX60PpjRO/Snlxv9rANvHDAFEuG3BYeGsAuqtWMUsxxsJNOSt9syg9FQtAFSfrv
	 fKU3PbddNeHlIsoWDxQzLIBv3bF3WvqCAlwwyBY7jzkTOtCdg0Gif7QHhPkq2ddzDdLQa
	 nZV9ztZ+3NA6wL3FbbIWVQq32/VVjrlbr84v3Tbpu5eWZ2dvdueh8Qc1rSfYa5RVg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID;
	bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
	b=Vc5LZOUMbfT6bzBmqS7UyIUhXmQvpj/vnpDYZ0T+zZ167uAYl0m5XO6GFr5aNXAQIIWp
	 kXpCG+i3cLt+288GNmmPEhQYnzbibhGodhotygSm2TMLgBC9N2btLeyaA/ORC/G6CgrlN
	 2HNl1yKYDqVqN8DlAhJttbbSwEDb3rREOIFfnqcOLS79JAo7IxPVXtYUfWZsePO88c9EC
	 ou7vXXRKEpylTQBey0UuHP8UmtxOzxr/E4pcheKf60DUMRzcL/ORveC6IKCqWRXBfAbhJ
	 oL91nn27968NFz3k9Yfd4VaP//GhZUHq0hs8D1Yuru1f07A40+/NUdByKkDS9GMytNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C39A606A335
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 17:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C39A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso111544f8f.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317852; x=1796922652; darn=vger.kernel.org;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=Sirl8zKAQsIYD0mt2k9Piy5it8nlC6QtWfukuqrkDcSKarUWq55usEJxb7Mj7IdOqk
         MgA+gO14/aMMm8LtB/nybWyDJuA6rbbMB9/MqJ0Qsy/zd00yPx28f1Y5ICsvH/27oRm7
         YFEzeEAazAiu0H19JAWi1CDrnzP6T1Rt+GkOwKl5GD0//S8ULLuVfd/jo6qqgkMQrLWt
         rJrDI4RWAnvQQw75e6JpIYgob0dETY1HTIr091gt33V+AkVqKcPwBGz9afijW3eSZPK1
         k7kYG5WczspvPWfrV6hQ40mvEb+TR7OFYBflXTW5SnGcjfhQGgQO9Qxv8dOXN7qvWk/j
         Bx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317852; x=1796922652;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=HIaHjZlS5ZzTCQ7uzBui0jTOkld8MKUxme5W2jsnULQfK8i4otJhJMCj0Qb+mKDlLU
         9d9rU4bEIjuw5KSsTE/HltF2ZxtHTtpZ1NSRRoWM9RuO9i29bAGb0PFu0S53e2/mhUkX
         S+l+0qX5uYyJ0YXodqyVMftk4SKWjAgwdXWYRmZlwTDiPQ95lwwIJFAEIAyF33v3s+Pj
         jTwUIyukg8Zot86dEgy9iHEkal0HU1OSqNJygkVwLdmgTHbg2M4TNvJTTNmhSDL3klSt
         5TA98rwcan8TSbBFnM2I/At7Wg06XV24Y4VuGvGec6Frad5cAsm/fkO3mf6OifOjM2j3
         MlQQ==
X-Forwarded-Encrypted: i=1; AL+hErE7EBc/4gvl1FTzr5xuBqo8PdrlEIceOaSB6c/y/xv7g5WWC7KuS48tUBkohCp9v6tp1ve+MRdyU0yk@vger.kernel.org
X-Gm-Message-State: APuU4Z/HBFudQ9I2Dxth6H/g6+LEgcDt8BmIAVw27xcxEFxhVrxOZ2Tv
	2pDznoOeuw9bop8MldspeqzDZyhHXCGexwzXL0qcgcRTy5Da8KWvRBR/
X-Gm-Gg: AZFdTZcjUpMePhWXoyMgKcT+0BlDoF1rs9Fp4mxJo8kW+fH2EzE8jO1sPY7LNwP/XKP
	pe1qnxtqR9S2JCkpnYLoJqHwyGcTwedRponOJs7HHcr2fp6Ugu/9CpuEtD7CaUyPXKTLiXZoISp
	qrCdd9UzBidhKT69m8zWcZEdS9xsYB8eRDHNlVrfFzvJjiLOWa8EQaCCBSHCw6WejPBThzQjiFE
	mvajMUhLUECQycg0MteFXpSgVbeA0W6upZ07eQ5e7i2OS6V9uBZQegUeG1oyTgGp5NpchSdFUb5
	28k8VrJE+fEDtQG4Q/JmqDCpK7XlMRx/e7LdPNes2aZEFoC56/meKwCuZVhEmuIOJZ96A00gGmY
	BXgutsxUPd/2Uvg0weAwoIOfue2kKsjLd78+RoAEfntVqzjULSvunRu6/keSf78p1AMz4d58hhq
	EHNsFra5Vs5d55FFpGyvErVCiSEcYwjpHXIpYJG9ZIMam8kbQPM3jFg6TwYwqR073mlS7RPFLxO
	SArHil54Xh4oNSit9SjPcldJmXlCC1j7b1IacV67XwlZowWADl9eENGFHeFbUKjUojuo7qaEjm9
	f+9OdX2OgibPK22t5KWU4tpafPex09A=
X-Received: by 2002:a05:6000:1889:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4abab5ea3b3mr104196406f8f.8.1796317852525;
        Thu, 03 Dec 2026 09:10:52 -0800 (PST)
Received: from [127.0.1.1] ([165.50.86.148])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm226803f8f.55.2026.12.03.09.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Date: Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: Daniel Carter <yass27106@gmail.com>
To: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 yass27106@gmail.com
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: add device tree for Asus
 Vivobook 16 X1607QA
In-Reply-To: <2920a713778046808ee4a8c2b12002f2@gmail.com>
References: <45f11591823b4395aa19dd3a3ee6dc90@gmail.com>
 <954a5e65e7424694ba29836fba08c802@gmail.com>
 <6fc5be59b56e42728e33595d5415441f@gmail.com>
 <2920a713778046808ee4a8c2b12002f2@gmail.com>
Message-ID: <1c52fb1d3f6b43babd0432e44fbc18d3@gmail.com>

SGkgS3J6eXN6dG9mLCBoaSBhbGwsCgpBIHNob3J0IHVwZGF0ZSByYXRoZXIgdGhhbiBhIGJhcmUg
cGluZywgYmVjYXVzZSBpdCBhbnN3ZXJzIHRoZSBwYW5lbApxdWVzdGlvbiBJIGxlZnQgb3BlbiBp
biBteSBwcmV2aW91cyBtZXNzYWdlLgoKVGhlIHBhbmVsIHVzZWQgaW4gdGhpcyBjaGFzc2lzIGlz
IG5vdyBpZGVudGlmaWVkOiBhbm90aGVyIFgxNjA3UUEgb3duZXIKcmVwb3J0ZWQgQk9FIHByb2R1
Y3QgY29kZSAweDBjMTQgKE5FMTYwV1VNLU40MSksIDE5MjB4MTIwMCBhdCA2MCBIeiwgd2hpY2gK
bWF0Y2hlcyB0aGUgcGFuZWwgbGlzdGVkIGZvciB0aGlzIG1vZGVsLiBUaGF0IHBhbmVsIGlzIG5v
dCBkZXNjcmliZWQgaW4KcGFuZWwtZWRwIHlldCwgc28gMi8zIGtlZXBzIHRoZSBkaXNwbGF5IG5v
ZGUgaW5oZXJpdGVkIGZyb20gdGhlIHNoYXJlZApWaXZvYm9vayBTIDE1IGR0c2ksIHdoaWNoIGlz
IHRoZSBjb25maWd1cmF0aW9uIGtub3duIHRvIHdvcmsgb24gdGhpcwptYWNoaW5lLCBhbmQgdGhl
IGV4YWN0IHBhbmVsIGRlc2NyaXB0aW9uIGNhbiBmb2xsb3cgYXMgYSBzbWFsbCBzZXBhcmF0ZQpw
YXRjaCBvbmNlIHRoZSBib2FyZCBpcyBpbi4KCk5vdGhpbmcgZWxzZSBjaGFuZ2VkIGluIHRoZSBz
ZXJpZXM6IDEvMyBoYXMgeW91ciBBY2tlZC1ieSwgMy8zIGhhcyBTcmluaSdzClJldmlld2VkLWJ5
LCBhbmQgMi8zIGlzIHRoZSBvbmx5IHBhdGNoIHN0aWxsIGF3YWl0aW5nIHJldmlldy4KCklmIHRo
ZXJlIGlzIGFueXRoaW5nIHlvdSB3b3VsZCBsaWtlIGNoYW5nZWQgaW4gMi8zLCBJIHdpbGwgc2Vu
ZCBhIG5ldwp2ZXJzaW9uIHJpZ2h0IGF3YXk7IG90aGVyd2lzZSBJIHdpbGwgbGVhdmUgaXQgd2l0
aCB5b3UuCgpCZXN0IHJlZ2FyZHMsCkRhbmllbCBDYXJ0ZXIK
