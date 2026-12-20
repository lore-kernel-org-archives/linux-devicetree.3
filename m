Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783658;
	b=HupGhnMHgL/ShUEETpfhi7DHpxrEs2Hmg1KZWm+y648B7qUuX1cYCr7bfBfdilsooRNy
	 5PhOtRZSS8mHUI/zDx1lbEQ9lzQOsvPHpbbfueVuavt7Hr4e9MggZHRnCdyO86XJ2ocvh
	 Z27UaXc/TI48BIGbgjhGj5XWkW3ANH9FsXLOUIUrSdZfHWZVJRIro0fVjevsnixGWs345
	 Xgz44dY10ILFiCT9ZtsctQWBEx4nXY2QxiQRF7NdqkwJTd0rHRCqsZCe+PKo7jspxx3Wi
	 QKVnLnjcwP+voM+JhLlh+yhdauVC9igFP0gpGIho/IeXkQXWKVuHZG0XDBTEslA9I7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
	b=lZ5q7xWpyR9QR9Ieau9M2DpY+tf2qMUDrk8wyB7H8QvCt0q7OkmIB1/9LHcUqvS2NFmL
	 lKDzd6lND94cKHa3qVOVFqci3yzsCxq2CjBfQxHz5k8qr2VsgoLPxZ6UH8AbIExBZgBXC
	 0DI22/YphCABWuhRXk0NJ9iuV/q5Yd9K+Q4CE1pFQ2ZMwQriGlYeA21RGe/R1I37NisCm
	 7XuiqMxS7/ggSkpBUsfYDJ+7D5rdGuOvQ5DuJYgt0dlyhLz1VKlAjA1/FNVbBDVM2wxm4
	 NDjDXUEMocJJGbRdNbrrkWYjIbQ7LW+Fefw9Utsgn/Yb6OiirxxsiP10F4Q2mCTZRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254D4606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso1410395e9.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783656; x=1798388456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=S6GiQ8UvFSjUnQ5Mcxnu3YUe0/oYgVh5D3jDdmYaGhr8T9TKP4iZqMa0+ACjkOzaqz
         2gfeOJc+8r1T7JaRIgwT/QogIP3Sae8PTYJ7gRL3fBnOjpiybK4PxrFd2o4aQG1lo2oD
         jDAZy7ChR1WwY+ABhN5WnHZ90SjAKeTCj3c3q/MTBKHKRw/YMTZGfeQDqTHJUO04dudg
         ebHFqgVHB3xuunQZm1sBBY9MZeuvWgC7zFA/G29rS3yVcKH1XCrDxPbCsZ0pNjZLwR1g
         15Md3WmCFZ2RKPqzEPHAeWcWA3Mi2/yAn9q5vEsU5WwHjuZy4oJQf7JSH0yZftzooPJT
         cWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783656; x=1798388456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=kEuE7Rmgjqfy+Qz64+UO3Xs2dYIyjSGq4RzLt/8w2PFaJF33CzJV/CykYkD9eiTs4A
         ZCMzoCH+pGS0PkZSEWyCzAcHjVaZ7GNvtWdqUWiLHgc2x4EKqll2E+8KGe3L/3ZwFG3r
         VkE8l81MKL7ORNDYUupKs/OS//ZBnCjlskmJPc3g25rUJUM2LHZugHsCh375gk1CvOjd
         iqJhOA3jXS+rEq1BfCJy5YcF86oMWfDvaRWhuEEwyRExZfLHsQw/6KmAp/ZEgAlJMFL/
         NYPNfqnrxas4C3VMi1HX73wnh2zVX0QfsH4CJzbaOZB7XjgeER1EVkwgKmXqwBmZoWh+
         fU0A==
X-Forwarded-Encrypted: i=1; AL+hErFU83jHntBEi0TLmqzGyISI/YI2SzatA3Ttj40OdMnV57P/zKVPfQT2kQOYf+PJmRxcRjnubwEqViN2@vger.kernel.org
X-Gm-Message-State: AB4q+uHEk7MU+mLsL9NmQJPdfmJO+xIA7Y5X8YZiLoH/kByW2abfn7NE
	tsB+pqVptsXIPBPTj0txvMJ5nTZXQ6r+wt/HffTIsCAzEXi3dMftkmjm
X-Gm-Gg: AZFdTZdDIfeRP8ZJGoc6D01hoZDZZM9c+eBq5Gz0QHZuGD77IU02Zdw3yMurdO2aOJD
	6GRg67HNGYvRIVcP0CA0gVSqYeOY5QEypqD48zS+F194Yk9otnsHSUjlHcENwCIXWSsuMDxDqPp
	F3/ElozR48Enl+ybPGHR+TSGsckRozfxFks6F0K89B2e7HPybFRXaPmWOBJG8/SyW/t8lHUuOUZ
	gfhelPHbJq3aVYD+htbM6FNL69zfvB3Nq4tIXEhOVKvEkutA+RyAn9GAuW7h33xqukGUUXMU+UA
	3+durmr4QcjaQcu0u4vs/Lqs+LnnkgLxalok6eRIH5mUQ19Z26u3uZR7ZQHSj1GTisnmDsIXM/H
	mHTLCqlxUTn70+/BaB3RLffuPfrde9WBNkW0i6Gd6R808cklNLVhZsSbbMRgiEMR6Nbgx86gCnk
	O2sE3pJJ2RIDv0PLOpNqs+6DYPYcxn5YNgsLRnw5/kTPIAQQFPlbUNmS/Qfl92SaEijjPvgq5qp
	eBN53e2n6vVswEk83e/B1iH9dU5K2x244cJ9kaiES1rQRnXNha/nAWkNWNsHJzYhNtq/fVzHSfH
	pzyc7j96EqzKM9RLdpyRgyAJdopSkf1c324kNujdKcb5VAuXtEU1gCk2BnxaGKOJQO1GOxBZsyW
	pMQOHICrRZPP8gzX6aPlc74wP7xot1XImyMM=
X-Received: by 2002:a05:600c:a01:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdb24829ffmr79206115e9.0.1797783656579;
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm129622775e9.3.2026.12.20.08.20.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Message-ID: <cfc6a50b-a906-4681-a1ff-cc019b08c7ff@gmail.com>
Date: Sun, 20 Dec 2026 18:20:54 +0200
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
Subject: Re: [PATCH v2 0/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS and suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
