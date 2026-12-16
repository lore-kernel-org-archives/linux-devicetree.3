Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457205;
	b=ed7yD749N82LPrO9FwMlqA5QOWMkoFLqMNhueg84xJjqm9EwtEHGbMngYPIvN0cyaTDQ
	 524XBokVF2ZS5bbaiCnoCjfjT8bZnraQsNxCDxV2B1U0HnJFjsGuLq8XIqMaK3KXDZyf3
	 pcixrv2AsTJEiEwLyzplso43qFAuATUZAwllX7cn11+9SvAij7+a2KEsWbmuX4GesJd2o
	 sf7+13xbVbJWdRyfI+pwQL4rv0MYVH/wIE4Wjk8OiVhJsc/v2H8q+VlXTFovDHgixmzv1
	 8JexbcfxAuGy5dbWbLKEPo9zsdk4gEaiEjM4oWk59rGXDxL2zz9P6SATAuWGKvGk4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
	b=VLB1ITV/o+9wspFdxaKrQalYF5chnKEuOl6lOF9KRkYKuu39zPLBLhEvWC8zCJ9ozTHG
	 BiF5gO8kXRkYaJheclQLNIGwLaFrT2NZH7yAoDXLsej9R1Zqqx2Yoh/YaS/97NSAn7+CU
	 /PZuSfn52Jwk8M7ARn9GYRRVoocZFV7C0tcQWGjV4rafQ+cI5JNXVl+cXxL2cv2GBBDD4
	 yWR0wNvAWUbW/TSCWOsJBADC/BZIC9WdJVNL9akSRl2HoCDqFJAAZBQeddgWrwDAGkxOs
	 YUApIcFA0VDkT/u0sMLawPLlVrEz5u2YYMmc+66vJZyPT0UMCZz+LfaFJTKp0VTRMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFMjZSFt;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AB3606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AB3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFMjZSFt
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so46950a12.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457203; x=1798062003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=KFMjZSFtMq6Takamqvg4yzv6QhnK2ISR1DAxv+RkRtpzSH1zIRpeSuvXh7NkFhUaKA
         jXNeUAI0jagIbks6P32Zin5TlIOZrV/DgkVFGJddBBNn3f958W3v6CFBYj90a/kbyOcR
         G0fHpjX7Q5pUWK/kyQPqOJPRaM+S97VT8/UNGszgAkUu7+8SpIMbMel3oPz8roUaZKGx
         JLGkr8K/R7Gqxy2XphC3vJZwbViDkLtEGaWOh+Z8dG/Bz8e1L4gg4U34JWMy3uWidM3U
         1Y6qBZ5TlpxnPYK/vJvFmO9/WiE+UXUV0PI4hkfjgMM1DuL3y/p2/O129FxWWZb0FjFc
         WGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457203; x=1798062003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=NY42MJYmHi7vh9acuxBYhW8vvOPuKgIAJtzwYMGaCJt2r2sxLMHAkMF5WDoqB67/Ip
         XDEIelqUnsTzgzOsig11Qk74UbPCCEczCUY0a8gQM6COM8M2qVDH0jjIo/VDE7ZqXJbX
         WqZhEVnJ3AxdmujvmzrbmsVNnHmc3s6oQjXmkqguDL3Hd7ZoFYiwg5Xi8SBBkqsQf/i4
         wNgDxw5aZLCl4BYbvcXOdkknB9rRP0bHMDpZBd3ucAiJN4oLszd0w6JnoDm+PRlCkK7+
         9KmSHQHaXK1muPrA+GBjLpTO5aYwunF9hoxCPjzQ5oL7iW1KwVWKziQD2kUQBPgyL8J2
         ziDw==
X-Forwarded-Encrypted: i=1; AL+hErGmgn52Ef348rPiNymDB+Yyd/ioywMh2Vc2hwYE4EhSuVZIqoH+NoqvnFx+XAWnBc4qTuwBgSuGDrcQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEekQ7JMUbtRmz5fd67xiXyEI22dmn69JpFH6RMuufkIqsPRgSR
	jLK/x+07RVErN4tU7Q2jDpa3Ih9mVmSe0lZK5cje7ZcQYg+CU67Cc+kz
X-Gm-Gg: AZFdTZco8VbWRjl89hGPtQrPLcGmWt2w+n0wDcDv3bJd0KPcV1Mh8/Lfz6tG4HkaQcI
	ogQxdC5jF2zde9/qYIxUXkdtdsGfnYerkJoTw1yDUbnlfj+3CQmNgxir0Azhfy9G1fboYv0XsCY
	9Q9+EE1AHFDWmgQvyT6Le9UUCkozRYuD0PSiiCyJ8MUCBdH9kOLadGwA6ZWGqtinUKUgNACDCgd
	NKQq8ts99d1PCJbx/5ZdnIUeXnvhb43lTZkICap3zNCBBoRYM6V/JVE9jgov/mbHz3ibJnGb+Rp
	fKbUenf/ARzN5ZGOuN5PSpK47RFsq4KjHwl5zwRZVahLIbrIs+ctSEF1NiemXQkNWy8GMHTPc06
	8uf8ArHMCjqyCFjfSlgOozIt7MLc9fiIAZ4/INbdfJhpwONiX9OaAczShG/5/bvMJw6Wjtou/J/
	X/EKkA5w4GNNdxiLUvbkb/ZPEiYMfwA0yFRWxeV52zTXkrMoSqdkT9tdbPcZqROEMQalO6hwq0/
	X9shdBUyIxzx7IlbDcX8PUqOLofqTQbozmaqBd3+AxfsTlVfJKlCQD6K0/Lg12imn+825gCmpnR
	RhwqninN2Hohp3Ofp+fsLb1H/qFahpVZm0mxGzKbvbBHZqaX
X-Received: by 2002:a05:6402:5c8:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c95dfc5ae4mr2506862a12.2.1797457203192;
        Wed, 16 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1500112a12.10.2026.12.16.13.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:01 +0100
Message-ID: <20261216214001.273061-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179744671951.3136.14138641871457980357@kernel.org>
References: <20261213104515.2030408-1-wafgo01@gmail.com> <20261213104515.2030408-2-wafgo01@gmail.com> <179744671951.3136.14138641871457980357@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should BCM6755 get its own SoC-specific compatible with a fallback to
> brcm,bcm47622-systemport, rather than using the BCM47622 string directly?

BCM6755 is a variant of the BCM47622 with the same block, the Broadcom
SDK builds the RT-AX56U as a 947622 board, and it uses the same
bcm47622.dtsi. I explained this in the v2 review and Conor acked the
binding with the single compatible, so I keep it as is in v5.
