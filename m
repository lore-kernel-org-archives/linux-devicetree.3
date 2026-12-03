Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261970;
	b=uA81bPp6lnyh3/dnX3kO9NIGr5tBwq7sLxnP6MbozaHlV6KL45hD8hcgppBBqqMxJMMJ
	 +ZBLVO9vnOFp2Imiq9xsgLeFULxh7v3jdoAy8hwPjsvNJQBFr61uo3QiJCq7K5ERD/ydo
	 n/t6ZxhMfCVui7JaRPxrGY07W/Dyk/8fe5n7Mql+VK6yIU7n6Zu7OYJ2uypZ99Kmk35rP
	 JsvNqRAS7rvk0ztoPPKTRSe1q+PKeaxktnyDZKeQBHTvUZqWv3PbY/ECSl4H8seQRrywf
	 ibtH10NxJVUJkqH/zZq5f4naOyxN7DYm1xh2osTvByZMytXnzh1fpY54R6wHhlxEuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
	b=dz6GFUmnjAJqSGOVN0+pmnrfrAAadjS4D+QSx5YXna7w/vSZwzHVYGKI7kLLx2qBVA47
	 QE6vostbYC9ykqk0HpH8UOGV5L63l1ZZMuj8M+OwHw8xuDLFaO+ZfksOjZTLcISYw+TTM
	 2h1CRuxVSfVM0Wao3n1of+RUb4EFRTNlRVtO1klF7I8Ib3QjLn56i0kIahV/qmMiw/CkO
	 4j0L2NpObJBD21QZnu9HNfrRECOwbbnr8pGmM9iU++vM5jYZR5Bpu0SMkTfZKJyGMICZI
	 SkJ6MdZsbQGySVDlsnHci20bKwhuY02jmqEmzxPotduYXkhMlTxC4jULPDqnGNdLKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTfG1wJs;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02652606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 01:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02652606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTfG1wJs
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b3f9cbafecso1773185a91.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 17:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261969; x=1796866769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
        b=UTfG1wJs94syAhDuBso8vTQqkBvhAAbUEZukRplMG3SCY5C+OxngF3gbsh7Fo4Bza3
         NlvV6KdSO084KmYTSQQv7hyGg7iZ71gqUPsdIj4dAd3vaVfqL6HsrizNRkonMITbSen4
         AKNXOEX1LC6vpDPFBuwVcHdtFoQqEC++WVgrRcc8t48keUrXpv8zxr28S2XQMVd6RlVw
         fw44WfXdkA2wNli/K7mpFA6+RanThoSuGBtaV6ZNe/nUJt4xV0DskUD1Y72NwL9NYOc1
         MCHpJeDIjxIHX/1nBGrKftHWMg93lYOY61JRXGWjszqXUxmFjHpbgwC65zLPHAuVHSdo
         Hx4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261969; x=1796866769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
        b=UQrrEUegcgY08J7xOrzoK02c4jiixcUbVKuDL6EhfDD0Gvp4noU+rP9i6cxylvIu5h
         Prkji0DezDSbKIr5zx14WmeewOrOTKWLY64qz/NBgcyoi2UdOXD8k41A2lZ6zxBcSdyi
         aZtYXcBXjAOV+GD41ttjlTYZkTzh8jNNfNBf/MpDZBsi0PVnFZI4iU5XQMppB2T6xe7l
         H/SSvZDD79scf6jxFnZa8HT4gqVbxbgvvnCu5JNhWzjBSON6a1jYQOeCU/pBtT9YBdOI
         06uHepW/HV4tw6rBaG5wZ46ZmOizyNPWbs2H+ya5E/Ob9MkCT/sYLVzboDVwdXr/RXKf
         FEig==
X-Forwarded-Encrypted: i=1; AL+hErFe6evjfsJX2uagK2vH4Jlg1H3xKW3izZ9RrH4TjsSUKTOboAp2sQBfVNZ0yf+EImfvlYPHLCEkYU7X@vger.kernel.org
X-Gm-Message-State: APuU4Z+bG1ma/NsER/nUeO5vUJB5g/VZO+3fl0yE8nyyBgpRvmpbpSd+
	9DEitbGerbMfedOTJlPNgtqPgdNFbT+lkVzawhaGsJT5kSpEUl4rRKtY
X-Gm-Gg: AZFdTZc5iCmKpipGYXaFwi6b9Nb8K0xFirbUx4RsR+0AvuideDfWweH7T1RuZ/sX1Hw
	JV12Sm9Lt4JcTjNb+zC72DMJQBuzmgHJDNBix6uXjdfvOMnFxp8ugLnRgF7jCU04+PvSWhSeA3f
	3tqFB78fjYkW2he4jzTJsYrq2sA4brPxIf55+E+Rw8fQVfwZx4rrD/XQcaMdOCPcU9lqDJBtHto
	sOQf/UOSdtZSiC3CYvJrVeWFRiaulCb4hJZQ99nelx+9wvy/lojZaTbhognc4obiPwrofHlvWyY
	C4lJXc6dRaqt1eAz4tJTaeZmjAFoMZ3EqR9ReE5DolqRL0mlDP5gevskEoOXP4nyIwMz9PUdHPX
	OSgClhd5GyGKbmxcv+g1IIXVOvDY9rYP8enH3YCXlWCGQ1GAy9fnVQoJuawyBkMEhW0w3aNRt4Q
	+/RbAK+FrOwbFF/F26q68wSfqza+XVohcNKTpSdv4T+QvGN4oQg3ksS2AQNi13RC8RRen4TKen7
	cesAabb+ptY0JC4NXkpP8HBWlJZXYuP92gM2Q8XdhmkwmzZRrZZFlMpsLeQ7I2z5KTPO+YdzoYS
	D95scELQ68FFRXJdI58FITOE7HElhPzpmdFoQzDKjXuc1y/ogHLYFg==
X-Received: by 2002:a17:90b:3b4b:b0:3a0:c1b1:45fb with SMTP id 98e67ed59e1d1-3b5cde83bedmr523518a91.0.1796261969170;
        Wed, 02 Dec 2026 17:39:29 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b09:1af0::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm1665862a91.7.2026.12.02.17.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:39:28 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: andersson@kernel.org
Cc: abelvesa@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v2 0/2] arm64: dts: qcom: Distinguish Xiaomi elish display panel variants
Date: Thu,  3 Dec 2026 09:39:22 +0800
Message-ID: <20261203013922.3925904-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179625164024.296460.14944576618373003618.b4-ty@b4>
References: <179625164024.296460.14944576618373003618.b4-ty@b4>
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

Hi Bjorn,

On Wed,  2 Dec 2026 16:47:17 -0600, Bjorn Andersson wrote:
>Applied, thanks!
>
>[1/2] dt-bindings: arm: qcom: Document Xiaomi elish panel variants
>      commit: 2f7fbbe5931b74ecea6fbd4a215b4ecd3b050435

Thanks for applying the DT binding patch.

I noticed that patch 2/2, which updates the compatible strings in the BOE
and CSOT device trees, has not been applied yet.

Since patch 1/2 removes the generic-only xiaomi,elish entry from qcom.yaml,
applying it without patch 2/2 leaves the existing Elish device trees no
longer matching the board binding.

Patch 2/2 has also received a Reviewed-by from Jianhua Lu.

Could you please pick up patch 2/2 as well, or let me know if there are any
outstanding issues with it?

Best regards,
Jianfeng
