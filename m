Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069513;
	b=aPQzu0GAKuvnbiMyGGdHzuV8/RE7/SArOyl3Hk+gQFa1N2DIwReQ+9JIZTToc5+AglnS
	 SbOi/zhbZlMAAfhtXqmKFSigGB2du1CM7rnue67YhG1qqnTMi1hQTQyWyE6LACl+MAvO5
	 qFtJGEnqQWDuZm1/JW06H9TQ9jJ6qo45+IngdFaiBdSu5qmFSlwpGvhML/mfxUG4JsA+B
	 j+QKIY+IKkps/tUsvYLdTCd5BniCuUDI0+1R+I3R+dUAI3HzTf9ILAdZh6R63XhQJRhcT
	 8yTMh9iEmQy5lVoEQMn3+5tNb/eJM6KW9efkB3SXcHAW3VsygyF6+VlBMuSI2yRaA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
	b=aiDXe3/lrm4CpqmFxEZuVuMmRkkm+tsnxUCvlAHs0ioSN+rBaPHbzIeZyREdmkJ3u11Q
	 XdZ5MkWcgoKfaO/elFyM65IhEEr4YLCcXfkEULucDqfdOSK3+uS6Io0hQdhJIyBpbT1/N
	 HV9TLcpcvbDSifZEYpWqoB+AjmeyWxeIYnalPyiNnX2GORBdFDTAs4pIjQaQoQKLd3VQv
	 GfQL/he5tcCD0GAj9RZVcVAOvPNMgGYFlxWpmKcWa51PrsE2Hx4XBsk7pUjHr9+6aFIB1
	 YNyu7qxD4aK2TsppW4Z17sbEidlg03GvZ5ZLXhK6iZakmXOl74qU6qwL0Ah7Ds9jqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1f0goOv;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC4E606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC4E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1f0goOv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so89643015e9.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069511; x=1796674311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=W1f0goOv/V7AbnSOf3I/qpRAX8xCh1prfKmnuKjHZRpF35utVeloPxsuKgBnKIT2EJ
         2tJcXEYhZ5CZs2E55prEURhUByvm++TpQwb4DhnGHA8xoIn2DJrxsctvYSwAOXcZtxLC
         vClQh6zHgp3hx8F4disQQAwyE4FzGWtY8Vyb0FAam6tqjPnZffelEMf6cRYh7hz/Gdrd
         xX5XLX917kYwMHt7GqCXY9nLI6BIF1BUb+G+QG8mjMa4DWjJ7tpvT00zyalYdgx7wEEb
         83aRtaFF/nCxDX3IYrVOU+fGRIYIO38VqypW87PBpYYtUh31Xlvt9xHhzPUY8nKfGvky
         ohBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069511; x=1796674311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=KrMJJnMRZXQYQJYqkOP5vuNXfjcbl/iVoR+5jjokxKKDZUKojuisx/PUUi8hf0HfR0
         HGCV/a3qhm8ODhtNgSXplJtJ0k8zFtwHNXScDHGeRdCjcr4ZZ35fHgjq2m8jAHYbuhfp
         yixKfwh9Poj9f4m105XJ7TNJfq8BirLO/rSxKCoR+vfkSaSaHFwH1CrgQyvcW85kYTj6
         jApTSReAwEhowRNC4pF8AWXhaRGztake/d0B3yd+u7wt6vEL+D/ovKAbvFTAi5aEcMlj
         jaPMEhfYDSrNmtVrlK7HakO4h4dgCfun37eXYmXNhLG32JAVxBXn7/KpQFGgE5iDgQ34
         X1nQ==
X-Forwarded-Encrypted: i=1; AL+hErGrPVBh8iHRu7xKkpuh1sjCFc5+qDrN7YQYmfOUgJd6XM2qBr+RPE+7UGHYWVAusBvRjOAwDCLLnoee@vger.kernel.org
X-Gm-Message-State: APuU4Z+m5ZAyXy0xIPWqH29vACvoQ84hwf1Z7U9mcNIU7TPTOkEBnNfu
	WfWisgxrN3lU4Xcd7Wq7iQ9XoPVkg2ru0lvtUW/rzgDXJEa4Aa3Uns+p
X-Gm-Gg: AZFdTZeRktuiQKoOu+qdflTPiq3fcM6KdYnHSi7J8Q/fXAKQKoGOwBxtc2y06Gij4N2
	qCsHnOGWUmgF0LtBRNprRfeCrsqRprv2UBdGVEdT6JTd/ByR3ifnlUBEB+MuZG3wTucXp3p3sOA
	o7tl77RcrOVS9lt5St+tTdjbImRZWLqrs0DIr60X0WWWgfwfVA9KUFwWvbcExKEWDFtf5ECeEmX
	kENfiamu9l1tiyFJ6nsQ7StWDMUp4JVp5YPcY+tJPvcy6XD2F7j9jOgCjwLs33PXk/xgxg5iTgs
	Xm5+T/OdU+Hdb2aqslk+AfsiXQCbuf/9YBR4dpBBcEEb+55lk+S2WjvhbmGM8DDrUSIUDeqbe1E
	s3nHfLC0bJAm7V7y+a2cwTQlHDGffeMlYbSM7PITwQNpl2VYBeaqoWWDVXr2pzLMfxdjFZHaSNy
	Eiv9jryhkSQHNBLqFc7j6SvuBFy8KYpugVfMkvw0nRC6jONUUGDPeeYuaCuqUMcIoYkkw25uc9B
	8cEX//qXCiBhQb1bV61RcnuuVvX+JKx1BsBnFOcHM1qFhKt0LwaF33t1A5H84bsMMleGgFO03wI
	WXjDvfhmVUD9o9peiwEJvAnuaTWfMCcJ6mylZVgBTi98pw==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr719722375e9.13.1796069511159;
        Mon, 30 Nov 2026 12:11:51 -0800 (PST)
Received: from luca-vm.lan ([154.61.61.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67272737f8f.48.2026.11.30.12.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:11:50 -0800 (PST)
From: Luca Leonardo Scorcia <l.scorcia@gmail.com>
To: devnull+rva333.protonmail.com@kernel.org
Cc: andrew-ct.chen@mediatek.com,
	angelogioacchino.delregno@collabora.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lala.lin@mediatek.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com,
	robh@kernel.org,
	rva333@protonmail.com,
	srini@kernel.org
Subject: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Date: Mon, 30 Nov 2026 21:11:10 +0100
Message-ID: <20261130201147.439221-1-l.scorcia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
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

Hello, I am interested in this series as I have the same need to identify
the cpu variant for OPPs on MT8167A/S/D.

I have two questions:

1. Is post-processing really needed? It seems that nvmem cells can use
the bits property to retrieve only the necessary bits from the cell, e.g.:

  cpu_speed_bin: cpu-speed-bin@40 {
    reg = <0x40 0x4>;
    bits = <0 2>;
  };

To me this seems more intuitive than driver-based post-processing and
is already supported by device tree syntax. I did a quick test and it
seems to work, but I'm sure there's some step that I'm missing.

2. Am I correct in saying that at the moment there is no upstream support
for nvmem-cells references in the operating-points-v2 OPPs? How do you
plan to connect your new cpu-speedbin support to OPPs?

Thanks,
Luca
