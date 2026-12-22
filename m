Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953845;
	b=Dx0xE5kZi7Tfw2l1M727WM0ktKn9rM+aATI0deey1a08criJNIx/H7Zh8q8ARVsukbVL
	 goDfX5wOaGjD9jb275iMMx1rBE4UHsz++IZEwxoZmnrheg9xmvDolmAG8T2JFx6QumnUf
	 ZvIWueL/OXIch9xp1RnpVvUgMpq50cMNxim7/9R0vEWvQrClWwS1ZHjhY3hfQIF/NsaWt
	 yf16rkMftyyxUmMWPRZ4osB8GcOqIhSdTf5yPM8wuMapg81FSkAteyaIiEKrh/XM/UEVN
	 6YMQZvQi/3JRnsiDS636KHpUbaFeOoko76RVj+iaC9OSFS4rdNINo+S9VRlEpj2mSdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
	b=n8bKHhZAnAVkFR/dO8WDxd5n4Ico1PLAszv25CpjyFoT35QHtPYFpyyUPpw+aSa8BtBD
	 9J3PC4fEXSvqNauC1u/oLXdyXla/FsT/vQgzPSdasOu2K9NSSFwpAdv6WJePU68bOCz5L
	 CqX1lX8DPQ8AJyXIus/2jtViWty4SfvhRyPwTPTYyMe9DldSb8ir5sYvpBHXm0YVNFRn/
	 CZYfJqPmcghHPp/cF3y4a32DNMR5/eN7uI1B1ZGIZAhuG3sTTxv7Ch/LSuIWQKjkjwAdi
	 9EBbLtyuqpGijxwSMnEPkCdoib/kpRp0Y7SEJT9QbuyhPpoDwkZiHYxvD3j7MGjetQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A3F606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A3F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso6959125e9.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953843; x=1798558643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=J+I4AAFhyARe1PlaIkb3332WcOPaL/riZ2SpC4dXMSsH4YmKBdDnred3FYhyu6m3BI
         5uce1iPtjzOLfg4ODWrR1vsNMJuwzvcKdpzQ70+sGa1aCom5D2n5fSeKZPNX05VzSdUA
         ayIoIIqhuu2rkUz75GUUTNFWfO5SCXQpgS1owdfFqOa+KxIgp+0rvcxkDraB3WlRY+9S
         IdZhXFhhhx0q4zJ3HVSsvC6D0iEZrfriMbfzNvPMddThcmcx3WmRkY8jHB9YKOJ7bXrQ
         eWWr0vj5YlB+5PuskxdkOrngkTTYaWbFPM4QvtZuxCvajZ0NMZ8TYsChsV2dFCyhe1QE
         cDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953843; x=1798558643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=PgRzOYxPuRCxrR2JQrEhDC9/9qVGxwp28KzfIzOhb1eijp0BgF0/yn7r3Uez5BbOEn
         99IE1LKrzvYJg0WvYQCffWNAM7X5kOS9B2/jT4AyG5wXuo0KtCNkpnfS/IZVFsGfCamc
         zmKgra7TBsSWokKGiyFdTKOXcZK7mCypZaq9E6wBF6osgMAQPBh1ZNdhOIYQ6i2cND/h
         y5mJhxzXtTsNrPagzODegCPF61Ao4gGSzA3WGfHOQSzWgD8+rr4ZoTyMIfM9aHaZ+5Ij
         oTDGJHKChsMcf0Se7SnQ7hgFLRZjXYEB9oZFmVNdJMxJHKSXgECiP9v68p1FwuQrvdze
         WKbA==
X-Forwarded-Encrypted: i=1; AL+hErHxcLOtz9NLCyK0ZVyryuwyZe+zVhbDjjIElYgAX40vZMXC7KDdoprjfGr9Sj94JgmIeE2DENpwnf1e@vger.kernel.org
X-Gm-Message-State: AB4q+uHVpn922QXmEoOaGlVeB15qEUNCuc/MRWG5lWN4JjDZGe/l5WDx
	D62++xVLroBAKQ5ZYNs/6YB/GiRRbgZoEG+/HXRcXhsp7JWCOvcoZUS7
X-Gm-Gg: AZFdTZcDvu25F4MnAPgRyICyohx/jgcOZ8oFphHRnKMXr6PFCXLxHhZd0r1B2Y2VcQX
	GjZjSTWXx4YyGqia122hy8eTQtsjSw7MNHx0uyFqhchXon15RFr36mqau2HsgdhbyrwR7XTyW/C
	1cBqfbNA6nKQHfkfvD1N5jumwdnABv168lou9skjGXsLKlGVkudYeS44oFYG8iZEn1RIT1qC9G7
	LK90GzvNKVQ45IkFWeiv/OIl6H47x3phkB65cf2j3rfITA/B7QOl7LyLFAQnfYlWhIPAqHUcqe2
	Q0xsvTe2O09uT/nLUI5Y/BBqT4Q0vHzv89cr9x5vp+VBFfKxB89lcqIv7Osnv0RBRy9NesbQDzk
	Ryx/yqQBf3c4kLv86tlw1XuTH64s9rUCeBfLSFatWCzJmtAkThTe7ETc8jX5U0UU/9FfgGG24kv
	svXhBLJCJEqefc9hqlG/6R1ff38xypvfqnhyBpPD2FwsyQQVwkhDoTefOMhKp3aedYyhuwd7f2+
	lf1d/KXbNie6fqQQeUmyTiaUAfpTsTw0wO50vVoHrcJSLh6F3CQx5sqsydQlsOOaK6vqc1dj+nt
	CiTAD9u1/T7HuEq+3B5UClkLO3WwSLDFgSlUv8VcNZn1fDikS+ehlJ2sahfmsUQK2VlrHldk2Pr
	AfOq/5QF5dIm6hhkJSIul2qXH+wNnVkuvsrQHgT9jxmxM3vtP6V5bt+O0qzjYECm1TQ==
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr44738985e9.31.1797953842965;
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Date: Tue, 22 Dec 2026 16:37:07 +0100
Message-ID: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v3:
- Add dependency for clock and operating-point
- Address problem from sashiko
- Better handle probe order
- Make devfreq optional to support old implementation

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  30 +++++
 drivers/net/ethernet/airoha/airoha_npu.c      | 116 ++++++++++++++++++
 2 files changed, 146 insertions(+)

-- 
2.55.0

