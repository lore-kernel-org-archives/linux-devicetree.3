Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783440;
	b=Ek/aCwLbyCPQ/ekC5CjcZ+bUZE7PeTTfMBU7oAklek5xbl3PKjLCktV2uZYK+5IZfHr4
	 R3sqHDMVsdkowILmnSrouX4NjEClotrKSPu95XZ2pE44YGKPr7/lUNyVo8Z5lvJMQOIiE
	 ilXMJDO8dv7L6fR29fKzRfQngg5B/9ZGnFOyXiICDslR/K3IOW4KHG/CcUEATSdNKTXEl
	 VTaz+Syc21cXPDQb/N1JnwjWIcPPhQ2wKHXlcizOx7iXXMiE1fQKrB/x1ncpfFA1fJFr2
	 cEVpGCZ9HtJ+3ymdKaqCVkh+j67GvyWHJ0ZmG2+HDWIlwh6zBJsLPL6GG4mF0YOnloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
	b=wm8qYF8kMLsp8QjCUYkauZVQB9iRN2Ma9WMXC/HjodSpNdtM01soRIRYP2a9MP5jcQiW
	 gfZDBL6EBXahSclzgRjIAH2SE54vy8BBQPzKNJnHbRp8gdddorxSpGBYlhpWofdIL2UUc
	 yedRyOjWDMDY9w5kcb02iFTwqmwi2Q0ebzLXgQE2el/viUYZTHHERDVSYz6ze+gnfYth7
	 kOSGTAv8FZ8EqI8ETlLw++6spE7LdsJdSJb2zE7pGDBbvtMtRcwnBMVo4nQauoOoEe+8D
	 2VA0dG6BppTb2wjRlJXayJ1iMO3h5EOs6hiGoh7Ibf5K5FO5Z2j96xnlHEW7WQAYVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386DF606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so1633265e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783438; x=1798388238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=J1jrWHcnmahZCnKkoQqtlGxb5KEqJoQ2gtWRKQzU/yfP6pounxWstoHaf7SMpU35+P
         18sWzmC4JpMgDbJ2on++39mCp7jK2fMX9e1zBWvo0Gp7ntQRl9nt8VOsA6Rd3WTIxuDE
         iNS21owVe5AvL6w4CzZHA1+pcmGoOD+MpU0DWx3KnIARRX0/6Rvqz8hHgDa73ybAm9AK
         2SjdoZSqdtQX3hviTGeo3XOH93dq448FbZKPuKyMKMwtxhuOml5bBj5rwnTM/tTJtWve
         9ZF07s8FrEryos+/ks9whX3HZtm3QLI2gvm0dW7HabfHMTMO6XV0zH+4PPppWVg6OJsS
         RREg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783438; x=1798388238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=nWPwMeD1hten/IgChM05h2isHwp/JfpkNCCkqalstxEqeexsKdOh6tDOMRtnq9z3YL
         v1SAlFUd6jcKQJ2t13C5l6Vp5+kQixkU9DUUZEveVrryOpSQJfvMFQ6aDi8OGSc3TA7d
         BdzcbNNPj+ASmKHQsts6TWl1E1UyZIJYX1LL1Fy85+1Cq7OSTFoTfBPIF+vJo2opjTC2
         CWAT6UwxaDVRYg8m0tbS9y648n6xEp4HTeFIC95xDqCWxBaefy1z4aix2Q4eEMHktZ2v
         DHGHr8GPWDnTjDLwSX6Xm1GoTpsnduPGERED8OoLhdR8iKOgqFSlODoHA3MIcQ0VYNeZ
         xxDQ==
X-Forwarded-Encrypted: i=1; AL+hErFIgggpxKo8p1fjAN7X6QxTY3JtUWg57Llm0StM8ElpzM0UW5SfliXDfQBf/xanNbbTZzlIzDch5JzK@vger.kernel.org
X-Gm-Message-State: AB4q+uED5oBmKYlybSXVSDburDVUs0O+c0DVk4m525VtBFGYo07L2aBd
	rDCvDJcvolHxw9CkCZdWq078a0mo1eBck2USEmnTqtQQcLrH3RlNu7vz
X-Gm-Gg: AZFdTZeOXwjxntb43BjQYDerqYUlvcG5pt9TBtrVsZH3txJOdjshzfOat7l/wLWpj5z
	/tVnV5kKFCiN5wR7ZPmm09ZDtVuC9lSuomLourM0GOc7rXKO/HsVxfQ/q1rKSFy0QKkqJ7kk0Rx
	7qs/XqZVUxJRWHp9CN9edDuJ3VyKSDYa+w2f5sMcSpfxbpws01W3JwwZPcx8lbgQX1p7MGGUDwp
	cnVWUkNLMP8X4Y3xTSNsJuhPk87ln324msidUYTFE7yHaIVMS98hgp53GGCRv5bjCPclTeBioU+
	91mUFQ1oH2jy3bCHZ/aBqStKbLPLNur6+MzLYb5tniMIuqLgrHrEEHU4tI4mGZ8JcEPWpJoFbdw
	nVKt2LNYXHFpu4DDGi1wndAyJQSpyu0Y31YpLIng8Y5lA1QH1GWAvoRaGlONqec3MybBDEVe7fY
	N4rHUtU48MXH8YQ51wHqOv4Sypn0A+DbaIAdjuUfhh9nL5C/3TR8SzygiaKyLDc8G30OjpQek7T
	WiK0YJiDYiqlv7CEthB+rLYp99GzWE2ae2ec7P2CAnySxk+HY6f3jPMUzGGA9dzJEURoWTTUC4p
	8p2Uc/9UXxJbAMWl/cl2/4e6HMYzwArEW+nAwMlJmnBH3w5VcA9AG1mnvKOA5esfk6TZnNKq6aL
	pLGfxam849nCUcHgWfaZOfGNyKdLmRXK1bLk=
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr53069415e9.2.1797783437571;
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm147496475e9.13.2026.12.20.08.17.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Message-ID: <e6065176-faa9-4334-b6a7-6f81f4e7b11f@gmail.com>
Date: Sun, 20 Dec 2026 18:17:15 +0200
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
Subject: Re: [PATCH v2 0/3] remoteproc: qcom: pas: Add Camano remoteproc
 support
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with the Motorola-signed
firmware: ADSP, CDSP, MPSS and WPSS all load and report "is now up", and
the modem stops cleanly again.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
