Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305097;
	b=3ekEDmFhey+7om0Gal5rmsW+8MIHjmvg3ThMvlul58Nyrk9xOaqmODE4/iTfGMl+9a5D
	 Vd5D0pEq0zANQ9qBHqm2fM2LArK9sawWNLNEg3TnjNTMMENUQoqfQ95jvLm4es4kgbcOG
	 KdmU5jnemCZEHvB961qTN140D2TRi6/n57v8OFAWjXfXqGG3VH4b7mqz6giA6tz0CNQu0
	 OGtJ/HtD65gqz9LXYePW9BYrzsx7jRDHZhCIyvpIWdao6THNYdiTTDqoixOFVRMr8SkEm
	 Idkr3qBKTp42t3m5cxh0tzHEAJAZiDn3aD3AVY7NiWUdRpO+tGTt1P0LioWCB+G5e5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
	b=fV6kZ5WwhXwLcreJgr0PEUCR8dFLyZIZGFDBx5iGm+va4fk0cDOWiaW4HLw1e7A/Qw5a
	 lnvHLcbX+985FPvFZfmkPfCHXdPkK+fJ7pSD2RB8+zoNg+VriCXUlkBjXSps4Q55gDUy3
	 0lXMh2K9nY3o4++k3m4Sa2/FE+HocP4s1hCVBi5EBefsovq5BgMJJvcHVxSSRv3TPbqfj
	 4xJ0yOwvgDZ0Qcrf7kBCBlINDH69/5J3wHHqf0DN4Pk6rlZzGl2iHWuhpJsc2TFg7RfyP
	 Zi8J8zYuHxr+QBSn41KVx08rut5XI42dBr+6mWNFZ5ZkZJRbpJ1REZfZwVgGtPjEg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAD6606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CAD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so118378385e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=zlv0N4OGQE5qeRAFJOq3M1aV3f4y1H1JfPIbijUVHiBiuWluPDHd9pHqNGwK2Jn+Z+
         GeWmYcyoGXy9kErwxKA6KqVOx8neyx8vyhw+nniA3TmGUreyWvHzn5wQlS1LSF8S3q8h
         ssm88LU2EchDnIMPZaoPe7WJouPsqwaTSlwAYy020W/nrf18JaKu9I07XjmF0cBjOW1d
         l//AqLvaj4Dbmq5QtJ73TJI0+XA4cLTkv6WfYU+c2XHfEAssJlb4kNE9Kn8+iy0KhCcb
         4wDYV03Z2QMILch1Pga97zxi436zhwYTZAfyFaypMSS9Hn9+9x+4FbVOO5re/4QyQOj8
         U2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305095; x=1796909895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=2x4TTLiAipY8bgXibtDcG2ZoN5yu/oHunnGPOz9Xq6zwL8wFnEupc0/rrYGqIh7c1w
         2kBvfv+U5XPgzdhvVU0mKSKCYYLTdLzw50vQP+JtvuFFWqJkBNxjBIlWd9RVKNB2g8PI
         1wFpyWh9AHz4tecHeq+YwnXMO4hvBhD1l564H39Rn6m2ftzNBiobbFl7xxuig90VwwgT
         usU6arFakgxUEZDY34MHQBL5mxTAH3NwTVf0Oj/BHgoQAF51cEhGI78hWVunAqPJrUQR
         PvUyLrkEMdfjGAvtyRBQ1BahoLLTchqkoA67/T8NwET1H+/hsEsPv5f2e4/UVVprRoeH
         +pbA==
X-Gm-Message-State: APuU4Z/eEAr80ntZ1GknXiEk0ZTxHUdEQlvdcq+WtE/cD7EmQKWjJy0z
	xK6z+PIdDiPrjBSj0RORjatOR9TjU07DuV9lNXqCbR9zZYYPzIP4HHY2
X-Gm-Gg: AZFdTZcclNsGTpfuLIB9Apb2LAljjVpiYyccSVn8Iq407YjAUqyAzOa0a8pKXFQyL6J
	N7UpNOkhYclQcFB/K2rhpXYyjFmPmNK7PP1vG5t28zGx/FkqbtKBJYTgva/EqeZYINp5HmvhiA/
	uxnacoiOmmOtj2DkQkaNw4GKE+gAdgnRC19QLNXsNBk+hrXgGL59WGd4tYT1flljnGad5Jdzql3
	JMX85nB6PqHykudvorNqIuTXMmDMElFuX3xrXZ12xgzU9j9w3DhIojd9Mn6uQgWKwJLtcMEA1Vh
	qX8TSzzXiOg2v1gOBHw7Hr9rRsG7AS/26PSBzVCm46KaUIKaTR8Ty9QYt+1fLc0wiuZc7lMdQhS
	7iHYN7gl8ashxVn1MTCnA1Yvruz3GmTnY/txzzlm1XdLsTtEgbNUVAU0YZWQ677wl2/45EVXqQn
	MbUzismrX05qgtb/40IaN5ckri04iYoVrWfC5hNs5esPZb0/M/7/QjufOO+nOjGfajf0R/T/GbO
	pCTbjx1YE0R8BSI7s7o082f97N6gy9mpx8NtUbV6Jntptq/6nruo0oG6EnZ3sgPKngxn5apqrIw
	X4S0A39nSTg9w50OmYKp8fd1JskbcvlfRYQrxYRbRSlIViFL8no/797GMwSm1zy8PzJDyORXarW
	k/XZ/OIMJKKJbWV4LhhuQJk0=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318;
        Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu. [89.148.88.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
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

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
