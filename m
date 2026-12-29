Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563628;
	b=GX8KwH5eSzhdkLxIgA2Lld0qCmWz+yb57++3kFnrIO2yisilaywLqj371W7oYO9yZKik
	 peHGSE0HOFXVzP9YXBA9eG3MO7ZY0LFphU3dZ8Ds0lA5R3txZLW/W867e37PnizzsBJ7b
	 K+xBeIPmna31Vghu1yRHayLTVFxj5abSUzP7TjCcGDRC3CcZkbgTPbXE/LmhNykfmUjES
	 g9wUcDWKymYlXBSN1+uzUoImvO8n/vsaAjrislNv9FGO8Cmgypjl0siUPPk15V5TuoYHf
	 zCXuxulE1EMcN07lZ5SWebnc1818WpKpnohJnPVteV8GbEJNrQeReGxFxmUw7qYAIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
	b=fshIk44NdrQI22ToaaXsJrhIeLXuiA8a/LuvrVht+gnjoUxheg8elmAsMK4OFnWuHg8c
	 ejXI3gHllDTiaCu7X8hoMeJni1eXfQCAdq74K6NisSLL6EflxY3QrrhNpDczwNpg4koDg
	 52PT18HBhOmHCSdhIj3pHguX+fSjF83BffXsn9MlbXKPotzq+b6Q/osyMA9nbpbhbP8nu
	 HAx4/mmwcMvkff0v7mRwIHxL8KOhL3iHfG+5seo67jePgTMk9DnKSj+D0Q6QxnaL2K8M4
	 Vsah4fihT0icPslgJgZB72bJ+uHQsuSuVKzC9PXE2SzLXDHyVovr1wBc0G73kN5URVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB082606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB082606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so58097245e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563626; x=1799168426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=B5XHrPrEtAncGwM4CPxhw7Ap2zB5groxd2Vjt4QalO1iIuBs0UugIhHOD6fjCc+ZVJ
         Ai/ZevtFBTLmK5RJc2Ly3CLufoJfvkyTJiXPgc8vhkn6eqC8mzEjy8EEZQdBcWMUYUwH
         kj4gYrCVi83nIpE5hyp4MofE5jaheOCfxBrQqE9d9pRzMpC5ZGtzU4pK7WzMTHlZ80AI
         VznCvdr8Kx+4BrXDGlrw+e8AKA+h9h3roukCYj4pUPnutoBH/RWRXB38KK6tvawBkS4C
         M3gbPqZsWL701gPKwqVjV1boQkaoEII5Oz86+WfzAPPjG1iNkbPi4jI+j8KHbyDCOdwk
         IF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563626; x=1799168426;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=NtucnEmmX9Ft/uY5UNE0Do5Ypzbizw/h+m5bcwcCoWfw1hkIdIyX+tTBr7tqX+hey2
         yTH1JZ4DTuri/gzmZo/cWxcRUPEMysbNYnMJO3kfhd8h03FcU1aggjVGuAXL/fXNZguy
         hIBcjveqT2tJ+oopulL4Usu/bDgnNDXe4aFUBCVDvx6ci5DV9bC922tgw1z9M51b21Vk
         4To2lz5xglPq6TtgKJTRg4+0px0TDhREpVPt3CT5xvVt7bvXe3IJYwsfc2qTBORXVObI
         CHiCOij6ggQz3ovNDrMMjhESsl4fhdnuo8/B6NH7VjG+jXDHLNxEMLsJiqcbq2FSgHy3
         TRGQ==
X-Forwarded-Encrypted: i=1; AL+hErF/uiAGnzAQSdZTWzE6IyiuydMNWXw5y0S7VNJcQom0IlL8FYSAjRt6xKwlF0Xcdhlx9CxD8vbgrBsB@vger.kernel.org
X-Gm-Message-State: AB4q+uEvh1gs9nmdmZY8q5B1m1VRHI1gHqC4JkU6Jk+P/sYWujzJkmML
	YwmtETyTu6dIi/61tZeIBUJx8ltTBKgmR3wONwXdeis0JYCYAMQj6TzO
X-Gm-Gg: AZFdTZeLd6p1oie78h/u8qzfZl4qEb54xmw/2fykuNeO0Ox4s0XNVkrXo9e+ka4bXOR
	uUPVyag4tHTo5ekn2+diadwYX9yWanTWYw5C30NvPHJaueAuS2zf2uou1KTHoYbvlG5vvQ+Q0bF
	KMPZFSkQHm0qImaav/OHhDFbxPfqLx4cc+HYJk9TUZ94n3/+xl52HuzvJud0hXCGPvAjjRY2RPx
	qPbatbg4YcifTyEsbCuHHXdMNpETIvNsidoZSZUBa9uflQJLZPx4B22+uDatBktP2/vky/Rxabj
	KgiJom+W1xT2cy0jqQ+Wo+onknUcGjU8wy3Rk01tWC2rT8U0xT0UQMzMMDGjtxhURXmp6+BghVm
	Fd/vkfPf8fIbNWZKbvufG5vG1f8FBnKV/8HLL7T5P7L73Tr+rOswQi5aw01CWwXM+LARtOU++1Y
	gC4JrjueVKT/RPV78JiHKkyoCtDE+CEC2EleSysCtj8Dm27h8OAOyW9P/3+5kfzILLiFm10kCFn
	J5LyBIbcPplRcVzOZEcrPVxSm/WyYdHONdarZgNDCGIS52HQngp8KZFfWihZPoVXfxvOu1DD+Yg
	IbUQ3IoSDc1TYjamcEw8slbRLjH7OinIvG1bY0v64PvXMv/kqWP8Q1D+fHl+09s5zj2+Dw3zjxb
	xKKY7Mvu+RHO6JNNvcXfZcbWWHLPsmcTR7a8=
X-Received: by 2002:a05:600c:524c:b0:4bf:402e:9a2d with SMTP id 5b1f17b1804b1-4bf402e9b6cmr35632685e9.33.1798563626055;
        Tue, 29 Dec 2026 09:00:26 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm400623925e9.0.2026.12.29.09.00.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:00:25 -0800 (PST)
Message-ID: <fe69a70d-a591-4eac-bcd1-1d91c7312a93@gmail.com>
Date: Tue, 29 Dec 2026 17:00:22 +0000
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
Subject: Re: [PATCH v3 4/4] leds: flash: lm3643: Describe the LED on the
 Lenovo ThinkPad X9-15 Gen 1
From: Rillian Grant <rillian.grant@gmail.com>
To: Lee Jones <lee@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261011191026.149338-1-rillian.grant@gmail.com>
 <179198409516.839288.2293417415100693160@kernel.org>
 <20261021144034.1636708-1-koreev.r@gmail.com>
 <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Language: en-US
In-Reply-To: <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ruslan,

Following up on the ipu-bridge integration you mentioned, could you 
share your branch, even if unfinished? I can test it on my X9-15 Gen 1.

One thing that might impact it: Sergey Lebedev's VD55G0 v5 series adds a 
similar DMI table for IR illuminators, so it may be a good base: 
https://lore.kernel.org/all/20261114095815.74012-1-lsa.uz@pm.me/

I'd prefer to keep per-board limits matching what the Windows driver 
uses, including the 400ms flash timeout, rather than sharing one set 
between two machines.

Do you plan to post the ipu-bridge patches yourself? Either way, I'll 
send v4 with just the binding and the LED driver minus the DMI code.

Thanks,
-- 
Rillian Grant
