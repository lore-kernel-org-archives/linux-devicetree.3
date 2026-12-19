Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674192;
	b=ThqeGuuWvWY8RF+tSnvow39XTBhUu3IoyzMmo90+d90UUdS779JfhQEBym2FnTGxomGL
	 YWqHW5f1GYE82nMU2CD+dOsmZuVOdbb0035Pn6T7TuyLZhIQlnd80sqsVkYj+oydnp7y0
	 +KFem7L68dBz4zxTEZPTNHplNa7TrvABbxjWS3qDGuGZZClVNrquBjfqn1TkM6akqTy+z
	 gHfhUNGkiOzEbj8IGT6B1W0++lIlZDBsRO3id+6J8CzCdCjSu6EGAwFcajD0JSztl9fnG
	 6O1CZWRr+S33715QZ4BoYacR2K6m8NSRXdAFPlR/C9PDU+LBoXLnKpvsCfo9ke++vYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
	b=Kehssa3WpiQieoHHQmGp6qoujGZB+YHpTnQXinUgdk4eAtFvAaQMrAz/MuxZnjVv9ABE
	 9ETWESFphs9FbnQWCmNcawan6L1YyKa3/EsyH0hEQarnhlwRIB3dlcByDIrmsIBwzuf/u
	 Q8wt/zz7zwmzgCQZW6TkohwXu2LMw/e3Qox1BtkpwAUdFJTcWPwW0vb3ClkuvQOQe92LZ
	 zjqm3r4fVRuz9F6RqiNIG2a7p7bpwNjVOXJ4ecbvhxnb4CfDs7ExEMyeRKHemlsoVIIkF
	 x8TRFWctAevIaHdnv8Rs7q44/GbGQpqI1X0op4iLl+vt49y4tIR7u6xAIrsGwjChmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F08606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso15361425ad.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674191; x=1798278991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=mkBjHcECqMKfZUvRIWfUujuorX9F0qGnx60jzpZm6oyFwajtKHB9l3j3vwybO0yxSh
         9/5b8ADm5YP+/6fgzSWO0RyQr1Lma1Cl5/zCgmtsXmz6PNi43KV9KXp/uUKoEZoHyKI6
         crYMqW/ffuIplFePTdjoaSgLgL9HsnylXCBHpH8zbELxxlqnY2rAzQSVUrpl6tjb9233
         9sNR8ZkarmgJbXwZOpF+rRXA0frdBaefXtFA84ml17Yeb66RL2UOlYb3QeG1GqUSboHY
         sMAF4s55gIv+s9PRUSf29II3qj9zY/PCUXknJzTVdSqIccW+/Le+JJhCe1aIz03jsO5z
         oNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674191; x=1798278991;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=g1K6OxhLlqiW+WvK0SSOI+HMp38w0QGKskhkiNkHVs6Wpu+ssw8M/KwcoDDMKVPiSu
         QDH0PfLEpdLskLP3ajtPRiDmqTgkM/IryNhigpRRZOOXPcwuS3W3lp1PP5BcsJu9xWYC
         9CuRX75ymGk/ILwEge/Ovzda20AjweVyw+TI2KRsx9U1ZiYlD9fbK4a+sTO0hHbItMVl
         Q3xvvnSU/Ce7BJzuktr3qMcv3o/o2CIxcTUPH6Psw1vphkfogtUs1tA9KHr5q+UuSAOe
         Y4zYayFRXh0byahXcYRAR1S8O4sBV1riYpjL9nw0kxSN6XkaUMkNVjyJlmbZ+gvVINHy
         ahmw==
X-Forwarded-Encrypted: i=1; AL+hErGuih3O/5uU0osr9rzH5D9I3zaWNC9WdYWG/eDZ4pQ4QRoa++wK3x7AylHKS/3PRSC+87xLUyMmAGic@vger.kernel.org
X-Gm-Message-State: AB4q+uHWbaHCN+ayigbI0018wHN8N5+lZemq9kd83b830NtC5Docm1LQ
	6+6I3sfQDZRlRl1dOFXGxDDCoa9aeAFq37WecpNw4305d4atxoXv+sWo
X-Gm-Gg: AZFdTZe3TuGq9lk1RyJW7GbvPcPedpV+XfCIgQN5oJnEboYi70LfWShVf/6lQaRF74U
	PH1Buv7VcZ88w3osHj0PA7NERVMR94Lz82+Xz6dOhYauyXKUl9jSHqPFAWN5fRVche8ERaRRuhD
	k0HgPJEAtIY5VlK2PpsBIfUdYEfVOwdK7h9Z4sSFIZWtXnbyjAQtDlXtWrGVvQYDsmQHJvL3ThR
	+6ybdPAmbP1V5LEheAmV62f8mtLTpy9RJlNoLtxn6IDzteguXfMS1vFMfCUImbmnj4x0rGSsrKQ
	8kFwmM8+eqj5rcODZMLAKqlniHR+OXWE8cGXCOglXlY6fHcP8cqJnbGGX6j/pvABIyFQCZqkmAq
	gocNHnLXEdbghp+t6ZkePhw2n+P8H4Y8/wWDh0SfLESf6meqkbt/l9fgcqgeaPGFixuEuBk6hgW
	xqlGqnUArj7Tc8MSTUJRCQ5BVkAonqiqHNL79IqayTBBzieRwMx7FXtTrojNXagS1khSqqn2/zp
	caf8IbTXgUiaNuLbe+IRZ4pqoMmObTeyDJ8wZbU0o8WtMjcv+DjW+twFrF89o6n4DiGMVkZgW3x
	I68snIcw0V61a2iskA1zpNsyLehFrIOZuAC4HIn9QpRrkM/hoGA1CgZ2p6Unl+3scofM2ZbikwT
	/hBLro4YnKIDx5wE0OFFhgvkaBqyQTIAK2w4wlPnaoF0nAhNXYOP9GKU5sV8Uup6A0foE+rN6vb
	H2ztTWTP/7VmXV+aIEWc/q
X-Received: by 2002:a17:902:f686:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f590eea744mr8904855ad.31.1797674191330;
        Sat, 19 Dec 2026 01:56:31 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Sat, 19 Dec 2026 17:56:20 +0800
Message-ID: <20261219095622.112833-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1

