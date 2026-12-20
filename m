Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783777;
	b=mFPc8fjzAgSby5GkSNynk3cUu9aDvTudlAIF4BwD1qQ+mEQ+grj4itmNPu9x4nSWj4ph
	 iaN3/8dByQmpNIdqO32NAa9C4dn/iK1JW3pxqCVT8Yn7+eYHWnNhkmOzrSK7+3wOGx4nK
	 w70XD4RZVuBrXxDyHgMHuQSdfQy0YCh9159C6OwByL234mgosYQbLV9WD9X5wkhNJ4B0b
	 hb0Eh4BVBowE3hrtnTjcFFnssO+4xnyVbmJSGW62mxqCkSvtLF3UWqR20xpD1SvgWTB7R
	 +tNuL3RT6zw0UPU6I7MM1bFBt6guxCQDOyepqeZWg8EzkT0M5u9BO0TnHwDfjoX+tPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
	b=LQAOtGfbey0DEug2hBIiJMm8mXD2qEBaG3ZHYqivxkJ0cuirdJqvhMBjsR5jsg3CaLWU
	 wkGvuQyna31O7WQf3D9ODhsGs4XFbocb85qOrV4YNZC9Q2ux/pKNQOxQ8vkozBgv0YWqY
	 QnCo+kwVMnxR8eGVUyCrc/OKPd5lSkWWPmC7cW4TaDbml6+OqFyXTEXTREdA4hnRVHUps
	 4E6JmtxmKiZnUmBN0Is9QVUI1aGQiOFwmHo58+Rldng7aBS5bg0wsIMMF++DY+EQ3qc9S
	 3Ieljxmy2TU+LicgXfn/XCnkY+Zk4s8kQFFgqN+C9AvAdhyF7QdQ7z5TlvYmRhZ+cQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nTZY/U2i";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22F9606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTZY/U2i
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so1639225e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783775; x=1798388575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=nTZY/U2isoSXY2pPBe79APcmT8GFDeIbHgDaaFLRRr0DASH0CfIZ5chK6swU12FP6J
         LxVmnBg9GvaJtCzZprl1AavyCGOaFhC1S7I3u9EaUVUjME1F5wqgsUFWHayMa+twFMxS
         DPShpONLVD+tQUpTMBiSmpYOkT4zqKow4tkwEyH9+/5K6hcAtnFO7VLNs5NiJf+31rci
         MBRmWKEHfJi2JfkVNnDKTmhkAE32Ltc/JWK1LJvQYGbI51mLWJ9MjeWADVE0AlZgMqOO
         RxNUBnB9bB/x1mAz2PMXRYFxv8pjflcW++tnyrJNwFYBaq28akYMuizwqg+lopj08KX4
         Qa/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783775; x=1798388575;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=aWMxiSYc6gFXmt4lqkLoQM7mh/XWH2+4Vr5yWkAb9iAyvvHYENWLL7ntuBIBdBpDlB
         vJGSKP76NzsQ5XWOnzHqSNnyDYzIoQUFEM9FtoGLPevMDFWZzclSS+uMYFtxXn4h4zGD
         vrOS7Gr0Haq8dRBL9BLxI3jEBPaAxcVncYcE0tHy+oppxIPWdVWR7/YzPCYuMKSq4qhc
         LrP3HQQC8axD6xjvnF0SwsLC0PwvWOa7Fioi95wXdW85RNBZjlGSSdOOCq4ma30oGp8G
         COOn8aybF6sdR9mcm+kaboYuGUSq2NyRGyKLQU3MaeGc9gGj62AoXulX4YaE2xyu7yQw
         Yj/g==
X-Forwarded-Encrypted: i=1; AL+hErGZOg/emeaP7GK3gg2xMRZIrZBo+yOwlQwzFyhe0c3eq8sRS7O9AoEjMjIcOwfC4GfbH/QoOaShqKXS@vger.kernel.org
X-Gm-Message-State: AB4q+uEDjyLJPTR0a5oxoBWo5WajH4kKw6c9p6eEQAsb1EtAkWt3BWAG
	9AIMoPrX8zqyDEniJYJnfFRzyNZWMB+c8fgCDVtijtszgopbJtxg528c
X-Gm-Gg: AZFdTZc/KmWbDLZIU//aBtuv4fPEESJ0/dEra+KwcE+Y78dSIUPkSQpZy/sNKNAc2wa
	Wq284gGxVDlz1cxB77fbmtVbYI4yo3jn79gjIqAqUAiQ1iwOqQYMKNzzitEy+YsBvnPaqvNjBQX
	oIMUXBbCVeZe6is1CY9D0hv+fbAvQ1EUMxYGybugTHc5I762QKxmcgmfOSI02FYOBnkY/pW4oBH
	lldWFCGB1R74wX5NkMaSnqpYB+DBawSp31reUzmx1RR6VRDpvBAuIn5mxcTGoc+30jPxqdSRqE3
	zUu2LV9JgLYkqa109sYoBw2dJWTcBGPkYK9ujBF1LzQK48+CqHGpYOoAqKMLKUl/6LH/62CqZSJ
	KUrGYHV784yUvg1nAOjyPg8wJKougAK7Ib7qMy8yI2MlrCKFIe2OnWpSI2eqVFbHXeIOlf25lCj
	R/mikca2ORfCfvJxuZQz3NckV9yI0QyxBRqWuMfXzi5m83hT0+kQFHoQ1WwjSbutJMGet/Ew5bK
	3qi5gkmb6/sXQowrXkeXjLNmx6ahBqY+ts0t9rsoa4FC0FsSItnjZXeYtBYo/ijJVHsEcyKhmyZ
	enwd03BqScLLf37mkcYgX73jvnKTUSDWbQgy5odWAUmfFO1GhpXpEP0B02i6JIg7XkPFcdlvFAH
	LZWDLGBTb1fiG0QnT+BFqBvZPAHTpaZ+dWoM=
X-Received: by 2002:a05:600c:83ce:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bdb2482114mr70752355e9.0.1797783775055;
        Sun, 20 Dec 2026 08:22:55 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm65961625e9.1.2026.12.20.08.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:22:53 -0800 (PST)
Message-ID: <6d756165-4d7a-4878-8be8-29d1b02fee0a@gmail.com>
Date: Sun, 20 Dec 2026 18:22:51 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Language: en-US
In-Reply-To: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sorry, this one was meant for the interconnect series and went to the
wrong thread. Please ignore it; my reply above is the one for rpmhpd.
