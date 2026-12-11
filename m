Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985028;
	b=lTUaVN49qywC/PdakElNK7vSX3MgAufRXIKoOT9jPHyjWUU3rFsOZepGBQb4uHMyfk6x
	 H2gmuZVx7tNQiJZT9bCiyYn/G8LKouxSr2zCA12rmmcnmd1uLyhWXRcAMozmzgiJWIvZZ
	 yaECO6p367daGA4dzgr7S/8PikJfnoZYo4UjIlJ0utqW6Rl9Dkqya0aelzB2NLadnELbv
	 NeYlLmz96Kd1fGD+MVu8LUFA3iziSUq+R4dz04I4qQGyitzJw73/uFCriQmIWgJczFSR/
	 YiOBKSTyoUz9RIjJRETmonMo4xZwhdcsP+f4ZXW2iV2ThpbYWA3pcUL+Vjcob0Or13w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
	b=0Gx3hjozvoiQy18dQXoyr8A1aSzIVHXli1rCLjPSdc+8XjOzH0uWZ8NeOwIwGdQwNUP5
	 oxf69xQbKi6D1Humbk+8Id5JAxvgDhmYOoxgsfIJ35fDZtnDIuyhz1tyl1UONTqyIDzA/
	 2b+jhAZDO23iuvk2zM3DBU2QdgDfDZkGkzz+2z27cd/8HnOAmwayrqsGY4Me1w6pUGmzD
	 /iZfiTp+TC4JiZAEDTFPhScs2ACwIa+O16DiL7V3yNCcZxwDPWRWVWeDyUHcRazXP1Q+u
	 Qfy9Ee4lUTfj2Gh+KL+ybV1dEWfI1Fqve4MxBtUOyoyzOjfEl4dmdTh//Beg3EqcNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M00rg2SL;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F51F606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F51F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M00rg2SL
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso5742005ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985027; x=1797589827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=M00rg2SL6AAd7RUI4h4foUeuMWZKEa4cmESqzXgyOO8Hw2JbQvJDdHPFCDWOq8OVue
         lW00wmcwTHHERkRHC9Ksa4xK3xhIFB66oRzYloh1aTZ2uE6QV9fC3WnjzKlMd1jmRwgM
         SJ3UCmMjPqS9LfIjb2JYZo0QljENqfRjzWF3sjqxYcYMxIZDqkE0yJw7aXTpRaR1RUKo
         EoiycVYgC5jcYm7JEXGpXz7ONz0oUegBZ6RDyEDpsQ4iAIXPplRcHRmsiQmd7KoWzZ8d
         BZUINcozKopGibpoSHreJrgtWtZ1Nd0lrvriHQUOYBoNoT97pCuJmJlzJf1D65WvXRlt
         8z/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985027; x=1797589827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=RA3eH2OlDSOtX6bhK6xPtTFf7u8tsQYi/f5pdgBSMMvTkbXEa66cT1juKQKd9Gbf2D
         m/gGrCqrsWJmYLo4oCV6yPuUaUAqYK4arlIp+R0wMxUPLDo7D8P45152plKLuumMIbhI
         RJK0tlY83u/Astrcr3dDlt5ebS7M/8ytW2PXsq2ZetNrpd+wHHL0VvCI0qz43gRuaHnT
         P/GZ5kDC0iaBlXIm5KtFvDBczGAUOo2FVoUuGnUrIjPe3YispNb5Uhog12eYiIgfM3bq
         T39/81y98Bt7tGEh2riZ9UdS4m4sNAlulih0HBKzaZzRXARtZ0tAAX1Y7VcrryvQ9yjv
         nINw==
X-Gm-Message-State: AB4q+uECjCKBP0Yts7SlnQAnR6IMz1Y44GslkvT49wdhHKiCpLsVmYUH
	4+qQDrR549y1sbZk83s0MoWm73mzJ/N8kLxvKOSPCoYxew1st7bJPT8i
X-Gm-Gg: AZFdTZfVCCa3/THfPtnCPlncmxPyiJbyb/kFliCFQ3QbH+yfGR3FaysQPGDAo8Nw7v5
	1HVOGnIYGOYkQ/n4ADgy/qPEaOCIDyNt8lUvrpFdpMvCVqWOyjuH3raikn8hkOnFsSSj1DwFvcA
	yJp4BrGYxwcjQF0ij8j/ktiTQOMYRVQMmEv8CXXRHQHFDGG3Muc2DdvfVcbFn9Fg1TYxKWgZRT8
	zzExtV0oCYJ+61G33Uhpk+j/EBAeI82GVUQQnqp7KO3/wNIiwM75hWkysFf2ni96/4G8gWuuUZA
	KwYP7aNb88x+slDtRIK7vcC2FUlU2TKI6LqaDpABGMd1tkGd2B/QEE7lqVvJZ3PyzKV0mi7IxLn
	HCSNZg2OtQgYenuSDmijM4CvOmw1CO27TIitXE67su2W8C8X+6VBxj/JDByUSLBkOA/UOzSgdA9
	sb+NV/+gCHe1AdoX9l0hlXhhj4sj8nes48wgvdeXdJ86p92WEaI+BibS2NZwanghMkeX0pspCgF
	Z9KJrF4PNAKLC5vhx0MLoNszdxElzBU6u7yfhuAXfEYq8SakHbGbQDexJGBAevUMEsHczkXqBjn
	QTHUbaknGgbY38XZw8VRBzXkHwg7UTHKFdqGwfassOQlJ4SgJcVdFxSrcKVT8XkOZw1nW/PMUxP
	45eZ4fzwEchdHFzsXUWjMeSxwOjznY3vNUQDve+ULeL2CDg==
X-Received: by 2002:a17:90b:4ad2:b0:3b3:fe22:2745 with SMTP id 98e67ed59e1d1-3b8ba80dcecmr1890612a91.45.1796985027345;
        Fri, 11 Dec 2026 02:30:27 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:26 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:19 +0800
Message-ID: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1232 +++++++++++++++++
 3 files changed, 1234 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0

